package com.flexcil.flexcilnote.writingView.writingContent.popupnote;

import android.content.Context;
import android.widget.FrameLayout;

public class PopupNoteContainerLayout extends FrameLayout {
    public PopupNoteContainerLayout(Context context) { super(context); }
    public boolean getSplitPopupMode() { return true; }
}
