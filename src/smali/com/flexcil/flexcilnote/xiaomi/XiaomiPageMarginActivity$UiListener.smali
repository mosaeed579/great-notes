.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;
.super Ljava/lang/Object;
.source "XiaomiPageMarginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Lcom/flexcil/flexcilnote/xiaomi/XiaomiMarginPreviewView$OnMarginChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UiListener"
.end annotation


# instance fields
.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

.field private final arg:I

.field private final extraObj:Ljava/lang/Object;

.field private final mode:I


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->mode:I

    iput p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->arg:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->extraObj:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->mode:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->arg:I

    iput-object p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->extraObj:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->mode:I

    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->extraObj:Ljava/lang/Object;

    invoke-virtual {p1, v0, p2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->onDialogChoice(IILjava/lang/Object;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->mode:I

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->arg:I

    invoke-virtual {p1, v0, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->onUiAction(II)V

    return-void
.end method

.method public onMarginChanged(FFFF)V
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity$UiListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPageMarginActivity;->onPreviewMarginsChanged(FFFF)V

    return-void
.end method
