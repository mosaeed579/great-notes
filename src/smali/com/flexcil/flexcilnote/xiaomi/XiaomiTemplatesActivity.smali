.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;
.super Landroid/app/Activity;
.source "XiaomiTemplatesActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;
    }
.end annotation


# instance fields
.field private curPageIdx:I

.field private listHost:Landroid/widget/LinearLayout;

.field private modeBtn:Landroid/widget/TextView;

.field private posMode:I

.field private replaceMode:Z

.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->posMode:I

    return-void
.end method

.method private bindClick(Ljava/lang/String;I)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->rootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;

    invoke-direct {v0, p0, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object p1
.end method

.method private createTemplateCard(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x31

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v4, v2, v4, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x82

    invoke-direct {p0, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;

    invoke-direct {v4, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;-><init>(Landroid/content/Context;)V

    const-string v5, "landscape"

    invoke-virtual {p1, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0x70

    invoke-direct {p0, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x52

    invoke-direct {p0, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v7

    goto :goto_0

    :cond_0
    const/16 v5, 0x56

    invoke-direct {p0, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x78

    invoke-direct {p0, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v7

    :goto_0
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x11

    invoke-direct {v8, v5, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "bg"

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "pattern"

    invoke-virtual {p1, v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "spacing"

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    invoke-virtual {p1, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v7, v7

    const-string v8, "lineColor"

    const v9, -0x2f2a23

    invoke-virtual {p1, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->setPaper(IIFI)V

    const-string v5, "pdfPath"

    const/4 v6, 0x0

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-static {v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->loadPdfThumb(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v4, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->setBitmap(Landroid/graphics/Bitmap;)V

    :cond_1
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "name"

    const-string v5, "Paper"

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const v4, -0x9e9a94

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v2, v4, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;

    invoke-direct {v1, p0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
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

.method private importCustomTemplateUri(Landroid/net/Uri;Z)V
    .locals 11

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->getTemplateDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "tpl_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".pdf"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p2, :cond_2

    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {p2, v1, v0, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    const-string p1, "PDF Template"

    :goto_1
    move-object v4, p1

    goto :goto_2

    :cond_2
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    if-nez p2, :cond_3

    return-void

    :cond_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/16 v3, 0x253

    const v4, 0x4414c000    # 595.0f

    int-to-float v1, v1

    int-to-float p1, p1

    div-float/2addr v1, p1

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance v4, Landroid/graphics/pdf/PdfDocument;

    invoke-direct {v4}, Landroid/graphics/pdf/PdfDocument;-><init>()V

    new-instance v5, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;

    invoke-direct {v5, v3, p1, v1}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;-><init>(III)V

    invoke-virtual {v5}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;->create()Landroid/graphics/pdf/PdfDocument$PageInfo;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/graphics/pdf/PdfDocument;->startPage(Landroid/graphics/pdf/PdfDocument$PageInfo;)Landroid/graphics/pdf/PdfDocument$Page;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v5

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v6, Landroid/graphics/RectF;

    int-to-float v3, v3

    int-to-float p1, p1

    const/4 v7, 0x0

    invoke-direct {v6, v7, v7, v3, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p1, 0x0

    invoke-virtual {v5, p2, p1, v6, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v4, v1}, Landroid/graphics/pdf/PdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v4, p1}, Landroid/graphics/pdf/PdfDocument;->writeTo(Ljava/io/OutputStream;)V

    invoke-virtual {v4}, Landroid/graphics/pdf/PdfDocument;->close()V

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    const-string p1, "Image Paper"

    goto :goto_1

    :goto_2
    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x41a00000    # 20.0f

    const v8, -0x2f2a23

    const/4 v9, 0x0

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    move-object v3, p0

    invoke-static/range {v3 .. v10}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->addCustomTemplate(Landroid/content/Context;Ljava/lang/String;IIFIZLjava/lang/String;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->refreshGallery()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private makeSpinner(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;)Landroid/widget/Spinner;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x999590

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/widget/Spinner;

    invoke-direct {p2, p0}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090009

    invoke-direct {v0, p0, v1, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p2
.end method

.method private showCreateCustomDialog()V
    .locals 11

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v4, "Paper Name"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const-string v4, "Custom Study Paper"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v4, 0x6

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "White"

    aput-object v7, v5, v6

    const-string v7, "Warm Cream"

    aput-object v7, v5, v2

    const-string v7, "Eye-Care Mint"

    const/4 v8, 0x2

    aput-object v7, v5, v8

    const-string v7, "Kraft Beige"

    const/4 v9, 0x3

    aput-object v7, v5, v9

    const-string v7, "Soft Gray"

    const/4 v10, 0x4

    aput-object v7, v5, v10

    const-string v7, "Dark Slate"

    const/4 v10, 0x5

    aput-object v7, v5, v10

    const-string v7, "Background Color"

    invoke-direct {p0, v1, v7, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->makeSpinner(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/String;

    const-string v7, "Blank"

    aput-object v7, v4, v6

    const-string v7, "Ruled Lines"

    aput-object v7, v4, v2

    const-string v7, "Square Grid"

    aput-object v7, v4, v8

    const-string v7, "Dotted"

    aput-object v7, v4, v9

    const-string v7, "2-Column (\u0646\u0635\u064a\u0646)"

    const/4 v10, 0x4

    aput-object v7, v4, v10

    const-string v7, "Cornell Study"

    const/4 v10, 0x5

    aput-object v7, v4, v10

    const-string v7, "Paper Pattern"

    invoke-direct {p0, v1, v7, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->makeSpinner(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/widget/AdapterView;->setSelection(I)V

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/String;

    const-string v10, "5 mm (Compact)"

    aput-object v10, v7, v6

    const-string v10, "7 mm (Standard)"

    aput-object v10, v7, v2

    const-string v10, "9 mm (Wide)"

    aput-object v10, v7, v8

    const-string v10, "12 mm (Extra Wide)"

    aput-object v10, v7, v9

    const-string v10, "Line Spacing"

    invoke-direct {p0, v1, v10, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->makeSpinner(Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;)Landroid/widget/Spinner;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/widget/AdapterView;->setSelection(I)V

    new-instance v10, Landroid/widget/CheckBox;

    invoke-direct {v10, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v8, "Landscape Orientation"

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v1, 0x5

    new-array v1, v1, [Landroid/view/View;

    aput-object v3, v1, v6

    aput-object v5, v1, v2

    const/4 v2, 0x2

    aput-object v4, v1, v2

    aput-object v7, v1, v9

    const/4 v2, 0x4

    aput-object v10, v1, v2

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Create Custom Paper"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;

    invoke-direct {v0, p0, v6, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;ILjava/lang/Object;)V

    const-string v1, "Save"

    invoke-virtual {v2, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private updateModeButton()V
    .locals 2

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->modeBtn:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->replaceMode:Z

    if-eqz v1, :cond_1

    const-string v1, "Replace Paper"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    const-string v1, "Insert Page"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_1

    const/16 p3, 0x7d1

    if-ne p1, p3, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->importCustomTemplateUri(Landroid/net/Uri;Z)V

    return-void

    :cond_0
    const/16 p3, 0x7d2

    if-ne p1, p3, :cond_1

    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->importCustomTemplateUri(Landroid/net/Uri;Z)V

    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "xiaomi_templates_activity"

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

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->rootView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "posMode"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->posMode:I

    const-string v0, "curPageIdx"

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->curPageIdx:I

    const-string v0, "replaceMode"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->replaceMode:Z

    const-string p1, "xiaomi_tpl_back"

    invoke-direct {p0, p1, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_tpl_mode_btn"

    invoke-direct {p0, p1, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->modeBtn:Landroid/widget/TextView;

    const-string p1, "xiaomi_tpl_create"

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_tpl_import_pdf"

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    const-string p1, "xiaomi_tpl_import_img"

    const/4 v0, 0x4

    invoke-direct {p0, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->bindClick(Ljava/lang/String;I)Landroid/view/View;

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->rootView:Landroid/view/View;

    const-string v0, "xiaomi_tpl_list_host"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->listHost:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->updateModeButton()V

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->refreshGallery()V

    return-void
.end method

.method public onTemplateLongPressed(Lorg/json/JSONObject;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const-string v1, "custom"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "name"

    const-string v2, "Template"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string p1, "Delete this custom paper template?"

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;

    const/4 v2, 0x1

    invoke-direct {p1, p0, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;ILjava/lang/Object;)V

    const-string v0, "Delete"

    invoke-virtual {v1, v0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string p1, "Cancel"

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v2

    :cond_1
    :goto_0
    return v0
.end method

.method public onTemplateSelected(Lorg/json/JSONObject;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->markUsed(Landroid/content/Context;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->replaceMode:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->curPageIdx:I

    invoke-static {v0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->replaceCurrentPagePaper(ILorg/json/JSONObject;)Z

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->posMode:I

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->curPageIdx:I

    invoke-static {v0, v1, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertTemplatePaper(IILorg/json/JSONObject;)Z

    :goto_0
    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method public onUiAction(I)V
    .locals 2

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    iget-boolean p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->replaceMode:Z

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->replaceMode:Z

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->updateModeButton()V

    return-void

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->showCreateCustomDialog()V

    return-void

    :cond_2
    const/4 v0, 0x3

    const-string v1, "android.intent.action.GET_CONTENT"

    if-ne p1, v0, :cond_3

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "application/pdf"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x7d1

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_3
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "image/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x7d2

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public refreshGallery()V
    .locals 0
    invoke-static {p0}, Lpersonal/PaperChoices;->refreshGallery(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;)V
    return-void
.end method

.method public saveCustomPaperFromViews([Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x0

    aget-object v1, p1, v0

    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v1, "Custom Paper"

    :cond_0
    move-object v2, v1

    const/4 v1, 0x6

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    const/4 v3, 0x1

    aget-object v4, p1, v3

    check-cast v4, Landroid/widget/Spinner;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v4

    if-ltz v4, :cond_1

    array-length v5, v1

    if-ge v4, v5, :cond_1

    aget v1, v1, v4

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_0
    move v3, v1

    const/4 v1, 0x2

    aget-object v4, p1, v1

    check-cast v4, Landroid/widget/Spinner;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v4

    const/4 v1, 0x4

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    const/4 v5, 0x3

    aget-object v5, p1, v5

    check-cast v5, Landroid/widget/Spinner;

    invoke-virtual {v5}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result v5

    if-ltz v5, :cond_2

    array-length v6, v1

    if-ge v5, v6, :cond_2

    aget v1, v1, v5

    goto :goto_1

    :cond_2
    const/high16 v1, 0x41a00000    # 20.0f

    :goto_1
    move v5, v1

    const v1, -0xd9d2cc

    if-ne v3, v1, :cond_3

    const v1, -0xa79e95

    :goto_2
    move v6, v1

    goto :goto_3

    :cond_3
    const v1, -0x2f2a23

    goto :goto_2

    :goto_3
    const/4 v1, 0x4

    aget-object p1, p1, v1

    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v7

    const/4 v8, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->addCustomTemplate(Landroid/content/Context;Ljava/lang/String;IIFIZLjava/lang/String;)Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->refreshGallery()V

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x830
        -0x110510
        -0xc1527
        -0xf0d0a
        -0xd9d2cc
    .end array-data

    :array_1
    .array-data 4
        0x41600000    # 14.0f
        0x41a00000    # 20.0f
        0x41c80000    # 25.0f
        0x41f80000    # 31.0f
    .end array-data
.end method


.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lpersonal/ThemeMode;->activityContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method
