package @PKG@;

import android.os.Process;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

/**
 * A shell that runs in circles takes one of the car's four processors for the whole drive (12-29: "sh", 24 to 25 percent, load 22, everything jerky).
 * The log says which it is. Only one of our own packages (it has a file of theirs open, or this service is its mother) goes behind the others meanwhile, and gets
 * its number back when it is calm again or this service ends (2.9.68, GitHub issue 1; before, anyone's went behind, for good). It is not ended.
 * Calm is not said by the time it gets: behind the others in a full car that is little, too, and 2.9.68 to 2.9.70 let it to the front again every 30 seconds
 * (seen in a test). It is calm when neither it nor a child of it wants a processor, three looks in a row.
 * The log also says a few times after a start who took the processors since the last look, by name: the car is full for about four minutes each time.
 * 2.9.65: with the threads of the three busiest programs, and who asked other programs how often (the car's own list of its messages between programs): the
 * car's system_server took half a processor in every log, and most of what it does is asked for by others.
 */
final class KmBusy {
    /** Of one processor, in percent, twice in a row. */
    static final int MOST = 60;
    /** From 10 on Android 4.4 also puts it among those in the background. */
    static final int BEHIND = 9;
    static final int CALM = 30;
    static final int CALM_LOOKS = 3;
    static String ours = "/data/nemesis/apps/km.";
    static final int EVERY = 10000;
    /** Seconds after the start of the car. */
    static final int[] TELL = {60, 120, 180, 240, 300, 420, 600};
    static final int MANY = 10;
    static final int THREADS = 5;
    /** Of one processor, in percent: programs whose threads are of interest. */
    static final int BUSY = 15;
    static final String[] ASKED = {"/sys/kernel/debug/binder/stats", "/proc/binder/stats"};
    static final String[] WATCHED = {"system_server", "com.gen5w.launcher", "com.daudio.app.dipo", "com.mnsoft.navi", "home-switcher"};

    interface Behind {
        void set(int process, int nice) throws Exception;
    }

    private final String dir;
    private final Behind behind;
    private Map<Integer, long[]> was = new HashMap<Integer, long[]>();
    private long[] all = new long[2];
    private int told = -1;
    private Map<String, Long> threads = new HashMap<String, Long>();
    private Map<Integer, Long> asked = new HashMap<Integer, Long>();
    private long moreAt;
    private long toldAt;
    private final Set<Integer> done = new HashSet<Integer>();
    /** Put behind here: when it was born, the number it had, and how many looks it has been calm. */
    private final Map<Integer, long[]> put = new ConcurrentHashMap<Integer, long[]>();

    KmBusy(String dir, Behind behind) {
        this.dir = dir;
        this.behind = behind;
    }

    static void start() {
        Thread t = new Thread("km-busy") {
            @Override
            public void run() {
                final KmBusy b = new KmBusy("/proc", new Behind() {
                    @Override
                    public void set(int process, int nice) {
                        Process.setThreadPriority(process, nice);
                    }
                });
                Runtime.getRuntime().addShutdownHook(new Thread("km-busy-back") {
                    @Override
                    public void run() {
                        b.allBack();
                    }
                });
                while (true) {
                    long up = SystemClock.elapsedRealtime();
                    SystemClock.sleep(up < 610000 ? EVERY : EVERY * 6);
                    try {
                        b.look(SystemClock.elapsedRealtime());
                    } catch (Throwable e) {
                        System.out.println("[busy] " + e);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.setPriority(Thread.MIN_PRIORITY);
        t.start();
    }

    /** now in ms; the times in /proc are in hundredths of a second. */
    void look(long now) {
        String[] list = new File(dir).list();
        Map<Integer, long[]> is = new HashMap<Integer, long[]>();
        if (list == null) {
            return;
        }
        int tell = told;
        while (tell + 1 < TELL.length && now >= TELL[tell + 1] * 1000L) {
            tell++;
        }
        final Map<Integer, Long> took = tell > told ? new HashMap<Integer, Long>() : null;
        Set<Integer> wants = new HashSet<Integer>();
        long before = 0;
        for (String p : list) {
            if (p.charAt(0) < '1' || p.charAt(0) > '9') {
                continue;
            }
            String s = read(p + "/stat");
            int e = s.lastIndexOf(')');
            if (e < 0) {
                continue;
            }
            String[] f = s.substring(e + 2).split(" ");
            if (f.length < 20) {
                continue;
            }
            int id = Integer.parseInt(p);
            long time = Long.parseLong(f[11]) + Long.parseLong(f[12]);
            long born = Long.parseLong(f[19]);
            long[] old = was.get(id);
            long times = 0;
            if (took != null && old != null && old[2] == born) {
                took.put(id, time - old[0]);
                before = old[1];
            }
            if (s.contains(" (sh) ") && old != null && old[2] == born && now > old[1]) {
                long percent = (time - old[0]) * 1000 / (now - old[1]);
                times = percent >= MOST ? old[3] + 1 : 0;
                if (times >= 2 && !done.contains(id)) {
                    done.add(id);
                    String r = "not ours, left as it is";
                    if (ours(p, f[1])) {
                        try {
                            int nice = Integer.parseInt(f[16]);
                            if (nice < BEHIND) {
                                behind.set(id, BEHIND);
                                put.put(id, new long[] {born, nice, 0});
                            }
                            r = "behind the others";
                        } catch (Throwable x) {
                            r = String.valueOf(x);
                        }
                    }
                    System.out.println("[busy] " + now / 1000 + " s up: " + percent + "% of a processor: " + id + " " + who(p) + ", its parent " + f[1] + " " + who(f[1])
                            + ", waits in " + read(p + "/wchan").trim() + ", in " + link(p, 0) + ", out " + link(p, 1) + ": " + r);
                }
            }
            if (f[0].equals("R")) {
                // it runs, or waits for its turn; for a shell that waits for its child, too
                wants.add(id);
                wants.add(Integer.parseInt(f[1]));
            }
            is.put(id, new long[] {time, now, born, times});
        }
        calm(is, wants, now);
        was = is;
        long[] total = total();
        if (took != null) {
            told = tell;
            if (before > 0) {
                tell(now, now - before, took, total);
            }
        }
        if (took != null) {
            try {
                more(now, took);
            } catch (Throwable e) {
                System.out.println("[busy] more: " + e);
            }
            moreAt = 0;
        } else if (tell + 1 < TELL.length && now + EVERY * 3 / 2 >= TELL[tell + 1] * 1000L) {
            // the next look tells
            threads = threads(is.keySet());
            asked = asked();
            moreAt = now;
        }
        all = total;
        done.retainAll(is.keySet());
        put.keySet().retainAll(is.keySet());
    }

    /** Not by its name alone, which anyone can have: a file of one of our packages is open in it, or this service has started it. */
    private boolean ours(String p, String parent) {
        if (parent.equals("" + me)) {
            return true;
        }
        String[] all = new File(dir + "/" + p + "/fd").list();
        for (int i = 0; all != null && i < all.length; i++) {
            try {
                if (new File(dir + "/" + p + "/fd/" + all[i]).getCanonicalPath().startsWith(ours)) {
                    return true;
                }
            } catch (Throwable e) {
                // closed meanwhile
            }
        }
        return false;
    }

    int me = Process.myPid();

    /** Those behind the others that are calm again. */
    private void calm(Map<Integer, long[]> is, Set<Integer> wants, long now) {
        for (Map.Entry<Integer, long[]> e : put.entrySet()) {
            int id = e.getKey();
            long[] p = e.getValue();
            long[] n = is.get(id);
            long[] old = was.get(id);
            if (n == null || n[2] != p[0]) {
                // it has ended, and its place may be another's
                put.remove(id);
                done.remove(id);
            } else if (old == null || now <= old[1] || wants.contains(id) || (n[0] - old[0]) * 1000 / (now - old[1]) >= CALM) {
                p[2] = 0;
            } else if (++p[2] >= CALM_LOOKS) {
                back(id, n[2]);
                done.remove(id);
            }
        }
    }

    /** Its own number again; nothing when another process has got its place. */
    private synchronized void back(int id, long born) {
        long[] p = put.remove(id);
        if (p == null || p[0] != born) {
            return;
        }
        try {
            behind.set(id, (int) p[1]);
            System.out.println("[busy] calm again: " + id + " has its place back");
        } catch (Throwable e) {
            System.out.println("[busy] back: " + e);
        }
    }

    synchronized void allBack() {
        for (Integer id : new ArrayList<Integer>(put.keySet())) {
            String s = read(id + "/stat");
            String[] f = s.substring(s.lastIndexOf(')') + 1).trim().split(" ");
            back(id, f.length > 19 ? Long.parseLong(f[19]) : -1);
        }
    }

    /** Of all processors: the time that was used, and all of it. */
    private long[] total() {
        String[] f = read("stat").split("\n")[0].trim().split(" +");
        long[] t = new long[2];
        for (int i = 1; i < f.length && i <= 8; i++) {
            long v = Long.parseLong(f[i]);
            t[1] += v;
            if (i != 4 && i != 5) {
                t[0] += v;
            }
        }
        return t;
    }

    private void tell(long now, long over, final Map<Integer, Long> took, long[] total) {
        List<Integer> most = new ArrayList<Integer>(took.keySet());
        Collections.sort(most, new Comparator<Integer>() {
            @Override
            public int compare(Integer a, Integer b) {
                return took.get(b).compareTo(took.get(a));
            }
        });
        long sum = 0;
        for (long v : took.values()) {
            sum += v;
        }
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < most.size() && i < MANY; i++) {
            long v = took.get(most.get(i)) * 1000 / over;
            if (v < 2) {
                break;
            }
            String p = "" + most.get(i);
            String n = read(p + "/cmdline").replace('\0', ' ').trim();
            if (n.length() == 0) {
                n = read(p + "/comm").trim();
            }
            s.append(i == 0 ? "" : ", ").append(n.length() > 70 ? n.substring(0, 70) : n).append(' ').append(v);
        }
        long all1 = Math.max(1, total[1] - all[1]);
        long used = total[0] - all[0];
        System.out.println("[busy] " + now / 1000 + " s up: processors " + used * 100 / all1 + "% used, " + Math.max(0, used - sum) * 100 / all1
                + "% by short ones, load " + read("loadavg").trim() + "; of one processor: " + s);
    }

    /** process/thread and name: its time so far, of the programs in WATCHED. */
    private Map<String, Long> threads(Set<Integer> all) {
        Map<String, Long> t = new HashMap<String, Long>();
        for (int p : all) {
            String n = name(p);
            boolean watched = false;
            for (String w : WATCHED) {
                watched |= n.startsWith(w);
            }
            String[] list = watched ? new File(dir + "/" + p + "/task").list() : null;
            if (list == null) {
                continue;
            }
            for (String i : list) {
                String s = read(p + "/task/" + i + "/stat");
                int e = s.lastIndexOf(')');
                if (e < 0) {
                    continue;
                }
                String[] f = s.substring(e + 2).split(" ");
                t.put(p + "/" + i + " " + s.substring(s.indexOf('(') + 1, e), Long.parseLong(f[11]) + Long.parseLong(f[12]));
            }
        }
        return t;
    }

    /** How many questions each process has sent to others so far. */
    private Map<Integer, Long> asked() {
        Map<Integer, Long> t = new HashMap<Integer, Long>();
        for (String f : ASKED) {
            if (!new File(f).canRead()) {
                continue;
            }
            try {
                BufferedReader r = new BufferedReader(new FileReader(f));
                try {
                    int p = -1;
                    for (String s = r.readLine(); s != null; s = r.readLine()) {
                        if (s.startsWith("proc ")) {
                            p = Integer.parseInt(s.substring(5).trim());
                        } else if (p > 0 && s.startsWith("  BC_TRANSACTION: ")) {
                            t.put(p, Long.parseLong(s.substring(18).trim()));
                        }
                    }
                } finally {
                    r.close();
                }
                return t;
            } catch (Throwable e) {
                System.out.println("[busy] " + f + ": " + e);
            }
        }
        return t;
    }

    private void more(long now, Map<Integer, Long> took) {
        if (moreAt == 0 || now <= moreAt) {
            return;
        }
        long over = now - moreAt;
        final Map<String, Long> t = new HashMap<String, Long>();
        for (Map.Entry<String, Long> e : threads(took.keySet()).entrySet()) {
            Long old = threads.get(e.getKey());
            if (old != null) {
                t.put(e.getKey(), (e.getValue() - old) * 1000 / over);
            }
        }
        for (Map.Entry<Integer, Long> p : took.entrySet()) {
            if (p.getValue() * 1000 / over < BUSY) {
                continue;
            }
            List<String> l = new ArrayList<String>();
            for (String k : t.keySet()) {
                if (k.startsWith(p.getKey() + "/") && t.get(k) > 0) {
                    l.add(k);
                }
            }
            if (l.isEmpty()) {
                continue;
            }
            most(l, t);
            StringBuilder s = new StringBuilder();
            for (int i = 0; i < l.size() && i < THREADS; i++) {
                s.append(i == 0 ? "" : ", ").append(l.get(i).substring(l.get(i).indexOf(' ') + 1)).append(' ').append(t.get(l.get(i)));
            }
            System.out.println("[busy] " + now / 1000 + " s up: threads of " + name(p.getKey()) + ": " + s + ", " + l.size() + " in all");
        }
        final Map<Integer, Long> q = new HashMap<Integer, Long>();
        for (Map.Entry<Integer, Long> e : asked().entrySet()) {
            Long old = asked.get(e.getKey());
            if (old != null && e.getValue() > old) {
                q.put(e.getKey(), (e.getValue() - old) * 1000 / over);
            }
        }
        List<Integer> l = new ArrayList<Integer>(q.keySet());
        most(l, q);
        StringBuilder s = new StringBuilder();
        for (int i = 0; i < l.size() && i < MANY && q.get(l.get(i)) > 0; i++) {
            s.append(i == 0 ? "" : ", ").append(name(l.get(i))).append(' ').append(q.get(l.get(i)));
        }
        System.out.println("[busy] " + now / 1000 + " s up: questions a second: " + (s.length() == 0 ? "not known here" : s));
        System.out.println("[busy] " + now / 1000 + " s up: this service, a second: " + KmTally.tell(now - toldAt) + "; the side launcher's, " + side() + "; in front " + KmCall.front
                + ", home shows " + KmRoad.page + ", CarPlay " + (KmFast.stands() ? "on" : "off") + ", guidance " + (KmRoad.guides ? "on" : "off") + "; hold: " + KmRoad.Hold.gaps());
        toldAt = now;
    }

    private static String side() {
        try {
            BufferedReader r = new BufferedReader(new FileReader(KmTally.SIDE));
            try {
                return r.readLine();
            } finally {
                r.close();
            }
        } catch (Throwable e) {
            return "not known";
        }
    }

    private static <K> void most(List<K> l, final Map<K, Long> by) {
        Collections.sort(l, new Comparator<K>() {
            @Override
            public int compare(K a, K b) {
                return by.get(b).compareTo(by.get(a));
            }
        });
    }

    private String name(int p) {
        String n = read(p + "/cmdline").replace('\0', ' ').trim();
        if (n.length() == 0) {
            n = read(p + "/comm").trim();
        }
        return n.length() > 40 ? n.substring(0, 40) : n;
    }

    private String who(String p) {
        return "'" + read(p + "/cmdline").replace('\0', ' ').trim() + "'";
    }

    private String link(String p, int n) {
        try {
            return new File(dir + "/" + p + "/fd/" + n).getCanonicalPath();
        } catch (Throwable e) {
            return "?";
        }
    }

    private String read(String f) {
        try {
            FileInputStream i = new FileInputStream(dir + "/" + f);
            try {
                byte[] b = new byte[1024];
                int n = i.read(b);
                return n > 0 ? new String(b, 0, n, "UTF-8") : "";
            } finally {
                i.close();
            }
        } catch (Throwable e) {
            return "";
        }
    }
}
