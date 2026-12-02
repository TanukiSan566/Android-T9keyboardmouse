package com.keymouse.tool;

import android.content.Context;
import android.os.SystemClock;
import android.view.View;
import android.view.WindowManager;
import java.io.File;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/**
 * 光标窗口层级选择 (v79): 让鼠标光标永远画在"小窗/画中画/别的应用悬浮窗"上面。
 *
 * 以前光标窗口是 TYPE_APPLICATION_OVERLAY(2038)。B 站等应用的小窗也是这一层或更高，
 * 同层按添加先后叠放，光标先加所以被盖在小窗后面(点击有反应，但看不见光标)。
 * 现在: 无障碍服务(CursorA11yService)已连接时，用它的 WindowManager 建
 * TYPE_ACCESSIBILITY_OVERLAY(2032)，这一层高于应用悬浮窗和小窗；
 * 没连接(或系统不让建)就退回 2038，行为和以前一样。
 *
 * 配合 PosDot 的三处小改动:
 *   start(): 取 WindowManager 改调 wm(ctx)，窗口类型改调 type()；
 *   tick():  开头问一句 needRebuild()，要重建就 rebuild() 后返回(无障碍服务后连上/断开/重启时自动切层)。
 * 试建一个 1x1 的 2032 窗口成功才启用，失败记下这个服务实例不再试，不会让光标消失。
 */
final class OvTop {
    private static int curType = 2038;
    private static Context sApp;
    private static CursorA11yService usedSvc;     // 当前 2032 窗口属于哪个服务实例
    private static CursorA11yService badFor;      // 试建 2032 失败过的服务实例
    private static long lastRebuild = 0;

    private OvTop() {
    }

    /** 返回用来 addView 的 WindowManager，同时决定本次窗口类型。 */
    static Object wm(Context ctx) {
        Context app = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        sApp = app;
        CursorA11yService s = CursorHit.svc;
        if (s != null && s != badFor) {
            try {
                WindowManager w = (WindowManager) s.getSystemService("window");
                View t = new View(s);
                WindowManager.LayoutParams lp = new WindowManager.LayoutParams(1, 1, 2032, 0x318, -3);
                w.addView(t, lp);
                w.removeView(t);
                curType = 2032;
                usedSvc = s;
                log("光标窗口用 TYPE_ACCESSIBILITY_OVERLAY(2032): 画在小窗/悬浮窗上面");
                return w;
            } catch (Throwable e) {
                badFor = s;
                log("2032 试建失败，退回 2038: " + e);
            }
        }
        curType = 2038;
        usedSvc = null;
        return app.getSystemService("window");
    }

    static int type() {
        return curType;
    }

    /** 该不该换层: 无障碍服务后来连上了(要升到 2032)，或 2032 所属服务断开/换了实例(要退回或重建)。 */
    static boolean needRebuild() {
        if (sApp == null) return false;
        if (SystemClock.uptimeMillis() - lastRebuild < 2000L) return false;
        CursorA11yService s = CursorHit.svc;
        boolean want = s != null && s != badFor;
        if (curType == 2032) return !want || s != usedSvc;
        return want;
    }

    static void rebuild() {
        lastRebuild = SystemClock.uptimeMillis();
        log("重建光标窗口(当前类型=" + curType + ")");
        PosDot.stop();
        PosDot.start(sApp);
    }

    private static void log(String s) {
        try {
            if (sApp == null) return;
            FileOutputStream o = new FileOutputStream(new File(sApp.getFilesDir(), "keymouse.log"), true);
            String ts = new SimpleDateFormat("HH:mm:ss", Locale.US).format(new Date());
            o.write(("[" + ts + "] [ovtop] " + s + "\n").getBytes("UTF-8"));
            o.close();
        } catch (Throwable t) {
            // 日志写不进去就算了
        }
    }
}
