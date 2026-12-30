package @PKG@;

import android.content.Context;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStreamReader;

/**
 * The switch for the Bluetooth tethering package (bluetooth.pan). It is done at once by the home service (svc.KmPanDo, bin/pan.sh), and again at every start of
 * the car: NEMESIS starts that package each time, and the start script of the service (bin/run-svc.sh) stops it before Bluetooth is on when this file is there.
 */
final class KmPan {
    /** The last press: only its answer is told. */
    private static volatile int press;

    private KmPan() {
    }

    private static File off(Context c) {
        return new File(c.getFilesDir(), "km_pan_off");
    }

    static boolean on(Context c) {
        return !off(c).exists();
    }

    static void set(Context c, final boolean on) {
        final Context app = c.getApplicationContext();
        boolean same = on(app) == on;
        try {
            if (on) {
                off(app).delete();
            } else {
                new FileOutputStream(off(app)).close();
            }
        } catch (Exception e) {
            android.util.Log.w("KmPan", String.valueOf(e));
        }
        if (on(app) != on) {
            say(app, "바꾸지 못했어요. 다시 눌러 주세요");
            return;
        }
        if (same && press != 0) {
            return;
        }
        final int mine = ++press;
        say(app, on ? "블루투스 테더링 앱을 켜는 중이에요" : "블루투스 테더링 앱을 끄는 중이에요");
        Thread t = new Thread("km-pan") {
            @Override
            public void run() {
                final String r = ask();
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        if (mine == press) {
                            press = 0;
                            say(app, words(r, on));
                        }
                    }
                });
            }
        };
        t.setDaemon(true);
        t.start();
    }

    static String words(String r, boolean on) {
        if ("none".equals(r)) {
            return "블루투스 테더링 앱이 설치돼 있지 않아요";
        }
        if ((on ? "on" : "off").equals(r)) {
            return on ? "블루투스 테더링 앱을 켰어요" : "블루투스 테더링 앱을 껐어요";
        }
        return on ? "지금은 켜지 못했어요. 리셋하면 켜져요" : "지금은 끄지 못했어요. 리셋하면 꺼져요";
    }

    private static String ask() {
        LocalSocket s = new LocalSocket();
        try {
            s.connect(new LocalSocketAddress("km.pan"));
            s.setSoTimeout(90000);
            return new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8")).readLine();
        } catch (Throwable e) {
            android.util.Log.w("KmPan", String.valueOf(e));
            return null;
        } finally {
            try {
                s.close();
            } catch (Exception e) {
                // nothing to do
            }
        }
    }

    private static void say(Context c, String s) {
        Toast.makeText(c, s, Toast.LENGTH_LONG).show();
    }
}
