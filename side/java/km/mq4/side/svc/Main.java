package km.mq4.side.svc;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.os.IBinder;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Semaphore;
import org.json.JSONObject;

/** The panel's service, as root: says when the panel may stand, starts it, and does what an app may not (media keys, the cover from Bluetooth). */
public final class Main {
    static final String NAME = "km_mq4_side_ctl";
    private static final String APP = "km.mq4.side";
    private static final Semaphore ROOM = new Semaphore(12);
    private static int app = -1;

    private Main() {
    }

    static void log(String s) {
        System.out.println(SystemClock.elapsedRealtime() / 1000 + " " + s);
    }

    public static void main(String[] a) throws Exception {
        LocalServerSocket door;
        try {
            door = new LocalServerSocket(NAME);
        } catch (IOException e) {
            log("another one is there: " + e.getMessage());
            SystemClock.sleep(5000);
            System.exit(3);
            return;
        }
        log("started");
        final Eyes eyes = new Eyes();
        eyes.start();
        Thread t = new Thread("km-side-start") {
            @Override
            public void run() {
                raise(eyes);
            }
        };
        t.setDaemon(true);
        t.start();
        ExecutorService pool = Executors.newCachedThreadPool();
        while (true) {
            final LocalSocket s = door.accept();
            if (!ROOM.tryAcquire()) {
                s.close();
                continue;
            }
            pool.execute(new Runnable() {
                @Override
                public void run() {
                    try {
                        serve(s, eyes);
                    } catch (Throwable e) {
                        // the other side is gone
                    } finally {
                        ROOM.release();
                        try {
                            s.close();
                        } catch (IOException e) {
                            // nothing to do
                        }
                    }
                }
            });
        }
    }

    /** The panel is an app: it can be ended by the system. When nobody listens, it is started. */
    private static void raise(Eyes eyes) {
        while (true) {
            SystemClock.sleep(eyes.users() > 0 ? 10000 : 5000);
            if (eyes.users() > 0) {
                continue;
            }
            try {
                app = uid();
                if (app > 0) {
                    Process p = new ProcessBuilder("am", "startservice", "-n", APP + "/.Panel").redirectErrorStream(true).start();
                    p.getOutputStream().close();
                    byte[] b = new byte[1024];
                    while (p.getInputStream().read(b) > 0) {
                        // so that it can end
                    }
                    p.waitFor();
                    SystemClock.sleep(10000);
                }
            } catch (Throwable e) {
                log("start: " + e);
            }
        }
    }

    private static int uid() {
        try {
            IBinder b = Eyes.service("package");
            Object pm = Class.forName("android.content.pm.IPackageManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
            return (Integer) Class.forName("android.content.pm.IPackageManager").getMethod("getPackageUid", String.class, int.class).invoke(pm, APP, 0);
        } catch (Throwable e) {
            return -1;
        }
    }

    private static void serve(LocalSocket s, Eyes eyes) throws Exception {
        int who = s.getPeerCredentials().getUid();
        if (who != 0 && who != app && who != (app = uid())) {
            log("not for " + who);
            return;
        }
        s.setSoTimeout(3000);
        String line = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8"), 512).readLine();
        OutputStream out = s.getOutputStream();
        if ("WATCH".equals(line)) {
            eyes.use(1);
            try {
                while (true) {
                    out.write((eyes.now() + "\n").getBytes("US-ASCII"));
                    out.flush();
                    eyes.await(500);
                }
            } finally {
                eyes.use(-1);
            }
        }
        JSONObject r = KmExtra.handle(line);
        out.write(((r == null ? "{\"ok\":false}" : r.toString()) + "\n").getBytes("UTF-8"));
        out.flush();
    }
}
