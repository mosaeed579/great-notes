.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;
.super Ljava/lang/Object;
.source "XiaomiPenHelper.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LongPressToggleListener"
.end annotation


# instance fields
.field public final rootView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;->rootView:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;->rootView:Landroid/view/View;

    invoke-static {v0, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->setLongPressEnabledFromUi(Landroid/view/View;Z)V

    return-void
.end method
