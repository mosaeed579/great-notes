.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SidebarMarginListener;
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
    name = "SidebarMarginListener"
.end annotation


# instance fields
.field private final menuLayout:Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;


# direct methods
.method public constructor <init>(Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SidebarMarginListener;->menuLayout:Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SidebarMarginListener;->menuLayout:Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;->a()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openPageMarginActivity(Landroid/view/View;)V

    return-void
.end method
