.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;
.super Ljava/lang/Object;
.source "XiaomiPenHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DialogClickListener"
.end annotation


# instance fields
.field public final pickerType:I

.field public final rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;->rootView:Landroid/view/View;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;->pickerType:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;->rootView:Landroid/view/View;

    iget v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;->pickerType:I

    invoke-static {v0, v1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->setOptionFromUi(Landroid/view/View;II)V

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    return-void
.end method
