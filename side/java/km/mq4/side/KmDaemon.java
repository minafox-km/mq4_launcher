package km.mq4.side;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import org.json.JSONObject;

/** Sends a wish of the panel (a media key, the Bluetooth cover) to this package's service, one after the other and never on the screen's thread. */
final class KmDaemon {
    interface Answer {
        void done(boolean ok, String message);
    }

    private static Handler line;

    private KmDaemon() {
    }

    static synchronized void send(final String wish, final Answer answer) {
        if (line == null) {
            HandlerThread t = new HandlerThread("km-side-wish");
            t.setDaemon(true);
            t.start();
            line = new Handler(t.getLooper());
        }
        line.post(new Runnable() {
            @Override
            public void run() {
                boolean ok = false;
                String message = "";
                try {
                    JSONObject r = HomeCar.request(HomeCar.SIDE, wish, 3000);
                    ok = r != null && r.optBoolean("ok", false);
                    message = r == null ? "" : r.optString("message", "");
                } catch (Throwable e) {
                    // the service is not up: the answer is no
                }
                if (answer != null) {
                    final boolean is = ok;
                    final String says = message;
                    new Handler(Looper.getMainLooper()).post(new Runnable() {
                        @Override
                        public void run() {
                            answer.done(is, says);
                        }
                    });
                }
            }
        });
    }
}
