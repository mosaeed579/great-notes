.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;
.super Landroid/app/Activity;
.source "XiaomiPageMarginActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;
    }
.end annotation


# instance fields
.field private applyAll:Z

.field private bgColor:I

.field private colorViews:Ljava/util/ArrayList;

.field private infoTxt:Landroid/widget/TextView;

.field private lineColor:I

.field private lineSpaceMm:F

.field private pattern:I

.field private presetViews:Ljava/util/ArrayList;

.field private previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

.field private rootView:Landroid/view/View;

.field private scopeAllView:Landroid/view/View;

.field private scopeCurView:Landroid/view/View;

.field private selectedColorIdx:I

.field private selectedPresetIdx:I

.field private sizeBtn:Landroid/widget/TextView;

.field private spaceBtn:Landroid/widget/TextView;

.field private styleBtn:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    const v0, -0x38322a

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    const/high16 v0, 0x40e00000    # 7.0f

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->applyAll:Z

    return-void
.end method

.method private bindAction(Ljava/lang/String;II)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    invoke-direct {v0, p0, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object p1
.end method

.method private buildColorSwatches()V
    .locals 10

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string v1, "xiaomi_color_row"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    const/4 v1, 0x6

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    const/16 v3, 0x1a

    invoke-direct {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v1, :cond_1

    new-instance v7, Landroid/view/View;

    invoke-direct {v7, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v5, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    aget v8, v2, v6

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v8, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    const/4 v9, 0x5

    invoke-direct {v8, p0, v9, v6}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;II)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshColorSwatches()V

    return-void

    :array_0
    .array-data 4
        -0x1
        -0x110510
        -0x71b
        -0x191714
        -0xd7d4d0
        -0x558801
    .end array-data
.end method

.method private buildPresetButtons()V
    .locals 9

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string v1, "xiaomi_preset_row"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->presetViews:Ljava/util/ArrayList;

    const/16 v1, 0x1e

    invoke-direct {p0, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x24

    invoke-direct {p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_1

    new-instance v6, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;

    invoke-direct {v6, p0, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;-><init>(Landroid/content/Context;I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v4, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v7, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    const/4 v8, 0x6

    invoke-direct {v7, p0, v8, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;II)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->presetViews:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPresetThumbs()V

    return-void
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

.method private refreshColorSwatches()V
    .locals 6

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x5

    if-ne v1, v4, :cond_1

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedColorIdx:I

    if-ne v4, v1, :cond_1

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    :cond_1
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedColorIdx:I

    if-ne v1, v3, :cond_2

    const/4 v3, 0x2

    invoke-direct {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v3

    const v5, -0xff7467

    invoke-virtual {v4, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_1

    :cond_2
    invoke-direct {p0, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v3

    const v5, -0x282521

    invoke-virtual {v4, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :goto_1
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private refreshPresetThumbs()V
    .locals 4

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->presetViews:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->presetViews:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedPresetIdx:I

    if-ne v1, v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;->setSelectedThumb(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private refreshPreviewStyle()V
    .locals 5

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setPaperStyle(IIFI)V

    :cond_0
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->styleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    if-nez v1, :cond_1

    const-string v1, "Blank  \u25be"

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    const-string v1, "Ruled  \u25be"

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    const-string v1, "Grid  \u25be"

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    const-string v1, "Dotted  \u25be"

    goto :goto_0

    :cond_4
    const-string v1, "Cornell  \u25be"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->spaceBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mm  \u25be"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    if-nez v1, :cond_6

    const/high16 v1, 0x3f000000    # 0.5f

    goto :goto_1

    :cond_6
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_7
    return-void
.end method

.method private refreshScopeUi()V
    .locals 5

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->scopeCurView:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string v2, "xiaomi_scope_all_title"

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, -0xff7467

    const v3, -0x808081

    iget-boolean v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->applyAll:Z

    if-eqz v4, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    return-void

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_4
    return-void
.end method

.method private showCustomColorDialog()V
    .locals 4

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    const v2, 0xffffff

    and-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "#%06X"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Custom Margin Color (#RRGGBB)"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    new-instance v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    const/16 v3, 0xe

    invoke-direct {v2, p0, v3, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ILjava/lang/Object;)V

    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v0, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCustomPercentDialog()V
    .locals 10

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->getMargins()[F

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    const/4 v3, 0x4

    new-array v4, v3, [Ljava/lang/String;

    const-string v5, "Left margin (%)"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string v5, "Top margin (%)"

    aput-object v5, v4, v2

    const-string v2, "Right margin (%)"

    const/4 v5, 0x2

    aput-object v2, v4, v5

    const-string v2, "Bottom margin (%)"

    const/4 v7, 0x3

    aput-object v2, v4, v7

    new-array v2, v3, [Landroid/widget/EditText;

    const/4 v7, 0x0

    :goto_0
    if-ge v7, v3, :cond_0

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v9, v4, v7

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setInputType(I)V

    aget v9, v0, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    aput-object v8, v2, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Custom Margins (%)"

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    const/16 v3, 0xd

    invoke-direct {v1, p0, v3, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ILjava/lang/Object;)V

    const-string v2, "Apply"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showListDialog(Ljava/lang/String;[Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    new-instance p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    const/4 v1, 0x0

    invoke-direct {p1, p0, p3, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ILjava/lang/Object;)V

    invoke-virtual {v0, p2, p1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private startApply()V
    .locals 10

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->getMargins()[F

    move-result-object v8

    new-instance v9, Landroid/app/ProgressDialog;

    invoke-direct {v9, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const-string v0, "Applying page margins..."

    invoke-virtual {v9, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v9}, Landroid/app/Dialog;->show()V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;

    iget-boolean v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->applyAll:Z

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    iget v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    iget v6, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ZIIIF[FLandroid/app/ProgressDialog;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public onApplyFinished(Z)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, "Failed to update margins"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 11

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "xiaomi_margin_dialog"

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

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string p1, "xiaomi_dialog_backdrop"

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    const-string p1, "xiaomi_margin_cancel"

    invoke-direct {p0, p1, v0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    const-string p1, "xiaomi_margin_confirm"

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    const-string p1, "xiaomi_margin_size_btn"

    const/4 v2, 0x2

    invoke-direct {p0, p1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->sizeBtn:Landroid/widget/TextView;

    const-string p1, "xiaomi_margin_style_btn"

    const/4 v2, 0x3

    invoke-direct {p0, p1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->styleBtn:Landroid/widget/TextView;

    const-string p1, "xiaomi_margin_space_btn"

    const/4 v2, 0x4

    invoke-direct {p0, p1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->spaceBtn:Landroid/widget/TextView;

    const-string p1, "xiaomi_margin_reset_btn"

    const/4 v2, 0x7

    invoke-direct {p0, p1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    const-string p1, "xiaomi_scope_current"

    const/16 v2, 0x8

    invoke-direct {p0, p1, v2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->scopeCurView:Landroid/view/View;

    const-string p1, "xiaomi_scope_all"

    invoke-direct {p0, p1, v2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bindAction(Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->scopeAllView:Landroid/view/View;

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string v1, "xiaomi_margin_info_txt"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->infoTxt:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->rootView:Landroid/view/View;

    const-string v1, "xiaomi_margin_preview"

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I

    move-result p1

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageSize(I)Landroid/util/SizeF;

    move-result-object v1

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->renderSlideThumb(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-eqz v3, :cond_2

    new-instance v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;

    invoke-direct {v4, p0, v0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;II)V

    invoke-virtual {v3, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setOnMarginChangeListener(Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;)V

    invoke-virtual {v1}, Landroid/util/SizeF;->getWidth()F

    move-result v4

    invoke-virtual {v1}, Landroid/util/SizeF;->getHeight()F

    move-result v5

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getSavedPageMargins(I)Lorg/json/JSONObject;

    move-result-object p1

    const/high16 v6, 0x41c80000    # 25.0f

    if-eqz p1, :cond_1

    const-string v0, "origW"

    float-to-double v7, v4

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v4, v0

    const-string v0, "origH"

    float-to-double v7, v5

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v5, v0

    const-string v0, "left"

    const-wide/high16 v7, 0x4039000000000000L    # 25.0

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v6, v0

    const-string v0, "top"

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v9, v0

    const-string v0, "right"

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v10, v0

    const-string v0, "bottom"

    invoke-virtual {p1, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v0, v0

    const-string v1, "bg"

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    invoke-virtual {p1, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    const-string v1, "pattern"

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    invoke-virtual {p1, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    const-string v1, "lineColor"

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    invoke-virtual {p1, v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    const-string v1, "spacingMm"

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    float-to-double v7, v7

    invoke-virtual {p1, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float p1, v7

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    move v7, v9

    move v8, v10

    move p1, v0

    goto :goto_0

    :cond_1
    const/high16 v7, 0x41c80000    # 25.0f

    const/high16 v8, 0x41c80000    # 25.0f

    const/high16 p1, 0x41c80000    # 25.0f

    :goto_0
    invoke-virtual {v3, v4, v5, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setSlideData(FFLandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v6, v7, v8, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    :cond_2
    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->buildColorSwatches()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->buildPresetButtons()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPreviewStyle()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshScopeUi()V

    return-void
.end method

.method public onDialogChoice(IILjava/lang/Object;)V
    .locals 5

    const/16 v0, 0xa

    const/4 v1, 0x0

    if-ne p1, v0, :cond_7

    if-nez p2, :cond_0

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->showCustomPercentDialog()V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 p3, 0x1

    if-ne p2, p3, :cond_2

    const/high16 p2, 0x41c80000    # 25.0f

    invoke-virtual {p1, p2, p2, p2, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_2
    const/4 p3, 0x2

    if-ne p2, p3, :cond_3

    const/high16 p2, 0x42480000    # 50.0f

    invoke-virtual {p1, p2, p2, p2, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_3
    const/4 p3, 0x3

    if-ne p2, p3, :cond_4

    const/high16 p2, 0x42c80000    # 100.0f

    invoke-virtual {p1, p2, p2, p2, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_4
    const/4 p3, 0x4

    const/high16 v0, 0x42340000    # 45.0f

    if-ne p2, p3, :cond_5

    invoke-virtual {p1, v1, v1, v0, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_5
    const/4 p3, 0x5

    if-ne p2, p3, :cond_6

    invoke-virtual {p1, v1, v1, v1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_6
    invoke-virtual {p1, v1, v1, v1, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_7
    const/16 v0, 0xb

    if-ne p1, v0, :cond_9

    const/4 p1, 0x4

    if-ne p2, p1, :cond_8

    const/4 p2, 0x5

    :cond_8
    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->pattern:I

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPreviewStyle()V

    return-void

    :cond_9
    const/16 v0, 0xc

    if-ne p1, v0, :cond_a

    const/4 p1, 0x5

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    if-ltz p2, :cond_11

    array-length p3, p1

    if-ge p2, p3, :cond_11

    aget p1, p1, p2

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineSpaceMm:F

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPreviewStyle()V

    return-void

    :cond_a
    const/16 p2, 0xd

    if-ne p1, p2, :cond_f

    check-cast p3, [Landroid/widget/EditText;

    const/4 p1, 0x4

    new-array p2, p1, [F

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_d

    :try_start_0
    aget-object v2, p3, v0

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    cmpg-float v3, v2, v1

    if-gez v3, :cond_b

    const/4 v2, 0x0

    :cond_b
    const/high16 v3, 0x43480000    # 200.0f

    cmpl-float v4, v2, v3

    if-lez v4, :cond_c

    const/high16 v2, 0x43480000    # 200.0f

    :cond_c
    aput v2, p2, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    aput v1, p2, v0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_d
    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-eqz p1, :cond_e

    const/4 p3, 0x0

    aget p3, p2, p3

    const/4 v0, 0x1

    aget v0, p2, v0

    const/4 v1, 0x2

    aget v1, p2, v1

    const/4 v2, 0x3

    aget p2, p2, v2

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    :cond_e
    return-void

    :cond_f
    const/16 p2, 0xe

    if-ne p1, p2, :cond_11

    check-cast p3, Landroid/widget/EditText;

    :try_start_1
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "#"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_10

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_10
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    const/4 p1, 0x5

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedColorIdx:I

    const p1, -0x38322a

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshColorSwatches()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPreviewStyle()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_11
    return-void

    :array_0
    .array-data 4
        0x40a00000    # 5.0f
        0x40e00000    # 7.0f
        0x41100000    # 9.0f
        0x41300000    # 11.0f
        0x41600000    # 14.0f
    .end array-data
.end method

.method public onPreviewMarginsChanged(FFFF)V
    .locals 3

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->infoTxt:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "L:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%  T:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%  R:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%  B:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onUiAction(II)V
    .locals 9

    if-nez p1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->startApply()V

    return-void

    :cond_1
    const/4 v1, 0x2

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x5

    const/4 v5, 0x0

    if-ne p1, v1, :cond_2

    const/4 p1, 0x7

    new-array p1, p1, [Ljava/lang/String;

    const-string p2, "Custom (%)"

    aput-object p2, p1, v5

    const-string p2, "+25% All Sides"

    aput-object p2, p1, v0

    const-string p2, "+50% All Sides"

    aput-object p2, p1, v1

    const-string p2, "+100% All Sides"

    aput-object p2, p1, v3

    const-string p2, "Right Note Space (+45%)"

    aput-object p2, p1, v2

    const-string p2, "Bottom Note Space (+45%)"

    aput-object p2, p1, v4

    const/4 p2, 0x6

    const-string v0, "Reset Original (0%)"

    aput-object v0, p1, p2

    const-string p2, "Margin Size"

    const/16 v0, 0xa

    invoke-direct {p0, p2, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->showListDialog(Ljava/lang/String;[Ljava/lang/String;I)V

    return-void

    :cond_2
    if-ne p1, v3, :cond_3

    new-array p1, v4, [Ljava/lang/String;

    const-string p2, "Blank"

    aput-object p2, p1, v5

    const-string p2, "Ruled"

    aput-object p2, p1, v0

    const-string p2, "Grid"

    aput-object p2, p1, v1

    const-string p2, "Dotted"

    aput-object p2, p1, v3

    const-string p2, "Cornell"

    aput-object p2, p1, v2

    const-string p2, "Margin Style"

    const/16 v0, 0xb

    invoke-direct {p0, p2, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->showListDialog(Ljava/lang/String;[Ljava/lang/String;I)V

    return-void

    :cond_3
    if-ne p1, v2, :cond_4

    new-array p1, v4, [Ljava/lang/String;

    const-string p2, "5 mm"

    aput-object p2, p1, v5

    const-string p2, "7 mm"

    aput-object p2, p1, v0

    const-string p2, "9 mm"

    aput-object p2, p1, v1

    const-string p2, "11 mm"

    aput-object p2, p1, v3

    const-string p2, "14 mm"

    aput-object p2, p1, v2

    const-string p2, "Line Spacing"

    const/16 v0, 0xc

    invoke-direct {p0, p2, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->showListDialog(Ljava/lang/String;[Ljava/lang/String;I)V

    return-void

    :cond_4
    if-ne p1, v4, :cond_8

    if-ne p2, v4, :cond_5

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->showCustomColorDialog()V

    return-void

    :cond_5
    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedColorIdx:I

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    if-eqz p1, :cond_7

    if-ltz p2, :cond_7

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p2, p1, :cond_7

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->colorViews:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->bgColor:I

    if-ne p2, v2, :cond_6

    const p1, -0x99928a

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    goto :goto_0

    :cond_6
    const p1, -0x38322a

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->lineColor:I

    :cond_7
    :goto_0
    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshColorSwatches()V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPreviewStyle()V

    return-void

    :cond_8
    const/4 v4, 0x6

    if-ne p1, v4, :cond_e

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->selectedPresetIdx:I

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshPresetThumbs()V

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-nez p1, :cond_9

    return-void

    :cond_9
    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v6, 0x42480000    # 50.0f

    const/4 v7, 0x0

    if-nez p2, :cond_a

    const/high16 p2, 0x41c80000    # 25.0f

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2, v0, p2, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_a
    if-ne p2, v0, :cond_b

    invoke-virtual {p1, v7, v4, v6, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_b
    if-ne p2, v1, :cond_c

    invoke-virtual {p1, v6, v4, v7, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_c
    if-ne p2, v3, :cond_d

    invoke-virtual {p1, v4, v7, v4, v6}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_d
    invoke-virtual {p1, v4, v6, v4, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    return-void

    :cond_e
    const/4 v1, 0x7

    if-ne p1, v1, :cond_10

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-eqz p1, :cond_f

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p2, p2, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    :cond_f
    return-void

    :cond_10
    if-eqz p2, :cond_11

    goto :goto_1

    :cond_11
    const/4 v0, 0x0

    :goto_1
    iput-boolean v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->applyAll:Z

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->refreshScopeUi()V

    return-void
.end method

.method public setPreviewMarginsHelper(FFFF)V
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->previewView:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->setMargins(FFFF)V

    :cond_0
    return-void
.end method


.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    invoke-static {p1}, Lpersonal/ThemeMode;->activityContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method
