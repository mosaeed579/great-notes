.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;
.super Landroid/view/View;
.source "XiaomiMarginPreviewView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;
    }
.end annotation


# instance fields
.field private activeHandle:I

.field private bgColor:I

.field private density:F

.field private lastX:F

.field private lastY:F

.field private lineColor:I

.field private lineSpaceMm:F

.field private listener:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;

.field public mBottom:F

.field public mLeft:F

.field public mRight:F

.field public mTop:F

.field private origH:F

.field private origW:F

.field private final outerRect:Landroid/graphics/RectF;

.field private pattern:I

.field private slideBitmap:Landroid/graphics/Bitmap;

.field private final slideRect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    const/high16 p2, 0x44160000    # 600.0f

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origW:F

    const/high16 p2, 0x44480000    # 800.0f

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origH:F

    const/4 p2, -0x1

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->bgColor:I

    const/high16 p2, 0x40e00000    # 7.0f

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineSpaceMm:F

    const p2, -0x38322a

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineColor:I

    const/4 p2, -0x1

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->activeHandle:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    return-void
.end method

.method private static clampPct(F)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x43480000    # 200.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    return v0

    :cond_1
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-float p0, p0

    return p0
.end method

.method private computeRects()F
    .locals 12

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, v2, v3

    sub-float v5, v0, v4

    sub-float v4, v1, v4

    const/4 v6, 0x0

    cmpg-float v7, v5, v6

    if-lez v7, :cond_1

    cmpg-float v6, v4, v6

    if-gtz v6, :cond_0

    goto :goto_0

    :cond_0
    iget v6, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origW:F

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    iget v8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    add-float/2addr v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    const/high16 v9, 0x3f800000    # 1.0f

    add-float/2addr v7, v9

    mul-float/2addr v6, v7

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origH:F

    iget v10, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    iget v11, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    add-float/2addr v10, v11

    div-float/2addr v10, v8

    add-float/2addr v10, v9

    mul-float/2addr v7, v10

    div-float/2addr v5, v6

    div-float/2addr v4, v7

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v6, v4

    mul-float/2addr v7, v4

    sub-float/2addr v0, v6

    div-float/2addr v0, v3

    sub-float/2addr v1, v7

    div-float/2addr v1, v3

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    add-float v3, v0, v6

    add-float v5, v1, v7

    invoke-virtual {v2, v0, v1, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origW:F

    mul-float/2addr v2, v4

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origH:F

    mul-float/2addr v3, v4

    iget v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    div-float/2addr v5, v8

    mul-float/2addr v5, v2

    add-float/2addr v0, v5

    iget v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    div-float/2addr v5, v8

    mul-float/2addr v5, v3

    add-float/2addr v1, v5

    iget-object v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    add-float/2addr v2, v0

    add-float/2addr v3, v1

    invoke-virtual {v5, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    return v4

    :cond_1
    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method private hitTestHandle(FF)I
    .locals 11

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v0, v1

    mul-float/2addr v0, v0

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget v4, v1, Landroid/graphics/RectF;->right:F

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    add-float v6, v2, v4

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float v8, v3, v5

    div-float/2addr v8, v7

    const/16 v7, 0x8

    new-array v9, v7, [F

    const/4 v10, 0x0

    aput v2, v9, v10

    const/4 v10, 0x1

    aput v6, v9, v10

    const/4 v10, 0x2

    aput v4, v9, v10

    const/4 v10, 0x3

    aput v4, v9, v10

    const/4 v10, 0x4

    aput v4, v9, v10

    const/4 v4, 0x5

    aput v6, v9, v4

    const/4 v4, 0x6

    aput v2, v9, v4

    const/4 v4, 0x7

    aput v2, v9, v4

    new-array v2, v7, [F

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v4, 0x1

    aput v3, v2, v4

    const/4 v4, 0x2

    aput v3, v2, v4

    const/4 v3, 0x3

    aput v8, v2, v3

    const/4 v3, 0x4

    aput v5, v2, v3

    const/4 v3, 0x5

    aput v5, v2, v3

    const/4 v3, 0x6

    aput v5, v2, v3

    const/4 v3, 0x7

    aput v8, v2, v3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v7, :cond_1

    aget v4, v9, v3

    sub-float v4, p1, v4

    aget v5, v2, v3

    sub-float v5, p2, v5

    mul-float/2addr v4, v4

    mul-float/2addr v5, v5

    add-float/2addr v4, v5

    cmpg-float v4, v4, v0

    if-gtz v4, :cond_0

    return v3

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x8

    return p1

    :cond_2
    const/4 p1, -0x1

    return p1
.end method


# virtual methods
.method public getMargins()[F
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [F

    const/4 v1, 0x0

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    aput v2, v0, v1

    const/4 v1, 0x1

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    aput v2, v0, v1

    const/4 v1, 0x2

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    aput v2, v0, v1

    const/4 v1, 0x3

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    aput v2, v0, v1

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-direct {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->computeRects()F

    move-result v0

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/4 v1, 0x0

    cmpg-float v2, v4, v1

    if-lez v2, :cond_2

    cmpg-float v1, v5, v1

    if-gtz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v1, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v1, v11}, Landroid/graphics/Paint;-><init>(I)V

    const/high16 v2, 0x28000000

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/high16 v3, 0x40400000    # 3.0f

    iget v6, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    mul-float/2addr v6, v3

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v6}, Landroid/graphics/RectF;->offset(FF)V

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v6, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget-object v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    iget v8, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v8

    iget v8, v2, Landroid/graphics/RectF;->top:F

    iget v9, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v8, v9

    iget v9, v2, Landroid/graphics/RectF;->right:F

    iget v10, v7, Landroid/graphics/RectF;->left:F

    sub-float/2addr v9, v10

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v7

    invoke-direct {v6, v3, v8, v9, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->bgColor:I

    iget v8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->pattern:I

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineSpaceMm:F

    const v3, 0x4035c28f    # 2.84f

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v9

    iget v10, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineColor:I

    move-object v3, p1

    invoke-static/range {v3 .. v10}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->drawPaperPattern(Landroid/graphics/Canvas;FFLandroid/graphics/RectF;IIFI)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const v2, 0x7f05009e
    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I
    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V


    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const v2, 0x7f050118
    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I
    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->outerRect:Landroid/graphics/RectF;

    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v2, Landroid/graphics/RectF;->top:F

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    add-float v6, v3, v5

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    add-float v8, v4, v2

    mul-float/2addr v8, v7

    const/16 v7, 0x8

    new-array v9, v7, [F

    const/4 v10, 0x0

    aput v3, v9, v10

    aput v6, v9, v11

    const/4 v10, 0x2

    aput v5, v9, v10

    const/4 v10, 0x3

    aput v5, v9, v10

    const/4 v10, 0x4

    aput v5, v9, v10

    const/4 v5, 0x5

    aput v6, v9, v5

    const/4 v5, 0x6

    aput v3, v9, v5

    const/4 v5, 0x7

    aput v3, v9, v5

    new-array v3, v7, [F

    const/4 v5, 0x0

    aput v4, v3, v5

    aput v4, v3, v11

    const/4 v5, 0x2

    aput v4, v3, v5

    const/4 v4, 0x3

    aput v8, v3, v4

    const/4 v4, 0x4

    aput v2, v3, v4

    const/4 v4, 0x5

    aput v2, v3, v4

    const/4 v4, 0x6

    aput v2, v3, v4

    const/4 v2, 0x7

    aput v8, v3, v2

    const/high16 v2, 0x40b00000    # 5.5f

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->density:F

    mul-float/2addr v2, v4

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v7, :cond_2

    aget v5, v9, v4

    aget v6, v3, v4

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v8, -0x1

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v5, v6, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v5, v6, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-direct {p0, v1, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->hitTestHandle(FF)I

    move-result v0

    iput v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->activeHandle:I

    iput v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastX:F

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastY:F

    if-ltz v0, :cond_0

    return v2

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 v3, 0x2

    if-ne v0, v3, :cond_e

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->activeHandle:I

    if-gez v0, :cond_2

    const/4 p1, 0x0

    return p1

    :cond_2
    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastX:F

    sub-float v3, v1, v3

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastY:F

    sub-float v4, p1, v4

    iput v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastX:F

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lastY:F

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v3, p1

    mul-float/2addr v3, v5

    div-float/2addr v4, v1

    mul-float/2addr v4, v5

    const/16 p1, 0x8

    if-ne v0, p1, :cond_4

    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    add-float/2addr p1, v3

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    sub-float v0, p1, v0

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    sub-float/2addr v1, v0

    const/4 v0, 0x0

    cmpl-float v3, v1, v0

    if-ltz v3, :cond_3

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    invoke-static {v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    :cond_3
    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    add-float/2addr p1, v4

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    sub-float v1, p1, v1

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    sub-float/2addr v3, v1

    cmpl-float v0, v3, v0

    if-ltz v0, :cond_c

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    invoke-static {v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    goto :goto_0

    :cond_4
    if-eqz v0, :cond_5

    const/4 p1, 0x6

    if-eq v0, p1, :cond_5

    const/4 p1, 0x7

    if-ne v0, p1, :cond_6

    :cond_5
    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    sub-float/2addr p1, v3

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    :cond_6
    const/4 p1, 0x2

    if-eq v0, p1, :cond_7

    const/4 p1, 0x3

    if-eq v0, p1, :cond_7

    const/4 p1, 0x4

    if-ne v0, p1, :cond_8

    :cond_7
    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    add-float/2addr p1, v3

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    :cond_8
    if-eqz v0, :cond_9

    const/4 p1, 0x1

    if-eq v0, p1, :cond_9

    const/4 p1, 0x2

    if-ne v0, p1, :cond_a

    :cond_9
    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    sub-float/2addr p1, v4

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    :cond_a
    const/4 p1, 0x4

    if-eq v0, p1, :cond_b

    const/4 p1, 0x5

    if-eq v0, p1, :cond_b

    const/4 p1, 0x6

    if-ne v0, p1, :cond_c

    :cond_b
    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    add-float/2addr p1, v4

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->clampPct(F)F

    move-result p1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    :cond_c
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->listener:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;

    if-eqz p1, :cond_d

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    invoke-interface {p1, v0, v1, v3, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;->onMarginChanged(FFFF)V

    :cond_d
    return v2

    :cond_e
    const/4 p1, -0x1

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->activeHandle:I

    return v2
.end method

.method public setMargins(FFFF)V
    .locals 0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mLeft:F

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mTop:F

    iput p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mRight:F

    iput p4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->mBottom:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setOnMarginChangeListener(Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;)V
    .locals 0

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->listener:Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;

    return-void
.end method

.method public setPaperStyle(IIFI)V
    .locals 0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->bgColor:I

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->pattern:I

    iput p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineSpaceMm:F

    iput p4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->lineColor:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setSlideData(FFLandroid/graphics/Bitmap;)V
    .locals 2

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origW:F

    :cond_0
    cmpl-float p1, p2, v0

    if-lez p1, :cond_1

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->origH:F

    :cond_1
    iput-object p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView;->slideBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
