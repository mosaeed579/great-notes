.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;
.super Ljava/lang/Object;
.source "XiaomiTemplatesActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "ClickListener"
.end annotation


# instance fields
.field private final action:I

.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;->action:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$ClickListener;->action:I

    invoke-virtual {p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->onUiAction(I)V

    return-void
.end method
