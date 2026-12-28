.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;
.super Ljava/lang/Object;
.source "XiaomiPageMarginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ApplyRunnable"
.end annotation


# instance fields
.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

.field private final applyAll:Z

.field private final bgColor:I

.field private final lineColor:I

.field private final lineSpaceMm:F

.field private final margins:[F

.field private final ok:Z

.field private final pattern:I

.field private final progress:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;Landroid/app/ProgressDialog;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iput-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->progress:Landroid/app/ProgressDialog;

    iput-boolean p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->ok:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->margins:[F

    return-void
.end method

.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ZIIIF[FLandroid/app/ProgressDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iput-boolean p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->applyAll:Z

    iput p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->bgColor:I

    iput p4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->pattern:I

    iput p5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->lineColor:I

    iput p6, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->lineSpaceMm:F

    iput-object p7, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->margins:[F

    iput-object p8, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->progress:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->margins:[F

    if-nez v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iget-boolean v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->ok:Z

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->onApplyFinished(Z)V

    return-void

    :cond_1
    iget-boolean v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->applyAll:Z

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->bgColor:I

    iget v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->pattern:I

    iget v4, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->lineColor:I

    iget v5, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->lineSpaceMm:F

    move-object v6, v0

    move v7, v1

    invoke-static/range {v1 .. v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->applyMarginToPages(ZIIIF[FZ)Z

    move-result v0

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;

    iget-object v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iget-object v3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;->progress:Landroid/app/ProgressDialog;

    invoke-direct {v1, v2, v3, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$ApplyRunnable;-><init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;Landroid/app/ProgressDialog;Z)V

    invoke-virtual {v2, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
