package @PKG@;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.PriorityQueue;

/**
 * Follows the roads of the 2D map from the car to the next turn that the navigation tells (how far, which way).
 * Metres, x to the east and y to the south of the middle. No Android in here.
 */
final class KmWay {
    private static final float CELL = 64f;
    private static final float FAR = 5000f;
    /** Another turn that fits nearly as well makes the answer unsure, and then there is none. */
    private static final double SURE = 1.3;
    final double midX;
    final double midY;
    final double metre;
    final float radius;
    /** How far to go on after the turn. */
    float leg = 70;
    /** How far from the car the line has to reach (0: it ends after the turn), and the metres to the destination. */
    float edge;
    float rest = Float.MAX_VALUE;
    /** Where a turn waits that is not looked for, in metres from the car. */
    float stopAt = Float.MAX_VALUE;
    private float[] x = new float[4096];
    private float[] y = new float[4096];
    private int nodes;
    private int[] from = new int[4096];
    private int[] to = new int[4096];
    private int[] road = new int[4096];
    private int segs;
    private final List<String> names = new ArrayList<String>();
    private final List<Integer> kinds = new ArrayList<Integer>();
    private final HashMap<Long, int[]> near = new HashMap<Long, int[]>();
    private final HashMap<Long, int[]> cells = new HashMap<Long, int[]>();
    private final HashSet<Long> pairs = new HashSet<Long>();
    private final List<Integer> ends = new ArrayList<Integer>();
    private int[][] out;
    private int[][] by;

    /** What was found: points from the car on, in metres, and the number of the point where it turns (-1: none on this line). */
    static final class Line {
        float[] xy;
        int turn = -1;
        /** Up to this point the navigation told the way; what follows only keeps to the road. */
        int sure;
        /** The line ends where something happens (a turn that is not clear, the destination), not because the road is lost or far enough. */
        boolean stop;
        /** The point where the arrow of the turn ends (0: at sure). */
        int tip;
        double cost;

        void pack(List<float[]> points) {
            xy = new float[points.size() * 2];
            for (int i = 0; i < points.size(); i++) {
                xy[2 * i] = points.get(i)[0];
                xy[2 * i + 1] = points.get(i)[1];
            }
        }
    }

    KmWay(double midX, double midY, double metre, float radius) {
        this.midX = midX;
        this.midY = midY;
        this.metre = metre;
        this.radius = radius;
    }

    /** A road of the map: x, y, x, y in the map's own units. */
    void add(int[] line, int kind, String name) {
        if (kind < 0 || kind > 6 || line == null || line.length < 4) {
            return;
        }
        int id = names.size();
        names.add(name == null ? "" : name);
        kinds.add(kind);
        int before = -1;
        float bx = 0;
        float by = 0;
        for (int i = 0; i + 1 < line.length; i += 2) {
            float px = (float) ((line[i] - midX) * metre);
            float py = (float) ((line[i + 1] - midY) * metre);
            if (i > 0) {
                if (away(bx, by, px, py) <= radius) {
                    int a = before >= 0 ? before : node(bx, by);
                    int b = node(px, py);
                    seg(a, b, id);
                    if (i == 2) {
                        ends.add(a);
                    }
                    if (i + 3 >= line.length) {
                        ends.add(b);
                    }
                    before = b;
                } else {
                    before = -1;
                }
            }
            bx = px;
            by = py;
        }
    }

    private static float away(float ax, float ay, float bx, float by) {
        float dx = bx - ax;
        float dy = by - ay;
        float l = dx * dx + dy * dy;
        float t = l == 0 ? 0 : Math.max(0, Math.min(1, -(ax * dx + ay * dy) / l));
        return (float) Math.hypot(ax + t * dx, ay + t * dy);
    }

    private static long key(int a, int b) {
        return (long) a << 32 | b & 0xffffffffL;
    }

    private static void put(HashMap<Long, int[]> m, long k, int v) {
        int[] a = m.get(k);
        if (a == null) {
            a = new int[]{1, v, 0, 0};
        } else {
            if (a[0] + 1 == a.length) {
                a = Arrays.copyOf(a, a.length * 2);
            }
            a[++a[0]] = v;
        }
        m.put(k, a);
    }

    private int node(float px, float py) {
        int cx = (int) Math.floor(px / 2);
        int cy = (int) Math.floor(py / 2);
        for (int i = -1; i <= 1; i++) {
            for (int j = -1; j <= 1; j++) {
                int[] a = near.get(key(cx + i, cy + j));
                for (int k = 1; a != null && k <= a[0]; k++) {
                    if (Math.abs(x[a[k]] - px) < 0.9f && Math.abs(y[a[k]] - py) < 0.9f) {
                        return a[k];
                    }
                }
            }
        }
        if (nodes == x.length) {
            x = Arrays.copyOf(x, nodes * 2);
            y = Arrays.copyOf(y, nodes * 2);
        }
        x[nodes] = px;
        y[nodes] = py;
        put(near, key(cx, cy), nodes);
        return nodes++;
    }

    private void seg(int a, int b, int id) {
        if (a == b || !pairs.add(a < b ? key(a, b) : key(b, a))) {
            return;
        }
        if (segs == from.length) {
            from = Arrays.copyOf(from, segs * 2);
            to = Arrays.copyOf(to, segs * 2);
            road = Arrays.copyOf(road, segs * 2);
        }
        from[segs] = a;
        to[segs] = b;
        road[segs] = id;
        place(segs++);
    }

    private void place(int s) {
        int x1 = (int) Math.floor((Math.min(x[from[s]], x[to[s]]) - 4) / CELL);
        int x2 = (int) Math.floor((Math.max(x[from[s]], x[to[s]]) + 4) / CELL);
        int y1 = (int) Math.floor((Math.min(y[from[s]], y[to[s]]) - 4) / CELL);
        int y2 = (int) Math.floor((Math.max(y[from[s]], y[to[s]]) + 4) / CELL);
        for (int i = x1; i <= x2; i++) {
            for (int j = y1; j <= y2; j++) {
                put(cells, key(i, j), s);
            }
        }
    }

    /** Puts node n into the middle of segment s. */
    private void split(int s, int n) {
        int b = to[s];
        int a = from[s];
        if (n == a || n == b) {
            return;
        }
        pairs.remove(a < b ? key(a, b) : key(b, a));
        if (pairs.add(a < n ? key(a, n) : key(n, a))) {
            to[s] = n;
        } else {
            to[s] = a;
        }
        seg(n, b, road[s]);
    }

    /** Joins what the map file may have lost by simplifying: road ends beside another road, and crossings without a common point. */
    void join() {
        int[] degree = new int[nodes];
        for (int s = 0; s < segs; s++) {
            degree[from[s]]++;
            degree[to[s]]++;
        }
        for (int e : ends) {
            if (degree[e] != 1) {
                continue;
            }
            int best = -1;
            float least = 4f;
            int[] c = cells.get(key((int) Math.floor(x[e] / CELL), (int) Math.floor(y[e] / CELL)));
            for (int k = 1; c != null && k <= c[0]; k++) {
                int s = c[k];
                if (from[s] == e || to[s] == e || from[s] == to[s]) {
                    continue;
                }
                float d = away(x[from[s]] - x[e], y[from[s]] - y[e], x[to[s]] - x[e], y[to[s]] - y[e]);
                if (d < least) {
                    least = d;
                    best = s;
                }
            }
            if (best >= 0) {
                int a = from[best];
                int b = to[best];
                if (Math.hypot(x[a] - x[e], y[a] - y[e]) < 4) {
                    seg(e, a, road[best]);
                } else if (Math.hypot(x[b] - x[e], y[b] - y[e]) < 4) {
                    seg(e, b, road[best]);
                } else {
                    split(best, e);
                }
                degree[e] = 3;
            }
        }
        for (Long k : new ArrayList<Long>(cells.keySet())) {
            for (int i = 1; i <= cells.get(k)[0]; i++) {
                for (int j = i + 1; j <= cells.get(k)[0]; j++) {
                    cross(cells.get(k)[i], cells.get(k)[j]);
                }
            }
        }
        int[] n = new int[nodes];
        for (int s = 0; s < segs; s++) {
            if (from[s] != to[s]) {
                n[from[s]]++;
                n[to[s]]++;
            }
        }
        out = new int[nodes][];
        by = new int[nodes][];
        for (int i = 0; i < nodes; i++) {
            out[i] = new int[n[i]];
            by[i] = new int[n[i]];
        }
        for (int s = 0; s < segs; s++) {
            int a = from[s];
            int b = to[s];
            if (a != b) {
                out[a][--n[a]] = b;
                by[a][n[a]] = road[s];
                out[b][--n[b]] = a;
                by[b][n[b]] = road[s];
            }
        }
        near.clear();
        pairs.clear();
    }

    private void cross(int s, int t) {
        int a = from[s];
        int b = to[s];
        int c = from[t];
        int d = to[t];
        if (a == b || c == d || a == c || a == d || b == c || b == d) {
            return;
        }
        float rx = x[b] - x[a];
        float ry = y[b] - y[a];
        float qx = x[d] - x[c];
        float qy = y[d] - y[c];
        float det = rx * qy - ry * qx;
        if (Math.abs(det) < 1e-3f) {
            return;
        }
        float u = ((x[c] - x[a]) * qy - (y[c] - y[a]) * qx) / det;
        float v = ((x[c] - x[a]) * ry - (y[c] - y[a]) * rx) / det;
        if (u <= 0 || u >= 1 || v <= 0 || v >= 1) {
            return;
        }
        int n = node(x[a] + u * rx, y[a] + u * ry);
        split(s, n);
        split(t, n);
    }

    int size() {
        return segs;
    }

    private static final class Step {
        double cost;
        float length;
        final int node;
        final Step before;
        final int road;
        /** For a told path: the next of its junctions, how much farther they lie than told, and where it turned first. */
        int next;
        float shift;
        Step bend;

        Step(int node, Step before, float length, double cost, int road) {
            this.node = node;
            this.before = before;
            this.length = length;
            this.cost = cost;
            this.road = road;
        }
    }

    /** Clockwise from north, in degrees. */
    private static float bearing(float dx, float dy) {
        return (float) Math.toDegrees(Math.atan2(dx, -dy));
    }

    private static float between(float a, float b) {
        return ((b - a) % 360 + 540) % 360 - 180;
    }

    /** The direction in which a step arrives, over its last metres. */
    private float arrives(Step s, float sx, float sy, float heading) {
        float ex = x[s.node];
        float ey = y[s.node];
        Step b = s.before;
        float px = sx;
        float py = sy;
        while (b != null) {
            px = x[b.node];
            py = y[b.node];
            if (Math.hypot(ex - px, ey - py) >= 14) {
                break;
            }
            b = b.before;
            if (b == null) {
                px = sx;
                py = sy;
            }
        }
        return Math.hypot(ex - px, ey - py) < 3 ? heading : bearing(ex - px, ey - py);
    }

    /** The direction of the road that leaves n towards m, over its first metres. */
    private float leaves(int n, int m) {
        float dx = x[m] - x[n];
        float dy = y[m] - y[n];
        int a = n;
        int b = m;
        for (int i = 0; i < 6 && Math.hypot(dx, dy) < 16; i++) {
            int next = straight(a, b, 60);
            if (next < 0) {
                break;
            }
            a = b;
            b = next;
            dx = x[b] - x[n];
            dy = y[b] - y[n];
        }
        return bearing(dx, dy);
    }

    private int straight(int a, int b, float most) {
        float in = bearing(x[b] - x[a], y[b] - y[a]);
        int best = -1;
        for (int c : out[b]) {
            float t = c == a ? 180 : Math.abs(between(in, bearing(x[c] - x[b], y[c] - y[b])));
            if (t < most) {
                most = t;
                best = c;
            }
        }
        return best;
    }

    /** How well a way out fits what the navigation says; above 9 it does not. */
    private static double fits(int want, float t, float rightmost, float leftmost, int ahead) {
        if (want >= 1000) {
            return 99;
        }
        int w = want > 180 ? want - 360 : want;
        int side = w < 0 ? -1 : 1;
        float s = t * side;
        if (Math.abs(w) < 15) {
            return 99;
        }
        if (Math.abs(w) <= 50) {
            if (s < -4 || s > 85 || ahead < 2 || Math.abs(t - (side > 0 ? rightmost : leftmost)) > 1) {
                return 99;
            }
            return s > 50 ? (s - 50) / 12 : 0;
        }
        float off = Math.abs(s - Math.abs(w));
        return s < 28 || off > 62 ? 99 : off * off / 900;
    }

    /** The roads under the car that run its way: the place on each, and the first node ahead. */
    private void starts(float cx, float cy, float heading, HashMap<Integer, float[]> begins, java.util.Collection<Step> open) {
        HashSet<Integer> looked = new HashSet<Integer>();
        for (int i = -1; i <= 1; i++) {
            for (int j = -1; j <= 1; j++) {
                int[] c = cells.get(key((int) Math.floor(cx / CELL) + i, (int) Math.floor(cy / CELL) + j));
                for (int k = 1; c != null && k <= c[0]; k++) {
                    int s = c[k];
                    if (from[s] == to[s] || !looked.add(s)) {
                        continue;
                    }
                    for (int way = 0; way < 2; way++) {
                        int a = way == 0 ? from[s] : to[s];
                        int b = way == 0 ? to[s] : from[s];
                        float dx = x[b] - x[a];
                        float dy = y[b] - y[a];
                        float l = dx * dx + dy * dy;
                        float t = Math.max(0, Math.min(1, ((cx - x[a]) * dx + (cy - y[a]) * dy) / l));
                        float px = x[a] + t * dx;
                        float py = y[a] + t * dy;
                        float d = (float) Math.hypot(px - cx, py - cy);
                        float turn = Math.abs(between(heading, bearing(dx, dy)));
                        if (d > 28 || turn > 50 || t >= 1) {
                            continue;
                        }
                        double cost = d * d / 90 + turn * turn / 500 + (kinds.get(road[s]) >= 6 ? 1.2 : 0);
                        Step first = new Step(b, null, (float) Math.sqrt(l) * (1 - t), cost, road[s]);
                        float[] was = begins.get(b);
                        if (was == null || was[2] > cost) {
                            begins.put(b, new float[]{px, py, (float) cost, a});
                            open.add(first);
                        }
                    }
                }
            }
        }
    }

    /** A junction of the told path is this far off its place on this map at most. */
    private static float slack(float gap, boolean first) {
        return first ? 24 + 0.03f * Math.max(0, gap) : 11 + 0.05f * Math.max(0, gap);
    }

    /**
     * The path that the navigation told, laid over the roads of this map: at[i] metres from the car it turns by turn[i] degrees; it is known up to
     * until metres. calm: what has to be added to at; sign: the junction that the guidance speaks of (-1: none). Null when it does not fit.
     */
    Line follow(float cx, float cy, float heading, float[] at, int[] turn, float until, float calm, int sign) {
        HashMap<Integer, float[]> begins = new HashMap<Integer, float[]>();
        PriorityQueue<Step> open = new PriorityQueue<Step>(64, new java.util.Comparator<Step>() {
            @Override
            public int compare(Step a, Step b) {
                return Float.compare(a.length, b.length);
            }
        });
        starts(cx, cy, heading, begins, open);
        int k0 = 0;
        while (k0 < at.length && at[k0] + calm < 3) {
            k0++;
        }
        for (Step s : open) {
            s.next = k0;
            s.shift = calm;
        }
        HashMap<Long, double[]> done = new HashMap<Long, double[]>();
        double[] low = new double[(int) (FAR / 50) + 4];
        Arrays.fill(low, 1e9);
        List<Step> whole = new ArrayList<Step>();
        int turns = 0;
        while (!open.isEmpty() && turns++ < 12000) {
            Step s = open.poll();
            int b = Math.min(low.length - 1, (int) (s.length / 50));
            double best = Math.min(low[b], b > 0 ? Math.min(low[b - 1], b > 1 ? low[b - 2] : 1e9) : 1e9);
            if (s.cost > best + 7) {
                continue;
            }
            low[b] = Math.min(low[b], s.cost);
            int was = s.before == null ? -1 : s.before.node;
            long k = key(s.node, was) * 31 + s.next;
            double[] d = done.get(k);
            if (d != null && (d[0] <= s.cost || d[1] > 3)) {
                continue;
            }
            done.put(k, new double[]{s.cost, d == null ? 1 : d[1] + 1});
            if (s.length >= until + s.shift || Math.hypot(x[s.node] - cx, y[s.node] - cy) > edge) {
                whole.add(s);
                continue;
            }
            float[] begin = begin(s, begins);
            float in = arrives(s, begin[0], begin[1], heading);
            int[] next = out[s.node];
            boolean junction = next.length > 2;
            for (int i = 0; i < next.length; i++) {
                int r = by[s.node][i];
                boolean back = next[i] == was;
                float t = back ? 180 : between(in, leaves(s.node, next[i]));
                float a = Math.abs(t);
                boolean same = names.get(r).length() > 0 && names.get(r).equals(names.get(s.road));
                double way = same || r == s.road ? 0 : 0.12 * Math.abs(kinds.get(r) - kinds.get(s.road)) + (kinds.get(r) >= 6 ? 0.4 : 0);
                if (!back && a <= (junction ? same ? 80 : 55 : 150)) {
                    // the navigation says nothing here
                    push(open, s, next[i], r, s.cost + way + (junction ? 0.3 + a * a / (same ? 2500 : 700) : 0), s.next, s.shift, s.bend, at, turn);
                }
                double skipped = 0;
                for (int q = s.next; q < at.length && q < s.next + 5; q++) {
                    float off = s.length - at[q] - s.shift;
                    float room = slack(q == k0 ? at[q] : at[q] - at[q - 1], q == k0 && calm == 0);
                    if (off < -2.6f * room) {
                        break;
                    }
                    float wrong = Math.abs(between(turn[q], t));
                    if (off <= 2.6f * room && wrong <= 48 && (junction || a >= 20) && (!back || Math.abs(turn[q]) > 150)) {
                        double cost = 0.5 * off * off / (room * room) + 0.5 * wrong * wrong / 400 + skipped;
                        push(open, s, next[i], r, s.cost + way * 0.5 + cost, q + 1, s.shift + 0.7f * off, s.bend == null && sign >= 0 && Math.abs(at[q] - at[sign]) < 30 && (q == sign || Math.abs(turn[q]) >= 25) ? s : s.bend, at, turn);
                    }
                    skipped += missed(turn[q]);
                }
            }
        }
        Step best = null;
        for (Step s : whole) {
            if (best == null || s.cost < best.cost) {
                best = s;
            }
        }
        if (best == null || best.cost > 5 + 0.75 * Math.max(0, best.next - k0)) {
            return null;
        }
        // another way that fits as well: only what both have in common is sure
        Step common = null;
        for (Step s : whole) {
            if (s != best && s.cost < best.cost + 0.8 && Math.hypot(x[s.node] - x[best.node], y[s.node] - y[best.node]) > 45) {
                HashSet<Step> mine = new HashSet<Step>();
                for (Step q = best; q != null; q = q.before) {
                    mine.add(q);
                }
                Step q = s;
                while (q != null && !mine.contains(q)) {
                    q = q.before;
                }
                if (q == null) {
                    return null;
                }
                common = common == null || q.length < common.length ? q : common;
            }
        }
        Step end = common == null ? best : common;
        Line line = new Line();
        line.cost = best.cost;
        line.stop = common != null;
        List<float[]> points = new ArrayList<float[]>();
        for (Step s = end; s != null; s = s.before) {
            if (s == best.bend) {
                line.turn = -2 - points.size();
            }
            points.add(0, new float[]{x[s.node], y[s.node]});
        }
        points.add(0, begin(end, begins));
        line.turn = line.turn < -1 ? points.size() - 1 + line.turn + 2 : -1;
        if (line.turn == points.size() - 1) {
            line.turn = -1;
        }
        if (common == null) {
            cut(points, until + best.shift);
        }
        if (cut(points, rest)) {
            line.stop = true;
        }
        line.sure = points.size() - 1;
        if (line.turn > 0) {
            // the white arrow ends some way behind the turn
            float gone = 0;
            for (int i = 1; i <= line.turn && i < points.size(); i++) {
                gone += (float) Math.hypot(points.get(i)[0] - points.get(i - 1)[0], points.get(i)[1] - points.get(i - 1)[1]);
            }
            line.tip = at(points, gone + leg);
            line.sure = points.size() - 1;
        }
        line.pack(points);
        return line;
    }

    private static double missed(int turn) {
        return Math.abs(turn) < 20 ? 0.4 : Math.abs(turn) < 35 ? 2 : 6.5;
    }

    private void push(PriorityQueue<Step> open, Step s, int to, int r, double cost, int next, float shift, Step bend, float[] at, int[] turn) {
        float l = s.length + (float) Math.hypot(x[to] - x[s.node], y[to] - y[s.node]);
        // told junctions that have gone by without a counterpart
        while (next < at.length && at[next] + shift < l - 2.6f * slack(next == 0 ? at[next] : at[next] - at[next - 1], false) - 14) {
            cost += missed(turn[next++]);
        }
        Step n = new Step(to, s, l, cost, r);
        n.next = next;
        n.shift = shift;
        n.bend = bend;
        open.add(n);
    }

    /**
     * cx, cy: the car; heading in degrees; metres to the turn (-1: only the road ahead); want: clockwise angle of the way out,
     * 1000/1001 a U-turn, others: no turn known; view: how far to draw at most; oldX/oldY: the turn found before, or NaN.
     */
    Line find(float cx, float cy, float heading, int metres, int want, float view, float oldX, float oldY) {
        PriorityQueue<Step> open = new PriorityQueue<Step>(64, new java.util.Comparator<Step>() {
            @Override
            public int compare(Step a, Step b) {
                return Double.compare(a.cost, b.cost);
            }
        });
        HashMap<Integer, float[]> begins = new HashMap<Integer, float[]>();
        starts(cx, cy, heading, begins, open);
        boolean known = metres >= 0 && (want >= 15 && want <= 345 || want == 1000 || want == 1001);
        boolean uturn = want == 1000 || want == 1001;
        float room = metres < 1000 ? Math.max(28, metres * 0.07f) : Math.max(120, metres * 0.07f);
        boolean seeks = known && metres - room < view && metres + room < radius * 1.6f;
        float most = seeks ? metres + room : view;
        Step best = null;
        int exit = -1;
        double least = 7;
        double second = 99;
        HashMap<Long, Integer> done = new HashMap<Long, Integer>();
        int turns = 0;
        while (!open.isEmpty() && turns++ < 9000) {
            Step s = open.poll();
            if (s.cost >= Math.min(7, least + SURE)) {
                break;
            }
            int was = s.before == null ? -1 : s.before.node;
            long k = key(s.node, was);
            Integer times = done.get(k);
            if (times != null && times >= (seeks ? 3 : 1)) {
                continue;
            }
            done.put(k, times == null ? 1 : times + 1);
            float[] begin = begin(s, begins);
            float in = arrives(s, begin[0], begin[1], heading);
            int[] next = out[s.node];
            float[] t = new float[next.length];
            int ahead = 0;
            float rightmost = -999;
            float leftmost = 999;
            for (int i = 0; i < next.length; i++) {
                t[i] = next[i] == was ? 180 : between(in, leaves(s.node, next[i]));
                if (Math.abs(t[i]) < 75 && next[i] != was) {
                    ahead++;
                    rightmost = Math.max(rightmost, t[i]);
                    leftmost = Math.min(leftmost, t[i]);
                }
            }
            boolean junction = next.length > 2;
            if (seeks && !uturn && junction && Math.abs(s.length - metres) <= room) {
                double off = (s.length - metres) / (metres < 1000 ? 9 + 0.02 * metres : 60);
                boolean old = Math.abs(x[s.node] - oldX) < 12 && Math.abs(y[s.node] - oldY) < 12;
                for (int i = 0; i < next.length; i++) {
                    if (next[i] == was) {
                        continue;
                    }
                    double all = s.cost + off * off + fits(want, t[i], rightmost, leftmost, ahead) + (kinds.get(by[s.node][i]) >= 6 ? 0.8 : 0) - (old ? 1.5 : 0);
                    boolean there = best != null && Math.hypot(x[best.node] - x[s.node], y[best.node] - y[s.node]) < 25;
                    if (all >= least && !there) {
                        second = Math.min(second, all);
                    }
                    if (all < least) {
                        second = there ? second : best == null ? second : least;
                        least = all;
                        best = s;
                        exit = next[i];
                    }
                }
            }
            if ((!seeks || uturn) && s.length >= (uturn && seeks ? metres : most)) {
                best = s;
                exit = -1;
                least = s.cost;
                break;
            }
            if (s.length > most) {
                continue;
            }
            for (int i = 0; i < next.length; i++) {
                float a = Math.abs(t[i]);
                boolean same = names.get(by[s.node][i]).length() > 0 && names.get(by[s.node][i]).equals(names.get(s.road));
                if (next[i] == was || junction && a > (same ? 95 : 62) || !junction && a > 150) {
                    continue;
                }
                double cost = 0;
                if (junction) {
                    cost = a * a / (same ? 2500 : 700) + (same || by[s.node][i] == s.road ? 0 : 0.25) + 0.12 * Math.abs(kinds.get(by[s.node][i]) - kinds.get(s.road));
                }
                float l = (float) Math.hypot(x[next[i]] - x[s.node], y[next[i]] - y[s.node]);
                open.add(new Step(next[i], s, s.length + l, s.cost + cost, by[s.node][i]));
            }
        }
        if (best == null || exit >= 0 && second < least + SURE) {
            return null;
        }
        List<float[]> points = new ArrayList<float[]>();
        for (Step s = best; s != null; s = s.before) {
            points.add(0, new float[]{x[s.node], y[s.node]});
        }
        points.add(0, begin(best, begins));
        Line line = new Line();
        line.cost = least;
        if (exit >= 0) {
            line.turn = points.size() - 1;
            line.sure = onward(points, best.node, exit, road(best.node, exit), leg, cx, cy);
        } else {
            float end = uturn && seeks ? metres : stopAt;
            float clear = unsure(best, view);
            if (edge <= 0) {
                boolean here = cut(points, uturn && seeks ? metres : Math.min(clear, stopAt));
                line.stop = here && !(uturn && seeks) && stopAt <= clear;
                line.sure = points.size() - 1;
            } else {
                line.sure = Math.min(at(points, Math.min(clear, best.length)), points.size() - 1);
                if (best.length < end) {
                    onward(points, best.before == null ? (int) begins.get(best.node)[3] : best.before.node, best.node, best.road, -1, cx, cy);
                }
                line.stop = cut(points, end) && !(uturn && seeks);
                line.sure = Math.min(line.sure, points.size() - 1);
            }
            if (uturn && seeks && points.size() > 1) {
                line.turn = points.size() - 1;
                back(line, points, want, cx, cy, best, begins);
            }
        }
        if (cut(points, rest)) {
            line.stop = true;
            line.sure = Math.min(line.sure, points.size() - 1);
            if (line.turn >= points.size() - 1) {
                line.turn = -1;
            }
        }
        line.pack(points);
        return line;
    }

    private int road(int a, int b) {
        for (int i = 0; i < out[a].length; i++) {
            if (out[a][i] == b) {
                return by[a][i];
            }
        }
        return 0;
    }

    /**
     * Goes on from a (the line's last point, or the one before it when leg is below 0) over b along the road, until the line is out of sight.
     * Returns the number of the point leg metres after a.
     */
    private int onward(List<float[]> points, int a, int b, int road, float leg, float cx, float cy) {
        float gone = 0;
        int sure = -1;
        HashSet<Integer> been = new HashSet<Integer>();
        boolean skip = leg < 0;
        while (b >= 0) {
            if (!skip) {
                float l = (float) Math.hypot(x[b] - x[a], y[b] - y[a]);
                if (sure < 0 && gone + l >= leg && leg > 0) {
                    float part = (leg - gone) / l;
                    points.add(new float[]{x[a] + part * (x[b] - x[a]), y[a] + part * (y[b] - y[a])});
                    sure = points.size() - 1;
                    if (edge <= 0) {
                        return sure;
                    }
                }
                points.add(new float[]{x[b], y[b]});
                gone += l;
                if ((sure >= 0 || leg < 0) && (Math.hypot(x[b] - cx, y[b] - cy) > edge || gone > edge * 2.5f)) {
                    break;
                }
            }
            skip = false;
            if (!been.add(b)) {
                break;
            }
            int n = -1;
            double least = 99;
            float in = bearing(x[b] - x[a], y[b] - y[a]);
            for (int i = 0; i < out[b].length; i++) {
                int c = out[b][i];
                if (c == a) {
                    continue;
                }
                int r = by[b][i];
                boolean same = names.get(r).length() > 0 && names.get(r).equals(names.get(road));
                float t = Math.abs(between(in, leaves(b, c)));
                if (t > (out[b].length < 3 ? 150 : same ? 95 : 62)) {
                    continue;
                }
                double cost = t * t / (same ? 2500 : 700) + (same || r == road ? 0 : 0.25) + 0.12 * Math.abs(kinds.get(r) - kinds.get(road));
                if (cost < least) {
                    least = cost;
                    n = i;
                }
            }
            a = b;
            if (n >= 0) {
                road = by[a][n];
                b = out[a][n];
            } else {
                b = -1;
            }
        }
        return sure < 0 ? points.size() - 1 : sure;
    }

    /** After a U-turn the line comes back beside itself, past the car and on along the road behind it. */
    private void back(Line line, List<float[]> points, int want, float cx, float cy, Step first, HashMap<Integer, float[]> begins) {
        while (first.before != null) {
            first = first.before;
        }
        List<float[]> way = new ArrayList<float[]>(points);
        java.util.Collections.reverse(way);
        int turn = way.size() - 1;
        if (edge > 0) {
            int behind = (int) begins.get(first.node)[3];
            way.add(new float[]{x[behind], y[behind]});
            onward(way, first.node, behind, first.road, -1, cx, cy);
        }
        float side = (want == 1000 ? 1 : -1) * Math.max(9, leg * 0.36f);
        float gone = 0;
        line.sure = -1;
        for (int i = 0; i < way.size(); i++) {
            float[] a = way.get(Math.max(0, i - 1));
            float[] b = way.get(i);
            float[] d = way.get(Math.min(way.size() - 1, i + 1));
            float dx = d[0] - a[0];
            float dy = d[1] - a[1];
            float l = (float) Math.hypot(dx, dy);
            float m = (float) Math.hypot(b[0] - a[0], b[1] - a[1]);
            if (l < 0.5f) {
                continue;
            }
            // on the way back the other lane lies on the side of the turn, seen from the way there
            float[] p = new float[]{b[0] - dy / l * side, b[1] + dx / l * side};
            if (line.sure < 0 && gone + m >= leg * 0.7f && i > 0) {
                float[] q = points.get(points.size() - 1);
                float t = Math.max(0, Math.min(1, (leg * 0.7f - gone) / Math.max(0.1f, m)));
                points.add(new float[]{q[0] + t * (p[0] - q[0]), q[1] + t * (p[1] - q[1])});
                line.sure = points.size() - 1;
                if (edge <= 0) {
                    return;
                }
            }
            gone += m;
            points.add(p);
        }
        if (line.sure < 0) {
            line.sure = points.size() - 1;
        }
    }

    /** The number of the point that lies length metres along; puts one there when there is none. */
    private static int at(List<float[]> p, float length) {
        float gone = 0;
        for (int i = 1; i < p.size(); i++) {
            float[] a = p.get(i - 1);
            float[] b = p.get(i);
            float l = (float) Math.hypot(b[0] - a[0], b[1] - a[1]);
            if (gone + l > length + 0.5f && l > 0) {
                float t = Math.max(0, (length - gone) / l);
                p.add(i, new float[]{a[0] + t * (b[0] - a[0]), a[1] + t * (b[1] - a[1])});
                return i;
            }
            gone += l;
        }
        return p.size() - 1;
    }

    /** Without a turn to aim at, the line ends where two ways ahead are about equally good. */
    private float unsure(Step last, float view) {
        float end = view;
        for (Step s = last; s != null && s.before != null; s = s.before) {
            int[] next = out[s.before.node];
            if (next.length < 3 || s.before.before == null) {
                continue;
            }
            float in = bearing(x[s.before.node] - x[s.before.before.node], y[s.before.node] - y[s.before.before.node]);
            float mine = Math.abs(between(in, leaves(s.before.node, s.node)));
            for (int i = 0; i < next.length; i++) {
                if (next[i] != s.node && next[i] != s.before.before.node && Math.abs(between(in, leaves(s.before.node, next[i]))) < Math.max(28, mine + 12)
                        && kinds.get(by[s.before.node][i]) <= kinds.get(s.road) + 1) {
                    end = Math.min(end, s.before.length);
                }
            }
        }
        return end;
    }

    private static float[] begin(Step s, HashMap<Integer, float[]> begins) {
        while (s.before != null) {
            s = s.before;
        }
        return begins.get(s.node);
    }

    /** True when there was something to cut off. */
    private static boolean cut(List<float[]> p, float length) {
        float gone = 0;
        for (int i = 1; i < p.size(); i++) {
            float[] a = p.get(i - 1);
            float[] b = p.get(i);
            float l = (float) Math.hypot(b[0] - a[0], b[1] - a[1]);
            if (gone + l >= length) {
                float t = l == 0 ? 0 : (length - gone) / l;
                p.set(i, new float[]{a[0] + t * (b[0] - a[0]), a[1] + t * (b[1] - a[1])});
                while (p.size() > i + 1) {
                    p.remove(p.size() - 1);
                }
                return true;
            }
            gone += l;
        }
        return false;
    }
}
