.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;
.super Landroid/view/View;
.source "XiaomiPaperThumbView.java"


# instance fields
.field private bgColor:I

.field private bitmap:Landroid/graphics/Bitmap;

.field private lineColor:I

.field private pattern:I

.field private selected:Z

.field private spacing:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->bgColor:I

    const/high16 p1, 0x41a00000    # 20.0f

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->spacing:F

    const p1, -0x2f2a23

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->lineColor:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v3, v0

    const/4 v0, 0x0

    cmpg-float v1, v2, v0

    if-lez v1, :cond_3

    cmpg-float v1, v3, v0

    if-gtz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v5, v2, v4

    sub-float v6, v3, v4

    invoke-direct {v1, v4, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v5, 0x41000000    # 8.0f

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v9, v1, v5, v5, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, v9}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v5

    if-nez v5, :cond_1

    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v0, v0, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    iget v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->bgColor:I

    iget v6, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->pattern:I

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->spacing:F

    const/high16 v7, 0x44160000    # 600.0f

    div-float v7, v2, v7

    mul-float/2addr v7, v1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v1, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iget v8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->lineColor:I

    move-object v1, p1

    move-object v4, v0

    invoke-static/range {v1 .. v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->drawPaperPattern(Landroid/graphics/Canvas;FFLandroid/graphics/RectF;IIFI)V

    :goto_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->selected:Z

    if-eqz v1, :cond_2

    const v1, -0xff7467

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_1

    :cond_2
    const v1, -0x22201d

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_1
    invoke-virtual {p1, v9, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setPaper(IIFI)V
    .locals 0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->bgColor:I

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->pattern:I

    iput p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->spacing:F

    iput p4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->lineColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSelectedCard(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPaperThumbView;->selected:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
