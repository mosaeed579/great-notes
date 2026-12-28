.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;
.super Ljava/lang/Object;
.source "XiaomiTemplatesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DialogListener"
.end annotation


# instance fields
.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

.field private final extraObj:Ljava/lang/Object;

.field private final mode:I


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;ILjava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->mode:I

    iput-object p3, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->extraObj:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->mode:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iget-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->extraObj:Ljava/lang/Object;

    check-cast p2, [Landroid/view/View;

    invoke-virtual {p1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->saveCustomPaperFromViews([Landroid/view/View;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iget-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$DialogListener;->extraObj:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplateStore;->deleteCustomTemplate(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->refreshGallery()V

    return-void
.end method
