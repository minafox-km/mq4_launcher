package @PKG@;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.util.Log;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.InetSocketAddress;
import java.net.Socket;
import java.util.Map;

/**
 * The switch for the OBD adapter. Off means that the OBD app never tries the Bluetooth connection, also not after the next start of the car: that app
 * keeps its own mark for it (palisade-obd/disabled), which it looks at before it does anything. The wish goes to it at once; when it is not up yet (the
 * first minute after a start), it finds the wish in a file here before it begins (svc/collector.sh).
 */
final class KmObd {
    private static final String KEY = "obd_link";
    private static final int PORT = 47826;
    private static long at = -100000;
    private static boolean wish;
    private static int turn;

    private KmObd() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("km_center_ring", 0);
    }

    private static File file(Context c) {
        return new File(c.getFilesDir(), "km_obd");
    }

    /** What the OBD app says goes first; without a word from it, what was chosen last. */
    static synchronized boolean on(Context c, Map<String, String> data) {
        if (SystemClock.elapsedRealtime() - at < 5000) {
            return wish;
        }
        boolean kept = prefs(c).getInt(KEY, 1) != 0;
        if (data == null || data.isEmpty() || file(c).exists()) {
            return kept;
        }
        boolean on = !"disabled".equals(data.get("obd"));
        if (on != kept) {
            prefs(c).edit().putInt(KEY, on ? 1 : 0).apply();
        }
        return on;
    }

    /** On the settings page the switch stands beside the words. */
    static String words(String s) {
        return s != null && s.endsWith("눌러서 켜기") ? "OBD 연결이 꺼져 있어요 · 켤 때까지 연결하지 않아요" : s;
    }

    static void set(final Context context, final boolean on) {
        final Context c = context.getApplicationContext();
        final int mine;
        synchronized (KmObd.class) {
            at = SystemClock.elapsedRealtime();
            wish = on;
            mine = ++turn;
            prefs(c).edit().putInt(KEY, on ? 1 : 0).apply();
            try {
                FileOutputStream o = new FileOutputStream(file(c));
                o.write((on ? "on\n" : "off\n").getBytes());
                o.close();
            } catch (Throwable e) {
                Log.w("KmObd", "wish: " + e);
            }
        }
        Toast.makeText(context, on ? "OBD 연결을 켰어요. 어댑터를 찾아볼게요" : "OBD 연결을 껐어요. 켤 때까지 연결하지 않아요", Toast.LENGTH_SHORT).show();
        Thread t = new Thread("km-obd-switch") {
            @Override
            public void run() {
                // in the first minutes after a start the OBD app may come up just now
                for (int i = 0; i < 40; i++) {
                    synchronized (KmObd.class) {
                        if (mine != turn || !file(c).exists()) {
                            return;
                        }
                    }
                    if ((on ? "enabled" : "disabled").equals(tell(on ? 'E' : 'D'))) {
                        synchronized (KmObd.class) {
                            if (mine == turn) {
                                file(c).delete();
                            }
                        }
                        return;
                    }
                    SystemClock.sleep(3000L);
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    private static String tell(int what) {
        Socket s = new Socket();
        try {
            s.connect(new InetSocketAddress("127.0.0.1", PORT), 400);
            s.setSoTimeout(3000);
            s.getOutputStream().write(what);
            s.getOutputStream().flush();
            InputStream in = s.getInputStream();
            StringBuilder b = new StringBuilder();
            for (int n; b.length() < 32 && (n = in.read()) >= 0; ) {
                b.append((char) n);
            }
            return b.toString().trim();
        } catch (Throwable e) {
            return null;
        } finally {
            try {
                s.close();
            } catch (Throwable e) {
                // nothing to do
            }
        }
    }
}
