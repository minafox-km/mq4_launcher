package km.mq4.side.svc;

import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.List;

/** Looks at the screen while a panel listens: ten times a second at the reverse gear, four times at the surfaces. */
final class Eyes extends Thread {
    private final Object lock = new Object();
    private int users;
    private String now = "stop";
    private long at = -10000;
    private Object gear;
    private Method reverse;
    private long gearRetry;
    private boolean listed = true;
    private String told = "";

    Eyes() {
        super("km-side-eyes");
        setDaemon(true);
    }

    void use(int n) {
        synchronized (lock) {
            users += n;
            lock.notifyAll();
        }
    }

    int users() {
        synchronized (lock) {
            return users;
        }
    }

    /** What to say to the panel. When this has not looked for a second: "stop". */
    String now() {
        synchronized (lock) {
            return SystemClock.elapsedRealtime() - at > 1000 ? "stop" : now;
        }
    }

    void await(int ms) throws InterruptedException {
        synchronized (lock) {
            lock.wait(ms);
        }
    }

    private void say(String s) {
        synchronized (lock) {
            at = SystemClock.elapsedRealtime();
            if (!s.equals(now)) {
                now = s;
                lock.notifyAll();
            }
        }
        if (!s.equals(told)) {
            told = s;
            Main.log(s);
        }
    }

    @Override
    public void run() {
        long next = 0;
        long look = 0;
        String place = null;
        String last = "stop";
        while (true) {
            try {
                synchronized (lock) {
                    while (users == 0) {
                        next = 0;
                        lock.wait();
                    }
                }
                Boolean back = reverse();
                long t = SystemClock.elapsedRealtime();
                if (back == null || back) {
                    last = "stop";
                    place = null;
                    next = 0;
                } else if (t >= next) {
                    next = t + (listed ? 250 : 500);
                    last = Judge.of(names(), false);
                    if (last.equals("pane")) {
                        if (place == null || t - look > 5000) {
                            look = t;
                            place = Judge.place(dump("window", "windows"));
                        }
                        last = place == null ? "clear" : place;
                    } else {
                        place = null;
                    }
                }
                say(last);
                SystemClock.sleep(100);
            } catch (InterruptedException e) {
                return;
            } catch (Throwable e) {
                Main.log("eyes: " + e);
                say("stop");
                SystemClock.sleep(1000);
            }
        }
    }

    private List<String> names() throws Exception {
        if (listed) {
            List<String> n = Judge.list(dump("SurfaceFlinger", "--list"));
            if (n.size() > 1 && !n.get(0).startsWith("Permission")) {
                return n;
            }
            listed = false;
            Main.log("no list of surfaces, the window manager is asked");
        }
        return Judge.windows(dump("window", "windows"));
    }

    /** null: the car does not say. */
    private Boolean reverse() {
        try {
            if (gear == null) {
                long t = SystemClock.elapsedRealtime();
                if (t < gearRetry) {
                    return null;
                }
                gearRetry = t + 2000;
                IBinder b = service("com.hkmc.micom.pgs");
                if (b == null) {
                    return null;
                }
                Class<?> stub = Class.forName(b.getInterfaceDescriptor() + "$Stub");
                Object g = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
                reverse = g.getClass().getMethod("isReverseStatus");
                reverse.setAccessible(true);
                gear = g;
            }
            return (Boolean) reverse.invoke(gear);
        } catch (Throwable e) {
            if (gear != null || !told.startsWith("gear")) {
                told = "gear";
                Main.log("reverse gear: " + e + " " + e.getCause());
            }
            gear = null;
            return null;
        }
    }

    static IBinder service(String name) throws Exception {
        return (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, name);
    }

    private static String dump(String name, String word) throws Exception {
        IBinder b = service(name);
        if (b == null) {
            return "";
        }
        ParcelFileDescriptor[] p = ParcelFileDescriptor.createPipe();
        InputStream in = new ParcelFileDescriptor.AutoCloseInputStream(p[0]);
        try {
            try {
                b.dumpAsync(p[1].getFileDescriptor(), new String[]{word});
            } finally {
                p[1].close();
            }
            ByteArrayOutputStream o = new ByteArrayOutputStream(8192);
            byte[] a = new byte[8192];
            for (int n; (n = in.read(a)) > 0 && o.size() < 2000000; ) {
                o.write(a, 0, n);
            }
            return o.toString("UTF-8");
        } finally {
            in.close();
        }
    }
}
