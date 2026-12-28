package personal;

import android.app.Dialog;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import com.flexcil.flexcilnote.xiaomi.XiaomiAddPageActivity;
import com.flexcil.flexcilnote.xiaomi.XiaomiDocumentEngine;
import com.flexcil.flexcilnote.xiaomi.XiaomiTemplatesActivity;
import java.io.File;
import java.io.FileOutputStream;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;
import org.robolectric.shadows.ShadowDialog;
import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(manifest = Config.NONE, sdk = 34)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class PageLayoutVisualTest {
    public static final class LocalizedPreview extends PreviewActivity {
        @Override protected void attachBaseContext(android.content.Context base) {
            super.attachBaseContext(AppLanguage.localize(base));
        }
    }

    @Test public void arabicSettingsSwitchUsesTranslatedLabelAndBothStates() {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w820dp-h980dp-port-night-mdpi");
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout settings = new android.widget.LinearLayout(a);
        TextView heading = new TextView(a);
        heading.setText("Status Bar");
        settings.addView(heading);
        android.widget.Switch toggle = new android.widget.Switch(a);
        toggle.setContentDescription("Status Bar");
        toggle.setTextOn("ON");
        toggle.setTextOff("OFF");
        toggle.setShowText(true);
        settings.addView(toggle);
        int[] changes = {0};
        toggle.setOnCheckedChangeListener((button, checked) -> changes[0]++);
        ControlText.bindSettings(settings);
        ControlText.bindSettings(settings);
        assertEquals(a.getString(0x7f12049e), heading.getText().toString());
        assertEquals(a.getString(0x7f12049e), toggle.getContentDescription().toString());
        assertEquals("تشغيل", toggle.getTextOn().toString());
        assertEquals("إيقاف", toggle.getTextOff().toString());
        android.view.accessibility.AccessibilityNodeInfo before = android.view.accessibility.AccessibilityNodeInfo.obtain(toggle);
        assertNotNull(toggle.getAccessibilityDelegate());
        toggle.getAccessibilityDelegate().onInitializeAccessibilityNodeInfo(toggle, before);
        assertEquals("إيقاف", before.getStateDescription());
        assertEquals(0, changes[0]);
        toggle.setChecked(true);
        android.view.accessibility.AccessibilityNodeInfo after = android.view.accessibility.AccessibilityNodeInfo.obtain(toggle);
        toggle.getAccessibilityDelegate().onInitializeAccessibilityNodeInfo(toggle, after);
        assertEquals("تشغيل", after.getStateDescription());
        assertEquals(1, changes[0]);
        assertTrue(toggle.getShowText());
        assertEquals("تشغيل", a.getString(0x7f120007));
        assertEquals("إيقاف", a.getString(0x7f120006));
    }

    @Test public void settingsTextRespectsEnglishSelectionAndCustomStateLabels() {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w820dp-h980dp-port-notnight-mdpi");
        android.content.Context device = RuntimeEnvironment.getApplication().getBaseContext();
        android.content.SharedPreferences preferences = device.getSharedPreferences(ThemeMode.PREFERENCES, 0);
        try {
            preferences.edit().putInt("language", 2).commit();
            LocalizedPreview a = Robolectric.buildActivity(LocalizedPreview.class).setup().get();
            android.widget.Switch option = FlexcilPanels.toggle(a, "Status Bar", false);
            assertEquals("Status Bar", option.getText().toString());
            assertEquals("ON", option.getTextOn().toString());
            assertEquals("OFF", option.getTextOff().toString());
            option.setTextOn("Full width");
            option.setTextOff("Fit page");
            ControlText.bindSettings(option);
            assertEquals("Full width", option.getTextOn().toString());
            assertEquals("Fit page", option.getTextOff().toString());
        } finally {
            preferences.edit().remove("language").commit();
        }
    }

    @Test public void englishAppOnArabicTabletKeepsTextDirectionAndTabletMetrics() {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w900dp-h660dp-land-night-xhdpi");
        android.content.Context device = RuntimeEnvironment.getApplication().getBaseContext();
        android.content.SharedPreferences appearance = device.getSharedPreferences(ThemeMode.PREFERENCES, 0);
        java.util.Locale original = java.util.Locale.getDefault();
        try {
            java.util.Locale.setDefault(java.util.Locale.forLanguageTag("ar-EG"));
            appearance.edit().putInt("language", 2).commit();
            AppLanguage.refreshApplication(device);
            LocalizedPreview a = Robolectric.buildActivity(LocalizedPreview.class).setup().get();
            assertEquals("Documents", a.getString(0x7f12016d));
            assertEquals("en", AppLanguage.locale(a).getLanguage());
            assertEquals(View.LAYOUT_DIRECTION_LTR, AppLanguage.direction(a));
            assertEquals("en", AppLanguage.applicationResources(device).getConfiguration().getLocales().get(0).getLanguage());
            assertEquals("ar", AppLanguage.locale(device).getLanguage());
            assertEquals("ar", java.util.Locale.getDefault().getLanguage());
            android.content.res.Configuration config = a.getResources().getConfiguration();
            android.content.res.Configuration deviceConfig = device.getResources().getConfiguration();
            assertEquals(deviceConfig.orientation, config.orientation);
            assertEquals(deviceConfig.screenWidthDp, config.screenWidthDp);
            assertEquals(deviceConfig.densityDpi, config.densityDpi);
            assertEquals(deviceConfig.uiMode, config.uiMode);
            StylusSettings.install(a);
            ViewGroup content = a.findViewById(android.R.id.content);
            assertEquals(View.LAYOUT_DIRECTION_LTR, content.getChildAt(0).getLayoutDirection());
            ViewGroup shell = (ViewGroup) content.getChildAt(0);
            shell.measure(View.MeasureSpec.makeMeasureSpec(900, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(660, View.MeasureSpec.EXACTLY));
            shell.layout(0, 0, 900, 660);
            ViewGroup header = (ViewGroup) shell.getChildAt(0);
            assertTrue(header.getChildAt(0).getLeft() < header.getChildAt(1).getLeft());
            assertNotNull(find(content, "Stylus settings"));
            assertEquals("650 ms", StylusSettings.formatHoldDelay(a, 650));
        } finally {
            appearance.edit().remove("language").commit();
            AppLanguage.refreshApplication(device);
            java.util.Locale.setDefault(original);
        }
    }

    @Test public void arabicAppSwitchesBackToSystemWithoutChangingTheme() {
        RuntimeEnvironment.setQualifiers("en-rUS-ldltr-w850dp-h1130dp-port-notnight-mdpi");
        android.content.Context device = RuntimeEnvironment.getApplication().getBaseContext();
        android.content.SharedPreferences appearance = device.getSharedPreferences(ThemeMode.PREFERENCES, 0);
        try {
            appearance.edit().putInt("language", 0).commit();
            int originalRevision = ThemeMode.appearanceRevision(device);
            appearance.edit().putInt("language", 1).commit();
            assertNotEquals(originalRevision, ThemeMode.appearanceRevision(device));
            AppLanguage.refreshApplication(device);
            LocalizedPreview a = Robolectric.buildActivity(LocalizedPreview.class).setup().get();
            assertEquals("المستندات", a.getString(0x7f12016d));
            assertEquals(View.LAYOUT_DIRECTION_RTL, AppLanguage.direction(a));
            assertEquals("ar", AppLanguage.applicationResources(device).getConfiguration().getLocales().get(0).getLanguage());
            StylusSettings.install(a);
            ViewGroup content = a.findViewById(android.R.id.content);
            assertEquals(View.LAYOUT_DIRECTION_RTL, content.getChildAt(0).getLayoutDirection());
            ViewGroup shell = (ViewGroup) content.getChildAt(0);
            shell.measure(View.MeasureSpec.makeMeasureSpec(900, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(660, View.MeasureSpec.EXACTLY));
            shell.layout(0, 0, 900, 660);
            ViewGroup header = (ViewGroup) shell.getChildAt(0);
            assertTrue(header.getChildAt(0).getLeft() > header.getChildAt(1).getLeft());
            assertNotNull(find(content, "إعدادات القلم"));
            assertTrue(StylusSettings.formatHoldDelay(a, 650).endsWith("مللي ثانية"));
            appearance.edit().putInt("language", 0).commit();
            AppLanguage.refreshApplication(device);
            assertEquals(originalRevision, ThemeMode.appearanceRevision(device));
            assertSame(device.getResources(), AppLanguage.applicationResources(device));
            LocalizedPreview restored = Robolectric.buildActivity(LocalizedPreview.class).setup().get();
            assertEquals("Documents", restored.getString(0x7f12016d));
            assertEquals(View.LAYOUT_DIRECTION_LTR, AppLanguage.direction(restored));
        } finally {
            appearance.edit().remove("language").commit();
            AppLanguage.refreshApplication(device);
        }
    }

    @Test public void runtimeConnectionToastIsQuietAndLocalFailureStillShows() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        org.robolectric.shadows.ShadowToast.reset();
        NetworkNotices.makeToast(a, a.getText(0x7f12018e), android.widget.Toast.LENGTH_SHORT).show();
        assertNull(org.robolectric.shadows.ShadowToast.getTextOfLatestToast());
        NetworkNotices.makeToast(a, "The document cannot be opened.", android.widget.Toast.LENGTH_SHORT).show();
        assertEquals("The document cannot be opened.", org.robolectric.shadows.ShadowToast.getTextOfLatestToast());
    }

    @Test public void popupMatchingUsesTheMessageFieldAndLocalizedText() {
        RuntimeEnvironment.setQualifiers("fr-rFR-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout dialog = new android.widget.LinearLayout(a);
        TextView text = new TextView(a);
        dialog.addView(text);
        text.setText(a.getText(0x7f12018e));
        assertFalse(NetworkNotices.isConnectionPopup(dialog));
        text.setId(0x7f08040d);
        assertTrue(NetworkNotices.isConnectionPopup(dialog));
        text.setText("Please check your network connection and try again");
        assertTrue(NetworkNotices.isConnectionPopup(dialog));
        text.setText("Backup failed. Please check your network connection and try again.");
        assertFalse(NetworkNotices.isConnectionPopup(dialog));
    }

    @Test public void legacyOffersAreHiddenOnBindAndRebind() {
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        GreatNotesBranding.hideOffer(null);
        for (int id : new int[]{0x7f080190,0x7f08073b,0x7f0801ce,0x7f080741,0x7f080331,
                0x7f080660,0x7f080661,0x7f080662,0x7f0802ed,0x7f080334,0x7f080337,0x7f0802f5}) {
            View offer = new View(a);
            offer.setId(id);
            for (int pass = 0; pass < 2; pass++) {
                offer.setVisibility(View.VISIBLE);
                GreatNotesBranding.hideOffer(offer);
                assertEquals(View.GONE, offer.getVisibility());
            }
        }
    }

    @Test public void localBackupRestoreRecordingAndDeleteAreUnaffected() {
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        for (int id : new int[]{View.NO_ID,0x7f0801b3,0x7f080270,0x7f080274,0x7f080080,
                0x7f0801ac,0x7f08018f,0x7f08025b,0x7f0801cc}) {
            View v = new View(a);
            v.setId(id);
            for (int state : new int[]{View.VISIBLE, View.INVISIBLE, View.GONE}) {
                v.setVisibility(state);
                GreatNotesBranding.hideOffer(v);
                assertEquals(state, v.getVisibility());
            }
        }
    }

    @Test public void webViewerRowAndBadgeBothDisappear() {
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout group = new android.widget.LinearLayout(a);
        for (int id : new int[]{0x7f080883,0x7f080764,0x7f0801b3}) {
            View child = new View(a);
            child.setId(id);
            group.addView(child);
        }
        GreatNotesBranding.trimExperiments(group);
        assertEquals(View.GONE, group.getChildAt(0).getVisibility());
        assertEquals(View.GONE, group.getChildAt(1).getVisibility());
        assertEquals(View.VISIBLE, group.getChildAt(2).getVisibility());
    }

    @Test public void addPagePortraitAndLandscape() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w720dp-h980dp-port-notnight-mdpi");
        XiaomiAddPageActivity activity = Robolectric.buildActivity(XiaomiAddPageActivity.class).setup().get();
        View root = activity.findViewById(android.R.id.content);
        render(root, 720, 980, "add-portrait-light");
        for (String tag : new String[]{"xiaomi_pos_before", "xiaomi_pos_after", "xiaomi_pos_last"}) {
            TextView selected = root.findViewWithTag(tag);
            assertTrue(selected.getMeasuredWidth() > selected.getPaddingLeft() + selected.getPaddingRight());
            assertTrue(selected.getLayout().getLineCount() < 4);
            assertEquals(0, selected.getLayout().getEllipsisCount(selected.getLayout().getLineCount() - 1));
        }
        root.findViewWithTag("xiaomi_pos_last").performClick();
        assertEquals(2, activity.position);
        ViewGroup row = root.findViewWithTag("xiaomi_recent_row");
        row.getChildAt(0).performClick();
        assertNotNull(activity.picked);
        find(root, "Close").performClick();
        assertTrue(activity.isFinishing());

        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w940dp-h650dp-land-night-mdpi");
        XiaomiAddPageActivity rtl = Robolectric.buildActivity(XiaomiAddPageActivity.class).setup().get();
        render(rtl.findViewById(android.R.id.content), 940, 650, "add-landscape-dark-ar");
        assertEquals("إغلاق", find(rtl.findViewById(android.R.id.content), "إغلاق").getContentDescription().toString());
    }

    @Test public void launchWindowUsesTheLibrarySurfaceInBothThemes() {
        assertStartingSurface("en-rUS-w800dp-h900dp-port-notnight-mdpi", 0xffffffff);
        assertStartingSurface("en-rUS-w800dp-h900dp-port-night-mdpi", 0xff202020);
    }

    private static void assertStartingSurface(String qualifiers, int expected) {
        RuntimeEnvironment.setQualifiers(qualifiers);
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.res.Resources resources = activity.getResources();
        android.content.res.Resources.Theme theme = resources.newTheme();
        theme.applyStyle(0x7f1301d7, true);
        android.content.res.TypedArray attributes = theme.obtainStyledAttributes(
                new int[]{android.R.attr.windowBackground, android.R.attr.windowSplashScreenBackground});
        try {
            assertEquals(expected, resources.getColor(0x7f05006b, theme));
            assertEquals(expected, attributes.getColor(0, 0));
            assertEquals(expected, attributes.getColor(1, 0));
        } finally {
            attributes.recycle();
        }
    }

    @Test public void rustBatchesDotsWithoutChangingTheirPositions() {
        org.junit.Assume.assumeTrue(System.getProperty("java.library.path").contains("/paper/host"));
        Bitmap bitmap = Bitmap.createBitmap(400, 400, Bitmap.Config.ARGB_8888);
        int[] draws = {0};
        int[] points = {0};
        Canvas canvas = new Canvas(bitmap) {
            @Override public boolean isHardwareAccelerated() { return true; }

            @Override public void drawPoints(float[] values, int offset, int count, android.graphics.Paint paint) {
                draws[0]++;
                for (int i = offset; i < offset + count; i += 2) {
                    int index = points[0]++;
                    assertEquals(8f * (index % 49 + 1), values[i], 0f);
                    assertEquals(8f * (index / 49 + 1), values[i + 1], 0f);
                }
                assertEquals(android.graphics.Paint.Cap.ROUND, paint.getStrokeCap());
                assertEquals(1.8f, paint.getStrokeWidth(), 0.01f);
                super.drawPoints(values, offset, count, paint);
            }
        };
        android.graphics.Paint paint = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
        paint.setStrokeWidth(2f);
        assertTrue(PaperDots.tryDrawPreview(canvas, 400f, 400f, 8f, paint));
        assertEquals(2, draws[0]);
        assertEquals(2401, points[0]);
        assertNotEquals(0, bitmap.getPixel(8, 8));
        assertEquals(0, bitmap.getPixel(12, 12));
        assertEquals(android.graphics.Paint.Cap.BUTT, paint.getStrokeCap());
        assertEquals(2f, paint.getStrokeWidth(), 0.01f);
        assertFalse(PaperDots.tryDrawPreview(new Canvas(bitmap), 400f, 400f, 8f, paint));
    }

    @Test public void launcherStartsWithACleanIntentAndPdfOpenKeepsItsData() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        String pkg = activity.getPackageName();
        android.content.ComponentName alias = new android.content.ComponentName(pkg, pkg + ".launcher.Sand");
        android.net.Uri file = android.net.Uri.parse("content://documents/one");
        Intent incoming = new Intent(Intent.ACTION_VIEW).setComponent(alias).setData(file)
                .putExtra("openeditnote", true).setFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        activity.setIntent(incoming);
        assertTrue(LaunchIntent.prepare(activity));
        Intent cleaned = activity.getIntent();
        assertEquals(Intent.ACTION_MAIN, cleaned.getAction());
        assertTrue(cleaned.hasCategory(Intent.CATEGORY_LAUNCHER));
        assertEquals(Intent.FLAG_ACTIVITY_NEW_TASK, cleaned.getFlags());
        assertEquals(alias, cleaned.getComponent());
        assertNull(cleaned.getData());
        assertNull(cleaned.getExtras());

        Intent document = new Intent(Intent.ACTION_VIEW).setData(file)
                .setComponent(new android.content.ComponentName(pkg, pkg + ".MainActivity"));
        activity.setIntent(document);
        assertFalse(LaunchIntent.prepare(activity));
        assertSame(document, activity.getIntent());
        assertEquals(file, activity.getIntent().getData());
    }

    @Test public void rustBatchesGridAndRuledPaperAndKeepsSoftwareCanvasFallback() {
        org.junit.Assume.assumeTrue(System.getProperty("java.library.path").contains("/paper/host"));
        java.util.List<float[]> batches = new java.util.ArrayList<>();
        Canvas canvas = new Canvas() {
            @Override public boolean isHardwareAccelerated() { return true; }

            @Override public void drawLines(float[] values, int offset, int count, android.graphics.Paint paint) {
                batches.add(java.util.Arrays.copyOfRange(values, offset, offset + count));
            }
        };
        android.graphics.Paint paint = new android.graphics.Paint();
        assertTrue(PaperDots.tryDrawLines(canvas, 800f, 960f, 2, 8f, paint));
        assertEquals(1, batches.size());
        float[] grid = batches.get(0);
        assertEquals(218 * 4, grid.length);
        assertArrayEquals(new float[]{8f, 0f, 8f, 960f}, java.util.Arrays.copyOfRange(grid, 0, 4), 0f);
        assertArrayEquals(new float[]{0f, 952f, 800f, 952f},
                java.util.Arrays.copyOfRange(grid, grid.length - 4, grid.length), 0f);
        assertTrue(PaperDots.tryDrawLines(canvas, 180f, 243f, 1, 12f, paint));
        assertTrue(PaperDots.tryDrawLines(canvas, 180f, 243f, 4, 12f, paint));
        assertArrayEquals(batches.get(1), batches.get(2), 0f);
        assertTrue(PaperDots.tryDrawLines(canvas, 180f, 250f, 5, 10f, paint));
        assertArrayEquals(new float[]{0f, 30f, 180f, 30f},
                java.util.Arrays.copyOfRange(batches.get(3), 0, 4), 0.001f);
        assertFalse(PaperDots.tryDrawLines(new Canvas(), 800f, 960f, 2, 8f, paint));
        assertFalse(PaperDots.tryDrawLines(canvas, 10_000f, 10_000f, 2, 4f, paint));
        assertEquals(4, batches.size());
    }

    @Test public void reusesPdfTemplateThumbnailAndRendersAgainIfTheFileChanges() throws Exception {
        File template = File.createTempFile("gn-paper-sample", ".pdf");
        try {
            XiaomiAddPageActivity.testThumbnailPath = template.getAbsolutePath();
            XiaomiAddPageActivity.testThumbnailRenders = 0;
            Bitmap first = PaperSample.loadTemplateThumbnail(template.getAbsolutePath());
            assertNotNull(first);
            assertSame(first, PaperSample.loadTemplateThumbnail(template.getAbsolutePath()));
            assertEquals(1, XiaomiAddPageActivity.testThumbnailRenders);
            try (FileOutputStream change = new FileOutputStream(template)) {
                change.write(1);
            }
            assertNotSame(first, PaperSample.loadTemplateThumbnail(template.getAbsolutePath()));
            assertEquals(2, XiaomiAddPageActivity.testThumbnailRenders);
        } finally {
            XiaomiAddPageActivity.testThumbnailPath = null;
            template.delete();
        }
    }

    @Test public void selectedPaperCommitsFromFooter() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        Intent replace = new Intent().putExtra("replaceMode", true).putExtra("curPageIdx", 0);
        XiaomiTemplatesActivity activity = Robolectric.buildActivity(XiaomiTemplatesActivity.class, replace).setup().get();
        View root = activity.findViewById(android.R.id.content);
        View action = find(root, "Apply");
        assertFalse(action.isEnabled());
        find(root, "Thin line").performClick();
        assertTrue(action.isEnabled());
        render(root, 800, 950, "paper-portrait-light");
        action.performClick();
        assertEquals("thin_line", XiaomiDocumentEngine.replacement.optString("id"));
        assertTrue(activity.isFinishing());
    }

    @Test public void marginsShowsStylesAndFixedActions() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w955dp-h654dp-land-notnight-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        View anchor = new View(activity);
        activity.setContentView(anchor);
        PageMarginPanel.open(anchor);
        Dialog dialog = ShadowDialog.getLatestDialog();
        assertNotNull(dialog);
        View window = dialog.getWindow().getDecorView();
        View item = find(window, "Dotted");
        assertNotNull(item);
        item.performClick();
        assertTrue(item.isSelected());
        render(window, 790, 540, "margin-landscape-light");
        assertNotNull(find(window, "Apply"));
    }

    @Test public void toolbarSharesRecordingBackgroundAndKeepsNativeUndo() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w760dp-h990dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout toolbar = new android.widget.LinearLayout(activity);
        toolbar.setId(0x7f080780);
        android.widget.LinearLayout start = new android.widget.LinearLayout(activity);
        start.setId(0x7f080738);
        android.widget.ImageButton undo = new android.widget.ImageButton(activity);
        undo.setId(0x7f080725);
        undo.setImageResource(0x7f07050c);
        start.addView(undo);
        android.widget.ImageButton redo = new android.widget.ImageButton(activity);
        redo.setId(0x7f080722);
        redo.setImageResource(0x7f0704eb);
        redo.setVisibility(View.GONE);
        start.addView(redo);
        toolbar.addView(start);
        android.widget.LinearLayout end = new android.widget.LinearLayout(activity);
        end.setId(0x7f080739);
        end.setVisibility(View.GONE);
        toolbar.addView(end);
        android.widget.LinearLayout right = new android.widget.LinearLayout(activity);
        right.setId(0x7f080734);
        toolbar.addView(right);
        android.widget.LinearLayout recorder = new android.widget.LinearLayout(activity);
        recorder.setPadding(4,0,4,0);
        recorder.addView(new View(activity), new android.widget.LinearLayout.LayoutParams(35, 40));
        View menu = new View(activity);
        menu.setId(0x7f0804d0);
        menu.setVisibility(View.INVISIBLE);
        recorder.addView(menu, new android.widget.LinearLayout.LayoutParams(20, 40));
        recorder.setId(0x7f0805aa);
        recorder.setBackgroundResource(0x7f07015c);
        recorder.setVisibility(View.GONE);
        right.addView(recorder);
        activity.setContentView(toolbar);
        ToolbarShortcuts.refreshToolbar(toolbar);
        start.setVisibility(View.GONE);
        ToolbarShortcuts.refreshToolbar(toolbar);
        assertEquals(View.VISIBLE, start.getVisibility());
        assertEquals(View.GONE, end.getVisibility());
        assertSame(start, undo.getParent());
        assertSame(start, redo.getParent());
        assertEquals(View.VISIBLE, redo.getVisibility());
        assertTrue(start.getBackground() instanceof android.graphics.drawable.InsetDrawable);
        assertEquals(2, start.getPaddingTop());
        assertEquals(2, start.getPaddingBottom());
        assertEquals(0xffffffff, undo.getImageTintList().getDefaultColor());
        assertEquals(0xffffffff, redo.getImageTintList().getDefaultColor());
        assertNull(toolbar.findViewWithTag("personal_compact_undo"));
        assertEquals(View.VISIBLE, recorder.getVisibility());
        View add = toolbar.findViewWithTag("xiaomi_tb_add_page");
        View margin = toolbar.findViewWithTag("xiaomi_tb_page_margin");
        ViewGroup group = toolbar.findViewWithTag("personal_recording_page_group");
        assertSame(group, add.getParent());
        assertSame(group, margin.getParent());
        assertSame(group, recorder.getParent());
        assertSame(right, group.getParent());
        assertNotNull(group.getBackground());
        assertEquals(0, group.indexOfChild(add));
        assertEquals(1, group.indexOfChild(margin));
        assertEquals(2, group.indexOfChild(recorder));
        assertEquals(0, recorder.getPaddingStart());
        assertEquals(4, group.getPaddingStart());
        assertEquals(30, add.getLayoutParams().width);
        assertEquals(0, menu.getLayoutParams().width);
        menu.setVisibility(View.VISIBLE);
        ToolbarShortcuts.updateRecordingWidth(recorder);
        assertEquals(20, menu.getLayoutParams().width);
        menu.setVisibility(View.INVISIBLE);
        ToolbarShortcuts.updateRecordingWidth(recorder);
        assertEquals(0, menu.getLayoutParams().width);

        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.compact = false;
        start.setVisibility(View.GONE);
        ToolbarShortcuts.refreshToolbar(toolbar);
        assertEquals(View.VISIBLE, start.getVisibility());
        assertEquals(View.VISIBLE, undo.getVisibility());
        assertEquals(View.VISIBLE, redo.getVisibility());
        assertEquals(20, menu.getLayoutParams().width);
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.compact = true;
    }

    @Test public void recordingIconsToggleIndependentlyAndStopRemainsVisible() {
        RuntimeEnvironment.setQualifiers("en-rUS-w760dp-h990dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences preferences = activity.getSharedPreferences("personal_toolbar", 0);
        preferences.edit().clear().putBoolean("add", false).putBoolean("margin", false).commit();
        android.widget.LinearLayout root = new android.widget.LinearLayout(activity);
        android.widget.LinearLayout toolbar = new android.widget.LinearLayout(activity);
        toolbar.setId(0x7f080780);
        root.addView(toolbar);
        android.widget.LinearLayout right = new android.widget.LinearLayout(activity);
        right.setId(0x7f080734);
        toolbar.addView(right);

        android.widget.LinearLayout recorder = new android.widget.LinearLayout(activity);
        recorder.setId(0x7f0805aa);
        right.addView(recorder);
        android.widget.FrameLayout slot = new android.widget.FrameLayout(activity);
        recorder.addView(slot, new android.widget.LinearLayout.LayoutParams(35, 40));
        android.widget.LinearLayout micControls = new android.widget.LinearLayout(activity);
        slot.addView(micControls);
        android.widget.ImageView microphone = new android.widget.ImageView(activity);
        microphone.setId(0x7f0805a8);
        micControls.addView(microphone);
        View recordings = new View(activity);
        recordings.setId(0x7f0804d0);
        recorder.addView(recordings, new android.widget.LinearLayout.LayoutParams(20, 40));

        android.widget.LinearLayout settings = new android.widget.LinearLayout(activity);
        settings.setId(0x7f0804bd);
        root.addView(settings);
        activity.setContentView(root);
        ToolbarShortcuts.attachToolbar(toolbar);
        ToolbarShortcuts.attachSettings(settings);
        assertTrue(settings.findViewWithTag("personal_toolbar_settings").performClick());
        View panel = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        android.widget.Switch micSwitch = (android.widget.Switch) find(panel, "Microphone");
        android.widget.Switch recordingsSwitch = (android.widget.Switch) find(panel, "Audio recordings");
        View group = toolbar.findViewWithTag("personal_recording_page_group");
        assertTrue(micSwitch.isChecked());
        assertTrue(recordingsSwitch.isChecked());

        micSwitch.setChecked(false);
        assertFalse(preferences.getBoolean("microphone", true));
        assertEquals(View.GONE, slot.getVisibility());
        assertEquals(View.VISIBLE, recordings.getVisibility());
        assertEquals(20, recordings.getLayoutParams().width);

        recordingsSwitch.setChecked(false);
        assertFalse(preferences.getBoolean("recordings", true));
        assertEquals(View.GONE, recordings.getVisibility());
        assertEquals(View.GONE, group.getVisibility());
        assertEquals(0, recordings.getLayoutParams().width);

        microphone.setSelected(true);
        recordings.setVisibility(View.INVISIBLE);
        ToolbarShortcuts.updateRecordingWidth(recorder);
        assertEquals(View.VISIBLE, slot.getVisibility());
        assertEquals(View.VISIBLE, group.getVisibility());
        assertEquals(View.GONE, recordings.getVisibility());

        microphone.setSelected(false);
        recordings.setVisibility(View.VISIBLE);
        ToolbarShortcuts.updateRecordingWidth(recorder);
        assertEquals(View.GONE, slot.getVisibility());
        assertEquals(View.GONE, group.getVisibility());
        recordingsSwitch.setChecked(true);
        assertEquals(View.VISIBLE, group.getVisibility());
        assertEquals(View.VISIBLE, recordings.getVisibility());
        assertEquals(20, recordings.getLayoutParams().width);

        recordings.setVisibility(View.INVISIBLE);
        ToolbarShortcuts.updateRecordingWidth(recorder);
        assertEquals(View.GONE, group.getVisibility());
        micSwitch.setChecked(true);
        assertEquals(View.VISIBLE, group.getVisibility());
        assertEquals(View.VISIBLE, slot.getVisibility());
        assertEquals(View.INVISIBLE, recordings.getVisibility());
        preferences.edit().clear().commit();
    }

    @Test public void stylusTargetsTheVisiblePaneAndRefitsAnOpenSplitAfterTheDockChanges() {
        RuntimeEnvironment.setQualifiers("en-rUS-w760dp-h990dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.FrameLayout host = new android.widget.FrameLayout(activity);
        com.flexcil.flexcilnote.writingView.writingContent.popupnote.PopupNoteContainerLayout popup =
                new com.flexcil.flexcilnote.writingView.writingContent.popupnote.PopupNoteContainerLayout(activity);
        popup.setId(StylusPopup.POPUP);
        View content = new View(activity);
        content.setId(0x7f08051b);
        popup.addView(content, new android.widget.FrameLayout.LayoutParams(-1, -1));
        View connector = new View(activity);
        host.addView(popup, new android.widget.FrameLayout.LayoutParams(250, 600, android.view.Gravity.RIGHT));
        host.addView(connector, new android.widget.FrameLayout.LayoutParams(-1, -1));
        activity.setContentView(host);
        measure(host, 700, 900);
        assertEquals(450, popup.getLeft());
        touchForShortcut(connector, content, 25f, 30f);
        assertTrue(StylusPopup.isTarget(popup));
        touchForShortcut(connector, host, 80f, 30f);
        assertFalse(StylusPopup.isTarget(popup));

        android.widget.FrameLayout.LayoutParams params = (android.widget.FrameLayout.LayoutParams) popup.getLayoutParams();
        params.gravity = android.view.Gravity.LEFT;
        popup.setLayoutParams(params);
        measure(host, 630, 900);
        assertEquals(0, popup.getLeft());
        touchForShortcut(connector, content, 25f, 30f);
        assertTrue(StylusPopup.isTarget(popup));

        com.flexcil.flexcilnote.writingView.WritingFragment fragment =
                new com.flexcil.flexcilnote.writingView.WritingFragment();
        fragment.popup = popup;
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.testFragment = fragment;
        FloatingPenDock.relayoutSplitPopup(host);
        assertEquals(1, fragment.splitLayoutCalls);
        popup.setVisibility(View.GONE);
        FloatingPenDock.relayoutSplitPopup(host);
        assertEquals(1, fragment.splitLayoutCalls);
        assertFalse(StylusPopup.isTarget(popup));
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.testFragment = null;
    }

    private static void touchForShortcut(View connector, View target, float dx, float dy) {
        int[] location = new int[2];
        target.getLocationOnScreen(location);
        android.view.MotionEvent event = android.view.MotionEvent.obtain(1, 1,
                android.view.MotionEvent.ACTION_DOWN, location[0] + dx, location[1] + dy, 0);
        try {
            StylusPopup.rememberTouch(connector, event);
        } finally {
            event.recycle();
        }
    }

    @Test public void stylusPickerRemovesLegacyActionsWithoutChangingPopupShortcutId() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        View anchor = new View(activity);
        activity.setContentView(anchor);
        String[] labels = {"Disabled", "Switch color", "Switch brush", "Eraser", "Undo", "Redo", "Lasso",
                "Pen mode", "Next Pen", "Previous Pen", "Highlighter", "Next Page", "Previous Page", "Toggle Popup Note"};
        int[] selected = {-1};
        StylusSettings.chooseAction(anchor, "Stylus action", labels, 2, (dialog, choice) -> selected[0] = choice);
        View picker = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertNull(find(picker, "Switch color"));
        assertNull(find(picker, "Switch brush"));
        assertNull(find(picker, "Highlighter"));
        assertTrue(find(picker, "Toggle Popup Note").performClick());
        assertEquals(13, selected[0]);
        assertEquals(0, StylusSettings.sanitizeAction(2, 13));
        assertEquals(0, StylusSettings.sanitizeAction(10, 13));
        assertEquals(0, StylusSettings.sanitizeAction(3, 4));
        assertEquals(4, StylusSettings.sanitizeAction(4, 4));
    }

    @Test public void stylusScreenAndPickerUseDarkThemeAndWriteTheSelection() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w720dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        StylusSettings.install(activity);
        ViewGroup content = activity.findViewById(android.R.id.content);
        View shell = content.getChildAt(0);
        assertEquals(0xff2a2a2a, ((android.graphics.drawable.ColorDrawable) shell.getBackground()).getColor());
        TextView primary = content.findViewWithTag("xiaomi_btn1_btn");
        assertNotNull(primary);
        assertEquals("Off", primary.getText().toString());
        ((View) primary.getParent()).performClick();
        Dialog chooser = ShadowDialog.getLatestDialog();
        assertNotNull(chooser);
        find(chooser.getWindow().getDecorView(), "Eraser").performClick();
        assertEquals("Eraser", primary.getText().toString());
        assertFalse(chooser.isShowing());
        render(content, 720, 950, "stylus-dark-ar");
    }

    @Test public void customHoldDelayUsesMillisecondsAndPersistsTheExactValue() {
        RuntimeEnvironment.setQualifiers("en-rUS-w720dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences preferences = activity.getSharedPreferences("xiaomi_pen_prefs", 0);
        preferences.edit().clear().commit();
        StylusSettings.install(activity);
        TextView selected = activity.findViewById(android.R.id.content).findViewWithTag("xiaomi_hold_delay_val");
        assertEquals("650 ms", selected.getText().toString());
        View row = (View) selected.getParent();
        row.performClick();
        Dialog picker = ShadowDialog.getLatestDialog();
        find(picker.getWindow().getDecorView(), "Custom…").performClick();
        Dialog editor = ShadowDialog.getLatestDialog();
        assertFalse(picker.isShowing());
        assertTrue(editor.isShowing());
        View form = editor.getWindow().getDecorView();
        android.widget.EditText value = form.findViewWithTag("great_notes_hold_delay_input");
        assertEquals("650", value.getText().toString());
        value.setText("199");
        find(form, "Save").performClick();
        assertNotNull(value.getError());
        assertTrue(editor.isShowing());
        assertFalse(preferences.contains("hold_delay_ms"));
        value.setText("725");
        find(form, "Save").performClick();
        assertFalse(editor.isShowing());
        assertEquals("725 ms", selected.getText().toString());
        assertEquals(725, preferences.getInt("hold_delay_ms", 0));
        row.performClick();
        View options = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertNotNull(find(options, "Custom… · 725 ms"));
        find(options, "650 ms").performClick();
        assertEquals("650 ms", selected.getText().toString());
        assertEquals(650, preferences.getInt("hold_delay_ms", 0));
    }

    @Test public void stylusDialogKeepsDocumentInItsOriginalActivity() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w720dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.FrameLayout document = new android.widget.FrameLayout(activity);
        View anchor = new View(activity);
        document.addView(anchor);
        activity.setContentView(document);
        StylusSettings.open(anchor);
        Dialog settings = ShadowDialog.getLatestDialog();
        assertTrue(settings.isShowing());
        assertNull(org.robolectric.Shadows.shadowOf(activity).getNextStartedActivity());
        ViewGroup content = activity.findViewById(android.R.id.content);
        assertSame(document, content.getChildAt(0));
        View root = settings.getWindow().getDecorView();
        TextView primary = root.findViewWithTag("xiaomi_btn1_btn");
        ((View) primary.getParent()).performClick();
        Dialog chooser = ShadowDialog.getLatestDialog();
        assertNotSame(settings, chooser);
        find(chooser.getWindow().getDecorView(), "Eraser").performClick();
        assertEquals("Eraser", primary.getText().toString());
        assertTrue(settings.isShowing());
        render(root, 610, 620, "stylus-dialog-dark-ar");
        find(root, "رجوع").performClick();
        assertFalse(settings.isShowing());
        assertFalse(activity.isFinishing());
        assertSame(document, content.getChildAt(0));
    }

    @Test public void penToolbarDocksOnEitherEdgeAndRestoresDocumentInsets() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h650dp-land-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.FrameLayout root = new android.widget.FrameLayout(activity);
        android.widget.FrameLayout document = new android.widget.FrameLayout(activity);
        document.setId(0x7f080773);
        document.setBackgroundColor(0xffeeeeee);
        android.widget.FrameLayout.LayoutParams documentLayout = new android.widget.FrameLayout.LayoutParams(-1, -1);
        documentLayout.topMargin = 33;
        documentLayout.leftMargin = 7;
        root.addView(document, documentLayout);
        android.widget.FrameLayout floating = new android.widget.FrameLayout(activity);
        floating.setId(0x7f080301);
        floating.setPivotX(29);
        floating.setPivotY(29);
        floating.setRotation(90);
        View body = new View(activity);
        body.setId(0x7f080302);
        body.setPadding(4, 4, 4, 4);
        body.setBackgroundColor(0xff1b1b1b);
        floating.addView(body, new android.widget.FrameLayout.LayoutParams(-1, -1));
        root.addView(floating, new android.widget.FrameLayout.LayoutParams(280, 58));
        activity.setContentView(root);
        measure(root, 800, 650);
        floating.setY(56);
        floating.setX(230);
        FloatingPenDock.onDrop(floating, true, true);
        android.content.SharedPreferences glass = activity.getSharedPreferences("personal_toolbar", 0);
        glass.edit().putBoolean("glass_enabled", true).putBoolean("glass_frosted", true).commit();
        LiquidGlass.applyPenBar(floating);
        android.graphics.RectF nativeBody = new android.graphics.RectF(4, 4, 276, 54);
        Bitmap floatFill = Bitmap.createBitmap(280, 58, Bitmap.Config.ARGB_8888);
        assertTrue(LiquidGlass.drawPenSurface(body, new Canvas(floatFill), nativeBody, 12, 1));
        assertEquals(GlassSurface.tintOpacity(56, true, true, false), android.graphics.Color.alpha(floatFill.getPixel(140, 24)));
        assertEquals(android.graphics.Color.TRANSPARENT, floatFill.getPixel(2, 24));
        assertEquals(7, documentLayout.leftMargin);
        floating.setX(-6);
        FloatingPenDock.onDrop(floating, true, true);
        assertEquals(61, documentLayout.leftMargin);
        assertEquals(0, documentLayout.rightMargin);

        View sharedRail = FloatingPenDock.dockedRail(floating);
        assertTrue(sharedRail.getBackground() instanceof GlassSurface);
        assertTrue(((GlassSurface) sharedRail.getBackground()).isFrosted());
        Bitmap railFinish = Bitmap.createBitmap(60, 300, Bitmap.Config.ARGB_8888);
        sharedRail.getBackground().setBounds(0, 0, 60, 300);
        sharedRail.getBackground().draw(new Canvas(railFinish));
        assertEquals(railFinish.getPixel(5, 20), railFinish.getPixel(55, 20));
        assertEquals(railFinish.getPixel(5, 20), railFinish.getPixel(5, 280));
        assertEquals(railFinish.getPixel(55, 20), railFinish.getPixel(55, 280));
        assertNull(body.getTag(LiquidGlass.PEN_SURFACE_TAG));
        Bitmap dockFill = Bitmap.createBitmap(280, 58, Bitmap.Config.ARGB_8888);
        assertTrue(LiquidGlass.drawPenSurface(body, new Canvas(dockFill), nativeBody, 12, 1));
        assertEquals(android.graphics.Color.TRANSPARENT, dockFill.getPixel(140, 24));

        floating.setX(390);
        FloatingPenDock.onDrag(floating, true);
        assertEquals(61, documentLayout.leftMargin);
        assertEquals(0, documentLayout.rightMargin);
        FloatingPenDock.onCancel(floating);
        assertEquals(61, documentLayout.leftMargin);
        assertEquals(-2f, floating.getX(), .2f);

        floating.setX(745);
        FloatingPenDock.onDrag(floating, true);
        assertEquals(61, documentLayout.leftMargin);
        assertEquals(0, documentLayout.rightMargin);
        View indicator = root.getChildAt(2);
        assertEquals(View.VISIBLE, indicator.getVisibility());
        measure(root, 800, 650);
        float initial = indicator.getTranslationY();
        floating.setY(floating.getY() + 20f);
        FloatingPenDock.onDrag(floating, true);
        assertEquals(initial + 20f, indicator.getTranslationY(), .2f);
        assertFalse(indicator.isLayoutRequested());
        assertEquals(61, documentLayout.leftMargin);
        FloatingPenDock.onDrop(floating, true, true);
        assertEquals(7, documentLayout.leftMargin);
        assertEquals(54, documentLayout.rightMargin);
        assertSame(sharedRail, FloatingPenDock.dockedRail(floating));
        assertTrue(sharedRail.getBackground() instanceof GlassSurface);
        glass.edit().clear().commit();
        LiquidGlass.applyPenBar(floating);
        assertFalse(sharedRail.getBackground() instanceof GlassSurface);
        assertFalse(LiquidGlass.drawPenSurface(body, new Canvas(dockFill), nativeBody, 12, 1));
        floating.setVisibility(View.GONE);
        FloatingPenDock.editorChanged(root);
        assertEquals(0, documentLayout.rightMargin);
        assertEquals(7, documentLayout.leftMargin);
        assertEquals(33, documentLayout.topMargin);
        assertEquals(1, activity.getSharedPreferences(FloatingPenDock.PREFERENCES, 0).getInt("side", 0));

        android.widget.FrameLayout secondRoot = new android.widget.FrameLayout(activity);
        View secondDocument = new View(activity);
        secondDocument.setId(0x7f080773);
        android.widget.FrameLayout.LayoutParams secondLayout = new android.widget.FrameLayout.LayoutParams(-1, -1);
        secondLayout.topMargin = 33;
        secondRoot.addView(secondDocument, secondLayout);
        android.widget.FrameLayout reopened = new android.widget.FrameLayout(activity);
        reopened.setId(0x7f080301);
        reopened.setPivotX(29);
        reopened.setPivotY(29);
        reopened.setRotation(90);
        View reopenedBody = new View(activity);
        reopenedBody.setId(0x7f080302);
        reopenedBody.setPadding(4, 4, 4, 4);
        reopened.addView(reopenedBody, new android.widget.FrameLayout.LayoutParams(-1, -1));
        secondRoot.addView(reopened, new android.widget.FrameLayout.LayoutParams(280, 58));
        activity.setContentView(secondRoot);
        FloatingPenDock.attach(reopened);
        measure(secondRoot, 800, 650);
        FloatingPenDock.editorChanged(secondRoot);
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idleFor(java.time.Duration.ofMillis(80));
        assertEquals(54, secondLayout.rightMargin);
        assertEquals(0, secondLayout.leftMargin);
        float saved = activity.getSharedPreferences(FloatingPenDock.PREFERENCES, 0).getFloat("offset", -1f);
        android.graphics.RectF bodyBounds = new android.graphics.RectF(4, 4, reopenedBody.getWidth() - 4, reopenedBody.getHeight() - 4);
        reopened.getMatrix().mapRect(bodyBounds);
        bodyBounds.offset(reopened.getLeft(), reopened.getTop());
        float travel = secondRoot.getHeight() - secondLayout.topMargin - 4 - bodyBounds.height();
        assertEquals(secondLayout.topMargin + 2 + travel * saved, bodyBounds.top, 1f);
        FloatingPenDock.undock(reopened);
        assertEquals(0, secondLayout.rightMargin);
        assertEquals(0, activity.getSharedPreferences(FloatingPenDock.PREFERENCES, 0).getInt("side", -1));
    }

    @Test public void nativeHistoryUpdatesKeepUnavailableActionsVisibleAndHonorSettings() {
        RuntimeEnvironment.setQualifiers("en-rUS-w760dp-h990dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.ImageButton redo = new android.widget.ImageButton(activity);
        redo.setId(0x7f080722);
        ToolbarShortcuts.updateHistoryAvailability(redo, View.INVISIBLE);
        assertFalse(redo.isEnabled());
        assertEquals(View.VISIBLE, redo.getVisibility());
        ToolbarShortcuts.updateHistoryAvailability(redo, View.VISIBLE);
        assertTrue(redo.isEnabled());
        activity.getSharedPreferences("personal_toolbar", 0).edit().putBoolean("redo", false).apply();
        ToolbarShortcuts.updateHistoryAvailability(redo, View.VISIBLE);
        assertEquals(View.GONE, redo.getVisibility());
    }

    @Test public void laserUsesNativePalettePersistsChangesAndClosesOverDocument() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        View document = new View(activity);
        activity.setContentView(document);
        greatnotes.LaserStyle.setLine(true);
        greatnotes.LaserStyle.setColor(greatnotes.LaserStyle.palette().get(0));
        LaserPanel.open(activity);
        Dialog dialog = ShadowDialog.getLatestDialog();
        View window = dialog.getWindow().getDecorView();
        assertTrue(find(window, "Line").isSelected());
        find(window, "Dot").performClick();
        assertFalse(greatnotes.LaserStyle.line());
        assertTrue(find(window, "Dot").isSelected());
        for (int i = 0; i < greatnotes.LaserStyle.palette().size(); i++) {
            assertNotNull(window.findViewWithTag("laser_color_" + i));
        }
        View color = window.findViewWithTag("laser_color_6");
        color.performClick();
        assertTrue(color.isSelected());
        assertEquals(greatnotes.LaserStyle.palette().get(6).intValue(), greatnotes.LaserStyle.color());
        ((android.widget.SeekBar) window.findViewWithTag("laser_thickness")).setProgress(16);
        ((android.widget.SeekBar) window.findViewWithTag("laser_duration")).setProgress(7);
        assertNotNull(find(window, "1.00 mm"));
        assertNotNull(find(window, "8 s"));
        LaserPanel.load(activity);
        assertEquals(5.6f, LaserPanel.strokeDp(), .001f);
        assertEquals(7400L, LaserPanel.holdMillis());

        Bitmap layer = Bitmap.createBitmap(100, 100, Bitmap.Config.ARGB_8888);
        android.graphics.Paint ring = new android.graphics.Paint();
        ring.setColor(greatnotes.LaserStyle.color());
        android.graphics.Paint center = new android.graphics.Paint();
        center.setColor(android.graphics.Color.WHITE);
        LaserPanel.drawDot(new Canvas(layer), new android.graphics.PointF(50, 50), 1f, ring, center);
        int edge = layer.getPixel(59, 50);
        assertEquals(greatnotes.LaserStyle.color() & 0xffffff, edge & 0xffffff);
        assertTrue(android.graphics.Color.alpha(edge) > 128);
        assertEquals(0, layer.getPixel(61, 50));
        render(window, 420, 470, "laser-light");
        find(window, "Close").performClick();
        assertFalse(dialog.isShowing());
        assertFalse(activity.isFinishing());
        assertTrue(document.isAttachedToWindow());
        LaserPanel.open(activity);
        View reopened = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertNotNull(find(reopened, "8 s"));
        assertTrue(find(reopened, "Dot").isSelected());
    }

    @Test public void laserDarkModeUsesTheNativeThemeAndRtlLabels() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w900dp-h550dp-land-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        LaserPanel.open(activity);
        Dialog dialog = ShadowDialog.getLatestDialog();
        View window = dialog.getWindow().getDecorView();
        assertNotNull(find(window, "مؤشر الليزر"));
        assertNotNull(find(window, "مدة بقاء الأثر"));
        assertEquals(0xff2a2a2a, activity.getColor(PageChrome.SURFACE));
        render(window, 420, 460, "laser-dark-ar");
        find(window, "إغلاق").performClick();
        assertFalse(dialog.isShowing());
    }

    @Test public void laserDotOnlyLeavesTheMostRecentLocation() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        LaserPanel.load(activity);
        Bitmap overlay = Bitmap.createBitmap(120, 80, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(overlay);
        android.graphics.Paint ring = new android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG);
        ring.setColor(0xffe10d00);
        android.graphics.Paint center = new android.graphics.Paint();
        center.setColor(android.graphics.Color.WHITE);

        int previousX = 10;
        for (int x = 25; x < 115; x += 25) {
            LaserPanel.clearDotLayer(canvas);
            LaserPanel.drawDot(canvas, new android.graphics.PointF(x, 38), 1, ring, center);
            assertEquals("A previous dot must disappear immediately", 0, overlay.getPixel(previousX, 38));
            assertEquals(android.graphics.Color.WHITE, overlay.getPixel(x, 38));
            previousX = x;
        }
    }

    @Test public void aboutUsesTheBuildIdentityAndHelpStaysLocal() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        assertEquals("Great Notes", activity.getString(0x7f120043));
        assertEquals("About Great Notes", activity.getString(0x7f12001c));
        android.content.pm.PackageInfo installed = new android.content.pm.PackageInfo();
        installed.packageName = activity.getPackageName();
        installed.versionName = "1.4.1.33-great.2";
        installed.applicationInfo = activity.getApplicationInfo();
        org.robolectric.Shadows.shadowOf(activity.getPackageManager()).installPackage(installed);
        android.widget.LinearLayout about = new android.widget.LinearLayout(activity);
        TextView website = new TextView(activity);
        website.setText("www.flexcil.com");
        about.addView(website);
        activity.setContentView(about);
        GreatNotesBranding.replaceAbout(about);
        assertNotNull(find(about, "Great Notes"));
        assertNotNull(find(about, "1.4.1.33-great.2"));
        assertEquals(activity.getColor(0x7f050190),
                ((android.graphics.drawable.ColorDrawable) about.getBackground()).getColor());
        assertNull(find(about, "www.flexcil.com"));
        render(about, 495, 320, "about-great-notes-dark");

        View guide = find(about, "Great Notes guide");
        assertNotNull(guide);
        GreatNotesBranding.openLink(activity,
                new Intent(Intent.ACTION_VIEW, android.net.Uri.parse("greatnotes:guide")));
        Dialog dialog = ShadowDialog.getLatestDialog();
        assertTrue(dialog.isShowing());
        View decor = dialog.getWindow().getDecorView();
        assertNotNull(find(decor, "Great Notes guide"));
        assertNotNull(find(decor, "Laser pointer"));
        assertNull(org.robolectric.Shadows.shadowOf(activity).getNextStartedActivity());
        find(decor, "Close").performClick();
        assertFalse(dialog.isShowing());
    }

    @Test public void verticalScrollLineCentersOnTheMovingHandle() {
        for (String qualifier : new String[]{"en-rUS-w800dp-h950dp-port-mdpi", "en-rUS-w800dp-h950dp-port-xhdpi"}) {
            RuntimeEnvironment.setQualifiers(qualifier);
            PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
            View pdf = new View(activity);
            float density = activity.getResources().getDisplayMetrics().density;
            float mainThickness = activity.getResources().getDimension(0x7f060336);
            float noteThickness = activity.getResources().getDimension(0x7f060462);
            int trackContainer = (int) mainThickness;
            android.widget.LinearLayout history = new android.widget.LinearLayout(activity);
            history.setOrientation(android.widget.LinearLayout.VERTICAL);
            View track = new View(activity);
            android.widget.LinearLayout.LayoutParams size = new android.widget.LinearLayout.LayoutParams((int) density, 240);
            size.gravity = android.view.Gravity.CENTER_HORIZONTAL;
            history.addView(track, size);
            history.measure(View.MeasureSpec.makeMeasureSpec(trackContainer, View.MeasureSpec.EXACTLY),
                    View.MeasureSpec.makeMeasureSpec(240, View.MeasureSpec.EXACTLY));
            history.layout(0, 0, trackContainer, 240);
            for (boolean note : new boolean[]{false, true}) {
                for (float inset : new float[]{0f, 11f * density}) {
                    int margin = PageScrollTrack.verticalRightMargin(pdf, note, 4, density, inset);
                    int thumbWidth = (int) ((note ? noteThickness : mainThickness) + 8 * density);
                    float thumbCenterFromRight = inset + thumbWidth / 2f;
                    float trackCenterFromRight = margin + trackContainer - track.getX() - track.getWidth() / 2f;
                    assertEquals(thumbCenterFromRight, trackCenterFromRight, .5f);
                }
            }
        }
    }

    @Test public void zoomFloorFollowsUserLimitAndPreservesFitAndLargerScales() {
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences prefs = a.getSharedPreferences("personal_toolbar", 0);
        prefs.edit().clear().commit();
        View view = new View(a);
        assertEquals(.5f, MinimumZoom.floor(view), .0001f);
        assertEquals(.5f, MinimumZoom.constrain(view, .25f), .0001f);
        for (int n = 10; n <= 100; n++) {
            prefs.edit().putInt(MinimumZoom.KEY, n).apply();
            assertEquals(n / 100f, MinimumZoom.floor(view), .0001f);
            for (float zoom : new float[]{-.1f, 0f, .1f, .25f, .49f, .5f, .53f, .75f, .99f, 1f, 1.4f, 10f}) {
                assertEquals(Math.max(n / 100f, zoom), MinimumZoom.constrain(view, zoom), .0001f);
            }
        }
        prefs.edit().putInt(MinimumZoom.KEY, 0).apply();
        assertEquals(.5f, MinimumZoom.floor(view), 0f);
        prefs.edit().putInt(MinimumZoom.KEY, 101).apply();
        assertEquals(.5f, MinimumZoom.floor(view), 0f);
        assertEquals(1f, MinimumZoom.constrain(view, Float.NaN), 0f);
        prefs.edit().clear().commit();
    }

    @Test public void zoomPickerSharesSettingsAndCancelsWithoutChangingReader() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        a.getSharedPreferences("personal_toolbar", 0).edit().clear().commit();
        android.widget.LinearLayout root = gestureSection(a);
        ReaderGestures.attachSettings(root, false);
        a.setContentView(root);
        assertEquals("50%", ((TextView)root.findViewWithTag("minimum_zoom_value")).getText().toString());
        root.findViewWithTag("minimum_zoom_row").performClick();
        View window = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertTrue(window.findViewWithTag("minimum_zoom_50").isSelected());
        render(window, 400, 330, "zoom28-light");
        window.findViewWithTag("minimum_zoom_25").performClick();
        assertTrue(window.findViewWithTag("minimum_zoom_25").isSelected());
        find(window,"Cancel").performClick();
        assertEquals(.5f, MinimumZoom.floor(root), 0f);
        root.findViewWithTag("minimum_zoom_row").performClick();
        window = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        android.widget.SeekBar bar = window.findViewWithTag("minimum_zoom_slider");
        bar.setProgress(36);
        find(window,"Increase by 1%").performClick();
        assertEquals(37, bar.getProgress());
        find(window,"Apply").performClick();
        assertEquals(.37f, MinimumZoom.floor(root), .0001f);
        android.widget.LinearLayout editor = gestureSection(a);
        ReaderGestures.attachSettings(editor, true);
        assertEquals("37%", ((TextView)editor.findViewWithTag("minimum_zoom_value")).getText().toString());
        editor.findViewWithTag("minimum_zoom_row").performClick();
        window = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        window.findViewWithTag("minimum_zoom_100").performClick();
        find(window,"Apply").performClick();
        assertEquals(1f, MinimumZoom.constrain(root, .37f), 0f);
    }

    @Test public void zoomArabicDarkPickerShowsActivePresetAndEnforcesEndpoints() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w800dp-h950dp-port-night-mdpi");
        PreviewActivity a = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        a.getSharedPreferences("personal_toolbar", 0).edit().clear().commit();
        android.widget.LinearLayout root = gestureSection(a);
        ReaderGestures.attachSettings(root, true);
        a.setContentView(root);
        root.findViewWithTag("minimum_zoom_row").performClick();
        View window = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        assertNotNull(find(window,"الحد الأدنى للتكبير"));
        android.widget.SeekBar bar = window.findViewWithTag("minimum_zoom_slider");
        bar.setProgress(1);
        assertEquals(10, bar.getProgress());
        bar.setProgress(150);
        assertEquals(100, bar.getProgress());
        window.findViewWithTag("minimum_zoom_75").performClick();
        assertEquals(75, bar.getProgress());
        render(window, 400, 330, "zoom28-ar");
        find(window,"تطبيق").performClick();
        assertEquals(.75f, MinimumZoom.floor(root), 0f);
    }

    @Test public void gestureControlsAreIndependentAndSharedByBothSettingsScreens() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences options = activity.getSharedPreferences("personal_toolbar", 0);
        options.edit().clear().commit();
        android.widget.LinearLayout viewer = gestureSection(activity);
        ReaderGestures.attachSettings(viewer, false);
        ReaderGestures.attachSettings(viewer, false);
        assertEquals(2, viewer.getChildCount());
        android.widget.Switch undo = (android.widget.Switch) find(viewer, "Two-finger double tap · Undo");
        android.widget.Switch redo = (android.widget.Switch) find(viewer, "Three-finger double tap · Redo");
        android.widget.Switch zoom = (android.widget.Switch) find(viewer, "Double tap and drag · Zoom");
        assertTrue(undo.isChecked());
        assertTrue(redo.isChecked());
        assertTrue(zoom.isChecked());
        undo.setChecked(false);
        zoom.setChecked(false);
        assertFalse(ReaderGestures.isHistoryTapEnabled(activity, false));
        assertTrue(ReaderGestures.isHistoryTapEnabled(activity, true));
        assertFalse(ReaderGestures.isDoubleTapZoomEnabled(activity));

        android.widget.LinearLayout editor = gestureSection(activity);
        ReaderGestures.attachSettings(editor, true);
        assertFalse(((android.widget.Switch) find(editor, "Two-finger double tap · Undo")).isChecked());
        ((android.widget.Switch) find(editor, "Three-finger double tap · Redo")).setChecked(false);
        assertFalse(ReaderGestures.isHistoryTapEnabled(activity, true));
        activity.setContentView(viewer);
        assertFalse(redo.isChecked());
        options.edit().clear().commit();
    }

    private static android.widget.LinearLayout gestureSection(android.content.Context context) {
        android.widget.LinearLayout section = FlexcilPanels.column(context);
        android.widget.RelativeLayout row = new android.widget.RelativeLayout(context);
        TextView title = new TextView(context);
        title.setText("Long press in Pen Mode");
        row.addView(title);
        android.widget.LinearLayout slot = new android.widget.LinearLayout(context);
        android.widget.Switch anchor = new android.widget.Switch(context);
        anchor.setId(0x7f0806cb);
        slot.addView(anchor);
        row.addView(slot);
        section.addView(row);
        return section;
    }

    @Test public void settingsFilePreservesPenOrderColorsAndPreferences() throws Exception {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        File root = new File(activity.getFilesDir(), "settings-test");
        File config = new File(root, "Configures");
        File platform = new File(root, "platform");
        config.mkdirs();
        platform.mkdirs();
        greatnotes.SettingsStorage.config = config.getPath();
        greatnotes.SettingsStorage.platform = platform.getPath();
        File pens = new File(config, "pen.list");
        String customPens = "{\"pens\":[{\"type\":2,\"color\":4292878368,\"width\":1.25,\"straight\":true},"
                + "{\"type\":1,\"color\":-16711936,\"width\":8.5,\"straight\":false}]}";
        java.nio.file.Files.write(pens.toPath(), customPens.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        File laser = new File(platform, "laser.config.nosync");
        java.nio.file.Files.write(laser.toPath(), "{\"color\":-16711936}".getBytes(java.nio.charset.StandardCharsets.UTF_8));
        android.content.SharedPreferences dock = activity.getSharedPreferences(FloatingPenDock.PREFERENCES, 0);
        dock.edit().putInt("side", -1).putFloat("offset", .67f).commit();
        android.content.SharedPreferences stylus = activity.getSharedPreferences("personal_stylus", 0);
        stylus.edit().putBoolean("hold_tip_eraser", true).putInt("primary", 3).commit();
        android.content.SharedPreferences gestures = activity.getSharedPreferences("personal_toolbar", 0);
        gestures.edit().putBoolean("gesture_three_finger_redo", false).putInt(MinimumZoom.KEY, 43).commit();
        byte[] archive = SettingsArchive.export(activity);
        java.nio.file.Files.write(pens.toPath(), "{\"pens\":[]}".getBytes(java.nio.charset.StandardCharsets.UTF_8));
        assertTrue(laser.delete());
        dock.edit().clear().commit();
        stylus.edit().clear().commit();
        gestures.edit().clear().commit();
        SettingsArchive.stage(activity, new java.io.ByteArrayInputStream(archive));
        assertEquals(0, dock.getInt("side", 0));
        SettingsArchive.applyPending(activity);
        assertEquals(customPens, new String(java.nio.file.Files.readAllBytes(pens.toPath()), java.nio.charset.StandardCharsets.UTF_8));
        assertTrue(laser.isFile());
        assertEquals(43, gestures.getInt(MinimumZoom.KEY, -1));
        assertEquals(-1, dock.getInt("side", 0));
        assertEquals(.67f, dock.getFloat("offset", 0f), .001f);
        assertTrue(stylus.getBoolean("hold_tip_eraser", false));
        assertEquals(3, stylus.getInt("primary", 0));
        assertFalse(ReaderGestures.isHistoryTapEnabled(activity, true));
        assertFalse(new File(activity.getFilesDir(), "great-notes-settings.pending").exists());
        try {
            SettingsArchive.stage(activity, new java.io.ByteArrayInputStream("{\"format\":\"broken\"}".getBytes()));
            fail("An unrelated JSON file must not be imported");
        } catch (org.json.JSONException expected) {
            assertEquals(-1, dock.getInt("side", 0));
        }
    }

    @Test public void glassTransparencyUsesTheSameCurveForLightAndDarkToolbars() {
        for (boolean frosted : new boolean[]{false, true}) {
            int previous = 255;
            for (int strength = 0; strength <= 100; strength++) {
                int opacity = GlassSurface.tintOpacity(strength, frosted, false, false);
                assertEquals(opacity, GlassSurface.tintOpacity(strength, frosted, true, false));
                assertTrue(opacity <= previous);
                previous = opacity;
            }
            assertEquals(0, previous);
        }
    }

    @Test public void legacySettingsBackupWithoutThemePreservesCurrentThemeAndUnlistedFiles() throws Exception {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        File folder = new File(activity.getFilesDir(), "legacy-settings");
        assertTrue(folder.mkdirs());
        greatnotes.SettingsStorage.config = folder.getPath();
        greatnotes.SettingsStorage.platform = folder.getPath();
        File laser = new File(folder, "laser.config.nosync");
        java.nio.file.Files.write(laser.toPath(), "{\"color\":802}".getBytes(java.nio.charset.StandardCharsets.UTF_8));
        activity.getSharedPreferences(ThemeMode.PREFERENCES, 0).edit().putInt(ThemeMode.MODE, ThemeMode.DARK).commit();

        String backup = "\ufeff{\"format\":\"great-notes-settings\",\"version\":1,"
                + "\"presets\":{\"pen.list\":\"{\\\"pens\\\":[{\\\"type\\\":2,\\\"color\\\":55,\\\"width\\\":1.25}]}\"},"
                + "\"preferences\":{\"personal_toolbar\":{\"glass_intensity\":[\"int\",65]}}}";
        SettingsArchive.stage(activity, new java.io.ByteArrayInputStream(backup.getBytes(java.nio.charset.StandardCharsets.UTF_8)));
        SettingsArchive.applyPending(activity);

        assertEquals(ThemeMode.DARK, ThemeMode.current(activity));
        assertEquals(65, activity.getSharedPreferences("personal_toolbar", 0).getInt(LiquidGlass.STRENGTH, 0));
        assertEquals("{\"color\":802}", new String(java.nio.file.Files.readAllBytes(laser.toPath()),
                java.nio.charset.StandardCharsets.UTF_8));
        String pens = new String(java.nio.file.Files.readAllBytes(new File(folder, "pen.list").toPath()),
                java.nio.charset.StandardCharsets.UTF_8);
        assertEquals(55, new org.json.JSONObject(pens).getJSONArray("pens").getJSONObject(0).getInt("color"));
        assertFalse(new File(activity.getFilesDir(), "great-notes-settings.pending").exists());
    }

    @Test public void fullToolbarOverlaysThePageOnlyWhenEditorGlassIsEnabled() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().clear().commit();
        assertFalse(LiquidGlass.overlaysFullToolbar(activity));
        settings.edit().putBoolean("glass_enabled", true).putInt(LiquidGlass.STRENGTH, 78).commit();
        assertTrue(LiquidGlass.overlaysFullToolbar(activity));
        settings.edit().putBoolean("glass_frosted", true).putBoolean("glass_panels", false).commit();
        assertTrue(LiquidGlass.overlaysFullToolbar(activity));
        settings.edit().putBoolean("glass_editor", false).commit();
        assertFalse(LiquidGlass.overlaysFullToolbar(activity));
        settings.edit().putBoolean("glass_editor", true).putInt(LiquidGlass.STRENGTH, 0).commit();
        assertFalse(LiquidGlass.overlaysFullToolbar(activity));
    }

    @Test public void togglingGlassRefreshesTheOpenFullToolbarInset() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().clear().commit();
        android.widget.FrameLayout root = new android.widget.FrameLayout(activity);
        View toolbar = new View(activity);
        toolbar.setId(0x7f080780);
        root.addView(toolbar);
        activity.setContentView(root);
        assertTrue(toolbar.isAttachedToWindow());
        LiquidGlass.applyEditor(toolbar, false);

        com.flexcil.flexcilnote.writingView.WritingFragment fragment =
                new com.flexcil.flexcilnote.writingView.WritingFragment();
        fragment.view = root;
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.testFragment = fragment;
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.compact = false;
        try {
            android.widget.LinearLayout controls = new android.widget.LinearLayout(activity);
            Runnable save = LiquidGlass.addControls(activity, controls);
            ((android.widget.RadioButton) find(controls, "Frosted")).setChecked(true);
            save.run();
            assertEquals(1, fragment.toolbarLayouts);
            ((android.widget.SeekBar) find(controls, "Glass strength")).setProgress(73);
            save.run();
            assertEquals(1, fragment.toolbarLayouts);
            ((android.widget.RadioButton) find(controls, "Original")).setChecked(true);
            save.run();
            assertEquals(2, fragment.toolbarLayouts);
        } finally {
            com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.testFragment = null;
            com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.compact = true;
            settings.edit().clear().commit();
        }
    }

    @Test public void clearGlassKeepsItsOutlineAndMenusKeepAReadableSurface() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        GlassSurface surface = new GlassSurface(new View(activity), null, 8);
        surface.setBounds(0, 0, 100, 100);
        Bitmap result = Bitmap.createBitmap(100, 100, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(result);
        for (boolean dark : new boolean[]{false, true}) {
            int base = dark ? 0xff242424 : 0xffffffff;
            for (boolean frosted : new boolean[]{false, true}) {
                surface.setPanel(false);
                surface.update(base, 100, frosted);
                result.eraseColor(0xff257bae);
                surface.draw(canvas);
                assertEquals(0xff257bae, result.getPixel(50, 50));
                assertNotEquals(0xff257bae, result.getPixel(50, 0));

                surface.setPanel(true);
                result.eraseColor(android.graphics.Color.TRANSPARENT);
                surface.draw(canvas);
                assertTrue(android.graphics.Color.alpha(result.getPixel(50, 50)) > 200);
            }
        }
    }

    @Test public void topDockUsesTheNativeWritingToolbarAndKeepsOnlyOneSurface() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().putBoolean("glass_enabled", true).putInt(LiquidGlass.STRENGTH, 100).commit();
        android.widget.FrameLayout toolbar = new android.widget.FrameLayout(activity);
        toolbar.setId(0x7f080780);
        toolbar.setElevation(5f);
        toolbar.setBackgroundResource(0x7f0705f8);
        android.graphics.drawable.Drawable nativeBar = toolbar.getBackground();
        View pens = new View(activity);
        pens.setId(0x7f080733);
        pens.setBackgroundResource(0x7f07015c);
        android.graphics.drawable.Drawable nativePens = pens.getBackground();
        toolbar.addView(pens);
        View tabBar = new View(activity);
        tabBar.setId(0x7f0806e9);
        tabBar.setBackgroundResource(0x7f0701b8);
        android.graphics.drawable.Drawable nativeTabs = tabBar.getBackground();
        toolbar.addView(tabBar);
        android.widget.LinearLayout root = new android.widget.LinearLayout(activity);
        root.setOrientation(android.widget.LinearLayout.VERTICAL);
        root.addView(toolbar, new android.widget.LinearLayout.LayoutParams(-1, 54));
        android.widget.FrameLayout doc = new android.widget.FrameLayout(activity);
        doc.setId(0x7f080773);
        View pdfSource = new View(activity);
        pdfSource.setId(0x7f0804a1);
        doc.addView(pdfSource, new android.widget.FrameLayout.LayoutParams(-1, -1));
        root.addView(doc, new android.widget.LinearLayout.LayoutParams(-1, 0, 1));
        activity.setContentView(root);

        LiquidGlass.applyEditor(toolbar, false);
        assertTrue(toolbar.getBackground() instanceof GlassSurface);
        Bitmap fullGlass = Bitmap.createBitmap(240, 54, Bitmap.Config.ARGB_8888);
        toolbar.getBackground().setBounds(0, 0, 240, 54);
        android.graphics.Outline outline = new android.graphics.Outline();
        toolbar.getOutlineProvider().getOutline(toolbar, outline);
        assertEquals(0f, outline.getAlpha(), 0f);
        assertEquals(5f, toolbar.getElevation(), 0f);
        toolbar.getBackground().draw(new Canvas(fullGlass));
        assertEquals(0, fullGlass.getPixel(120, 24));
        assertEquals(0, fullGlass.getPixel(120, 0));
        assertEquals(0, fullGlass.getPixel(0, 24));
        assertEquals(0, fullGlass.getPixel(120, 53));
        assertNull(pens.getBackground());
        assertNull(tabBar.getBackground());

        settings.edit().putBoolean("glass_frosted", true).commit();
        LiquidGlass.applyEditor(toolbar, false);
        int underlying = 0xff257bae;
        fullGlass.eraseColor(underlying);
        toolbar.getBackground().draw(new Canvas(fullGlass));
        assertEquals(underlying, fullGlass.getPixel(120, 24));
        assertEquals(underlying, fullGlass.getPixel(120, 53));

        settings.edit().putInt(LiquidGlass.STRENGTH, 56).commit();
        LiquidGlass.applyEditor(toolbar, false);
        fullGlass.eraseColor(underlying);
        toolbar.getBackground().draw(new Canvas(fullGlass));
        assertNotEquals(underlying, fullGlass.getPixel(120, 24));
        assertEquals(fullGlass.getPixel(120, 24), fullGlass.getPixel(120, 53));
        outline.setEmpty();
        toolbar.getOutlineProvider().getOutline(toolbar, outline);
        assertEquals(0f, outline.getAlpha(), 0f);

        LiquidGlass.applyEditor(toolbar, true);
        assertSame(nativeBar, toolbar.getBackground());
        assertTrue(tabBar.getBackground() instanceof GlassSurface);
        assertTrue(pens.getBackground() instanceof GlassSurface);
        settings.edit().clear().commit();
        LiquidGlass.applyEditor(toolbar, false);
        assertSame(nativeTabs, tabBar.getBackground());
        assertSame(nativePens, pens.getBackground());
    }

    @Test public void nineDotModeStylesTheTabletPenBankAndTheStandaloneButtons() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().putBoolean("glass_enabled", true).putInt(LiquidGlass.STRENGTH, 100).commit();
        android.widget.FrameLayout toolbar = new android.widget.FrameLayout(activity);
        toolbar.setId(0x7f080780);
        View penBank = new View(activity);
        penBank.setId(0x7f080733);
        penBank.setBackgroundResource(0x7f07015c);
        android.graphics.drawable.Drawable nativePens = penBank.getBackground();
        toolbar.addView(penBank);
        View dots = new View(activity);
        dots.setId(0x7f08073e);
        toolbar.addView(dots);
        View separator = new View(activity);
        separator.setId(0x7f080731);
        separator.setBackgroundResource(0x7f0700ed);
        android.graphics.drawable.Drawable nativeSeparator = separator.getBackground();
        toolbar.addView(separator);

        LiquidGlass.applyEditor(toolbar, true);
        assertTrue(penBank.getBackground() instanceof GlassSurface);
        assertTrue(dots.getBackground() instanceof GlassSurface);
        assertNotSame(nativeSeparator, separator.getBackground());
        Bitmap colors = Bitmap.createBitmap(180, 52, Bitmap.Config.ARGB_8888);
        Canvas backdrop = new Canvas(colors);
        android.graphics.Paint paint = new android.graphics.Paint();
        backdrop.drawColor(0xff25bf89);
        paint.setColor(0xff4071e0);
        backdrop.drawRect(90, 0, 180, 52, paint);
        penBank.getBackground().setBounds(0, 0, 180, 52);
        penBank.getBackground().draw(backdrop);
        assertEquals(0xff25bf89, colors.getPixel(50, 28));
        assertEquals(0xff4071e0, colors.getPixel(130, 28));
        assertEquals(0x3bffffff, LiquidGlass.glassDividerColor(activity));

        settings.edit().clear().commit();
        LiquidGlass.applyEditor(toolbar, false);
        assertSame(nativePens, penBank.getBackground());
        assertSame(nativeSeparator, separator.getBackground());
        assertNull(dots.getBackground());
    }

    @Test public void pageNavigationHasOneGlassSurfaceAndRestoresTheNativeBackgrounds() {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().putBoolean("glass_enabled", true).putInt(LiquidGlass.STRENGTH, 100).commit();
        android.widget.LinearLayout navigation = new android.widget.LinearLayout(activity);
        navigation.setBackgroundResource(0x7f050111);
        View files = new View(activity);
        files.setId(0x7f080438);
        files.setBackgroundResource(0x7f050116);
        android.graphics.drawable.Drawable nativeFiles = files.getBackground();
        navigation.addView(files);
        View divider = new View(activity);
        divider.setId(0x7f0805ec);
        divider.setBackgroundResource(0x7f05018c);
        android.graphics.drawable.Drawable nativeDivider = divider.getBackground();
        navigation.addView(divider);
        activity.setContentView(navigation);

        LiquidGlass.schedulePageNavigation(navigation);
        org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
        assertTrue(navigation.getBackground() instanceof GlassSurface);
        assertNull(files.getBackground());
        assertEquals(0x3bffffff, ((android.graphics.drawable.ColorDrawable) divider.getBackground()).getColor());
        settings.edit().putBoolean("glass_panels", false).commit();
        LiquidGlass.applyPageNavigation(navigation);
        assertSame(nativeFiles, files.getBackground());
        assertSame(nativeDivider, divider.getBackground());
    }

    @Test public void appearanceUsesTheNativeDetailsColumnOnATablet() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w920dp-h760dp-land-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout settings = new android.widget.LinearLayout(activity);
        android.widget.LinearLayout menu = new android.widget.LinearLayout(activity);
        menu.setOrientation(android.widget.LinearLayout.VERTICAL);
        android.widget.Button backup = new android.widget.Button(activity);
        backup.setId(0x7f0801b3);
        backup.setText("Backup");
        menu.addView(backup, new android.widget.LinearLayout.LayoutParams(-1, -2));
        settings.addView(menu, new android.widget.LinearLayout.LayoutParams(270, -1));
        android.widget.ScrollView details = new android.widget.ScrollView(activity);
        details.setId(0x7f0802d6);
        settings.addView(details, new android.widget.LinearLayout.LayoutParams(0, -1, 1));
        activity.setContentView(settings);
        SettingsTransfer.addToSettings(settings);

        assertTrue(find(menu, "Appearance · System (Dark)").performClick());
        View page = settings.findViewWithTag(AppearanceSettingsPage.TAG);
        assertSame(settings, page.getParent());
        assertEquals(View.VISIBLE, menu.getVisibility());
        assertEquals(View.GONE, details.getVisibility());
        assertEquals(1f, ((android.widget.LinearLayout.LayoutParams) page.getLayoutParams()).weight, 0);
        render(settings, 900, 650, "appearance-native-side-dark");
        assertTrue(AppearanceSettingsPage.dismissIn(settings));
        assertEquals(View.VISIBLE, details.getVisibility());
        assertFalse(activity.isFinishing());
    }

    @Test public void appearanceSettingsChooseSystemLightDarkOrAmoledIndependentlyFromTheDevice() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences appearance = activity.getSharedPreferences(ThemeMode.PREFERENCES, 0);
        appearance.edit().clear().commit();
        assertEquals(-100, ThemeMode.appCompatMode(activity, -100));
        activity.setContentView(new android.widget.FrameLayout(activity));
        AppearanceSettingsPage.open(activity, activity.findViewById(android.R.id.content), null);
        View page = activity.findViewById(android.R.id.content).findViewWithTag(AppearanceSettingsPage.TAG);
        assertNotNull(page);
        assertTrue(((android.widget.RadioButton) find(page, "System")).isChecked());
        assertNotNull(find(page, "Light"));
        assertNotNull(find(page, "Dark"));
        assertNotNull(find(page, "App icon"));
        assertNotNull(find(page, "Glass strength"));
        render(page, 720, 1040, "appearance-settings-light");
        ((android.widget.RadioButton) find(page, "Dark AMOLED")).setChecked(true);
        find(page, "Apply").performClick();
        assertEquals(ThemeMode.AMOLED, ThemeMode.current(activity));
        assertEquals(2, ThemeMode.appCompatMode(activity, -100));
        assertEquals(android.graphics.Color.BLACK, ThemeMode.surface(activity, PageChrome.SURFACE));
        appearance.edit().putInt(ThemeMode.MODE, ThemeMode.LIGHT).commit();
        assertEquals(1, ThemeMode.appCompatMode(activity, 2));
        appearance.edit().putInt(ThemeMode.MODE, ThemeMode.DARK).commit();
        assertEquals(2, ThemeMode.appCompatMode(activity, 1));
        appearance.edit().clear().commit();
        assertEquals(-100, ThemeMode.appCompatMode(activity, -100));
    }

    @Test public void nativePenAndNestedMenusKeepControlsAndReplaceTheOpaquePanel() {
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences settings = activity.getSharedPreferences("personal_toolbar", 0);
        settings.edit().putBoolean("glass_enabled", true).putInt(LiquidGlass.STRENGTH, 82).commit();
        android.widget.FrameLayout editor = new android.widget.FrameLayout(activity);
        activity.setContentView(editor);
        for (int id : new int[]{0x7f0801b6, 0x7f0801b9}) {
            android.widget.LinearLayout popup = new android.widget.LinearLayout(activity);
            popup.setId(id);
            popup.setBackgroundResource(0x7f0700d2);
            android.graphics.drawable.Drawable original = popup.getBackground();
            editor.addView(popup);
            android.widget.LinearLayout penTypes = new android.widget.LinearLayout(activity);
            penTypes.setId(0x7f0804c3);
            penTypes.setBackgroundColor(activity.getColor(PageChrome.SURFACE));
            android.graphics.drawable.Drawable typesFill = penTypes.getBackground();
            popup.addView(penTypes);
            View swatch = new View(activity);
            swatch.setBackgroundColor(0xff21b7a3);
            android.graphics.drawable.Drawable originalColor = swatch.getBackground();
            penTypes.addView(swatch);

            LiquidGlass.scheduleNativePopup(popup);
            org.robolectric.Shadows.shadowOf(android.os.Looper.getMainLooper()).idle();
            assertTrue(popup.getBackground() instanceof GlassSurface);
            assertNull(penTypes.getBackground());
            assertSame(originalColor, swatch.getBackground());

            settings.edit().putBoolean("glass_panels", false).commit();
            LiquidGlass.applyNativePopup(popup);
            assertSame(original, popup.getBackground());
            assertSame(typesFill, penTypes.getBackground());
            settings.edit().putBoolean("glass_panels", true).commit();
        }
        android.graphics.drawable.GradientDrawable section =
                (android.graphics.drawable.GradientDrawable) LiquidGlass.stylusSectionBackground(activity);
        assertTrue(android.graphics.Color.alpha(section.getColor().getDefaultColor()) < 32);
        settings.edit().clear().commit();
        section = (android.graphics.drawable.GradientDrawable) LiquidGlass.stylusSectionBackground(activity);
        assertEquals(255, android.graphics.Color.alpha(section.getColor().getDefaultColor()));
    }

    @Test public void liquidGlassPreviewsStrengthAndRestoresTheOriginalToolbar() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.SharedPreferences prefs = activity.getSharedPreferences("personal_toolbar", 0);
        prefs.edit().clear().commit();
        LiquidGlass.open(activity);
        View panel = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        android.widget.RadioButton original = (android.widget.RadioButton) find(panel, "Original");
        android.widget.SeekBar strength = (android.widget.SeekBar) find(panel, "Glass strength");
        assertTrue(original.isChecked());
        assertFalse(strength.isEnabled());
        android.widget.Switch panels = (android.widget.Switch) find(panel, "Panels and menus");
        assertFalse(panels.isEnabled());
        ((android.widget.RadioButton) find(panel, "Frosted")).setChecked(true);
        assertTrue(panels.isEnabled());
        panels.setChecked(false);
        strength.setProgress(94);
        assertTrue(strength.isEnabled());
        assertNotNull(find(panel, "Transparency   94%"));
        render(panel, 450, 530, "frosted-glass-settings-dark");
        assertFalse(prefs.getBoolean("glass_enabled", false));
        find(panel, "Apply").performClick();
        assertEquals(94, prefs.getInt(LiquidGlass.STRENGTH, 0));
        assertTrue(prefs.getBoolean("glass_enabled", false));
        assertTrue(prefs.getBoolean("glass_frosted", false));
        assertFalse(prefs.getBoolean("glass_panels", true));
        View modal = new View(activity);
        modal.setBackgroundResource(PageChrome.FRAME);
        android.graphics.drawable.Drawable nativePanel = modal.getBackground();
        LiquidGlass.applyPanel(modal);
        assertSame(nativePanel, modal.getBackground());
        prefs.edit().putBoolean("glass_panels", true).apply();
        LiquidGlass.applyPanel(modal);
        assertTrue(modal.getBackground() instanceof GlassSurface);

        android.widget.FrameLayout editor = new android.widget.FrameLayout(activity);
        View toolbar = new View(activity);
        toolbar.setId(0x7f08072d);
        toolbar.setPadding(7, 2, 9, 3);
        android.graphics.drawable.Drawable nativeBackground = new android.graphics.drawable.ColorDrawable(0xff242424);
        toolbar.setBackground(nativeBackground);
        editor.addView(toolbar);
        View recordingGroup = new View(activity);
        recordingGroup.setTag("personal_recording_page_group");
        android.graphics.drawable.Drawable recordingBackground = new android.graphics.drawable.ColorDrawable(0xff242424);
        recordingGroup.setBackground(recordingBackground);
        editor.addView(recordingGroup);
        View history = new View(activity);
        history.setId(0x7f080738);
        history.setBackground(new android.graphics.drawable.InsetDrawable(activity.getDrawable(0x7f07015c), 0, 6, 0, 6));
        editor.addView(history);
        LiquidGlass.applyEditor(editor, false);
        assertTrue(toolbar.getBackground() instanceof GlassSurface);
        assertEquals(7, toolbar.getPaddingLeft());

        assertTrue(((GlassSurface) toolbar.getBackground()).isFrosted());
        assertNull(recordingGroup.getBackground());
        LiquidGlass.applyEditor(editor, true);
        assertSame(nativeBackground, toolbar.getBackground());
        assertTrue(recordingGroup.getBackground() instanceof GlassSurface);
        assertTrue(history.getBackground() instanceof GlassSurface);
        Bitmap frame = Bitmap.createBitmap(100, 52, Bitmap.Config.ARGB_8888);
        history.getBackground().setBounds(0, 0, 100, 52);
        history.getBackground().draw(new Canvas(frame));
        assertEquals(android.graphics.Color.TRANSPARENT, frame.getPixel(50, 3));
        assertEquals(GlassSurface.tintOpacity(94, true, true, false), android.graphics.Color.alpha(frame.getPixel(50, 22)));
        LiquidGlass.applyEditor(editor, false);
        assertNull(recordingGroup.getBackground());

        View libraryButton = new View(activity);
        libraryButton.setId(0x7f080746);
        android.widget.FrameLayout library = new android.widget.FrameLayout(activity);
        android.widget.FrameLayout libraryBar = new android.widget.FrameLayout(activity);
        libraryBar.setId(0x7f0807dd);
        libraryBar.setBackground(nativeBackground);
        library.addView(libraryBar);
        View filters = new View(activity);
        filters.setId(0x7f08010e);
        filters.setBackgroundColor(0xff242424);
        android.graphics.drawable.Drawable nativeFilters = filters.getBackground();
        library.addView(filters);
        View tiles = new View(activity);
        tiles.setId(0x7f080877);
        library.addView(tiles);
        activity.setContentView(library);
        libraryBar.addView(libraryButton);
        LiquidGlass.applyLibrary(library);
        assertSame(nativeBackground, libraryBar.getBackground());
        assertSame(nativeFilters, filters.getBackground());
        assertNull(libraryButton.getForeground());
        Bitmap header = Bitmap.createBitmap(240, 52, Bitmap.Config.ARGB_8888);
        libraryBar.getBackground().setBounds(0, 0, 240, 52);
        libraryBar.getBackground().draw(new Canvas(header));
        assertEquals(header.getPixel(120, 20), header.getPixel(0, 20));
        assertEquals(header.getPixel(120, 20), header.getPixel(120, 0));
        assertEquals(header.getPixel(120, 20), header.getPixel(120, 51));
        assertEquals(0xff242424, header.getPixel(120, 20));
        prefs.edit().putBoolean("glass_library", false).apply();
        LiquidGlass.applyLibrary(library);
        assertSame(nativeBackground, libraryBar.getBackground());
        assertTrue(toolbar.getBackground() instanceof GlassSurface);
        prefs.edit().putBoolean("glass_enabled", false).apply();
        LiquidGlass.applyEditor(editor, false);
        assertSame(nativeBackground, toolbar.getBackground());
        assertSame(recordingBackground, recordingGroup.getBackground());
        assertEquals(7, toolbar.getPaddingLeft());
        prefs.edit().clear().commit();

        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity light = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        LiquidGlass.open(light);
        View lightPanel = ShadowDialog.getLatestDialog().getWindow().getDecorView();
        ((android.widget.RadioButton) find(lightPanel, "Liquid")).setChecked(true);
        ((android.widget.SeekBar) find(lightPanel, "Glass strength")).setProgress(100);
        render(lightPanel, 450, 512, "liquid-glass-settings-light");
        find(lightPanel, "Cancel").performClick();
        assertFalse(prefs.getBoolean("glass_enabled", false));
    }

    @Test public void nativeBackupPageKeepsDocumentActionsAndOpensSettingsFilePickers() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout menu = new android.widget.LinearLayout(activity);
        android.widget.Button existing = new android.widget.Button(activity);
        existing.setId(0x7f0801b3);
        menu.addView(existing, new android.widget.LinearLayout.LayoutParams(-1, 60));
        activity.setContentView(menu);
        SettingsTransfer.addToSettings(menu);
        SettingsTransfer.addToSettings(menu);
        assertEquals(2, menu.getChildCount());
        assertNull(find(menu, "Stylus settings"));
        assertTrue(find(menu, "Appearance · System (Dark)").performClick());
        android.widget.FrameLayout host = activity.findViewById(android.R.id.content);
        View appearancePage = host.findViewWithTag(AppearanceSettingsPage.TAG);
        assertNotNull(appearancePage);
        assertNull(org.robolectric.Shadows.shadowOf(activity).getNextStartedActivity());
        assertSame(menu, host.getChildAt(0));
        assertEquals(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS, menu.getImportantForAccessibility());
        AppearanceSettingsPage.open(activity, activity.findViewById(android.R.id.content), null);
        assertEquals(2, host.getChildCount());
        assertTrue(find(appearancePage, "Back").performClick());
        assertNull(host.findViewWithTag(AppearanceSettingsPage.TAG));
        assertEquals(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO, menu.getImportantForAccessibility());
        assertFalse(activity.isFinishing());

        android.widget.LinearLayout backup = new android.widget.LinearLayout(activity);
        backup.setOrientation(android.widget.LinearLayout.VERTICAL);
        android.widget.LinearLayout documents = new android.widget.LinearLayout(activity);
        documents.setOrientation(android.widget.LinearLayout.VERTICAL);
        android.widget.Button nativeBackup = new android.widget.Button(activity);
        nativeBackup.setId(0x7f080270);
        nativeBackup.setText("Data backup");
        int[] nativeInvocations = {0};
        nativeBackup.setOnClickListener(view -> nativeInvocations[0]++);
        documents.addView(nativeBackup);
        android.widget.Button nativeRestore = new android.widget.Button(activity);
        nativeRestore.setId(0x7f080274);
        nativeRestore.setText("Data restore");
        documents.addView(nativeRestore);
        backup.addView(documents);
        activity.setContentView(backup);
        SettingsTransfer.installBackupPage(backup);
        SettingsTransfer.installBackupPage(backup);
        assertEquals(1, backup.getChildCount());
        assertSame(nativeBackup, backup.findViewById(0x7f080270));
        assertSame(nativeRestore, backup.findViewById(0x7f080274));
        assertEquals("Back up documents", nativeBackup.getText().toString());
        assertEquals("Restore documents", nativeRestore.getText().toString());
        assertTrue(nativeBackup.getBackground() instanceof android.graphics.drawable.RippleDrawable);
        assertTrue(nativeRestore.getBackground() instanceof android.graphics.drawable.RippleDrawable);
        nativeBackup.performClick();
        assertEquals(1, nativeInvocations[0]);
        render(backup, 560, 580, "unified-backup-dark");
        assertTrue(find(backup, "Export settings").performClick());
        assertEquals(Intent.ACTION_CREATE_DOCUMENT,
                org.robolectric.Shadows.shadowOf(activity).getNextStartedActivityForResult().intent.getAction());
        assertTrue(find(backup, "Import settings").performClick());
        assertEquals(Intent.ACTION_OPEN_DOCUMENT,
                org.robolectric.Shadows.shadowOf(activity).getNextStartedActivityForResult().intent.getAction());
    }

    @Test public void backupTypographyAndSurfacesFollowAllFourAppearanceModes() throws Exception {
        String[] names = {"system", "light", "dark", "amoled"};
        for (int mode = ThemeMode.SYSTEM; mode <= ThemeMode.AMOLED; mode++) {
            boolean dark = mode >= ThemeMode.DARK;
            RuntimeEnvironment.setQualifiers("en-rUS-w600dp-h800dp-port-" + (dark ? "night" : "notnight") + "-mdpi");
            PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
            android.content.SharedPreferences appearance = activity.getSharedPreferences(ThemeMode.PREFERENCES, 0);
            appearance.edit().putInt(ThemeMode.MODE, mode).commit();

            android.widget.LinearLayout backup = new android.widget.LinearLayout(activity);
            backup.setOrientation(android.widget.LinearLayout.VERTICAL);
            android.widget.Button save = new android.widget.Button(activity);
            save.setId(0x7f080270);
            backup.addView(save);
            android.widget.Button restore = new android.widget.Button(activity);
            restore.setId(0x7f080274);
            backup.addView(restore);
            activity.setContentView(backup);
            SettingsTransfer.installBackupPage(backup);

            android.widget.Button export = (android.widget.Button) find(backup, "Export settings");
            assertNotNull(export);
            int card = ((android.graphics.drawable.GradientDrawable) ((View) save.getParent()).getBackground())
                    .getColor().getDefaultColor();
            assertEquals(activity.getColor(PageChrome.INK), save.getCurrentTextColor());
            assertEquals(save.getCurrentTextColor(), export.getCurrentTextColor());
            assertTrue(Math.abs(android.graphics.Color.luminance(save.getCurrentTextColor())
                    - android.graphics.Color.luminance(card)) > .7f);
            if (mode == ThemeMode.AMOLED) assertEquals(android.graphics.Color.BLACK, card);
            render(backup, 560, 520, "backup-page-" + names[mode]);
            appearance.edit().clear().commit();
        }
    }

    @Test public void appIconCanBeSelectedFromSettingsAndOnlyOneAliasIsEnabled() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-night-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.pm.PackageManager manager = activity.getPackageManager();
        String[] colors = {"Violet", "Teal", "Blue", "Clay", "Sand", "Olive"};
        for (int i = 0; i < colors.length; i++) {
            android.content.pm.ActivityInfo alias = new android.content.pm.ActivityInfo();
            alias.packageName = activity.getPackageName();
            alias.applicationInfo = activity.getApplicationInfo();
            alias.name = alias.packageName + ".launcher." + colors[i];
            alias.enabled = colors[i].equals("Sand");
            alias.exported = true;
            alias.icon = 0x7f070604 + 3 * i;
            org.robolectric.Shadows.shadowOf(manager).addOrUpdateActivity(alias);
            android.graphics.drawable.Drawable icon = activity.getDrawable(alias.icon);
            assertTrue(icon instanceof android.graphics.drawable.AdaptiveIconDrawable);
            assertNotNull(((android.graphics.drawable.AdaptiveIconDrawable) icon).getBackground());
            assertNotNull(((android.graphics.drawable.AdaptiveIconDrawable) icon).getForeground());
        }
        View page = AppearanceSettingsPage.createPage(activity, () -> AppearanceSettingsPage.dismiss(activity));
        activity.setContentView(page);
        assertEquals("Sand", AppIconChoice.current(activity));
        assertTrue(page.findViewWithTag("app_icon_card").performClick());
        Dialog dialog = ShadowDialog.getLatestDialog();
        View sheet = dialog.getWindow().getDecorView();
        assertTrue(sheet.findViewWithTag("icon_Sand").isSelected());
        sheet.findViewWithTag("icon_Olive").performClick();
        assertFalse(sheet.findViewWithTag("icon_Sand").isSelected());
        assertTrue(sheet.findViewWithTag("icon_Olive").isSelected());
        assertEquals("Sand", AppIconChoice.current(activity));
        render(sheet, 454, 395, "app-icon-chooser-dark");
        find(sheet, "Apply").performClick();
        assertFalse(dialog.isShowing());
        assertEquals("Olive", AppIconChoice.current(activity));
        assertNotNull(find(page.findViewWithTag("app_icon_card"),"Olive"));
        for (String color : colors) {
            int state = manager.getComponentEnabledSetting(new android.content.ComponentName(
                    activity.getPackageName(), activity.getPackageName() + ".launcher." + color));
            assertEquals(color.equals("Olive") ? android.content.pm.PackageManager.COMPONENT_ENABLED_STATE_ENABLED
                    : android.content.pm.PackageManager.COMPONENT_ENABLED_STATE_DISABLED, state);
        }
        AppIconChoice.restore(activity, "Teal");
        assertEquals(0x7f070607, AppIconChoice.currentDrawable(activity));
    }

    @Test public void signedApkDeclaresAnEnabledDefaultLauncherAndFiveAlternateIcons() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w800dp-h950dp-port-notnight-mdpi");
        PreviewActivity activity = Robolectric.buildActivity(PreviewActivity.class).setup().get();
        int flags = android.content.pm.PackageManager.GET_ACTIVITIES
                | android.content.pm.PackageManager.MATCH_DISABLED_COMPONENTS;
        android.content.pm.PackageInfo archive = activity.getPackageManager()
                .getPackageArchiveInfo(System.getProperty("reference.apk"), flags);
        assertNotNull(archive);
        assertEquals("com.greatnotes.personal", archive.packageName);
        int aliases = 0;
        int enabled = 0;
        for (android.content.pm.ActivityInfo entry : archive.activities) {
            if (!entry.name.startsWith("com.greatnotes.personal.launcher.")) continue;
            aliases++;
            assertEquals("com.flexcil.flexcilnote.MainActivity", entry.targetActivity);
            assertEquals(0x7f1301d7, entry.theme);
            assertTrue(entry.exported);
            if (entry.enabled) {
                enabled++;
                assertEquals("com.greatnotes.personal.launcher.Sand", entry.name);
                assertEquals(0x7f070610, entry.icon);
            }
        }
        assertEquals(6, aliases);
        assertEquals(1, enabled);
    }

    private static void measure(View view, int width, int height) {
        view.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY));
        view.layout(0, 0, width, height);
    }

    private static void render(View view, int width, int height, String name) throws Exception {
        view.measure(View.MeasureSpec.makeMeasureSpec(width, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY));
        view.layout(0, 0, width, height);
        Bitmap map = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(map);
        canvas.drawColor(0xffe0e6ec);
        view.draw(canvas);
        try (FileOutputStream output = new FileOutputStream(new File(System.getProperty("preview.output"), name + ".png"))) {
            map.compress(Bitmap.CompressFormat.PNG, 100, output);
        }
    }

    private static View find(View view, String value) {
        if (value.contentEquals(view.getContentDescription() == null ? "" : view.getContentDescription())) return view;
        if (view instanceof TextView && value.contentEquals(((TextView) view).getText())) return view;
        if (view instanceof ViewGroup) {
            ViewGroup parent = (ViewGroup) view;
            for (int i = 0; i < parent.getChildCount(); i++) {
                View found = find(parent.getChildAt(i), value);
                if (found != null) return found;
            }
        }
        return null;
    }
    @Test public void arabicNativeLibraryAndViewerKeepCorrectResourcesAndBounds() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w1000dp-h700dp-land-notnight-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        assertEquals("المستندات",a.getString(0x7f12016d));
        assertEquals("الإعدادات",a.getString(0x7f1202b6));
        assertEquals("ملاحظة بلا عنوان",a.getString(0x7f120559));
        assertEquals("تخصيص شريط الأدوات",a.getString(0x7f12048f));
        assertTrue(a.getString(0x7f12037a,5,48).matches("صفحة [٥5] من [٤4][٨8]"));
        assertEquals("الإيماءات",a.getString(0x7f12046a));
        assertEquals("تراجع",a.getString(0x7f1205c8));
        android.widget.LinearLayout workspace=new android.widget.LinearLayout(a);
        a.setContentView(workspace);
        ArabicLayout.workspace(a);
        android.widget.RelativeLayout row=new android.widget.RelativeLayout(a);
        TextView name=new TextView(a);
        name.setText(a.getString(0x7f12049b));
        name.setTextSize(18);
        row.addView(name,new android.widget.RelativeLayout.LayoutParams(-2,-1));
        android.widget.LinearLayout buttons=new android.widget.LinearLayout(a);
        buttons.addView(new android.widget.Switch(a));
        android.widget.RelativeLayout.LayoutParams end=new android.widget.RelativeLayout.LayoutParams(67,-1);
        end.addRule(android.widget.RelativeLayout.ALIGN_PARENT_END);
        row.addView(buttons,end);
        workspace.addView(row,new android.widget.LinearLayout.LayoutParams(218,48));
        ArabicLayout.settings(row);
        render(workspace,400,80,"rtl-toolbar26");
        assertEquals(View.LAYOUT_DIRECTION_LTR,workspace.getLayoutDirection());
        assertEquals(View.LAYOUT_DIRECTION_RTL,row.getLayoutDirection());
        assertTrue("label "+name.getLeft()+" to "+name.getRight()+" control "+buttons.getLeft()+" to "+buttons.getRight()+" id "+buttons.getId(),name.getLeft()>=buttons.getRight());
        assertTrue(name.getRight()<=row.getWidth());
        assertTrue(name.getWidth()>110);
        assertEquals(0,name.getLayout().getEllipsisCount(0));
        assertEquals(View.LAYOUT_DIRECTION_RTL,a.getResources().getConfiguration().getLayoutDirection());
        RuntimeEnvironment.setQualifiers("en-rUS-w1000dp-h700dp-land-notnight-mdpi");
        PreviewActivity english=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        assertEquals("Documents",english.getString(0x7f12016d));
    }

    @Test public void honorChoiceTestAndMappingPersistAndIgnoreKeyRepeats() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w820dp-h960dp-port-night-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        StylusSettings.install(a);
        View root=a.findViewById(android.R.id.content);
        TextView value=root.findViewWithTag("honor_single");
        assertEquals("معطّل",value.getText().toString());
        ((View)value.getParent()).performClick();
        Dialog chooser=ShadowDialog.getLatestDialog();
        find(chooser.getWindow().getDecorView(),"تراجع").performClick();
        assertEquals(4,HonorPen.action(a));
        assertEquals("تراجع",value.getText().toString());
        root.findViewWithTag("honor_learn").performClick();
        Dialog test=ShadowDialog.getLatestDialog();
        View content=test.getWindow().getDecorView();
        View save=find(content,"حفظ");
        assertFalse(save.isEnabled());
        android.view.KeyEvent key=new android.view.KeyEvent(100,100,0,701,0);
        assertFalse(HonorPen.candidate(new android.view.KeyEvent(0,android.view.KeyEvent.KEYCODE_VOLUME_UP)));
        assertFalse(HonorPen.candidate(new android.view.KeyEvent(0,android.view.KeyEvent.KEYCODE_G)));
        assertTrue(test.dispatchKeyEvent(key));
        assertTrue(save.isEnabled());
        render(content,440,288,"honor-learn26");
        save.performClick();
        assertFalse(test.isShowing());
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.presses=0;
        assertTrue(HonorPen.key(a,key));
        assertTrue(HonorPen.key(a,new android.view.KeyEvent(100,105,0,701,1)));
        assertTrue(HonorPen.key(a,new android.view.KeyEvent(100,115,1,701,0)));
        assertFalse(HonorPen.key(a,new android.view.KeyEvent(100,120,0,703,0)));
        assertEquals(1,com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.presses);
        assertEquals(4,com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.command);
        StylusSettings.install(a);
        assertEquals("تراجع",((TextView)a.findViewById(android.R.id.content).findViewWithTag("honor_single")).getText().toString());
        android.content.SharedPreferences p=HonorPen.prefs(a);
        p.edit().remove("honor_key").commit();
        assertTrue(HonorPen.matches(p,new android.view.KeyEvent(0,308),true));
        assertFalse(HonorPen.matches(p,new android.view.KeyEvent(0,308),false));
        assertFalse(HonorPen.matches(p,new android.view.KeyEvent(0,93),true));
    }

    private static android.view.MotionEvent penPress(long time,int state) {
        android.view.MotionEvent.PointerProperties props=new android.view.MotionEvent.PointerProperties();
        props.id=0;
        props.toolType=android.view.MotionEvent.TOOL_TYPE_STYLUS;
        android.view.MotionEvent.PointerCoords coords=new android.view.MotionEvent.PointerCoords();
        return android.view.MotionEvent.obtain(0,time,android.view.MotionEvent.ACTION_HOVER_MOVE,1,
                new android.view.MotionEvent.PointerProperties[]{props},new android.view.MotionEvent.PointerCoords[]{coords},
                0,state,1f,1f,0,0,android.view.InputDevice.SOURCE_STYLUS,0);
    }

    @Test public void honorMotionLearningAndDuplicateChannels() {
        RuntimeEnvironment.setQualifiers("en-rUS-w820dp-h960dp-port-notnight-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        StylusSettings.install(a);
        a.findViewById(android.R.id.content).findViewWithTag("honor_learn").performClick();
        Dialog test=ShadowDialog.getLatestDialog();
        assertTrue(test.dispatchGenericMotionEvent(penPress(5,32)));
        find(test.getWindow().getDecorView(),"Save").performClick();
        android.content.SharedPreferences p=HonorPen.prefs(a);
        assertEquals(-32,p.getInt("honor_key",0));
        assertFalse(HonorPen.motion(a,penPress(7,32)));
        p.edit().putInt("honor_single",3).commit();
        com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.presses=0;
        assertFalse(HonorPen.motion(a,penPress(14,64)));
        assertTrue(HonorPen.motion(a,penPress(19,32)));
        assertTrue(HonorPen.motion(a,penPress(20,32)));
        assertTrue(HonorPen.motion(a,penPress(24,0)));
        p.edit().putInt("honor_key",309).putInt("honor_source",new android.view.KeyEvent(0,308).getSource()).commit();
        assertTrue(HonorPen.key(a,new android.view.KeyEvent(26,26,0,308,0)));
        assertEquals(1,com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.presses);
        assertTrue(HonorPen.key(a,new android.view.KeyEvent(530,530,0,308,0)));
        assertEquals(2,com.flexcil.flexcilnote.xiaomi.XiaomiPenHelper.presses);
    }

    @Test public void arabicPenInsideViewerAndSettingsBackupRoundTrip() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rSA-ldrtl-w800dp-h950dp-port-night-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout menu=new android.widget.LinearLayout(a);
        menu.setOrientation(android.widget.LinearLayout.VERTICAL);
        android.widget.Button backup=new android.widget.Button(a);
        backup.setId(0x7f0801b3);
        backup.setText(a.getString(0x7f120453));
        menu.addView(backup,new android.widget.LinearLayout.LayoutParams(-1,50));
        a.setContentView(menu);
        ArabicLayout.workspace(a);
        SettingsTransfer.addToSettings(menu);
        SettingsTransfer.addToSettings(menu);
        render(menu,220,160,"arabic-menu26");
        assertEquals(2,menu.getChildCount());
        assertNull(find(menu,"إعدادات القلم"));
        StylusSettings.open(menu);
        Dialog d=ShadowDialog.getLatestDialog();
        View root=d.getWindow().getDecorView();
        assertNotNull(find(root,"قلم هونر"));
        assertTrue(root.findViewWithTag("honor_learn").performClick());
        Dialog probe=ShadowDialog.getLatestDialog();
        probe.dispatchGenericMotionEvent(penPress(2,32));
        find(probe.getWindow().getDecorView(),"حفظ").performClick();
        ((View)root.findViewWithTag("honor_single").getParent()).performClick();
        find(ShadowDialog.getLatestDialog().getWindow().getDecorView(),"تراجع").performClick();
        android.content.SharedPreferences p=HonorPen.prefs(a);
        assertEquals(4,HonorPen.action(a));
        assertEquals(-32,p.getInt("honor_key",0));
        d.dismiss();
        File config=new File(a.getFilesDir(),"honor-config"),platform=new File(a.getFilesDir(),"honor-platform");
        config.mkdirs(); platform.mkdirs();
        greatnotes.SettingsStorage.config=config.getPath();
        greatnotes.SettingsStorage.platform=platform.getPath();
        byte[] backupBytes=SettingsArchive.export(a);
        p.edit().clear().commit();
        assertEquals(0,HonorPen.action(a));
        SettingsArchive.stage(a,new java.io.ByteArrayInputStream(backupBytes));
        SettingsArchive.applyPending(a);
        assertEquals(4,HonorPen.action(a));
        assertEquals(-32,p.getInt("honor_key",0));
    }
    @Test public void colorsPreviewOnlyUntilAppliedAndLanguageDoesNotChangeDevice() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w850dp-h1120dp-port-night-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        View page=AppearanceSettingsPage.createPage(a,()->{});
        a.setContentView(page);
        assertEquals(27,ThemeCatalog.ALL.length);
        assertTrue(page.findViewWithTag("theme_0").isSelected());
        page.findViewWithTag("theme_expand").performClick();
        for(int i=0;i<27;i++){
            View t=page.findViewWithTag("theme_"+i);
            assertNotNull(t);
            t.performClick();
            for(int j=0;j<27;j++) assertEquals(j==i,page.findViewWithTag("theme_"+j).isSelected());
        }
        assertEquals(0,ThemeChoice.current(a));
        page.findViewWithTag("theme_24").performClick();
        ((android.widget.RadioButton)find(page,"أسود AMOLED")).setChecked(true);
        page.findViewWithTag("theme_expand").performClick();
        assertTrue(page.findViewWithTag("theme_24").isSelected());
        page.findViewWithTag("lang_2").performClick();
        assertEquals(0,AppLanguage.current(a));
        render(page,600,1030,"themes27-ar");
        find(page,"تطبيق").performClick();
        assertEquals(2,AppLanguage.current(a));
        assertEquals(24,ThemeChoice.current(a));
        assertEquals(3,ThemeMode.current(a));
        assertEquals("en",AppLanguage.localize(a).getResources().getConfiguration().getLocales().get(0).getLanguage());
        assertEquals("ar",a.getResources().getConfiguration().getLocales().get(0).getLanguage());
        assertTrue(ThemeMode.activityContext(a).getResources().getConfiguration().getLayoutDirection()==0);
    }

    @Test public void allColorTablesArePackagedAndPreviewsFitPhone() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w360dp-h800dp-port-notnight-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        View page=AppearanceSettingsPage.createPage(a,()->{});
        a.setContentView(page);
        page.findViewWithTag("theme_expand").performClick();
        page.findViewWithTag("theme_12").performClick();
        render(page,350,1830,"themes27-phone");
        for(int n=1;n<=26;n++){
            for(int id:new int[]{n,n+100}) {
                try(java.io.InputStream in=a.getResources().getAssets().open("themes/palette-"+id+".arsc")) {
                    assertEquals(2,in.read());
                }
            }
            ViewGroup t=page.findViewWithTag("theme_"+n);
            TextView name=(TextView)t.getChildAt(1);
            assertTrue(name.getWidth()>60);
            assertEquals(1,name.getLineCount());
        }
        assertEquals(0,ThemeChoice.current(a));
        a.getSharedPreferences(ThemeMode.PREFERENCES,0).edit().putInt("palette",99).putInt("language",23).commit();
        assertEquals(0,ThemeChoice.current(a));
        assertSame(a,AppLanguage.localize(a));
    }

    @Test public void backupSelectionMovesAndRestoresWhenLeavingAppearance() throws Exception {
        RuntimeEnvironment.setQualifiers("ar-rEG-ldrtl-w900dp-h810dp-land-night-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.widget.LinearLayout settings=new android.widget.LinearLayout(a);
        android.widget.LinearLayout menu=PageChrome.vertical(a);
        settings.addView(menu,new android.widget.LinearLayout.LayoutParams(240,-1));
        android.widget.Button backup=new android.widget.Button(a);
        menu.setBackgroundColor(a.getColor(0x7f05006b));
        backup.setText("النسخ الاحتياطي");
        backup.setId(0x7f0801b3);
        backup.setBackgroundResource(0x7f0705e5);
        menu.addView(backup,new android.widget.LinearLayout.LayoutParams(-1,52));
        android.widget.ScrollView detail=new android.widget.ScrollView(a);
        detail.setId(0x7f0802d6);
        settings.addView(detail,new android.widget.LinearLayout.LayoutParams(0,-1,1));
        a.setContentView(settings);
        ArabicLayout.workspace(a);
        SettingsTransfer.addToSettings(settings);
        View appearance=menu.findViewWithTag("great_notes_theme");
        backup.setSelected(true);
        for(int n=0;n<3;n++){
            appearance.performClick();
            assertTrue(appearance.isSelected());
            assertFalse(backup.isSelected());
            assertEquals(View.GONE,detail.getVisibility());
            if(n==0) render(settings,900,800,"selected27");
            if(n==0) find(settings,"رجوع").performClick();
            else assertTrue(AppearanceSettingsPage.dismissIn(settings));
            assertEquals(View.VISIBLE,detail.getVisibility());
            assertFalse(appearance.isSelected());
            assertTrue(backup.isSelected());
        }
    }

    @Test public void themeResourceSwitchAndReset() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w900dp-h810dp-land-night-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.Context c=new android.content.ContextWrapper(a) {
            @Override public android.content.res.AssetManager getAssets(){return a.getResources().getAssets();}
        };
        for(int id=26;id>=0;id--) {
            c.getSharedPreferences(ThemeMode.PREFERENCES,0).edit().putInt("palette",id).commit();
            ThemeMode.restorePalette(c);
            assertEquals(ThemeCatalog.ALL[id].accent(true),c.getResources().getColor(PageChrome.ACCENT,null));
            assertEquals(ThemeCatalog.ALL[id].surface(true,false),c.getResources().getColor(0x7f050190,null));
            if (id>0) {
                c.getSharedPreferences(ThemeMode.PREFERENCES,0).edit().putInt("mode",3).commit();
                ThemeMode.restorePalette(c);
                assertEquals(0xff000000,c.getResources().getColor(0x7f050190,null));
                assertEquals(ThemeCatalog.ALL[id].accent(true),c.getResources().getColor(0x7f050194,null));
                c.getSharedPreferences(ThemeMode.PREFERENCES,0).edit().putInt("mode",0).commit();
            }
        }
    }

    @Test public void restoreLanguageAndApplyDayThemesWithoutChangingTheDevice() throws Exception {
        RuntimeEnvironment.setQualifiers("en-rUS-w900dp-h810dp-land-notnight-mdpi");
        PreviewActivity a=Robolectric.buildActivity(PreviewActivity.class).setup().get();
        android.content.Context c=new android.content.ContextWrapper(a) {
            @Override public android.content.res.AssetManager getAssets(){return a.getResources().getAssets();}
        };
        android.content.SharedPreferences preferences=c.getSharedPreferences(ThemeMode.PREFERENCES,0);
        preferences.edit().putInt("language",1).putInt("mode",1).commit();
        android.content.res.Configuration mixed=ThemeMode.activityContext(a).getResources().getConfiguration();
        assertEquals("ar",mixed.getLocales().get(0).getLanguage());
        assertEquals(1,mixed.getLayoutDirection());
        assertEquals("en",a.getResources().getConfiguration().getLocales().get(0).getLanguage());
        preferences.edit().putInt("language",0).commit();
        assertSame(a,AppLanguage.localize(a));
        for(int id=26;id>=0;id--) {
            preferences.edit().putInt("palette",id).commit();
            ThemeMode.restorePalette(c);
            assertEquals(ThemeCatalog.ALL[id].accent(false),c.getResources().getColor(0x7f050194,null));
            assertEquals(ThemeCatalog.ALL[id].surface(false,false),c.getResources().getColor(0x7f050190,null));
            assertEquals(ThemeCatalog.ALL[id].bar(false,false),c.getResources().getColor(0x7f050231,null));
            if(id==2) {
                View page=AppearanceSettingsPage.createPage(a,()->{});
                a.setContentView(page);
                render(page,480,1020,"lagoon27");
                ViewGroup card=page.findViewWithTag("app_icon_card");
                assertTrue(card.getChildAt(0).getWidth()>=70);
                assertNotNull(find(card,"Sand"));
                card.performClick();
                Dialog dialog=ShadowDialog.getLatestDialog();
                dialog.getWindow().getDecorView().findViewWithTag("icon_Teal").performClick();
                find(dialog.getWindow().getDecorView(),"Cancel").performClick();
                assertTrue(find(card,"Sand")!=null);
                assertEquals("Sand",AppIconChoice.current(a));
            }
        }
    }
}
