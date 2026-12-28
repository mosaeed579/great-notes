.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;
.super Ljava/lang/Object;
.source "XiaomiDocumentEngine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ReloadRunnable"
.end annotation


# instance fields
.field private final docKey:Ljava/lang/String;

.field private final pageIdx:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;->docKey:Ljava/lang/String;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;->pageIdx:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;->docKey:Ljava/lang/String;
    sget-object v0, Ld8/a;->b:Landroid/util/ArrayMap;
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static {v1}, Lq5/e;->P0(Ljava/lang/String;)V
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocKey()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_0

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActivityPublic()Lcom/flexcil/flexcilnote/activities/WritingViewActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;->docKey:Ljava/lang/String;

    iget v2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;->pageIdx:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;->Q0(Ljava/lang/String;Ljava/lang/Integer;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
