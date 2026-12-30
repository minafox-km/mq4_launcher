package com.gen5w.launcher.svc;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.os.SystemClock;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Which of its own screens the stock navigation shows on the front display (Map_Normal, Menu_Main ...), as it writes it to the log:
 * type 1 a screen opens on top, 2 it closes, 3 a map screen is on top again. Told to whoever listens as "N|name", empty when not known.
 */
final class KmScene {
    static final String SOCKET = "gen5w_launcher_scene";
    private static final Pattern LINE = Pattern.compile("^./ExFW\\s*\\(\\s*(\\d+)\\).*updateSceneChangeInfo: type\\((\\d)\\), screen\\(1\\), appID\\(\\d+\\), scene\\((\\w*)\\) index\\((\\d+)\\)");
    private static final TreeMap<Integer, String> OPEN = new TreeMap<Integer, String>();
    private static final List<LocalSocket> CLIENTS = new CopyOnWriteArrayList<LocalSocket>();
    private static final Set<String> SEEN = new HashSet<String>();
    private static String owner = "";
    private static String top = "";

    private KmScene() {
    }

    static void start() {
        Thread t = new Thread("km-scene") {
            @Override
            public void run() {
                LocalServerSocket server;
                try {
                    server = new LocalServerSocket(SOCKET);
                } catch (Throwable e) {
                    System.err.println("[scene] socket: " + e);
                    return;
                }
                while (true) {
                    try {
                        LocalSocket s = server.accept();
                        s.setSoTimeout(1000);
                        while (CLIENTS.size() >= 4) {
                            HomeSwitcher.closeSocketQuietly(CLIENTS.remove(0));
                        }
                        CLIENTS.add(s);
                        send(s, top());
                    } catch (Throwable e) {
                        SystemClock.sleep(500L);
                    }
                }
            }
        };
        t.setDaemon(true);
        t.start();
    }

    static synchronized String top() {
        return top;
    }

    /** A line of the log; true when it is the navigation's own and nobody else needs it. */
    static boolean line(String s) {
        if (s.indexOf("/ExFW") != 1) {
            return false;
        }
        if (s.contains("updateSceneChangeInfo") && read(s)) {
            String now = top();
            for (LocalSocket c : CLIENTS) {
                send(c, now);
            }
        }
        return true;
    }

    /** True when another screen is on top now. */
    private static synchronized boolean read(String s) {
        Matcher m = LINE.matcher(s);
        if (!m.find()) {
            return false;
        }
        if (!owner.equals(m.group(1))) {
            owner = m.group(1);
            OPEN.clear();
        }
        int type = Integer.parseInt(m.group(2));
        int at = Integer.parseInt(m.group(4));
        OPEN.tailMap(at, true).clear();
        if (type != 2) {
            OPEN.put(at, m.group(3));
        }
        String was = top;
        top = OPEN.isEmpty() ? "" : OPEN.lastEntry().getValue();
        if (top.length() > 0 && SEEN.size() < 80 && SEEN.add(top)) {
            System.err.println("[scene] " + top);
        }
        return !top.equals(was);
    }

    private static void send(LocalSocket s, String name) {
        try {
            s.getOutputStream().write(("N|" + name + "\n").getBytes("UTF-8"));
        } catch (Throwable e) {
            CLIENTS.remove(s);
            HomeSwitcher.closeSocketQuietly(s);
        }
    }
}
