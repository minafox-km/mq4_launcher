package km.mq4.side.svc;

import java.io.File;
import java.io.FileInputStream;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** The 2D map's nearness from the file that the home launcher shares, 10 more when the 2D map stays during guidance, 20 when the way keeps its red, 40 for the split way; -1 when it says nothing. */
final class KmNear {
    private KmNear() {
    }

    static int zoom() {
        return zoom(new File("/data/data/com.gen5w.launcher/files/km_share.xml"));
    }

    static int zoom(File f) {
        try {
            if (!f.isFile() || f.length() > 65536) {
                return -1;
            }
            byte[] b = new byte[(int) f.length()];
            int n = 0;
            FileInputStream in = new FileInputStream(f);
            try {
                for (int r; n < b.length && (r = in.read(b, n, b.length - n)) > 0; ) {
                    n += r;
                }
            } finally {
                in.close();
            }
            String s = new String(b, 0, n, "UTF-8");
            Matcher m = Pattern.compile("name=\"map_zoom\" value=\"([0-2])\"").matcher(s);
            if (!m.find()) {
                return -1;
            }
            int n1 = m.group(1).charAt(0) - '0' + (s.contains("name=\"map_guide\" value=\"0\"") ? 10 : 0);
            m = Pattern.compile("name=\"map_paint\" value=\"([0-3])\"").matcher(s);
            return m.find() ? n1 + (m.group(1).charAt(0) - '0') * 20 : n1;
        } catch (Throwable t) {
            return -1;
        }
    }
}
