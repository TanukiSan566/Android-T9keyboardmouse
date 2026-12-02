package com.keymouse.tool;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.SweepGradient;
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
 * 交互 (v78):
 *  - 按住(手指在圆环上 / 方向键没松)期间圆环一直在，不倒计时、不淡化；手指滑动球跟着走，
 *    球进入哪一块那一块就放大并带阴影，每换一块轻震一下；
 *  - 松手: 球滚到所选的块，圆环用 REGRET_MS(3 秒) 慢慢淡出——这 3 秒就是反悔时间。
 *    淡出期间再碰一下圆环/再按方向键，淡出立刻取消(恢复完全不透明)，可以重复选择，直到满意；
 *  - 淡到全透明 = 选择结束: 这时才保存方向并\"大震动\"一下告诉用户已经选好，然后圆环消失；
 *  - 从头到尾没选过(只是弹出来后什么都没碰)，淡完直接收起，设置不变、不震动；
 *  - 抬在圆环外 = 球回到上一次选的位置继续等；按下和抬起都在圆环外 = 取消；
 *  - 方向键: 守护进程接管按键(上/右/下/左 = 圆环对应位置，中间键 = 自动)，通过
 *    files/keymouse_ring_cmd 告诉这里(第 5 个字段 seq=按键次数，第 6 个字段 held=还按着没)，
 *    球沿凹槽滚过去(相邻块走圆弧，对面块穿过中心)；
 *  - 守护进程回执: files/keymouse_ring_state 写 \"<gen> <1|0>\"(显示了/收起了)，
 *    显示期间每秒刷新一次当心跳；守护进程据此在圆环收起后才把鼠标光标显示出来；
 *  - 所有动作都写进 keymouse.log([ring] 行)，排查问题用。
 * 外观: 半透明白色(约 50%)的泡泡，边缘一圈彩虹渐变描边，带一点高光弧。
 * 震动: 需要 VIBRATE 权限(清单里已加)；files 里有空文件 keymouse_ring_nohaptic 就不震动。
 */
public final class RingPicker extends View {
    static final int REGRET_MS = 3000;   // 松手后淡出多久 = 反悔时间(期间可以反复重选)
    static final int HB_MS = 1000;       // 心跳: 多久刷新一次回执文件
    static final int ROLL_MIN_MS = 150;   // 球滚动最短/最长时间(随距离)
    static final int ROLL_MAX_MS = 600;
    static final int POLL_MS = 30;        // 多久看一次守护进程的命令文件
    static final int FRAME_MS = 16;       // 球的动画帧间隔
    static final int TICK_MS = 25;        // 滚过分界线的"轻震"时长
    static final int TICK_AMP = 140;      // 轻震强度(1~255，设备不支持调强度就忽略)
    static final int DONE_MS = 450;       // 选择结束(淡完)时的"大震动"时长
    static final int DONE_AMP = 255;
    static final int TICK_GAP_MS = 40;    // 两次轻震之间最短间隔

    private static final float RING_FRAC = 0.64f;    // 圆环直径 / 屏幕短边(不跟 dp 走：系统 DPI 被调得很小)
    private static final float HOVER_SCALE = 1.06f;  // 设计稿实测: 悬停块内缘不动、外缘多出约 6%
    private static final float BALL_FRAC = 0.075f;   // 球半径 / 圆环外半径

    // 槽位: 0=中心(自动) 1=上 2=右 3=下 4=左。泡泡样式: 白色约 50% 透明 + 彩虹描边。
    private static final int[] RAINBOW = { 0xFFFF5A5A, 0xFFFFB347, 0xFFFFF176, 0xFF6EE7A0, 0xFF5AC8FA, 0xFF9B7BFF, 0xFFFF6FD8, 0xFFFF5A5A };
    private static final int TEXT_COLOR = 0xEE23233A;    // 白色泡泡上用深色字
    private static final int BUBBLE_ALPHA = 0x80;        // 白色 50%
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

    /** 命令文件一行 -> {gen, pos, fin, rot, seq, held}；格式不对返回 null。老格式(只有 4 个字段)seq/held 记 0。 */
    static long[] parseCmd(String line) {
        if (line == null) return null;
        String[] t = line.trim().split("\\s+");
        if (t.length < 4) return null;
        try {
            long[] r = new long[6];
            for (int i = 0; i < 4; i++) r[i] = Long.parseLong(t[i]);
            r[4] = t.length >= 5 ? Long.parseLong(t[4]) : 0L;
            r[5] = t.length >= 6 ? Long.parseLong(t[5]) : 0L;
            return r;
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
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);      // 外环块/中心的泡泡填充(白色半透明径向渐变)
    private final Paint fillHot = new Paint(Paint.ANTI_ALIAS_FLAG);   // 悬停块: 更亮一点
    private final Paint rim = new Paint(Paint.ANTI_ALIAS_FLAG);       // 彩虹描边(扫掠渐变)
    private final Paint gloss = new Paint(Paint.ANTI_ALIAS_FLAG);     // 泡泡高光弧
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
    private boolean keyHeld = false;        // 守护进程说: 方向键还按着
    private int pending = -1;               // 这次已经选了哪个槽位(-1 = 还没选过)；淡完才真正保存
    private long fadeStart = 0;             // 松手后开始淡出的时刻(0 = 没在淡出: 正在操作)
    private float fadeAlpha = 1f;
    private long lastSeq = 0;               // 已处理的方向键序号
    private long lastHb = 0;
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
            v.start(c);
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
        txt.setColor(TEXT_COLOR);
        txt.setTypeface(Typeface.DEFAULT_BOLD);
        txt.setFakeBoldText(true);
        txt.setTextAlign(Paint.Align.LEFT);
        ballP.setStyle(Paint.Style.FILL);
        initBubbleStyle();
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

    private void start(long[] c0) {
        lastHb = SystemClock.uptimeMillis();
        rlog("圆环已显示: 球在槽位" + hover + "(保存的方向值=" + values[sel] + ") 圆环半径=" + (int) rOut + "px，松手后 " + REGRET_MS + "ms 淡出(反悔时间)");
        H.postDelayed(loop, POLL_MS);
        if (c0 != null && c0[4] > 0 && c0[1] >= 0 && c0[1] <= 4) {   // 显示前守护进程已收到方向键
            lastSeq = c0[4];
            keyHeld = c0[5] == 1;
            rlog("显示前守护进程已收到方向键 pos=" + c0[1] + "，立即选择");
            selectTo((int) c0[1], "方向键(显示前)");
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

    /** 泡泡样式: 白色约 50% 透明的径向渐变(边缘稍实、中间稍透) + 彩虹扫掠描边 + 高光弧。 */
    private void initBubbleStyle() {
        float f = rIn / rOut;
        fill.setStyle(Paint.Style.FILL);
        fill.setShader(new RadialGradient(cx, cy, rOut,
                new int[] { argb(BUBBLE_ALPHA - 0x1C), argb(BUBBLE_ALPHA), argb(BUBBLE_ALPHA + 0x1A) },
                new float[] { f, 0.86f, 1f }, Shader.TileMode.CLAMP));
        fillHot.setStyle(Paint.Style.FILL);
        fillHot.setShader(new RadialGradient(cx, cy, rOut,
                new int[] { argb(BUBBLE_ALPHA + 0x10), argb(BUBBLE_ALPHA + 0x30), argb(BUBBLE_ALPHA + 0x48) },
                new float[] { f, 0.86f, 1f }, Shader.TileMode.CLAMP));
        rim.setStyle(Paint.Style.STROKE);
        rim.setStrokeWidth(rOut * 0.028f);
        rim.setShader(new SweepGradient(cx, cy, RAINBOW, null));
        gloss.setStyle(Paint.Style.STROKE);
        gloss.setStrokeCap(Paint.Cap.ROUND);
        gloss.setStrokeWidth(rOut * 0.014f);
        gloss.setColor(0xB0FFFFFF);
    }

    private static int argb(int a) {
        if (a < 0) a = 0;
        if (a > 255) a = 255;
        return (a << 24) | 0x00FFFFFF;
    }

    @Override
    protected void onDraw(Canvas cv) {
        int a = Math.round(fadeAlpha * 255f);
        if (a <= 0) return;
        int sc = cv.saveLayerAlpha(0f, 0f, getWidth(), getHeight(), a);   // 淡出: 整个画面一起变透明
        cv.drawColor(0x2E000000);                        // 很淡的遮罩，让白色泡泡更突出
        for (int i = 1; i <= 4; i++) if (i != hover) drawSegment(cv, i, false);
        if (hover != 0) drawCenter(cv, false, true, false);
        if (hover >= 1) drawSegment(cv, hover, true);
        else drawCenter(cv, true, true, false);
        drawBall(cv);
        drawCenter(cv, hover == 0, false, true);         // 中心的字最后画，盖在球上面
        cv.restoreToCount(sc);
    }

    private void shadow(Paint p, boolean on) {
        if (on) p.setShadowLayer(rOut * 0.075f, 0f, rOut * 0.012f, 0x55000000);
        else p.clearShadowLayer();
    }

    private void drawCenter(Canvas cv, boolean hot, boolean shape, boolean text) {
        cv.save();
        if (hot) cv.scale(HOVER_SCALE, HOVER_SCALE, cx, cy);
        if (shape) {
            Paint fp = hot ? fillHot : fill;
            shadow(fp, hot);
            cv.drawCircle(cx, cy, rCenter, fp);
            shadow(fp, false);
            rim.setStrokeWidth(rOut * (hot ? 0.036f : 0.028f));
            cv.drawCircle(cx, cy, rCenter, rim);
            RectF g = new RectF(cx - rCenter * 0.80f, cy - rCenter * 0.80f, cx + rCenter * 0.80f, cy + rCenter * 0.80f);
            cv.drawArc(g, 200f, 55f, false, gloss);      // 左上角一小段高光，像泡泡的反光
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
        Paint fp = hot ? fillHot : fill;
        shadow(fp, hot);
        cv.drawPath(seg, fp);
        shadow(fp, false);
        rim.setStrokeWidth(rOut * (hot ? 0.036f : 0.028f));
        cv.drawPath(seg, rim);                        // 彩虹边: 颜色随角度渐变，四块拼起来是一整圈彩虹
        float rg = rOut - rOut * 0.05f;               // 外缘内侧一小段高光弧
        RectF go = new RectF(cx - rg, cy - rg, cx + rg, cy + rg);
        cv.drawArc(go, START[i] + 14f, 36f, false, gloss);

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

    /** 滚球也是一颗小泡泡: 深色半透明球心(白泡泡上才看得清) + 彩虹边 + 高光 + 会随滚动转的小点。 */
    private void drawBall(Canvas cv) {
        float r = rBall;
        ballP.setStyle(Paint.Style.FILL);
        ballP.setColor(0xBB2A2640);
        ballP.setShadowLayer(r * 0.55f, 0f, r * 0.28f, 0x80000000);
        cv.drawCircle(bx, by, r, ballP);
        ballP.clearShadowLayer();
        rim.setStrokeWidth(r * 0.22f);
        cv.drawCircle(bx, by, r * 0.90f, rim);
        ballP.setColor(0x99FFFFFF);                           // 高光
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
            }
        }
        if (now - lastPoll >= POLL_MS) {
            lastPoll = now;
            pollCmd();
            if (closed) return;
        }
        if (now - lastHb >= HB_MS) {          // 心跳: 让守护进程知道圆环还活着(它据此取消 12 秒硬超时)
            lastHb = now;
            writeState(app.getFilesDir(), gen, 1);
        }

        // 反悔倒计时: 只有"手指没按着 且 方向键没按着"才走；一有操作立刻取消淡出
        boolean active = dragging || keyHeld;
        if (active) {
            if (fadeStart != 0) {
                fadeStart = 0;
                fadeAlpha = 1f;
                rlog("重新操作: 取消淡出，倒计时清零(不在选择中不倒计时)");
                invalidate();
            }
        } else {
            if (fadeStart == 0) {
                fadeStart = now;
                rlog("松手: 开始淡出 " + REGRET_MS + "ms，期间可以反悔重选 (当前已选=" + (pending < 0 ? "无" : "槽位" + pending) + ")");
            }
            float p = Math.min(1f, (now - fadeStart) / (float) REGRET_MS);
            float na = 1f - p;
            if (Math.abs(na - fadeAlpha) > 0.004f) {
                fadeAlpha = na;
                invalidate();
            }
            if (p >= 1f && !rolling) {
                commit();
            }
        }
    }

    private void pollCmd() {
        if (gen == 0) return;
        File cf = new File(cmdPath);
        long[] c = parseCmd(readFirstLine(cf));
        if (c == null || c[0] != gen) return;
        if (c[2] == 2) {
            rlog("守护进程通知取消(按了其它键/返回键/鼠标关闭/超时)，本次选择作废");
            close("守护进程取消");
            return;
        }
        // 方向键还按着没: 守护进程自己死了的话 held 会停在 1，所以命令文件超过 60 秒没更新就不信它
        boolean held = c[5] == 1 && System.currentTimeMillis() - cf.lastModified() < 60000L;
        if (held != keyHeld) {
            keyHeld = held;
            rlog(held ? "方向键按下中(不倒计时)" : "方向键已松开");
        }
        if (c[4] != lastSeq && c[1] >= 0 && c[1] <= 4) {
            lastSeq = c[4];
            rlog("收到方向键选择#" + c[4] + ": 槽位" + c[1]);
            selectTo((int) c[1], "方向键");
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

    /** 选一个槽位(手指抬起/方向键): 球滚过去，只记下"已选"，不保存、不震大的；淡完(反悔时间过去)才 commit()。 */
    private void selectTo(int slot, String src) {
        pending = slot;
        rlog("选择槽位" + slot + " (来源: " + src + ")，还没保存，松手满 " + REGRET_MS + "ms 才算定");
        int from = rolling ? -1 : hover;
        if (!rolling) {
            tmp[0] = 0;
            anchorPoint(hover, tmp);
            if (Math.abs(tmp[0] - bx) > 1.5f || Math.abs(tmp[1] - by) > 1.5f) from = -1;   // 球不在凹槽锚点上(手指拖的): 直线滚过去
        }
        if (!rolling && from == slot) return;      // 球已经在那儿了
        startRoll(from, slot, src);
        rTo = slot;
    }

    /** 淡到全透明 = 选择结束: 保存方向、大震动一下、收起。没选过就静静收起。 */
    private void commit() {
        if (closed) return;
        if (pending < 0) {
            close("无操作，设置不变");
            return;
        }
        int slot = pending;
        sel = slot;
        hover = slot;
        rlog("选择结束: 槽位" + slot + " 保存方向值=" + values[slot] + "，大震动 " + DONE_MS + "ms");
        try {
            FileOutputStream o = new FileOutputStream(rotPath);
            o.write(String.valueOf(values[slot]).getBytes());
            o.close();
            new File(rotPath).setReadable(true, false);
            rlog("已写入 " + rotPath + " = " + values[slot]);
        } catch (Throwable t) {
            rlog("写方向设置失败: " + t);
        }
        buzz(DONE_MS, DONE_AMP, "选择结束");
        close("选定完成");
    }

    // ---------------------------------------------------------------- 触摸

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        float x = e.getX(), y = e.getY();
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN: {
                int s = slotAt(x, y);
                downOutside = (s < 0);
                rlog("触摸按下 (" + (int) x + "," + (int) y + ") 槽位=" + s + (fadeStart != 0 ? " (淡出期间重新选择)" : ""));
                if (s >= 0) {
                    dragging = true;
                    rolling = false;
                    fadeStart = 0;                 // 按下立刻恢复不透明、清零倒计时
                    fadeAlpha = 1f;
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
                    if (s >= 0) selectTo(s, "手指");
                    else startRoll(-1, pending >= 0 ? pending : sel, "抬在圆环外，球回到上次选的位置");
                } else if (downOutside && s < 0) {
                    close("点了圆环外面: 取消(设置不变)");
                }
                break;
            }
            case MotionEvent.ACTION_CANCEL:
                if (dragging) {
                    dragging = false;
                    startRoll(-1, pending >= 0 ? pending : sel, "触摸被取消，球回到上次选的位置");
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
