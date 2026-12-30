package com.gen5w.launcher.svc;

import android.os.IBinder;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;

/**
 * The car's Wi-Fi for wireless CarPlay, earlier. The connection test of 12-28: the phone is told the car's Wi-Fi at second 48 and then waits
 * for it, because the car switches it on only when its turn comes in the list of start messages, at second 59; 3 seconds later it is there, 3 more and the
 * phone is on it, 3 more and CarPlay stands (68, 67). So it is asked for as soon as Bluetooth is on, with the car's own call and the car's own settings, when
 * it was on the last time. The car's own request later finds it on and is passed over (WifiController.ApEnabledState).
 * With that the CarPlay app's own help would strike: 8 seconds after the phone was asked it switches the Wi-Fi off and on when CarPlay does not stand yet.
 * In the test with 3 seconds that cost 6. It gets 20 seconds here: one number in the memory of the running app, no file.
 */
final class KmWifi {
    private static final String DIPO = "com.daudio.app.dipo";
    static final int PATIENCE = 20000;
    private static final int OFF = 11;
    private static final int ON = 13;
    private static Object raw;
    private static boolean asked;
    private static boolean set;
    private static boolean patient;
    private static boolean on;
    private static boolean guest;

    private KmWifi() {
    }

    /** Twice a second while the car starts, from the moment that Bluetooth is on. What is to be written down, or null. */
    static String step() {
        String s = "";
        if (!set) {
            try {
                String r = patience(KmFast.pid(DIPO), PATIENCE);
                if (r != null) {
                    set = true;
                    patient = r.length() == 0;
                    s += ", patience " + (r.length() == 0 ? "20 s" : r);
                }
            } catch (Throwable e) {
                set = true;
                s += ", patience: " + e;
            }
        }
        // never without that: the Wi-Fi would be switched off and on in the middle of the phone's way
        if (set && !asked) {
            asked = true;
            try {
                int state = state();
                boolean kept = (Boolean) call("getPersistedWifiApEnabled");
                if (patient && state == OFF && kept) {
                    call("setWifiApEnabledForConnectivity", null, true);
                    s += ", asked for";
                } else {
                    s += ", left, state " + state + (kept ? "" : ", not wanted by the car");
                }
            } catch (Throwable e) {
                s += ", " + KmFast.why(e);
            }
        }
        if (asked && !on) {
            try {
                on = state() == ON;
                s += on ? ", on" : "";
            } catch (Throwable e) {
                on = true;
            }
        }
        if (on && !guest && guest("/proc/net/arp")) {
            guest = true;
            s += ", the phone is there";
        }
        return s.length() == 0 ? null : s.substring(2);
    }

    private static int state() throws Exception {
        return (Integer) call("getWifiApEnabledState");
    }

    private static Object call(String name, Object... a) throws Exception {
        if (raw == null) {
            Object b = Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "wifi");
            raw = Class.forName("android.net.wifi.IWifiManager$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
        }
        return KmFast.find(Class.forName("android.net.wifi.IWifiManager"), name, a.length).invoke(raw, a);
    }

    /** Somebody has answered on the car's Wi-Fi. */
    static boolean guest(String file) {
        try {
            BufferedReader r = new BufferedReader(new FileReader(file), 1024);
            try {
                for (String l; (l = r.readLine()) != null; ) {
                    String[] s = l.trim().split(" +");
                    if (s.length >= 6 && s[5].equals("wlan0") && !s[2].equals("0x0")) {
                        return true;
                    }
                }
            } finally {
                r.close();
            }
        } catch (IOException e) {
            // not known
        }
        return false;
    }

    /** Sets the milliseconds in the running CarPlay app. null: it is not there yet, "": done, else why not. */
    static String patience(int pid, int ms) throws IOException {
        if (pid <= 0) {
            return null;
        }
        String no = null;
        for (long[] part : parts(pid, "HKMC_DiPO")) {
            RandomAccessFile m = new RandomAccessFile("/proc/" + pid + "/mem", "rw");
            try {
                byte[] b = read(m, part);
                int at = place(b, b.length);
                if (at < 0) {
                    no = "not this program (" + at + ")";
                    continue;
                }
                // both bytes in one write: they stand in one unit
                m.seek(part[0] + at);
                m.write(new byte[]{(byte) ms, (byte) (ms >> 8)});
                m.seek(part[0] + at);
                return m.read() == (ms & 255) && m.read() == ms >> 8 ? "" : "not taken";
            } finally {
                m.close();
            }
        }
        return no;
    }

    /**
     * Where files with this in their name lie in a process, from their beginning. Android gives single pages other rights for a moment when it changes a
     * program that it has mapped, and from then on one file stands there in many parts (12-28: the navigation's in more than twenty): taken together.
     */
    static List<long[]> parts(int pid, String name) throws IOException {
        List<long[]> all = new ArrayList<long[]>();
        BufferedReader r = new BufferedReader(new FileReader("/proc/" + pid + "/maps"));
        try {
            long[] now = null;
            String file = "";
            for (String l; (l = r.readLine()) != null; ) {
                int i = l.indexOf('/');
                String f = i < 0 ? "" : l.substring(i);
                String[] s = l.split(" +", 6);
                int k = s[0].indexOf('-');
                if (k > 8 || !f.contains(name) || !s[1].startsWith("r")) {
                    now = null;
                    continue;
                }
                long from = Long.parseLong(s[0].substring(0, k), 16);
                long to = Long.parseLong(s[0].substring(k + 1), 16);
                long off = Long.parseLong(s[2], 16);
                if (now != null && f.equals(file) && from == now[1] && off == from - now[0]) {
                    now[1] = to;
                } else if (off == 0) {
                    now = new long[]{from, to};
                    file = f;
                    all.add(now);
                } else {
                    now = null;
                }
            }
        } finally {
            r.close();
        }
        for (int i = all.size() - 1; i >= 0; i--) {
            if (all.get(i)[1] - all.get(i)[0] > 1 << 23) {
                all.remove(i);
            }
        }
        return all;
    }

    /** As much of it as is there. */
    static byte[] read(RandomAccessFile m, long[] part) throws IOException {
        byte[] b = new byte[(int) (part[1] - part[0])];
        m.seek(part[0]);
        int n = 0;
        try {
            for (int k; n < b.length && (k = m.read(b, n, Math.min(1 << 16, b.length - n))) > 0; ) {
                n += k;
            }
        } catch (IOException e) {
            // the end of the file inside the last page
        }
        return n == b.length ? b : java.util.Arrays.copyOf(b, n);
    }

    /** new-instance v0; invoke-direct {v0, v4}; const-wide/16 v1, 8000; invoke-direct {v0, v1, v2}; return-void. -1 not there, -2 twice, -3 another number. */
    static int place(byte[] b, int n) {
        int at = -1;
        for (int i = 0; i + 22 <= n; i += 2) {
            if (b[i] == 0x22 && b[i + 1] == 0 && b[i + 4] == 0x70 && b[i + 5] == 0x20 && b[i + 8] == 0x40 && b[i + 9] == 0 && b[i + 10] == 0x16 && b[i + 11] == 1
                    && b[i + 14] == 0x70 && b[i + 15] == 0x30 && b[i + 18] == 0x10 && b[i + 19] == 2 && b[i + 20] == 0x0e && b[i + 21] == 0) {
                if (at >= 0) {
                    return -2;
                }
                at = i + 12;
            }
        }
        return at >= 0 && (b[at] != 0x40 || b[at + 1] != 0x1f) ? -3 : at;
    }
}
