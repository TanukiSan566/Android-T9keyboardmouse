package com.keymouse.tool;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.media.AudioAttributes;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.Vibrator;
import android.view.Display;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * 鼠标模式开启时弹出的"屏幕方向"圆环选择器 (App 进程里画，由 ToggleReceiver 调用)。
 *
 * 外观(照设计稿 66666_001 的实测比例): 中心圆 = 自动；外环四块 = 四个方向。
 * 圆环里有一颗"滚球"，停在当前选中的那一块上；手指一划(或按方向键)它就滚过去，
 * 每滚进一块新的区域就轻轻震动一下，选定后球滚到位再长震动一下。
 *
 * 位置 -> 方向 (数字就是写进 files/keymouse_manual_rot.cfg 的值，-1=自动，守护进程读法不变):
 *   上永远是"当前方向族的正位置"，下是它的倒置，右/左按顺时针 竖正(0) -> 横倒(3) -> 竖倒(2) -> 横正(1) 排:
 *     竖屏(0/2): 上=竖屏正(0) 右=横屏倒(3) 下=竖屏倒(2) 左=横屏正(1)
 *     横屏(1/3): 上=横屏正(1) 右=竖屏正(0) 下=横屏倒(3) 左=竖屏倒(2)
 *   中心 = 自动(-1)。
 *
 * 交互:
 *  - 手指在圆环上滑动: 球跟着手指走，球进入哪一块那一块就放大并带阴影，每换一块震动一下；
 *    抬手时选中抬起位置所在的块；抬在圆环外 = 球回到原位继续等；按下和抬起都在圆环外 = 取消；
 *  - 方向键: 守护进程接管按键(上/右/下/左 = 圆环对应位置，中间键 = 自动)，通过
 *    files/keymouse_ring_cmd 告诉这里，球沿凹槽滚过去(相邻块走圆弧，对面块穿过中心)，到位后长震并保存；
 *  - 守护进程回执: files/keymouse_ring_state 写 "<gen> <1|0>"(显示了/收起了)，
 *    守护进程据此在圆环收起后才把鼠标光标显示出来；圆环窗口本身也把系统箭头设成"不显示"；
 *  - 什么都不做，IDLE_MS 后自己收起，设置不变；
 *  - 所有动作都写进 keymouse.log([ring] 行)，排查问题用。
 * 震动: 需要 VIBRATE 权限(清单里已加)；files 里有空文件 keymouse_ring_nohaptic 就不震动。
 */
public final class RingPicker extends View {
    static final int IDLE_MS = 3000;      // 没有任何操作多久自动收起
    static final int FLASH_MS = 480;      // 选中、球滚到位后，保留多久再收起(让人看到选中了哪块)
    static final int ROLL_MIN_MS = 150;   // 球滚动最短/最长时间(随距离)
    static final int ROLL_MAX_MS = 600;
    static final int POLL_MS = 30;        // 多久看一次守护进程的命令文件
    static final int FRAME_MS = 16;       // 球的动画帧间隔
    static final int TICK_MS = 25;        // 滚过分界线的"轻震"时长
    static final int TICK_AMP = 140;      // 轻震强度(1~255，设备不支持调强度就忽略)
    static final int DONE_MS = 260;       // 选定后的"长震"时长
    static final int DONE_AMP = 255;
    static final int TICK_GAP_MS = 40;    // 两次轻震之间最短间隔

    private static final float RING_FRAC = 0.64f;    // 圆环直径 / 屏幕短边(不跟 dp 走：系统 DPI 被调得很小)
    private static final float HOVER_SCALE = 1.06f;  // 设计稿实测: 悬停块内缘不动、外缘多出约 6%
    private static final float BALL_FRAC = 0.075f;   // 球半径 / 圆环外半径

    // 槽位: 0=中心(自动) 1=上 2=右 3=下 4=左。颜色取自设计稿导出的 PNG。
    private static final int[] COLORS = { 0xFF786BAF, 0xFFAF4184, 0xFFEF845C, 0xFF4FA9B5, 0xFF438A7B };
    // 外环每块的起始角(Android 角度: 0=3 点钟，顺时针为正)，每块扫过 90 度
    private static final float[] START = { 0f, 225f, 315f, 45f, 135f };
    // 每个槽位中轴线的角度
    private static final float[] AXIS = { 0f, 270f, 0f, 90f, 180f };
    private static final int[] ORDER = { 0, 3, 2, 1 };   // 顺时针: 竖正 -> 横倒 -> 竖倒 -> 横正

    private static final Handler H = new Handler(Looper.getMainLooper());
    private static RingPicker sRing;
    private static WindowManager sWm;
    private static Object sVib;
    private static Method sOneShot, sVibEff;
    private static AudioAttributes sAttrs;

    // ---------------------------------------------------------------- 可单元测试的纯函数

    /** 槽位 -> 方向值。values[0] = -1(自动)；rot = 当前屏幕方向 0~3。 */
    static int[] layout(int rot) {
        int top = (rot & 1) == 0 ? 0 : 1;
        int idx = 0;
        for (int i = 0; i < 4; i++) if (ORDER[i] == top) idx = i;
        int[] v = new int[5];
        v[0] = -1;
        for (int k = 0; k < 4; k++) v[1 + k] = ORDER[(idx + k) % 4];
        return v;
    }

    /** 点落在哪个槽位: 0 中心 / 1~4 外环四块 / -1 圆环外。 */
    static int slotAtPoint(float x, float y, float cx, float cy, float rOut, float rHit) {
        float dx = x - cx, dy = y - cy;
        double r = Math.sqrt(dx * dx + dy * dy);
        if (r > rOut * 1.08f) return -1;
        if (r <= rHit) return 0;
        double a = Math.toDegrees(Math.atan2(dy, dx));   // y 向下 => 顺时针为正
        if (a < 0) a += 360.0;
        if (a >= 315.0 || a < 45.0) return 2;   // 右
        if (a < 135.0) return 3;                // 下
        if (a < 225.0) return 4;                // 左
        return 1;                               // 上
    }

    /** 球沿凹槽的位置: from/to 为槽位，p 为 0~1 的进度。相邻块走圆弧，对面块和中心走直线。 */
    static void pathPoint(int from, int to, float p, float cx, float cy, float ra, float[] out) {
        float fx = from == 0 ? cx : cx + ra * (float) Math.cos(Math.toRadians(AXIS[from]));
        float fy = from == 0 ? cy : cy + ra * (float) Math.sin(Math.toRadians(AXIS[from]));
        float tx = to == 0 ? cx : cx + ra * (float) Math.cos(Math.toRadians(AXIS[to]));
        float ty = to == 0 ? cy : cy + ra * (float) Math.sin(Math.toRadians(AXIS[to]));
        if (from != 0 && to != 0 && from != to && ((from - to + 4) % 4 == 1 || (from - to + 4) % 4 == 3)) {
            float a0 = AXIS[from], a1 = AXIS[to];
            float d = a1 - a0;
            while (d > 180f) d -= 360f;
            while (d < -180f) d += 360f;
            double a = Math.toRadians(a0 + d * p);
            out[0] = cx + ra * (float) Math.cos(a);
            out[1] = cy + ra * (float) Math.sin(a);
            return;
        }
        out[0] = fx + (tx - fx) * p;
        out[1] = fy + (ty - fy) * p;
    }

    /** 命令文件一行 -> {gen, pos, fin, rot}；格式不对返回 null。 */
    static long[] parseCmd(String line) {
        if (line == null) return null;
        String[] t = line.trim().split("\\s+");
        if (t.length < 4) return null;
        try {
            return new long[] { Long.parseLong(t[0]), Long.parseLong(t[1]), Long.parseLong(t[2]), Long.parseLong(t[3]) };
        } catch (Throwable e) {
            return null;
        }
    }

    // ---------------------------------------------------------------- 状态

    private final Context app;
    private final String[] labels;
    private final int[] values;
    private final String rotPath, cmdPath, statePath, logPath, noHapticPath;
    private final long gen;                 // 0 = 守护进程没参与(单独运行)
    private final float cx, cy, rOut, rIn, rCenter, rHit, ra, rBall;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ballP = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float[] tmp = new float[2];

    private int hover;                      // 球所在/放大的块
    private int sel;                        // 当前保存的方向所在块
    private float bx, by;                   // 球心
    private float rollAngle = 0f;           // 球面标记转过的角度(滚动感)
    private boolean rolling = false;
    private int rFrom = -1, rTo = 0;        // 滚动的起止槽位(rFrom=-1: 从当前点直线滚)
    private float rsx, rsy;
    private long rT0 = 0;
    private int rDur = 1;
    private boolean dragging = false;
    private boolean downOutside = false;
    private boolean done = false;           // 已选定，正在收尾
    private boolean finishPending = false;  // 球正在滚向选定的块，到位后长震
    private long doneAt = 0;
    private long lastAct = 0;
    private long lastTick = 0;
    private long lastPoll = 0;
    private boolean closed = false;
    private int ticks = 0;

    private final Runnable loop = new Runnable() {
        public void run() {
            if (closed) return;
            step();
            if (!closed) H.postDelayed(this, rolling ? FRAME_MS : POLL_MS);
        }
    };

    // ---------------------------------------------------------------- 弹出 / 收起

    /** 弹出圆环。成功返回 true；失败(建不出窗口等)返回 false，调用方退回旧的文字卡片。 */
    public static boolean show(Context ctx0, boolean zhIgnored) {
        long gen0 = 0;
        Context ctx = ctx0.getApplicationContext() != null ? ctx0.getApplicationContext() : ctx0;
        File dir = ctx.getFilesDir();
        try {
            dismiss();
            long[] c = parseCmd(readFirstLine(new File(dir, "keymouse_ring_cmd")));
            long rot = -1, pos = -1, fin = 0;
            if (c != null && Math.abs(System.currentTimeMillis() - c[0]) < 20000L) {
                gen0 = c[0];
                pos = c[1];
                fin = c[2];
                rot = c[3];
            }
            rlogTo(dir, "show: 守护进程参与=" + (gen0 != 0) + " gen=" + gen0 + " 命令文件 pos=" + pos + " fin=" + fin + " rot=" + rot);
            if (gen0 != 0 && fin == 2) {                 // 还没弹出就已经被取消了
                rlogTo(dir, "show: 守护进程已取消本次圆环，不弹出");
                writeState(dir, gen0, 0);
                return true;
            }
            WindowManager wm = (WindowManager) ctx.getSystemService("window");
            Display d = wm.getDefaultDisplay();
            Point real = new Point();
            d.getRealSize(real);
            if (real.x <= 0 || real.y <= 0) throw new IllegalStateException("屏幕尺寸无效 " + real);
            int disp = d.getRotation();
            int useRot = (rot >= 0 && rot <= 3) ? (int) rot : disp;
            rlogTo(dir, "show: 屏幕 " + real.x + "x" + real.y + " Display.getRotation=" + disp + " 采用方向=" + useRot + " 布局(上右下左)=" + join(layout(useRot)));
            RingPicker v = new RingPicker(ctx, real.x, real.y, useRot, gen0, dir);
            // 0x328 = LAYOUT_IN_SCREEN | NOT_TOUCH_MODAL | NOT_FOCUSABLE | LAYOUT_NO_LIMITS: 整屏盖住(才能把系统箭头藏掉)，但不抢前台应用的焦点
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(real.x, real.y, 2038, 0x328, -3);
            lp.gravity = Gravity.TOP | Gravity.LEFT;
            lp.setTitle("keymouse-ring");
            wm.addView(v, lp);
            sWm = wm;
            sRing = v;
            writeState(dir, gen0, 1);
            v.start(pos, fin);
            return true;
        } catch (Throwable t) {
            sRing = null;
            rlogTo(dir, "show 失败，退回旧提示: " + t);
            if (gen0 != 0) writeState(dir, gen0, 0);
            return false;
        }
    }

    /** 立即收起圆环(没有就什么也不做)。 */
    public static void dismiss() {
        RingPicker r = sRing;
        sRing = null;
        if (r != null) r.close("被要求收起");
    }

    private void close(String why) {
        if (closed) return;
        closed = true;
        H.removeCallbacks(loop);
        rlog("收起: " + why + " (滑过/滚过 " + ticks + " 次分界线)");
        try {
            if (sWm != null) sWm.removeView(this);
        } catch (Throwable t) {
            rlog("removeView 异常: " + t);
        }
        if (sRing == this) sRing = null;
        writeState(app.getFilesDir(), gen, 0);
    }

    private RingPicker(Context c, int w, int h, int rot, long gen, File dir) {
        super(c);
        this.app = c;
        this.gen = gen;
        this.values = layout(rot);
        this.rotPath = new File(dir, "keymouse_manual_rot.cfg").getAbsolutePath();
        this.cmdPath = new File(dir, "keymouse_ring_cmd").getAbsolutePath();
        this.statePath = new File(dir, "keymouse_ring_state").getAbsolutePath();
        this.logPath = new File(dir, "keymouse.log").getAbsolutePath();
        this.noHapticPath = new File(dir, "keymouse_ring_nohaptic").getAbsolutePath();
        int lang = 0;
        try {
            lang = c.getSharedPreferences("keymouse", 0).getInt("lang", 0);
        } catch (Throwable t) {
            // 忽略
        }
        String[] names = labelsFor(lang);                 // 按方向值: 0 竖正 1 横正 2 竖倒 3 横倒，最后是自动
        this.labels = new String[] { names[4], names[values[1]], names[values[2]], names[values[3]], names[values[4]] };
        cx = w / 2f;
        cy = h / 2f;
        rOut = Math.min(w, h) * RING_FRAC / 2f;
        rIn = rOut * 0.726f;         // 设计稿: 内缘/外缘 = 280.5/386.5
        rCenter = rOut * 0.612f;     // 设计稿: 中心圆/外缘 = 236.5/386.5
        rHit = rOut * 0.66f;         // 中心圆和外环之间的空隙，以这条线分界
        ra = (rIn + rHit) / 2f;      // 球的凹槽半径
        rBall = rOut * BALL_FRAC;
        txt.setColor(0xFFFFFFFF);
        txt.setTypeface(Typeface.DEFAULT_BOLD);
        txt.setFakeBoldText(true);
        txt.setTextAlign(Paint.Align.LEFT);
        fill.setStyle(Paint.Style.FILL);
        ballP.setStyle(Paint.Style.FILL);
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);   // 阴影(setShadowLayer)在软件层最稳
        hideSystemPointer();
        sel = storedSlot();
        hover = sel;
        tmp[0] = 0;
        anchorPoint(sel, tmp);
        bx = tmp[0];
        by = tmp[1];
    }

    private static String[] labelsFor(int lang) {
        switch (lang) {
            case 3:  return new String[] { "竖屏正", "横屏正", "竖屏倒", "横屏倒", "自动" };
            case 2:  return new String[] { "縦・正位置", "横・正位置", "縦・逆さ", "横・逆さ", "自動" };
            case 1:  return new String[] { "Верт.", "Гориз.", "Верт.180", "Гориз.180", "Авто" };
            default: return new String[] { "Port", "Land", "Port180", "Land180", "Auto" };
        }
    }

    /** 圆环窗口盖着整个屏幕，把系统鼠标箭头设成"不显示"(PointerIcon.TYPE_NULL=0，API 24+，所以用反射)。 */
    private void hideSystemPointer() {
        try {
            Class<?> pi = Class.forName("android.view.PointerIcon");
            Object icon = pi.getMethod("getSystemIcon", Context.class, int.class).invoke(null, app, 0);
            View.class.getMethod("setPointerIcon", pi).invoke(this, icon);
            rlog("系统箭头: 已对圆环窗口设为不显示");
        } catch (Throwable t) {
            rlog("系统箭头: 设不显示失败(不影响圆环): " + t);
        }
    }

    private void start(long pos, long fin) {
        lastAct = SystemClock.uptimeMillis();
        rlog("圆环已显示: 球在槽位" + hover + "(保存的方向值=" + values[sel] + ") 圆环半径=" + (int) rOut + "px");
        H.postDelayed(loop, POLL_MS);
        if (fin == 1 && pos >= 0 && pos <= 4) {
            rlog("显示前守护进程已收到方向键 pos=" + pos + "，立即选定");
            finalizeTo((int) pos, "方向键(显示前)");
        }
    }

    // ---------------------------------------------------------------- 当前设置 / 几何

    private int storedSlot() {
        int v = -1;
        try {
            FileInputStream in = new FileInputStream(rotPath);
            byte[] b = new byte[16];
            int n = in.read(b);
            in.close();
            if (n > 0) v = Integer.parseInt(new String(b, 0, n).trim());
        } catch (Throwable t) {
            v = -1;
        }
        if (v < 0) return 0;
        for (int i = 1; i <= 4; i++) if (values[i] == v) return i;
        return 0;
    }

    private void anchorPoint(int slot, float[] out) {
        pathPoint(slot, slot, 0f, cx, cy, ra, out);
    }

    private int slotAt(float x, float y) {
        return slotAtPoint(x, y, cx, cy, rOut, rHit);
    }

    // ---------------------------------------------------------------- 绘制

    @Override
    protected void onDraw(Canvas cv) {
        cv.drawColor(0x2E000000);                        // 很淡的遮罩，让圆环更突出
        for (int i = 1; i <= 4; i++) if (i != hover) drawSegment(cv, i, false);
        if (hover != 0) drawCenter(cv, false, true, false);
        if (hover >= 1) drawSegment(cv, hover, true);
        else drawCenter(cv, true, true, false);
        drawBall(cv);
        drawCenter(cv, hover == 0, false, true);         // 中心的字最后画，盖在球上面(球是深色半透明的，字仍清楚)
    }

    private void shadow(boolean on) {
        if (on) fill.setShadowLayer(rOut * 0.075f, 0f, rOut * 0.012f, 0x66000000);
        else fill.clearShadowLayer();
    }

    private void drawCenter(Canvas cv, boolean hot, boolean shape, boolean text) {
        cv.save();
        if (hot) cv.scale(HOVER_SCALE, HOVER_SCALE, cx, cy);
        if (shape) {
            fill.setColor(COLORS[0]);
            shadow(hot);
            cv.drawCircle(cx, cy, rCenter, fill);
            shadow(false);
        }
        if (text) {
            float ts = rOut * 0.27f;
            txt.setTextSize(ts);
            txt.setLetterSpacing(0.04f);
            float w = txt.measureText(labels[0]);
            while (w > rCenter * 1.6f && ts > 8f) {
                ts -= 1f;
                txt.setTextSize(ts);
                w = txt.measureText(labels[0]);
            }
            Paint.FontMetrics fm = txt.getFontMetrics();
            cv.drawText(labels[0], cx - w / 2f, cy - (fm.ascent + fm.descent) / 2f, txt);
        }
        cv.restore();
    }

    private void drawSegment(Canvas cv, int i, boolean hot) {
        RectF outer = new RectF(cx - rOut, cy - rOut, cx + rOut, cy + rOut);
        RectF inner = new RectF(cx - rIn, cy - rIn, cx + rIn, cy + rIn);
        float rm = (rOut + rIn) / 2f;
        cv.save();
        if (hot) {
            // 以这一块内缘中点为锚点放大: 内缘不动，外缘和两侧向外撑开(设计稿实测)
            double axis = Math.toRadians(START[i] + 45f);
            float ax = cx + rIn * (float) Math.cos(axis);
            float ay = cy + rIn * (float) Math.sin(axis);
            cv.scale(HOVER_SCALE, HOVER_SCALE, ax, ay);
        }
        Path seg = new Path();
        seg.arcTo(outer, START[i], 90f, true);        // 显式新起一条轮廓，避免从 (0,0) 连斜线
        seg.arcTo(inner, START[i] + 90f, -90f, false);
        seg.close();
        fill.setColor(COLORS[i]);
        shadow(hot);
        cv.drawPath(seg, fill);
        shadow(false);

        // 文字沿圆弧排: 上/右/左顺时针(字顶朝外)；下逆时针(字顶朝圆心，所以读起来是正的)
        String lb = labels[i];
        boolean cjk = lb.length() > 0 && lb.charAt(0) >= 0x2E80;
        float ts = rOut * 0.19f;
        float ls = cjk ? 0.5f : 0.06f;
        txt.setLetterSpacing(ls);
        txt.setTextSize(ts);
        float w = txt.measureText(lb) - ls * ts;
        float arc = (float) (Math.PI / 2.0) * rm * 0.80f;
        while (w > arc && ts > 8f) {
            ts -= 1f;
            txt.setTextSize(ts);
            w = txt.measureText(lb) - ls * ts;
        }
        boolean bottom = (i == 3);
        float rt = bottom ? rm + ts * 0.36f : rm - ts * 0.36f;
        RectF oval = new RectF(cx - rt, cy - rt, cx + rt, cy + rt);
        Path tp = new Path();
        if (bottom) tp.addArc(oval, 135f, -90f);
        else tp.addArc(oval, START[i], 90f);
        float arcLen = (float) (Math.PI / 2.0) * rt;
        cv.drawTextOnPath(lb, tp, (arcLen - w) / 2f, 0f, txt);
        cv.restore();
    }

    private void drawBall(Canvas cv) {
        float r = rBall;
        ballP.setColor(0xDD1E1B2B);
        ballP.setShadowLayer(r * 0.55f, 0f, r * 0.28f, 0x99000000);
        cv.drawCircle(bx, by, r, ballP);
        ballP.clearShadowLayer();
        ballP.setStyle(Paint.Style.STROKE);
        ballP.setStrokeWidth(r * 0.16f);
        ballP.setColor(0xF2FFFFFF);
        cv.drawCircle(bx, by, r * 0.92f, ballP);
        ballP.setStyle(Paint.Style.FILL);
        ballP.setColor(0x66FFFFFF);                           // 高光
        cv.drawCircle(bx - r * 0.32f, by - r * 0.36f, r * 0.26f, ballP);
        ballP.setColor(0xCCFFFFFF);                           // 球面上的小点: 随滚动转，看起来是在滚
        float a = (float) Math.toRadians(rollAngle);
        cv.drawCircle(bx + r * 0.52f * (float) Math.cos(a), by + r * 0.52f * (float) Math.sin(a), r * 0.12f, ballP);
    }

    // ---------------------------------------------------------------- 动画 / 主循环

    private void startRoll(int from, int to, String why) {
        rFrom = from;
        rTo = to;
        rsx = bx;
        rsy = by;
        rT0 = SystemClock.uptimeMillis();
        tmp[0] = 0;
        anchorPoint(to, tmp);
        float len;
        if (from >= 0) {
            // 圆弧长度或直线长度的近似
            boolean adj = from != 0 && to != 0 && from != to && ((from - to + 4) % 4 == 1 || (from - to + 4) % 4 == 3);
            len = adj ? (float) (Math.PI / 2.0) * ra : (float) Math.hypot(tmp[0] - rsx, tmp[1] - rsy);
        } else {
            len = (float) Math.hypot(tmp[0] - rsx, tmp[1] - rsy);
        }
        rDur = Math.max(ROLL_MIN_MS, Math.min(ROLL_MAX_MS, (int) (ROLL_MIN_MS + 330f * len / rOut)));
        if (len < 1f) rDur = 1;
        rolling = true;
        rlog("球开始滚动: " + (from < 0 ? "当前位置" : "槽位" + from) + " -> 槽位" + to + " (" + why + ") 约" + rDur + "ms");
        H.removeCallbacks(loop);
        H.post(loop);
    }

    private void step() {
        long now = SystemClock.uptimeMillis();
        if (rolling) {
            float p = Math.min(1f, (now - rT0) / (float) rDur);
            float e = p * p * (3f - 2f * p);
            float ox = bx, oy = by;
            if (rFrom >= 0) {
                pathPoint(rFrom, rTo, e, cx, cy, ra, tmp);
            } else {
                tmp[0] = 0;
                anchorPoint(rTo, tmp);
                float tx = tmp[0], ty = tmp[1];
                tmp[0] = rsx + (tx - rsx) * e;
                tmp[1] = rsy + (ty - rsy) * e;
            }
            bx = tmp[0];
            by = tmp[1];
            float dxm = bx - ox, dym = by - oy;
            rollAngle += (float) Math.toDegrees(Math.hypot(dxm, dym) / rBall) * ((dxm + dym) >= 0 ? 1f : -1f);
            int s = slotAt(bx, by);
            if (s >= 0 && s != hover) {
                hover = s;
                tick("球滚入槽位" + s);
            }
            invalidate();
            if (p >= 1f) {
                rolling = false;
                tmp[0] = 0;
                anchorPoint(rTo, tmp);
                bx = tmp[0];
                by = tmp[1];
                if (hover != rTo) hover = rTo;
                invalidate();
                rlog("球滚到位: 槽位" + rTo);
                if (finishPending) onArrived();
            }
        }
        if (now - lastPoll >= POLL_MS) {
            lastPoll = now;
            pollCmd();
        }
        if (done && !rolling && !finishPending && now - doneAt >= FLASH_MS) {
            close("选定完成");
            return;
        }
        if (!done && !dragging && !rolling && now - lastAct >= IDLE_MS) {
            close("无操作 " + IDLE_MS + "ms，设置不变");
        }
    }

    private void pollCmd() {
        if (gen == 0 || done) return;
        long[] c = parseCmd(readFirstLine(new File(cmdPath)));
        if (c == null || c[0] != gen) return;
        if (c[2] == 2) {
            rlog("守护进程通知取消(按了其它键/返回键/鼠标关闭/超时)");
            close("守护进程取消");
            return;
        }
        if (c[2] == 1 && c[1] >= 0 && c[1] <= 4) {
            lastAct = SystemClock.uptimeMillis();
            rlog("收到方向键选择: 槽位" + c[1]);
            finalizeTo((int) c[1], "方向键");
        }
    }

    // ---------------------------------------------------------------- 震动

    private boolean hapticOff() {
        return new File(noHapticPath).exists();
    }

    private void initVib() {
        if (sVib != null) return;
        try {
            sVib = app.getSystemService("vibrator");
            // 用 ALARM 用途: 后台/勿扰/"触感反馈"关掉时也允许震，比 USAGE_TOUCH 稳
            sAttrs = new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build();
            try {
                Class<?> ve = Class.forName("android.os.VibrationEffect");
                sOneShot = ve.getMethod("createOneShot", long.class, int.class);
                sVibEff = Vibrator.class.getMethod("vibrate", ve, AudioAttributes.class);
            } catch (Throwable t) {
                sOneShot = null;
                sVibEff = null;
                rlog("VibrationEffect 不可用，用旧接口(无强度控制): " + t);
            }
            boolean has = false;
            try {
                has = sVib != null && ((Vibrator) sVib).hasVibrator();
            } catch (Throwable t) {
                // 忽略
            }
            rlog("震动器: " + (sVib != null) + " hasVibrator=" + has + " 强度控制=" + (sOneShot != null));
        } catch (Throwable t) {
            sVib = null;
            rlog("初始化震动器失败: " + t);
        }
    }

    private void buzz(int ms, int amp, String why) {
        if (hapticOff()) return;
        initVib();
        if (sVib == null) return;
        try {
            if (sOneShot != null && sVibEff != null) {
                Object eff = sOneShot.invoke(null, (long) ms, amp);
                sVibEff.invoke(sVib, eff, sAttrs);
            } else {
                ((Vibrator) sVib).vibrate(ms, sAttrs);
            }
        } catch (Throwable t) {
            rlog("震动失败(" + why + "): " + t);
        }
    }

    private void tick(String why) {
        long now = SystemClock.uptimeMillis();
        ticks++;
        if (now - lastTick < TICK_GAP_MS) {
            rlog("分界线(轻震被限频跳过): " + why);
            return;
        }
        lastTick = now;
        rlog("分界线 轻震 " + TICK_MS + "ms/强度" + TICK_AMP + ": " + why);
        buzz(TICK_MS, TICK_AMP, why);
    }

    // ---------------------------------------------------------------- 选定

    /** 选定一个槽位: 球滚过去，到位后长震、保存、停一会儿再收起。 */
    private void finalizeTo(int slot, String src) {
        if (done || finishPending) return;
        finishPending = true;
        dragging = false;
        lastAct = SystemClock.uptimeMillis();
        rlog("选定槽位" + slot + " (来源: " + src + ")");
        int from = rolling ? -1 : hover;
        if (!rolling) {
            tmp[0] = 0;
            anchorPoint(hover, tmp);
            if (Math.abs(tmp[0] - bx) > 1.5f || Math.abs(tmp[1] - by) > 1.5f) from = -1;   // 球不在凹槽锚点上(手指拖的): 直线滚过去
        }
        if (!rolling && from == slot) {
            onArrived();
            return;
        }
        startRoll(from, slot, src);
        rTo = slot;
    }

    private void onArrived() {
        finishPending = false;
        done = true;
        doneAt = SystemClock.uptimeMillis();
        int slot = rTo;
        hover = slot;
        sel = slot;
        invalidate();
        rlog("到位: 长震 " + DONE_MS + "ms，保存方向值=" + values[slot]);
        buzz(DONE_MS, DONE_AMP, "选定");
        try {
            FileOutputStream o = new FileOutputStream(rotPath);
            o.write(String.valueOf(values[slot]).getBytes());
            o.close();
            new File(rotPath).setReadable(true, false);
            rlog("已写入 " + rotPath + " = " + values[slot]);
        } catch (Throwable t) {
            rlog("写方向设置失败: " + t);
        }
    }

    // ---------------------------------------------------------------- 触摸

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (done || finishPending) return true;
        float x = e.getX(), y = e.getY();
        lastAct = SystemClock.uptimeMillis();
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                int s = slotAt(x, y);
                downOutside = (s < 0);
                rlog("触摸按下 (" + (int) x + "," + (int) y + ") 槽位=" + s);
                if (s >= 0) {
                    dragging = true;
                    rolling = false;
                    followFinger(x, y);
                }
                break;
            }
            case MotionEvent.ACTION_MOVE:
                if (dragging) followFinger(x, y);
                break;
            case MotionEvent.ACTION_UP: {
                int s = slotAt(x, y);
                rlog("触摸抬起 (" + (int) x + "," + (int) y + ") 槽位=" + s + " 按下在圆环外=" + downOutside);
                if (dragging) {
                    dragging = false;
                    if (s >= 0) finalizeTo(s, "手指");
                    else startRoll(-1, sel, "抬在圆环外，球回原位");
                } else if (downOutside && s < 0) {
                    close("点了圆环外面: 取消(设置不变)");
                }
                break;
            }
            case MotionEvent.ACTION_CANCEL:
                if (dragging) {
                    dragging = false;
                    startRoll(-1, sel, "触摸被取消，球回原位");
                }
                break;
            default:
                break;
        }
        return true;
    }

    private void followFinger(float x, float y) {
        float dx = x - cx, dy = y - cy;
        float d = (float) Math.sqrt(dx * dx + dy * dy);
        float lim = rOut * 0.97f;
        if (d > lim) {                                   // 球不跑出圆环
            dx = dx * lim / d;
            dy = dy * lim / d;
        }
        float ox = bx, oy = by;
        bx = cx + dx;
        by = cy + dy;
        float mx = bx - ox, my = by - oy;
        rollAngle += (float) Math.toDegrees(Math.hypot(mx, my) / rBall) * ((mx + my) >= 0 ? 1f : -1f);
        int s = slotAt(x, y);
        if (s >= 0 && s != hover) {
            hover = s;
            tick("手指滑入槽位" + s);
        }
        invalidate();
    }

    @Override
    protected void onDetachedFromWindow() {
        closed = true;
        H.removeCallbacks(loop);
        if (sRing == this) sRing = null;
        super.onDetachedFromWindow();
    }

    // ---------------------------------------------------------------- 文件 / 日志

    private static String readFirstLine(File f) {
        try {
            FileInputStream in = new FileInputStream(f);
            byte[] b = new byte[64];
            int n = in.read(b);
            in.close();
            if (n <= 0) return null;
            String s = new String(b, 0, n);
            int nl = s.indexOf('\n');
            return nl >= 0 ? s.substring(0, nl) : s;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void writeState(File dir, long gen, int shown) {
        if (gen == 0) return;
        try {
            File f = new File(dir, "keymouse_ring_state");
            FileOutputStream o = new FileOutputStream(f);
            o.write((gen + " " + shown + "\n").getBytes());
            o.close();
            f.setReadable(true, false);
        } catch (Throwable t) {
            rlogTo(dir, "写回执失败: " + t);
        }
    }

    private static String join(int[] v) {
        return v[1] + "," + v[2] + "," + v[3] + "," + v[4];
    }

    private void rlog(String s) {
        rlogTo(app.getFilesDir(), s);
    }

    private static void rlogTo(File dir, String s) {
        try {
            FileOutputStream o = new FileOutputStream(new File(dir, "keymouse.log"), true);
            String ts = new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date());
            o.write(("[" + ts + "] [ring] " + s + "\n").getBytes("UTF-8"));
            o.close();
        } catch (Throwable t) {
            // 日志写不进去就算了
        }
    }
}
