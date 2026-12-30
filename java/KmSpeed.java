package com.gen5w.launcher.svc;

import android.os.IBinder;
import java.lang.reflect.Method;

/** The car's speed in km/h now, as the launcher's own list of values asks for it; not a number when the car does not say. */
final class KmSpeed {
    private static final String SERVICE = "tm_hscan_service";
    private static final String KIND = "com.hkmc.telematics.hscan.tm_interface.ITM_HSCANService";
    private static Object car;
    private static Method ask;

    private KmSpeed() {
    }

    static synchronized float now() {
        long t = System.nanoTime();
        try {
            if (car == null) {
                IBinder b = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, SERVICE);
                if (b == null) {
                    return Float.NaN;
                }
                ask = Class.forName(KIND).getMethod("getCarSpeed", Byte.TYPE);
                car = Class.forName(KIND + "$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
            }
            float v = ((Number) ask.invoke(car, (byte) 0)).floatValue();
            return v >= 0 && v < 400 ? v : Float.NaN;
        } catch (Throwable e) {
            car = null;
            return Float.NaN;
        } finally {
            KmTally.add("speed", t);
        }
    }
}
