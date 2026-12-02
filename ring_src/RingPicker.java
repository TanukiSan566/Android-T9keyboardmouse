package com.keymouse.tool;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.Display;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/**
 * 鼠标模式开启时弹出的"屏幕方向"圆环选择器 (App 进程里画，由 ToggleReceiver 调用)。
 *
 * 布局(照设计稿 66666_001 的实测比例)：中心圆 = 自动；外环四块，
 *   上=竖屏正(0)  右=横屏倒(3)  下=竖屏倒(2)  左=横屏正(1)
 * 数字就是写进 files/keymouse_manual_rot.cfg 的值，和原来 5 个按钮完全一致(-1=自动)，
 * 守护进程那边不用改。
 *
 * 交互(滑动选择，不是点击)：
 *  - 指针滑到哪一块，那一块就放大一点并带阴影，滑一整圈都有这个效果；
 *  - 放手即选中：
 *      手指 / 按住确认键拖动 → 松开(ACTION_UP)时选中当前所在的块；
 *      只用方向键移动指针(没有按下) → 指针在某一块上停住 DWELL_MS 即视为放手，选中它；
 *  - 弹出后一开始放大的是"当前已保存的方向"(默认 = 自动)；什么都不做，IDLE_MS(2 秒)后自己消失，
 *    设置保持不变。弹出时不会立刻选中，必须先真的动过指针。
 *  - 选中后保持放大状态再停留 FLASH_MS 毫秒当作确认反馈，然后消失。
 */
public final class RingPicker extends View {
    static final int IDLE_MS = 2000;      // 没有任何操作多久自动收起
    static final int DWELL_MS = 350;      // 方向键移动时，指针停住多久算"放手"
    static final int FLASH_MS = 320;      // 选中后保留多久再收起(让人看到选中了哪块)

    private static final float RING_FRAC = 0.64f;    // 圆环直径 / 屏幕短边(不跟 dp 走：系统 DPI 被调得很小)
    private static final float GROW = 1.22f;         // 窗口直径 / 圆环直径，留给放大和阴影
    private static final float HOVER_SCALE = 1.06f;  // 设计稿实测: 悬停块内缘不动、外缘多出约 6%

    // 槽位: 0=中心(自动) 1=上 2=右 3=下 4=左。颜色取自设计稿导出的 PNG。
    private static final int[] COLORS = { 0xFF786BAF, 0xFFAF4184, 0xFFEF845C, 0xFF4FA9B5, 0xFF438A7B };
    // 外环每块的起始角(Android 角度: 0=3 点钟，顺时针为正)，每块扫过 90 度
    private static final float[] START = { 0f, 225f, 315f, 45f, 135f };
    private static final int[] VALUES = { -1, 0, 3, 2, 1 };

    private static final Handler H = new Handler(Looper.getMainLooper());
    private static RingPicker sRing;
    private static WindowManager sWm;

    private static final Runnable DISMISS = new Runnable() {
        public void run() {
            dismiss();
        }
    };

    private final String[] labels;
    private final String rotPath;
    private final boolean zh;
    private final float cx, cy, rOut, rIn, rCenter, rHit;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint txt = new Paint(Paint.ANTI_ALIAS_FLAG);
    private int hover;                    // 当前放大的块；-1 = 没有
    private boolean armed = false;        // 指针是否真的动过
    private boolean haveOrigin = false;
    private float ox, oy;
    private boolean done = false;         // 已选中，正在收尾
    private final Runnable dwell = new Runnable() {
        public void run() {
            if (armed && !done && hover >= 0) choose(hover);
        }
    };

    /** 弹出圆环。成功返回 true；失败(建不出窗口等)返回 false，调用方退回旧的文字卡片。 */
    public static boolean show(Context ctx, boolean zh) {
        try {
            dismiss();
            WindowManager wm = (WindowManager) ctx.getSystemService("window");
            Display d = wm.getDefaultDisplay();
            Point real = new Point();
            d.getRealSize(real);
            int minSide = Math.min(real.x, real.y);
            if (minSide <= 0) return false;
            int size = Math.max(150, (int) (minSide * RING_FRAC * GROW));

            File dir = ctx.getFilesDir();
            String rotPath = new File(dir, "keymouse_manual_rot.cfg").getAbsolutePath();
            RingPicker v = new RingPicker(ctx, size, zh, rotPath);

            // 0x128 = LAYOUT_IN_SCREEN | NOT_TOUCH_MODAL | NOT_FOCUSABLE: 能收到悬停/点击，但不抢前台应用的焦点
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(size, size, 2038, 0x128, -3);
            lp.gravity = Gravity.CENTER;
            lp.setTitle("keymouse-ring");
            wm.addView(v, lp);
            sWm = wm;
            sRing = v;

            // 自绘光标(PosDot)的窗口比圆环早建，会被圆环盖住；重建一次，让光标回到圆环上面
            try {
                PosDot.stop();
                PosDot.start(ctx);
            } catch (Throwable t) {
                // 忽略
            }
            v.bump();
            return true;
        } catch (Throwable t) {
            sRing = null;
            return false;
        }
    }

    /** 立即收起圆环(没有就什么也不做)。 */
    public static void dismiss() {
        H.removeCallbacks(DISMISS);
        RingPicker r = sRing;
        sRing = null;
        if (r != null) {
            H.removeCallbacks(r.dwell);
            try {
                if (sWm != null) sWm.removeView(r);
            } catch (Throwable t) {
                // 忽略
            }
        }
    }

    private RingPicker(Context c, int size, boolean zh, String rotPath) {
        super(c);
        this.zh = zh;
        this.rotPath = rotPath;
        this.labels = zh
                ? new String[] { "自动", "竖屏正", "横屏倒", "竖屏倒", "横屏正" }
                : new String[] { "Auto", "Port", "Land180", "Port180", "Land" };
        cx = size / 2f;
        cy = size / 2f;
        rOut = size / 2f / GROW - 1f;
        rIn = rOut * 0.726f;         // 设计稿: 内缘/外缘 = 280.5/386.5
        rCenter = rOut * 0.612f;     // 设计稿: 中心圆/外缘 = 236.5/386.5
        rHit = rOut * 0.66f;         // 中心圆和外环之间的空隙，以这条线分界
        txt.setColor(0xFFFFFFFF);
        txt.setTypeface(Typeface.DEFAULT_BOLD);
        txt.setFakeBoldText(true);
        txt.setTextAlign(Paint.Align.LEFT);
        fill.setStyle(Paint.Style.FILL);
        setLayerType(View.LAYER_TYPE_SOFTWARE, null);   // 阴影(setShadowLayer)在软件层最稳
        hover = storedSlot();
    }

    /** 当前已保存的方向对应哪一块；文件不存在 / 不是手动 = 自动(0)。 */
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
        for (int i = 0; i < VALUES.length; i++) if (VALUES[i] == v) return i;
        return 0;
    }

    private int slotAt(float x, float y) {
        float dx = x - cx, dy = y - cy;
        double r = Math.sqrt(dx * dx + dy * dy);
        if (r > rOut * 1.06f) return -1;
        if (r <= rHit) return 0;
        double a = Math.toDegrees(Math.atan2(dy, dx));   // y 向下 => 顺时针为正
        if (a < 0) a += 360.0;
        if (a >= 315.0 || a < 45.0) return 2;   // 右
        if (a < 135.0) return 3;                // 下
        if (a < 225.0) return 4;                // 左
        return 1;                               // 上
    }

    // ---------------------------------------------------------------- 绘制

    @Override
    protected void onDraw(Canvas cv) {
        // 先画没被滑到的，最后画被滑到的(放大 + 阴影，盖在邻居上面)
        for (int i = 1; i <= 4; i++) if (i != hover) drawSegment(cv, i, false);
        if (hover != 0) drawCenter(cv, false);
        if (hover >= 1) drawSegment(cv, hover, true);
        else if (hover == 0) drawCenter(cv, true);
    }

    private void shadow(boolean on) {
        if (on) fill.setShadowLayer(rOut * 0.075f, 0f, rOut * 0.012f, 0x66000000);
        else fill.clearShadowLayer();
    }

    private void drawCenter(Canvas cv, boolean hot) {
        cv.save();
        if (hot) cv.scale(HOVER_SCALE, HOVER_SCALE, cx, cy);
        fill.setColor(COLORS[0]);
        shadow(hot);
        cv.drawCircle(cx, cy, rCenter, fill);
        shadow(false);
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
        float ts = rOut * 0.19f;
        float ls = zh ? 0.8f : 0.06f;                 // 设计稿: 汉字间距约 0.8 个字宽
        txt.setLetterSpacing(ls);
        txt.setTextSize(ts);
        float w = txt.measureText(labels[i]) - ls * ts;
        float arc = (float) (Math.PI / 2.0) * rm * 0.80f;
        while (w > arc && ts > 8f) {
            ts -= 1f;
            txt.setTextSize(ts);
            w = txt.measureText(labels[i]) - ls * ts;
        }
        boolean bottom = (i == 3);
        float rt = bottom ? rm + ts * 0.36f : rm - ts * 0.36f;
        RectF oval = new RectF(cx - rt, cy - rt, cx + rt, cy + rt);
        Path tp = new Path();
        if (bottom) tp.addArc(oval, 135f, -90f);
        else tp.addArc(oval, START[i], 90f);
        float arcLen = (float) (Math.PI / 2.0) * rt;
        cv.drawTextOnPath(labels[i], tp, (arcLen - w) / 2f, 0f, txt);
        cv.restore();
    }

    // ---------------------------------------------------------------- 交互

    private void setHover(int s) {
        if (s != hover) {
            hover = s;
            invalidate();
        }
    }

    /** 有操作: 把"无操作 2 秒收起"的倒计时重新算，滑动途中不会被收掉。 */
    private void bump() {
        H.removeCallbacks(DISMISS);
        H.postDelayed(DISMISS, IDLE_MS);
    }

    /** 只用方向键移动指针时走这里(没有按下)：滑到哪块哪块放大，停住 DWELL_MS 即选中。 */
    @Override
    public boolean onHoverEvent(MotionEvent e) {
        if (done) return true;
        int a = e.getActionMasked();
        float x = e.getX(), y = e.getY();
        if (a == MotionEvent.ACTION_HOVER_EXIT) {
            H.removeCallbacks(dwell);
            if (armed) setHover(-1);
            return true;
        }
        if (a == MotionEvent.ACTION_HOVER_ENTER && !armed) {
            // 窗口刚弹出时系统可能补发一次 ENTER，不代表用户动了，只记下起点
            ox = x;
            oy = y;
            haveOrigin = true;
            return true;
        }
        if (!armed) {
            if (haveOrigin && Math.abs(x - ox) + Math.abs(y - oy) < 1f) return true;
            armed = true;   // 指针真的动了才开始响应
        }
        setHover(slotAt(x, y));
        bump();
        H.removeCallbacks(dwell);
        if (hover >= 0) H.postDelayed(dwell, DWELL_MS);
        return true;
    }

    /** 手指 / 按住确认键拖动：按下和移动时放大当前块，松开即选中。 */
    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (done) return true;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
            case MotionEvent.ACTION_MOVE:
                armed = true;
                H.removeCallbacks(dwell);
                setHover(slotAt(e.getX(), e.getY()));
                bump();
                break;
            case MotionEvent.ACTION_UP: {
                int s = slotAt(e.getX(), e.getY());
                if (s >= 0) choose(s);
                else setHover(-1);
                break;
            }
            case MotionEvent.ACTION_CANCEL:
                setHover(-1);
                break;
            default:
                break;
        }
        return true;
    }

    @Override
    protected void onDetachedFromWindow() {
        H.removeCallbacks(dwell);
        if (sRing == this) sRing = null;
        super.onDetachedFromWindow();
    }

    private void choose(int slot) {
        done = true;
        H.removeCallbacks(dwell);
        H.removeCallbacks(DISMISS);
        try {
            FileOutputStream o = new FileOutputStream(rotPath);
            o.write(String.valueOf(VALUES[slot]).getBytes());
            o.close();
        } catch (Throwable t) {
            // 忽略
        }
        hover = slot;       // 选中的那块保持放大，当作确认反馈
        invalidate();
        H.postDelayed(DISMISS, FLASH_MS);
    }
}
