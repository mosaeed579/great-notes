package personal;

import android.app.Activity;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.os.Bundle;

public class PreviewActivity extends Activity {
    private Resources previewResources;
    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getApplicationInfo().flags |= android.content.pm.ApplicationInfo.FLAG_SUPPORTS_RTL;
        try {
            Resources system = super.getResources();
            Class<?> apkType = Class.forName("android.content.res.ApkAssets");
            Object apk = apkType.getMethod("loadFromPath", String.class).invoke(null, System.getProperty("reference.apk"));
            Class<?> builderType = Class.forName("android.content.res.AssetManager$Builder");
            Object builder = builderType.getConstructor().newInstance();
            builderType.getMethod("addApkAssets", apkType).invoke(builder, apk);
            AssetManager assets = (AssetManager) builderType.getMethod("build").invoke(builder);
            previewResources = new Resources(assets, system.getDisplayMetrics(), system.getConfiguration());
            if (previewResources.getColor(0x7f05009a, null) == 0) throw new IllegalStateException("Missing native palette");
        } catch (Exception failure) {
            throw new IllegalStateException("Could not open the reference APK resources", failure);
        }
    }
    @Override public Resources getResources() {
        return previewResources == null ? super.getResources() : previewResources;
    }
}
