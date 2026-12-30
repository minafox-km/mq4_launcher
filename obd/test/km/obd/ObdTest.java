package km.obd;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** On a PC: java -cp <classes>:<test classes> km.obd.ObdTest [a record of an adapter]. The car in here is made up. */
public final class ObdTest {
    static int failed;

    static void is(String what, Object got, Object want) {
        boolean ok = want == null ? got == null : want.equals(got);
        if (!ok) {
            failed++;
        }
        System.out.println((ok ? "ok   " : "FAIL ") + what + (ok ? "" : ": " + got + ", not " + want));
    }

    /** A car: what is asked, with the unit in front, and its frames. */
    static class Fake implements Live.Link {
        final Map<String, String> says = new HashMap<String, String>();
        final List<String> asked = new ArrayList<String>();
        String to = "";
        boolean dead;
        boolean off;
        boolean ended;
        World world;

        void put(String unit, String q, String s) {
            says.put(unit + " " + q, s);
        }

        @Override
        public String say(String line, int ms) throws IOException {
            if (world != null) {
                world.time += 40;
                world.tick();
            }
            if (dead) {
                throw new IOException("gone");
            }
            if (line.startsWith("ATSH")) {
                to = line.substring(4);
                return "OK\r\r";
            }
            if (line.equals("ATRV")) {
                return "14.1V\r\r";
            }
            asked.add(to + " " + line);
            String s = off ? null : says.get(to + " " + line);
            return s == null ? "NO DATA\r\r" : s.replace(" | ", "\r").replace(" ", "") + "\r\r";
        }

        @Override
        public void end() {
            ended = true;
        }
    }

    static final class Stop extends RuntimeException {
    }

    static class World implements Live.World {
        long time = 100000;
        long nap;
        long stop;
        boolean calm = true;
        String address = "00:00:00:00:00:01";
        boolean off;
        Fake car;
        int links;
        String prefs;
        final Map<Long, Runnable> at = new java.util.TreeMap<Long, Runnable>();
        Live live;
        String seen = "";
        String last;

        void tick() {
            for (Long t : new ArrayList<Long>(at.keySet())) {
                if (t <= time) {
                    at.remove(t).run();
                }
            }
            if (live != null && !seen.endsWith(live.state())) {
                seen += (seen.length() > 0 ? " " : "") + live.state();
            }
            if (time > stop) {
                // before the end of the connection takes the values away
                last = last == null ? live.text() : last;
                throw new Stop();
            }
        }

        public long now() {
            return time;
        }

        public long awake() {
            return time - nap;
        }

        public void sleep(long ms) {
            time += ms;
            tick();
        }

        public boolean calm(long since) {
            return calm;
        }

        public String address() {
            return address;
        }

        public boolean off() {
            return off;
        }

        public Live.Link link(String a) throws IOException {
            links++;
            time += 1000;
            if (car == null) {
                throw new IOException("nobody");
            }
            car.world = this;
            return car;
        }

        public String prefs() {
            return prefs;
        }

        String run(long ms) {
            stop = time + ms;
            live = new Live(this);
            try {
                live.run();
            } catch (Stop e) {
                // the time is over
            }
            return last;
        }
    }

    static String f(String text, String name) {
        for (String p : text.split(";")) {
            if (p.startsWith(name + "=")) {
                return p.substring(name.length() + 1);
            }
        }
        return null;
    }

    static Fake made() {
        Fake c = new Fake();
        c.put("7E0", "0100", "7E8 06 41 00 18 1C 80 11");
        c.put("7E0", "0120", "7E8 06 41 20 00 02 00 01");
        c.put("7E0", "0140", "7E8 06 41 40 40 00 00 00");
        c.put("7E0", "0104", "7E8 03 41 04 80");
        c.put("7E0", "0105", "7E8 03 41 05 78");
        c.put("7E0", "010C", "7E8 04 41 0C 1F 40");
        c.put("7E0", "010D", "7E8 03 41 0D 00");
        c.put("7E0", "010E", "7E8 03 41 0E 90");
        c.put("7E0", "0111", "7E8 03 41 11 33");
        c.put("7E0", "012F", "7E8 03 41 2F 80");
        c.put("7E0", "0142", "7E8 04 41 42 37 14");
        c.put("7E0", "0101", "7E8 06 41 01 00 07 E5 00");
        c.put("7DF", "0101", "7E8 06 41 01 00 07 E5 00 | 7E9 06 41 01 00 04 00 00");
        for (String q : new String[]{"03", "07", "0A"}) {
            c.put("7DF", q, "7E8 02 " + Reply.head(q) + " 00 | 7E9 02 " + Reply.head(q) + " 00");
        }
        c.put("7E1", "2201A0", "7E9 10 29 62 01 A0 FF 3F DE | 7E9 21 00 1F 40 28 10 30 1F | 7E9 22 40 0F A0 78 07 31 00 | 7E9 23 00 00 73 05 03 04 FF | 7E9 24 00 00 00 00 00 00 00 | 7E9 25 00 00 00 00 00 00 00");
        c.put("7A0", "22C00B", "7A8 10 1A 62 C0 0B FF FF FF | 7A8 21 80 AF 46 01 00 00 B4 | 7A8 22 47 01 00 00 00 00 01 | 7A8 23 00 00 AA 48 01 00 00");
        c.put("7E4", "220106", "7EC 03 7F 22 31");
        return c;
    }

    public static void main(String[] a) throws Exception {
        Place.dir = java.nio.file.Files.createTempDirectory("km-obd").toFile();
        // frames
        is("one frame", Arrays.toString(Reply.from("7E8 04 41 0C 1F 40\r7E9 04 41 0C 00 00", "7E8", "010C")), "[31, 64]");
        is("a refusal is no value", Reply.from("7E8037F2231", "7E8", "22E003"), null);
        is("wait, then the answer", Arrays.toString(Reply.from("7E8037F2278\r7E80562E0030102", "7E8", "22E003")), "[1, 2]");
        is("two units at a time", Arrays.toString(Reply.from("7E8 10 08 62 01 02 01 02 03 | 7E9 10 08 62 01 02 09 09 09 | 7E9 21 08 08 | 7E8 21 04 05 AA", "7E8", "220102")), "[1, 2, 3, 4, 5]");
        is("a frame is lost", Reply.from("7E8 10 10 62 01 02 01 02 03 | 7E8 22 04 05 06 07 08 09 0A | 7E8 23 01 01 01 01", "7E8", "220102"), null);
        is("cut off", Reply.from("7E8 10 10 62 01 02 01 02 03 | 7E8 21 04 05", "7E8", "220102"), null);
        is("not hex", Reply.all("SEARCHING...\rUNABLE TO CONNECT\rBUFFER FULL\r", "0100").size(), 0);
        is("codes", Faults.codes(new int[]{3, 0x01, 0x43, 0x43, 0x00, 0xC1, 0x55, 0, 0}).toString(), "[P0143, C0300, U0155]");
        is("no codes", Faults.codes(new int[]{0}).size(), 0);
        for (String q : new String[]{"04", "0101 04", "2E0101", "3101", "14FFFFFF", "10", "11", "2F01", "ATZ", "010C1"}) {
            is("not asked: " + q, Car.reads(q), false);
        }
        is("tyre not known", Arrays.toString(Car.tyres(Reply.from(made().says.get("7A0 22C00B"), "7A8", "22C00B"))[2]), "[NaN, NaN]");
        is("tyre", Arrays.toString(Car.tyres(Reply.from(made().says.get("7A0 22C00B"), "7A8", "22C00B"))[3]), "[34.0, 22.0]");
        is("wanted", Table.wanted("<string name=\"obd_slots\">oilT,,batKw</string>").toString(), new java.util.HashSet<String>(Arrays.asList("oilT", "batKw")).toString());

        // the car answers
        World w = new World();
        w.car = made();
        String t = w.run(240000);
        for (String[] v : new String[][]{{"obd", "on"}, {"obdRpm", "2000"}, {"obdSpeed", "0"}, {"obdCoolant", "80"}, {"obdFuelPct", "50"}, {"obdFuelL", "34"}, {"obdBatV", "14.1"}, {"obdVolt", "14.1"},
            {"obdAtf", "80"}, {"obdGearX", "3"}, {"k.gearTo", "4"}, {"obdLever", "D"}, {"obdTpFl", "35.0"}, {"obdTtFr", "21"}, {"obdTpRl", null}, {"k.dtc", "0"}, {"obdErr", null}}) {
            is(v[0], f(t, v[0]), v[1]);
        }
        is("states", w.seen.replace("on connecting", "on"), "connecting on");
        String no = "," + f(t, "k.no") + ",";
        is("not there", no.contains(",praT,") && no.contains(",oilT,") && !no.contains(",dtc,"), true);
        is("nothing but questions", w.car.asked.contains("7DF 04"), false);

        // only the whole car is heard
        w = new World();
        w.car = made();
        for (String k : new ArrayList<String>(w.car.says.keySet())) {
            if (k.startsWith("7E0")) {
                w.car.says.put("7DF" + k.substring(3), w.car.says.remove(k));
            }
        }
        is("asked with 7DF", f(w.run(30000), "obdRpm"), "2000");

        // no 05, but 67 with two sensors
        w = new World();
        w.car = made();
        w.car.put("7E0", "0100", "7E8 06 41 00 10 1C 80 11");
        w.car.put("7E0", "0140", "7E8 06 41 40 40 00 00 01");
        w.car.put("7E0", "0160", "7E8 06 41 60 02 00 00 00");
        w.car.put("7E0", "0167", "7E8 05 41 67 03 64 58");
        t = w.run(60000);
        is("water, two sensors", f(t, "obdCoolant") + " " + f(t, "k.coolant2"), "60 48");
        is("all of 100 percent", Table.read("purge:0:8:u:0.392157:0:0:0:100", new int[]{255})[1], "100");

        // nobody there: five minutes, then not until asked
        final World n = new World();
        n.at.put(n.time + 12 * 60000, new Runnable() {
            public void run() {
                n.live.again();
            }
        });
        n.at.put(n.time + 11 * 60000, new Runnable() {
            public void run() {
                is("five minutes", n.links > 15 && n.links < 21, true);
                is("idle", n.live.state(), "idle");
                n.links = 0;
            }
        });
        n.run(20 * 60000);
        is("again five minutes", n.links > 15 && n.links < 21, true);

        // woken up: looked for again
        final World z = new World();
        z.at.put(z.time + 8 * 60000, new Runnable() {
            public void run() {
                z.links = 0;
                z.nap += 3600000;
                z.time += 3600000;
                z.stop += 3600000;
            }
        });
        z.run(9 * 60000);
        is("after a sleep", z.links > 2, true);

        // the car is switched off and on again
        final World o = new World();
        o.car = made();
        o.at.put(o.time + 60000, new Runnable() {
            public void run() {
                o.car.off = true;
            }
        });
        o.at.put(o.time + 90000, new Runnable() {
            public void run() {
                is("car off", o.live.state(), "nocar");
                is("no old values", f(o.live.text(), "obdRpm"), null);
                o.car.off = false;
            }
        });
        t = o.run(120000);
        is("car on again", f(t, "obdRpm"), "2000");
        is("same drive", Integer.parseInt(f(t, "runTime")) > 100, true);

        // off for good: the connection is given up
        final World g = new World();
        g.car = made();
        g.car.off = true;
        g.run(8 * 60000);
        is("given up", f(g.last, "obd") + " " + g.links + " " + g.car.ended, "idle 1 true");

        // the switch
        final World s = new World();
        s.car = made();
        s.at.put(s.time + 20000, new Runnable() {
            public void run() {
                s.off = true;
            }
        });
        s.at.put(s.time + 30000, new Runnable() {
            public void run() {
                is("switched off", s.live.state() + " " + s.car.ended, "disabled true");
                s.off = false;
            }
        });
        is("switched on", f(s.run(60000), "obd"), "on");

        // lost while driving
        final World l = new World();
        l.car = made();
        l.at.put(l.time + 20000, new Runnable() {
            public void run() {
                l.car.dead = true;
            }
        });
        l.at.put(l.time + 60000, new Runnable() {
            public void run() {
                l.car = made();
            }
        });
        t = l.run(120000);
        is("found again", f(t, "obdRpm"), "2000");
        is("the drive goes on", Integer.parseInt(f(t, "runTime")) > 100, true);

        // the check
        final World c = new World();
        c.car = made();
        c.at.put(c.time + 20000, new Runnable() {
            public void run() {
                is("check starts", c.live.wish(false), "시작했습니다");
                is("only one", c.live.wish(true), "이미 진행 중입니다");
            }
        });
        c.run(60000);
        String r = Place.read(Place.check());
        is("check done", r.startsWith("state=done\nstage=ok\nhead=살펴볼 항목이 없어요\ngroup\t고장 진단\nitem\t0\t저장된 고장코드\t없음\t"), true);
        is("no numbers that are none", r.contains("NaN") || r.contains("오류"), false);
        is("goes on", f(c.last, "obdRpm"), "2000");

        // clearing: only standing, only with codes, and looked at again
        for (final int[] k : new int[][]{{0, 2, 1}, {30, 2, 0}, {0, 0, 0}}) {
            final World e = new World();
            e.car = new Fake() {
                {
                    says.putAll(made().says);
                    put("7E0", "010D", String.format("7E8 03 41 0D %02X", k[0]));
                    if (k[1] > 0) {
                        put("7DF", "03", "7E8 06 43 02 01 43 03 01");
                    }
                }

                @Override
                public String say(String line, int ms) throws IOException {
                    String x = super.say(line, ms);
                    if (line.equals("04")) {
                        put("7DF", "03", "7E8 02 43 00");
                        return "7E8 01 44\r\r";
                    }
                    return x;
                }
            };
            e.at.put(e.time + 20000, new Runnable() {
                public void run() {
                    e.live.wish(true);
                }
            });
            e.run(60000);
            int sent = 0;
            for (String q : e.car.asked) {
                sent += q.endsWith(" 04") ? 1 : 0;
            }
            is("clear at " + k[0] + " km/h with " + k[1], sent, k[2]);
            System.out.println("     " + Place.read(Place.check()).split("\n")[2]);
        }
        if (a.length > 0) {
            record(a);
        }
        System.out.println(failed == 0 ? "all good" : failed + " failed");
        System.exit(failed == 0 ? 0 : 1);
    }

    /** Plays a record: "> question  =>  frames | frames", and prints what comes of it. */
    static void record(String[] a) throws Exception {
        Fake c = new Fake();
        String to = "7DF";
        for (String line : Place.read(new File(a[0])).split("\n")) {
            String[] p = line.replaceFirst("^.*?> ", "").split("  =>  ");
            if (p.length < 2) {
                continue;
            }
            if (p[0].startsWith("ATSH")) {
                to = p[0].substring(4);
            } else if (!p[0].startsWith("AT")) {
                c.put(to, p[0], p[1]);
                if (to.equals("7DF") && p[0].startsWith("01")) {
                    c.put("7E0", p[0], p[1].replaceAll("(^|\\| )(SEARCHING...|7E[9A-F][^|]*)( \\| |$)", "$1").replaceAll("7E[9A-F][^|]*\\|? ?", ""));
                }
            }
        }
        final World w = new World();
        w.car = c;
        w.at.put(w.time + 100000, new Runnable() {
            public void run() {
                w.live.wish(false);
            }
        });
        System.out.println(w.run(200000).replace(";", "\n"));
        System.out.println(Place.read(Place.check()));
    }
}
