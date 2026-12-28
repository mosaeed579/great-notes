.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;
.super Ljava/lang/Object;
.source "XiaomiPenHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ButtonClickListener"
.end annotation


# instance fields
.field public final pickerType:I

.field public final rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;->rootView:Landroid/view/View;

    iput p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;->pickerType:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;->pickerType:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openStylusSettingsActivity(Landroid/view/View;)V

    return-void

    :cond_0
    const/16 v1, 0x64

    if-ne v0, v1, :cond_1

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openAddPageActivity(Landroid/view/View;)V

    return-void

    :cond_1
    const/16 v1, 0x65

    if-ne v0, v1, :cond_2

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openPageMarginActivity(Landroid/view/View;)V

    return-void

    :cond_2
    const/16 v1, 0x66

    if-ne v0, v1, :cond_3

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openTemplatesActivity(Landroid/view/View;)V

    return-void

    :cond_3
    iget-object v1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;->rootView:Landroid/view/View;

    invoke-static {v1, p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->showPicker(Landroid/view/View;Landroid/view/View;I)V

    return-void
.end method
