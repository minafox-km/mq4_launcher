package km.obd;

import android.bluetooth.BluetoothAdapter;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Looper;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import org.json.JSONObject;

/** The service: started as root by svc/obd.sh with app_process, from the same apk as the settings screen. */
public final class Main {
    private static final String[][] FROM_HOME = {{"odometer", "odo"}, {"fuel.dte", "range"}, {"pedal.accel", "accel"}, {"speed", "speed"}, {"gear.park", "pgsP"}};

    private Main() {
    }

    /** The launcher's settings, for what the driver has on its screen. */
    private static final File PREFS = new File("/data/data/com.gen5w.launcher/shared_prefs/km_center_ring.xml");
    private static volatile String prefs;

    public static void main(String[] a) {
        if (a.length == 2 && a[0].equals("peek")) {
            int rc = 1;
            try {
                Peek.child(a[1]);
                rc = 0;
            } catch (Throwable e) {
                System.err.println(e);
            }
            System.exit(rc);
        }
        // the Bluetooth classes want the main looper
        Looper.prepareMainLooper();
        Place.dir.mkdirs();
        Place.dir.setReadable(true, false);
        Place.dir.setExecutable(true, false);
        // the launcher takes this file away itself when it has reached this service
        String wish = Peek.read(Place.wish);
        if (wish != null) {
            Doors.turn(!wish.startsWith("off"));
        }
        final Live live = new Live(new Unit());
        final Doors doors = new Doors(live);
        try {
            doors.open();
        } catch (Throwable e) {
            // another one of this service has them
            Place.log("ports: " + e);
            SystemClock.sleep(5000);
            System.exit(3);
        }
        Place.log("started");
        start("km-obd-link", new Runnable() {
            @Override
            public void run() {
                live.run();
            }
        });
        start("km-obd-home", new Runnable() {
            @Override
            public void run() {
                home(live, doors);
            }
        });
        Looper.loop();
    }

    private static void start(String name, Runnable r) {
        Thread t = new Thread(r, name);
        t.setDaemon(true);
        t.start();
    }

    /** The few values the adapter does not have come from the home launcher's service, while somebody looks. */
    private static void home(Live live, Doors doors) {
        long at = -100000;
        long changed = 0;
        while (true) {
            SystemClock.sleep(1000);
            long now = SystemClock.elapsedRealtime();
            if (now - at > 60000 && PREFS.lastModified() != changed) {
                at = now;
                changed = PREFS.lastModified();
                String s = Peek.read(PREFS);
                prefs = s == null ? prefs : s;
            }
            if (System.nanoTime() / 1000000 - doors.readAt > 5000) {
                continue;
            }
            LocalSocket s = new LocalSocket();
            try {
                s.connect(new LocalSocketAddress("gen5w_launcher_ctl", LocalSocketAddress.Namespace.ABSTRACT));
                s.setSoTimeout(1500);
                s.getOutputStream().write("VEHICLE\n".getBytes("UTF-8"));
                String line = new BufferedReader(new InputStreamReader(s.getInputStream(), "UTF-8")).readLine();
                JSONObject v = line == null ? null : new JSONObject(line).optJSONObject("values");
                for (String[] n : FROM_HOME) {
                    String t = v == null ? "" : v.optString(n[0], "");
                    if (t.matches("-?[0-9.]+|true|false")) {
                        live.put(n[1], t, 5000);
                    }
                }
            } catch (Throwable e) {
                // the launcher's service is not up yet
            } finally {
                try {
                    s.close();
                } catch (IOException e) {
                    // nothing to do
                }
            }
        }
    }

    /** The head unit itself. */
    private static final class Unit implements Live.World {
        private long phone = -1;
        private String kept = "";

        @Override
        public long now() {
            return SystemClock.elapsedRealtime();
        }

        @Override
        public long awake() {
            return SystemClock.uptimeMillis();
        }

        @Override
        public void sleep(long ms) {
            SystemClock.sleep(ms);
        }

        /** CarPlay without a cable needs the radio first: this waits until a phone is there for 8 seconds, or a minute and a half without one. */
        @Override
        public boolean calm(long since) {
            BluetoothAdapter b = BluetoothAdapter.getDefaultAdapter();
            if (b == null || b.getState() != BluetoothAdapter.STATE_ON) {
                return false;
            }
            long now = now();
            if (now - since > 90000) {
                return true;
            }
            boolean there;
            try {
                there = (Integer) BluetoothAdapter.class.getMethod("getConnectionState").invoke(b) == 2;
            } catch (Throwable e) {
                return false;
            }
            phone = !there ? -1 : phone < 0 ? now : phone;
            return there && now - phone > 8000 && now - since > 30000;
        }

        @Override
        public String address() {
            String s = Place.chosen();
            s = s == null ? "" : s.trim().toUpperCase();
            if (!BluetoothAdapter.checkBluetoothAddress(s)) {
                return null;
            }
            if (!s.equals(kept)) {
                kept = s;
                Place.write(Place.kept(), s + "\n");
            }
            return s;
        }

        @Override
        public boolean off() {
            return Place.off().exists();
        }

        @Override
        public Live.Link link(String address) throws IOException {
            BluetoothAdapter b = BluetoothAdapter.getDefaultAdapter();
            if (b == null) {
                throw new IOException("no radio");
            }
            final Adapter a = Adapter.open(b, address);
            try {
                a.begin();
            } catch (IOException e) {
                a.close();
                throw e;
            }
            Place.log("connected: " + a.name);
            return new Live.Link() {
                @Override
                public String say(String line, int ms) throws IOException {
                    return a.say(line, ms);
                }

                @Override
                public void end() {
                    a.close();
                }
            };
        }

        @Override
        public String prefs() {
            return prefs;
        }
    }
}
