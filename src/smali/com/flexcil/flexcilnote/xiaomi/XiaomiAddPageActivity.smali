.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;
.super Landroid/app/Activity;
.source "XiaomiAddPageActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;
    }
.end annotation


# instance fields
.field private curPageIdx:I

.field private pendingPhotoFile:Ljava/io/File;

.field private posMode:I

.field private recentRow:Landroid/widget/LinearLayout;

.field private rootView:Landroid/view/View;

.field private tabAfter:Landroid/widget/TextView;

.field private tabBefore:Landroid/widget/TextView;

.field private tabLast:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    return-void
.end method

.method private bindClick(Ljava/lang/String;I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->rootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;

    invoke-direct {v0, p0, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object p1
.end method

.method private dp(I)I
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private launchCamera()V
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "camera"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cam_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".jpg"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->pendingPhotoFile:Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".sharefileprovider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Landroidx/core/content/FileProvider;->d(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "output"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v0, 0x3

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v0, 0x3eb

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static loadPdfThumb(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    :try_start_0
    new-instance v1, Lcom/flexcil/androidpdfium/PdfDocument;

    invoke-direct {v1, p0, v0}, Lcom/flexcil/androidpdfium/PdfDocument;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    new-instance v3, Lcom/flexcil/androidpdfium/util/Size;

    const/16 p0, 0xb4

    const/16 v4, 0xf0

    invoke-direct {v3, p0, v4}, Lcom/flexcil/androidpdfium/util/Size;-><init>(II)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v1 .. v6}, Lcom/flexcil/androidpdfium/PdfDocument;->imageForPage(ILcom/flexcil/androidpdfium/util/Size;Lcom/flexcil/androidpdfium/util/Rect;ILjava/util/List;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v1}, Lcom/flexcil/androidpdfium/PdfDocument;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method private populateRecentTemplates()V
    .locals 1
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->recentRow:Landroid/widget/LinearLayout;
    invoke-static {p0, v0}, Lpersonal/AddPageScreen;->populateRecent(Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private styleTab(Landroid/widget/TextView;ZI)V
    .locals 0

    invoke-static {p1, p2}, Lpersonal/AddPageScreen;->stylePosition(Landroid/widget/TextView;Z)V
    return-void
.end method

.method private updatePosTabs()V
    .locals 5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bg_xiaomi_pill_btn"

    const-string v3, "drawable"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabBefore:Landroid/widget/TextView;

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-direct {p0, v1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->styleTab(Landroid/widget/TextView;ZI)V

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabAfter:Landroid/widget/TextView;

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    if-ne v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-direct {p0, v1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->styleTab(Landroid/widget/TextView;ZI)V

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabLast:Landroid/widget/TextView;

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    const/4 v4, 0x1

    :cond_2
    invoke-direct {p0, v1, v4, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->styleTab(Landroid/widget/TextView;ZI)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    return-void

    :cond_0
    const/16 p2, 0x3ec

    if-ne p1, p2, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    const/16 p2, 0x3e9

    if-ne p1, p2, :cond_2

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    const/4 p2, 0x0

    iget p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    invoke-static {p0, p1, p2, p3, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertUriContent(Landroid/content/Context;Landroid/net/Uri;ZII)Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_2
    const/16 p2, 0x3ea

    const/4 v0, 0x1

    if-ne p1, p2, :cond_3

    if-eqz p3, :cond_4

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    iget p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    iget p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    invoke-static {p0, p1, v0, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertUriContent(Landroid/content/Context;Landroid/net/Uri;ZII)Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_3
    const/16 p2, 0x3eb

    if-ne p1, p2, :cond_4

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->pendingPhotoFile:Ljava/io/File;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    iget p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    iget p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    invoke-static {p0, p1, v0, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertUriContent(Landroid/content/Context;Landroid/net/Uri;ZII)Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_4
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "xiaomi_add_page_dialog"

    const-string v1, "layout"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->rootView:Landroid/view/View;

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    const-string p1, "xiaomi_dialog_backdrop"

    const/16 v0, 0x9

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_pos_before"

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabBefore:Landroid/widget/TextView;

    const-string p1, "xiaomi_pos_after"

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabAfter:Landroid/widget/TextView;

    const-string p1, "xiaomi_pos_last"

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->tabLast:Landroid/widget/TextView;

    const-string p1, "xiaomi_btn_more_templates"

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_btn_change_current"

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_btn_other_notes"

    const/4 v0, 0x5

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_btn_import_files"

    const/4 v0, 0x6

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_btn_import_image"

    const/4 v0, 0x7

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_btn_take_photo"

    const/16 v0, 0x8

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->rootView:Landroid/view/View;

    const-string v0, "xiaomi_recent_row"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->recentRow:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->updatePosTabs()V

    invoke-static {p0}, Lpersonal/AddPageScreen;->install(Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x3ed

    if-ne p1, p2, :cond_0

    if-eqz p3, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->launchCamera()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->populateRecentTemplates()V

    return-void
.end method

.method public onTemplatePicked(Lorg/json/JSONObject;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->markUsed(Landroid/content/Context;Ljava/lang/String;)V

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    invoke-static {v0, v1, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertTemplatePaper(IILorg/json/JSONObject;)Z

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onUiAction(I)V
    .locals 4

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->updatePosTabs()V

    return-void

    :cond_0
    const/4 v0, 0x3

    const/16 v1, 0x3ec

    if-eq p1, v0, :cond_7

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x5

    if-eq p1, v0, :cond_6

    const/4 v0, 0x6

    if-ne p1, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x7

    if-ne p1, v0, :cond_3

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x3ea

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_3
    const/16 v0, 0x8

    if-ne p1, v0, :cond_5

    const-string p1, "android.permission.CAMERA"

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->launchCamera()V

    return-void

    :cond_4
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/16 p1, 0x3ed

    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_6
    :goto_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "application/pdf"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x3e9

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_7
    :goto_1
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "posMode"

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->posMode:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "curPageIdx"

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->curPageIdx:I

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v2, 0x4

    if-ne p1, v2, :cond_8

    const/4 p1, 0x1

    goto :goto_2

    :cond_8
    const/4 p1, 0x0

    :goto_2
    const-string v2, "replaceMode"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lpersonal/ThemeMode;->activityContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method
