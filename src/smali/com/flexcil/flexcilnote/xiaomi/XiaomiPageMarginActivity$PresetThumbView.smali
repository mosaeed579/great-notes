.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;
.super Landroid/view/View;
.source "XiaomiPageMarginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PresetThumbView"
.end annotation


# instance fields
.field private final presetIndex:I

.field private selected:Z


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;->presetIndex:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_6

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    sub-float v6, v0, v5

    sub-float v7, v1, v5

    invoke-direct {v4, v5, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p1, v4, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;->selected:Z

    if-eqz v5, :cond_1

    const v5, -0xff7467

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_0

    :cond_1
    const v5, -0x282521

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_0
    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {p1, v4, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float v5, v0, v4

    mul-float/2addr v4, v1

    const v6, 0x3f400000    # 0.75f

    mul-float v7, v0, v6

    mul-float/2addr v6, v1

    iget v8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;->presetIndex:I

    if-ne v8, v3, :cond_2

    const/high16 v5, 0x40800000    # 4.0f

    const v3, 0x3f0ccccd    # 0.55f

    mul-float v7, v0, v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x2

    if-ne v8, v3, :cond_3

    const v3, 0x3ee66666    # 0.45f

    mul-float v5, v0, v3

    const/high16 v3, 0x40800000    # 4.0f

    sub-float v7, v0, v3

    goto :goto_1

    :cond_3
    const/4 v3, 0x3

    if-ne v8, v3, :cond_4

    const/high16 v4, 0x40800000    # 4.0f

    const v0, 0x3f0ccccd    # 0.55f

    mul-float v6, v1, v0

    goto :goto_1

    :cond_4
    const/4 v0, 0x4

    if-ne v8, v0, :cond_5

    const v0, 0x3ee66666    # 0.45f

    mul-float v4, v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    sub-float v6, v1, v0

    :cond_5
    :goto_1
    const v0, -0x504c47

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, v5, v4, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_6
    :goto_2
    return-void
.end method

.method setSelectedThumb(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$PresetThumbView;->selected:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
