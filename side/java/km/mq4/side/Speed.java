package km.mq4.side;

import android.os.IBinder;
import android.os.SystemClock;
import dalvik.system.PathClassLoader;
import java.lang.reflect.Method;

/** The speed for the gauge, ten times a second while it is seen; from the car's own service, else from the home launcher's list once a second. */
final class Speed {
    private static final String KIND = "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService";
    private static ClassLoader loader;
    private static Object car;
    private static Method ask;
    private static long retry;

    private final Board board;
    private volatile Thread now;

    Speed(Board b) {
        board = b;
    }

    void start() {
        Thread t = new Thread("km-side-speed") {
            @Override
            public void run() {
                while (now == this) {
                    boolean seen = board.dial();
                    if (seen) {
                        float v = read();
                        CarFeed.hasSpeed = v >= 0;
                        if (v >= 0) {
                            CarFeed.speed = v;
                        }
                        DialPage.redraw();
                    }
                    SystemClock.sleep(seen ? 100 : 400);
                }
            }
        };
        t.setDaemon(true);
        now = t;
        t.start();
    }

    void stop() {
        now = null;
    }

    private static synchronized float read() {
        long t = SystemClock.elapsedRealtime();
        if (car == null && t >= retry) {
            retry = t + 3000;
            try {
                IBinder b = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "tm_hscan_service");
                if (b != null) {
                    ask = type(KIND).getMethod("getCarSpeed", byte.class);
                    car = type(KIND + "$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
                }
            } catch (Throwable e) {
                car = null;
            }
        }
        if (car != null) {
            try {
                float v = ((Number) ask.invoke(car, (byte) 0)).floatValue();
                if (v >= 0 && v < 400) {
                    return v;
                }
            } catch (Throwable e) {
                car = null;
            }
        }
        try {
            return Float.parseFloat(CarFeed.get("speed"));
        } catch (NumberFormatException e) {
            return -1;
        }
    }

    private static Class<?> type(String name) throws ClassNotFoundException {
        try {
            return Class.forName(name);
        } catch (ClassNotFoundException e) {
            if (loader == null) {
                loader = new PathClassLoader("/system/framework/com.hkmc.ext.hcan.jar:/system/framework/automotive.jar", Speed.class.getClassLoader());
            }
            return Class.forName(name, true, loader);
        }
    }
}
