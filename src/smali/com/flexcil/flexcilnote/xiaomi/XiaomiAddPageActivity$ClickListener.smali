.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;
.super Ljava/lang/Object;
.source "XiaomiAddPageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ClickListener"
.end annotation


# instance fields
.field private final action:I

.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;->action:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$ClickListener;->action:I

    invoke-virtual {p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->onUiAction(I)V

    return-void
.end method
