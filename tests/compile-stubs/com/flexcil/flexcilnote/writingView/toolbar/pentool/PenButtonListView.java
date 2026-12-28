package com.flexcil.flexcilnote.writingView.toolbar.pentool;

public abstract class PenButtonListView extends android.widget.FrameLayout {
    public PenButtonListView(android.content.Context context) { super(context); }
    public native void refreshPersonalPenCount();
}
