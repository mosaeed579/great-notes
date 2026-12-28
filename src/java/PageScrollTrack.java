package personal;

import android.content.res.Resources;
import android.view.View;

public final class PageScrollTrack {
    private static final int MAIN_THICKNESS = 0x7f060336;
    private static final int NOTE_THICKNESS = 0x7f060462;

    private PageScrollTrack() {}

    public static int verticalRightMargin(View pdf, boolean note, int thumbPadding, float density, float inset) {
        Resources resources = pdf.getResources();
        float main = resources.getDimension(MAIN_THICKNESS);
        float thumb = note ? resources.getDimension(NOTE_THICKNESS) : main;
        int thumbWidth = (int) (thumb + 2 * thumbPadding * density);
        return centeredRightMargin(thumbWidth, (int) main, (int) density, inset);
    }

    static int centeredRightMargin(int thumbWidth, int trackContainerWidth, int trackWidth, float inset) {
        // LinearLayout centers the one-pixel-or-wider track within its history column using integer division.
        float trackCenter = (trackContainerWidth - trackWidth) / 2 + trackWidth / 2f;
        return Math.round(inset + thumbWidth / 2f - (trackContainerWidth - trackCenter));
    }
}
