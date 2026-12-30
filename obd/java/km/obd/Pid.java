package km.obd;

/** The values of service 01 as SAE J1979 has them. */
final class Pid {
    private Pid() {
    }

    static int word(int[] b, int at) {
        return b[at] << 8 | b[at + 1];
    }

    static double value(int pid, int[] b) {
        if (b == null || b.length == 0) {
            return Double.NaN;
        }
        double a = b[0];
        switch (pid) {
            case 0x04: case 0x11: case 0x2C: case 0x2E: case 0x2F: case 0x45: case 0x47: case 0x49: case 0x4A: case 0x4C: case 0x5B:
                return a * 100 / 255;
            case 0x05: case 0x0F: case 0x46:
                return a - 40;
            case 0x06: case 0x07:
                return a * 100 / 128 - 100;
            case 0x0B: case 0x0D: case 0x30: case 0x33:
                return a;
            case 0x0E:
                return a / 2 - 64;
            case 0x62:
                return a - 125;
            default:
                break;
        }
        if (b.length < 2) {
            return Double.NaN;
        }
        double w = word(b, 0);
        switch (pid) {
            case 0x0C:
                return w / 4;
            case 0x10:
                return w / 100;
            case 0x23:
                return w * 10;
            case 0x3C:
                return w / 10 - 40;
            case 0x42:
                return w / 1000;
            case 0x67:
                return b[1] - 40;
            case 0x9D:
                // grams a second to litres an hour, petrol of 745 g/l
                return w / 50 * 3600 / 745;
            case 0x1F: case 0x21: case 0x31: case 0x63:
                return w;
            default:
                return Double.NaN;
        }
    }
}
