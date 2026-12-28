package greatnotes;

import java.util.Arrays;
import java.util.List;

public final class LaserStyle {
    private static final List<Integer> COLORS = Arrays.asList(
            0xffe10d00, 0xff6f1bee, 0xff0177ff, 0xff0038ff, 0xffee145a, 0xffff8e19,
            0xffe9cc20, 0xff21be52, 0xff39dada, 0xff0f1416, 0xffacacae, 0xffffffff);
    private static boolean line = true;
    private static int color = COLORS.get(0);

    public static List<Integer> palette() { return COLORS; }
    public static boolean line() { return line; }
    public static int color() { return color; }
    public static void setLine(boolean value) { line = value; }
    public static void setColor(int value) { color = value; }
}
