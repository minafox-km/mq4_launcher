package @PKG@;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.InputStreamReader;

/** The switch of the Bluetooth tethering package, done at once: the launcher knocks (render.KmPan), bin/pan.sh does what files/km_pan_off says. One at a time. */
final class KmPanDo {
    static final String SOCKET = "km.pan";
    static String script = System.getenv("HOMELAUNCHER_DIR") + "/bin/pan.sh";

    private KmPanDo() {
    }

    static void start() {
        Thread t = new Thread("km-pan-server") {
            @Override
            public void run() {
                LocalServerSocket server;
                try {
                    server = new LocalServerSocket(SOCKET);
                } catch (Throwable e) {
                    System.out.println("[pan] socket: " + e);
                    return;
                }
                while (true) {
                    LocalSocket s = null;
                    try {
                        s = server.accept();
                        if ("com.gen5w.launcher".equals(KmMark.name(new File("/proc/" + s.getPeerCredentials().getPid())))) {
                            s.getOutputStream().write((now() + "\n").getBytes("UTF-8"));
                        }
                    } catch (Throwable e) {
                        System.out.println("[pan] " + e);
                        SystemClock.sleep(500L);
                    }
                    HomeSwitcher.closeSocketQuietly(s);
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    /** The script's last word. */
    static String now() throws Exception {
        Process p = new ProcessBuilder("sh", script).redirectErrorStream(true).start();
        p.getOutputStream().close();
        BufferedReader r = new BufferedReader(new InputStreamReader(p.getInputStream(), "UTF-8"));
        String last = "failed";
        for (String l = r.readLine(); l != null; l = r.readLine()) {
            if (l.trim().length() > 0) {
                last = l.trim();
            }
        }
        r.close();
        p.waitFor();
        return last;
    }
}
