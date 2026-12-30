package com.gen5w.launcher.render;

import android.content.ComponentName;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.util.Log;

/**
 * Asks the phone who is calling, only while a call is there. The car's own CarPlay app sends this request with a cable
 * and leaves it out without one; the answer goes to that app as usual, which tells the car's screens about it: the name is heard there.
 */
final class KmName {
    private static final String LIBRARY = "/system/framework/com.tcc.iap2.jar";
    private static final String SERVER = "com.remote.service.IAP2SERVICE";
    private static ServiceConnection link;
    private static Object server;
    private static boolean asked;
    private static Handler worker;
    private static final String CALL = "com.hkmc.carplay.call.widgetupdate";
    private static final BroadcastReceiver NEWS = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent i) {
            try {
                KmDial.called(named(i), System.currentTimeMillis());
            } catch (Throwable e) {
                Log.w("KmName", "news: " + e);
            }
        }
    };
    private static boolean listening;
    /** Tests put their own here. */
    static ClassLoader library;

    private KmName() {
    }

    static String named(Intent i) {
        Object o = i.getExtras() == null ? null : i.getExtras().get("phone_call_name");
        if (o instanceof String[]) {
            o = ((String[]) o).length > 0 ? ((String[]) o)[0] : null;
        }
        Log.i("KmName", "car says: " + (o == null ? "no name" : o.toString().trim().length() + " letters") + ", state " + i.getIntExtra("phone_call_state", -1));
        String s = o == null ? "" : o.toString().replaceAll("[\\p{Cntrl}\\p{Cf}]", " ").trim();
        return s.length() > 60 ? s.substring(0, 60) : s;
    }

    private static void listen(Context c, boolean on) {
        if (on == listening) {
            return;
        }
        try {
            if (on) {
                c.registerReceiver(NEWS, new IntentFilter(CALL));
            } else {
                c.unregisterReceiver(NEWS);
            }
            listening = on;
        } catch (Throwable e) {
            Log.w("KmName", "listen " + on + ": " + e);
        }
    }

    /** Main thread, like everything here. */
    static void ask(final Context c) {
        listen(c, true);
        if (link != null) {
            return;
        }
        ServiceConnection l = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName n, IBinder b) {
                if (link != this) {
                    return;
                }
                try {
                    if (library == null) {
                        library = new dalvik.system.PathClassLoader(LIBRARY, ClassLoader.getSystemClassLoader());
                    }
                    server = library.loadClass("com.tcc.iap2.IIap2Service$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
                    asked = true;
                    call("Iap2SvcTelephonyStartCallState", server);
                } catch (Throwable e) {
                    Log.w("KmName", "ask: " + e);
                }
            }

            @Override
            public void onServiceDisconnected(ComponentName n) {
                server = null;
            }
        };
        try {
            // 0: never starts the server, it runs whenever CarPlay does
            if (c.bindService(new Intent(SERVER), l, 0)) {
                link = l;
            } else {
                Log.w("KmName", "no server");
                c.unbindService(l);
            }
        } catch (Throwable e) {
            Log.w("KmName", "bind: " + e);
        }
    }

    static void stop(final Context c) {
        listen(c, false);
        ServiceConnection l = link;
        link = null;
        if (l == null) {
            return;
        }
        if (asked && server != null) {
            call("Iap2SvcTelephonyStopCallState", server);
        }
        asked = false;
        server = null;
        try {
            c.unbindService(l);
        } catch (Throwable e) {
            Log.w("KmName", "unbind: " + e);
        }
    }

    /** Off the main thread: the server may take its time. */
    private static void call(final String what, final Object on) {
        if (worker == null) {
            HandlerThread t = new HandlerThread("km-name");
            t.start();
            worker = new Handler(t.getLooper());
        }
        worker.post(new Runnable() {
            @Override
            public void run() {
                try {
                    Log.i("KmName", what + " " + Class.forName("com.tcc.iap2.IIap2Service", false, on.getClass().getClassLoader()).getMethod(what).invoke(on));
                } catch (Throwable e) {
                    Log.w("KmName", what + ": " + e + " " + e.getCause());
                }
            }
        });
    }
}
