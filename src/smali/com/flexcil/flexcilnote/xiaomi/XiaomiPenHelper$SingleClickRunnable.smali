.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SingleClickRunnable;
.super Ljava/lang/Object;
.source "XiaomiPenHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SingleClickRunnable"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onPendingSingleClickFired()V

    return-void
.end method
