.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;
.super Ljava/lang/Object;
.source "XiaomiPenHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressRunnable;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SingleClickRunnable;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;,
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;
    }
.end annotation


# static fields
.field private static final DOUBLE_CLICK_WINDOW_MS:J = 0x140L

.field private static final HOLD_CLICK_THRESHOLD_MS:J = 0x1f4L

.field private static final PREFS_NAME:Ljava/lang/String; = "xiaomi_pen_prefs"

.field private static sActiveConnector:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/flexcil/flexcilnote/writingView/gesture/GestureConnectorView;",
            ">;"
        }
    .end annotation
.end field

.field private static sActiveHoldMode:I

.field private static sActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/flexcil/flexcilnote/activities/WritingViewActivity;",
            ">;"
        }
    .end annotation
.end field

.field private static sAppContext:Landroid/content/Context;

.field private static sBtn1Action:I

.field private static sBtn1DownTime:J

.field private static sBtn1KeyDown:Z

.field private static sBtn1MotionDown:Z

.field private static sBtn1UsedForHold:Z

.field private static sBtn2Action:I

.field private static sBtn2DownTime:J

.field private static sBtn2KeyDown:Z

.field private static sBtn2MotionDown:Z

.field private static sBtn2UsedForHold:Z

.field private static sBtn3MotionDown:Z

.field private static sBtnHoldAction:I

.field private static sBtnHoldWasActive:Z

.field private static sDoubleClickAction:I

.field private static sDownX:F

.field private static sDownY:F

.field private static sFragment:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/flexcil/flexcilnote/writingView/WritingFragment;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHandler:Landroid/os/Handler;

.field private static sHoldDelayMs:I

.field private static sLastEvent:Landroid/view/MotionEvent;

.field private static sLongPressEnabled:Z

.field private static sLongPressEraseActive:Z

.field private static sLongPressPending:Z

.field private static final sLongPressRunnable:Ljava/lang/Runnable;

.field private static sPendingSingleClickBtn:I

.field private static sPreHoldPenSlot:I

.field private static sPreHoldWasEraser:Z

.field private static sPreHoldWasGesture:Z

.field private static sPreHoldWasLasso:Z

.field private static sPrefsLoaded:Z

.field private static final sSettingsRoots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sSingleClickRunnable:Ljava/lang/Runnable;

.field private static sSqueezeAction:I

.field private static sTouchDown:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHandler:Landroid/os/Handler;

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressRunnable;

    invoke-direct {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressRunnable;-><init>()V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressRunnable:Ljava/lang/Runnable;

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SingleClickRunnable;

    invoke-direct {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SingleClickRunnable;-><init>()V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSingleClickRunnable:Ljava/lang/Runnable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSettingsRoots:Ljava/util/ArrayList;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    const/16 v1, 0x28a

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    const/4 v0, 0x2

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    const/4 v0, 0x0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    const/4 v0, -0x1

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldPenSlot:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachSettings(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSettingsRoots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, p0, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v2, :cond_3

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string v0, "xiaomi_longpress_switch"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/CompoundButton;

    if-eqz v1, :cond_4

    check-cast v0, Landroid/widget/CompoundButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;

    invoke-direct {v1, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$LongPressToggleListener;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_4
    const-string v0, "xiaomi_btn1_btn"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    const-string v0, "xiaomi_btn2_btn"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_6

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_6
    const-string v0, "xiaomi_open_stylus_settings"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x63

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    const-string v0, "xiaomi_open_add_page"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_8

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x64

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_8
    const-string v0, "xiaomi_open_page_margin"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x65

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_9
    const-string v0, "xiaomi_open_templates"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x66

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->refreshSettingsView(Landroid/view/View;)V

    return-void
.end method

.method public static attachSidebarMenu(Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "xiaomi_side_margin"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SidebarMarginListener;

    invoke-direct {v1, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$SidebarMarginListener;-><init>(Lcom/flexcil/flexcilnote/ui/ballonpopup/sidemenu/SideNavigationMoreMenuLayout;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method public static attachToolbar(Landroid/view/View;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    const-string v0, "xiaomi_tb_add_page"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x64

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    const-string v0, "xiaomi_tb_page_margin"

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;

    const/16 v2, 0x65

    invoke-direct {v1, p0, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$ButtonClickListener;-><init>(Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-void
.end method

.method private static cancelLongPress()V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressPending:Z

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static cancelPendingSingleClick()V
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPendingSingleClickBtn:I

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSingleClickRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static clearActiveInk(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, LN7/b;->b:Z

    const/4 v1, 0x0

    sput-object v1, LN7/b;->c:Ljava/util/ArrayList;

    sput-boolean v0, LN7/b;->d:Z

    sput-boolean v0, LN7/b;->e:Z

    sput-boolean v0, LN7/b;->f:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->y:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearPdfInk(Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;)V

    iget-object v0, p0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->k0:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearPdfInk(Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;)V

    iget-object v0, p0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->c0:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearPdfInk(Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;)V

    return-void
.end method

.method private static clearPdfInk(Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->B0:I

    invoke-virtual {p0, v0}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->D1(I)Li8/b;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Li8/b;->c()V

    :cond_1
    return-void
.end method

.method private static dispatchClickWithDoubleCheck(I)V
    .locals 4

    const/4 v0, 0x1

    if-ne p0, v0, :cond_3

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-lez p0, :cond_1

    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPendingSingleClickBtn:I

    if-ne v1, v0, :cond_0

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelPendingSingleClick()V

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    return-void

    :cond_0
    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPendingSingleClickBtn:I

    sget-object p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSingleClickRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0x140

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    if-lez p0, :cond_2

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    :cond_2
    return-void

    :cond_3
    const/4 v0, 0x2

    if-ne p0, v0, :cond_4

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    if-lez p0, :cond_4

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    :cond_4
    return-void
.end method

.method private static ensureInit(Landroid/content/Context;)V
    .locals 4

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sAppContext:Landroid/content/Context;

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sAppContext:Landroid/content/Context;

    if-nez v0, :cond_1

    sput-object p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sAppContext:Landroid/content/Context;

    :cond_1
    :goto_0
    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPrefsLoaded:Z

    if-nez p0, :cond_3

    sget-object p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sAppContext:Landroid/content/Context;

    if-eqz p0, :cond_3

    const-string v0, "xiaomi_pen_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "longpress_erase_enabled"

    const/4 v2, 0x1

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    const-string v0, "hold_delay_ms"

    const/16 v3, 0x28a

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0xc8

    if-ge v0, v3, :cond_2

    const/16 v0, 0x28a

    :cond_2
    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I

    const-string v0, "btn_hold_action"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    const-string v0, "doubleclick_action"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0xd

    invoke-static {v0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    const-string v0, "btn1_single_action"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    const-string v0, "btn2_single_action"

    const/4 v2, 0x2

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v0

    sput v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    const-string v0, "squeeze_action"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result p0

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    const/4 p0, 0x1

    sput-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPrefsLoaded:Z

    :cond_3
    return-void
.end method

.method private static enterHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-nez p2, :cond_0

    goto/16 :goto_2

    :cond_0
    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-lez v1, :cond_7

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eqz v2, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {}, LU4/k;->i()Z

    move-result v2

    const/4 v3, 0x1

    if-ne v1, v3, :cond_3

    if-nez v2, :cond_2

    invoke-static {}, Li8/f;->t()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Li8/f;->q()Z

    move-result v1

    if-nez v1, :cond_2

    sput v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    sput-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    invoke-static {p0, p1, p2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->reenterToolMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;Z)V

    return v3

    :cond_2
    return v0

    :cond_3
    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasGesture:Z

    sget v4, Li8/f;->c:I

    sput v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldPenSlot:I

    invoke-static {}, Li8/f;->s()Z

    move-result v4

    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasLasso:Z

    invoke-static {}, Li8/f;->q()Z

    move-result v4

    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasEraser:Z

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    sput-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearActiveInk(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V

    invoke-virtual {p0, p2}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->k1(Landroid/view/MotionEvent;)V

    const/4 v4, 0x2

    if-ne v1, v4, :cond_4

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    goto :goto_0

    :cond_4
    const/4 v4, 0x3

    if-ne v1, v4, :cond_5

    if-eqz v2, :cond_6

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    goto :goto_1

    :cond_5
    const/4 v4, 0x4

    if-ne v1, v4, :cond_7

    if-nez v2, :cond_8

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->W2()V

    goto :goto_1

    :cond_6
    :goto_0
    invoke-static {}, Li8/f;->D()V

    goto :goto_1

    :cond_7
    return v0

    :goto_1
    const/4 v4, 0x3

    if-ne v1, v4, :cond_8

    sget v1, Li8/i;->f:I

    invoke-static {}, Li8/f;->i()I

    move-result v2

    if-ltz v1, :cond_8

    if-ge v1, v2, :cond_8

    invoke-static {v1, v3}, Li8/f;->E(IZ)V

    :cond_8
    if-eqz p1, :cond_9

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_9
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    invoke-virtual {p0, p1}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->O(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    return v3

    :goto_2
    return v0
.end method

.method public static executeAction(I)V
    .locals 5

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_0

    return-void

    :pswitch_0
    invoke-static {}, Lpersonal/StylusPopup;->clearTarget()V
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->A2()Z
    move-result v2
    if-eqz v2, :show_popup_note
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->u2()V
    return-void

    :show_popup_note
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->s3()V

    return-void

    :pswitch_1
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActionPdf(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->getMovePrevPageIndex()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lr8/d;->O(IZ)V

    :cond_1
    return-void

    :pswitch_2
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActionPdf(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->getMoveNextPageIndex()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lr8/d;->O(IZ)V

    :cond_2
    return-void

    :pswitch_3
    return-void

    :pswitch_4
    invoke-static {}, LU4/k;->i()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_5
    invoke-static {}, Li8/f;->i()I

    move-result v2

    if-lez v2, :cond_6

    sget v3, Li8/f;->c:I

    sub-int/2addr v3, v1

    add-int/2addr v3, v2

    rem-int/2addr v3, v2

    invoke-static {v3, v1}, Li8/f;->E(IZ)V

    :cond_6
    return-void

    :pswitch_5
    invoke-static {}, LU4/k;->i()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_7
    invoke-static {}, Li8/f;->i()I

    move-result v2

    if-lez v2, :cond_8

    sget v3, Li8/f;->c:I

    add-int/2addr v3, v1

    rem-int/2addr v3, v2

    invoke-static {v3, v1}, Li8/f;->E(IZ)V

    :cond_8
    return-void

    :pswitch_6
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->W2()V

    return-void

    :pswitch_7
    invoke-static {}, LU4/k;->i()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_9
    invoke-static {}, Li8/f;->s()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->restoreLastPenSlot()V

    goto :goto_0

    :cond_a
    invoke-static {}, Li8/f;->D()V

    :goto_0
    return-void

    :pswitch_8
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActionPdf(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->I1(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->j1(I)V

    :cond_b
    return-void

    :pswitch_9
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActionPdf(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    move-result-object v0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->I1(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->k1(I)V

    :cond_c
    return-void

    :pswitch_a
    invoke-static {}, LU4/k;->i()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_d
    invoke-static {}, Li8/f;->q()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->restoreLastPenSlot()V

    goto :goto_1

    :cond_e
    invoke-static {}, Li8/f;->B()V

    :goto_1
    return-void

    :pswitch_b

    return-void

    :pswitch_c

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static exitHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 3

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    invoke-static {p0, p1, p2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->reenterToolMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;Z)V

    goto :goto_0

    :cond_1
    sput-boolean v1, Li8/f;->f:Z

    :goto_0
    return-void

    :cond_2
    if-nez p0, :cond_3

    return-void

    :cond_3
    if-eqz p2, :cond_4

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearActiveInk(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V

    invoke-virtual {p0, p2}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->k1(Landroid/view/MotionEvent;)V

    :cond_4
    sget-boolean p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasGesture:Z

    if-eqz p1, :cond_5

    invoke-static {}, LU4/k;->i()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->W2()V

    goto :goto_1

    :cond_5
    invoke-static {}, LU4/k;->i()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_6
    sget-boolean p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasLasso:Z

    if-eqz p1, :cond_7

    invoke-static {}, Li8/f;->D()V

    goto :goto_1

    :cond_7
    sget-boolean p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasEraser:Z

    if-eqz p1, :cond_8

    invoke-static {}, Li8/f;->B()V

    goto :goto_1

    :cond_8
    sget p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldPenSlot:I

    invoke-static {}, Li8/f;->i()I

    move-result v0

    if-ltz p1, :cond_9

    if-ge p1, v0, :cond_9

    invoke-static {p1, v2}, Li8/f;->E(IZ)V

    :cond_9
    :goto_1
    if-eqz p2, :cond_a

    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    invoke-virtual {p0, p1}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->O(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    :cond_a
    return-void
.end method

.method public static getClickActionLabels(Landroid/content/Context;)[Ljava/lang/String;
    .locals 4

    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "xiaomi_pen_act_none"

    const-string v3, "Disabled"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "xiaomi_pen_act_switch_color"

    const-string v3, "Switch color"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "xiaomi_pen_act_switch_brush"

    const-string v3, "Switch brush"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "xiaomi_pen_act_toggle_eraser"

    const-string v3, "Toggle Eraser"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "xiaomi_pen_act_undo"

    const-string v3, "Undo"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "xiaomi_pen_act_redo"

    const-string v3, "Redo"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "xiaomi_pen_act_lasso"

    const-string v3, "Lasso Selection"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "xiaomi_pen_act_pen_gesture"

    const-string v3, "Switch Pen / Gesture Mode"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "xiaomi_pen_act_next_pen"

    const-string v3, "Next Pen"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "xiaomi_pen_act_prev_pen"

    const-string v3, "Previous Pen"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "xiaomi_pen_act_highlighter"

    const-string v3, "Highlighter"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "xiaomi_pen_act_next_page"

    const-string v3, "Next Page"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "xiaomi_pen_act_prev_page"

    const-string v3, "Previous Page"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "xiaomi_pen_act_popup_note"

    const-string v3, "Toggle Popup Note"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method public static getHoldDelayMs(Landroid/content/Context;)I
    .locals 1

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I
    return v0
.end method

.method public static setHoldDelayMs(Landroid/content/Context;I)V
    .locals 1

    const/16 v0, 0xc8
    if-lt p1, v0, :return

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    sput p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->savePrefs()V
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->refreshAllSettingsViews()V

    :return
    return-void
.end method

.method private static getHoldModeLabels(Landroid/content/Context;)[Ljava/lang/String;
    .locals 4

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "xiaomi_pen_act_none"

    const-string v3, "Disabled"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "xiaomi_pen_act_hold_erase"

    const-string v3, "Hold to Erase"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "xiaomi_pen_hold_lasso"

    const-string v3, "Hold for Lasso"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "xiaomi_pen_hold_highlighter"

    const-string v3, "Hold for Highlighter"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "xiaomi_pen_hold_pan"

    const-string v3, "Hold for Pan / Gesture"

    invoke-static {p0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-object v0
.end method

.method private static getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object p2
.end method

.method public static getStringPublic(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static handleTouchAfter(I)V
    .locals 2

    and-int/lit16 v0, p0, 0xff

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_0
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sTouchDown:Z

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v1

    const/4 v0, 0x0

    invoke-static {v1, v0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->exitHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    const/4 v0, 0x0

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    :cond_2
    return-void
.end method

.method public static handleTouchBefore(Lcom/flexcil/flexcilnote/writingView/gesture/GestureConnectorView;Landroid/view/MotionEvent;II)Z
    .locals 7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveConnector:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lcom/flexcil/flexcilnote/writingView/gesture/GestureConnectorView;->f:Lcom/flexcil/flexcilnote/writingView/gesture/GestureConnectorView$c;

    instance-of v2, v1, Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/ref/WeakReference;

    check-cast v1, Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    invoke-direct {v2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sFragment:Ljava/lang/ref/WeakReference;

    :cond_0
    instance-of v1, v0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/ref/WeakReference;

    move-object v2, v0

    check-cast v2, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;

    invoke-direct {v1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;

    :cond_1
    invoke-static {p0, p1}, Lpersonal/StylusPopup;->rememberTouch(Landroid/view/View;Landroid/view/MotionEvent;)V

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ne p2, v2, :cond_2

    return v1

    :cond_2
    invoke-static {v0, p1}, Lpersonal/HonorPen;->touch(Landroid/content/Context;Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :honor_motion
    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->updateMotionButtons(Landroid/view/MotionEvent;)V
    :honor_motion

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->isHoldButtonPressed()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne p2, v3, :cond_13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v5

    if-ne v5, v4, :cond_12

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v5

    if-nez v5, :cond_b

    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sTouchDown:Z

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->saveLastEvent(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sput v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDownX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sput v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDownY:F

    if-eqz v2, :cond_8

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->markActiveButtonsUsedForHold()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelPendingSingleClick()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v3

    if-eqz v3, :cond_13

    iget-object v5, v3, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v6, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-ne v5, v6, :cond_13

    sget v5, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-ne v5, v4, :cond_3

    invoke-static {}, LU4/k;->j()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-static {}, Li8/f;->t()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-static {}, Li8/f;->q()Z

    move-result v6

    if-nez v6, :cond_13

    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    sput v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    sput-boolean v4, Li8/f;->f:Z

    goto/16 :goto_2

    :cond_3
    if-le v5, v4, :cond_13

    invoke-static {}, LU4/k;->i()Z

    move-result v6

    sput-boolean v6, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasGesture:Z

    sget v1, Li8/f;->c:I

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldPenSlot:I

    invoke-static {}, Li8/f;->s()Z

    move-result v1

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasLasso:Z

    invoke-static {}, Li8/f;->q()Z

    move-result v1

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPreHoldWasEraser:Z

    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    sput v5, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    const/4 v1, 0x2

    if-ne v5, v1, :cond_4

    if-eqz v6, :cond_7

    invoke-virtual {v3}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    if-ne v5, v1, :cond_6

    if-eqz v6, :cond_5

    invoke-virtual {v3}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_5
    sget v1, Li8/i;->f:I

    invoke-static {}, Li8/f;->i()I

    move-result v3

    if-ltz v1, :cond_13

    if-ge v1, v3, :cond_13

    invoke-static {v1, v4}, Li8/f;->E(IZ)V

    goto/16 :goto_2

    :cond_6
    const/4 v1, 0x4

    if-ne v5, v1, :cond_13

    if-nez v6, :cond_13

    invoke-virtual {v3}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->W2()V

    goto/16 :goto_2

    :cond_7
    :goto_0
    invoke-static {}, Li8/f;->D()V

    goto/16 :goto_2

    :cond_8
    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    if-eqz v3, :cond_13

    invoke-static {}, LU4/k;->j()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-static {}, Li8/f;->t()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-static {}, Li8/f;->q()Z

    move-result v3

    if-nez v3, :cond_13

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v3

    if-eqz v3, :cond_9

    iget-object v3, v3, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v5, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-ne v3, v5, :cond_a

    :cond_9
    sput-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressPending:Z

    sget-object v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHandler:Landroid/os/Handler;

    sget-object v5, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressRunnable:Ljava/lang/Runnable;

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I

    int-to-long v0, v0

    invoke-virtual {v3, v5, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a
    goto/16 :goto_2

    :cond_b
    if-ne v5, v3, :cond_11

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->saveLastEvent(Landroid/view/MotionEvent;)V

    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressPending:Z

    if-eqz v3, :cond_c

    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    if-nez v3, :cond_c

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sget v5, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDownX:F

    sub-float/2addr v3, v5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    sget v6, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDownY:F

    sub-float/2addr v5, v6

    mul-float/2addr v3, v3

    mul-float/2addr v5, v5

    add-float/2addr v3, v5

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v6, 0x41800000    # 16.0f

    mul-float/2addr v5, v6

    mul-float/2addr v5, v5

    cmpl-float v3, v3, v5

    if-lez v3, :cond_c

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    :cond_c
    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    if-nez v3, :cond_10

    if-eqz v2, :cond_e

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-nez v3, :cond_e

    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldWasActive:Z

    if-nez v3, :cond_e

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->markActiveButtonsUsedForHold()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelPendingSingleClick()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v3

    if-eqz v3, :cond_d

    iget-object v5, v3, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v6, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-ne v5, v6, :cond_d

    invoke-static {v3, p0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->enterHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)Z

    :cond_d
    goto :goto_1

    :cond_e
    if-nez v2, :cond_10

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eqz v3, :cond_10

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v5

    if-eqz v5, :cond_f

    iget-object v6, v5, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v1, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-ne v6, v1, :cond_f

    invoke-static {v5, p0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->exitHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_f
    nop

    :cond_10
    :goto_1
    goto :goto_2

    :cond_11
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    goto :goto_2

    :cond_12
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    :cond_13
    :goto_2
    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    if-nez v0, :cond_15

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eq v0, v4, :cond_15

    if-eqz v2, :cond_14

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-ne v0, v4, :cond_14

    goto :goto_3

    :cond_14
    const/4 v0, 0x0

    return v0

    :cond_15
    :goto_3
    return v4
.end method

.method private static isHoldButtonPressed()Z
    .locals 2

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-nez v0, :cond_2

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method private static isStylusKeyDevice(Landroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/16 v1, 0x4002

    invoke-virtual {p0, v1}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Landroid/view/InputEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, p0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "pen"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "stylus"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    return v2

    :cond_3
    return v0
.end method

.method private static markActiveButtonsUsedForHold()V
    .locals 2

    const/4 v0, 0x1

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-nez v1, :cond_0

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-eqz v1, :cond_1

    :cond_0
    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1UsedForHold:Z

    :cond_1
    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-nez v1, :cond_2

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-eqz v1, :cond_3

    :cond_2
    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2UsedForHold:Z

    :cond_3
    return-void
.end method

.method private static matchButtonForKey(ILandroid/view/KeyEvent;)I
    .locals 2

    const/16 v0, 0x134

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/16 v0, 0x135

    if-ne p0, v0, :cond_1

    const/4 v0, 0x2

    return v0

    :cond_1
    const/16 v0, 0x136

    if-eq p0, v0, :cond_7

    const/16 v0, 0x137

    if-ne p0, v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v0, 0x2ce

    if-eq p0, v0, :cond_6

    const/16 v0, 0x259

    if-ne p0, v0, :cond_3

    goto :goto_0

    :cond_3
    const/16 v0, 0x5d

    if-ne p0, v0, :cond_4

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->isStylusKeyDevice(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const/16 v0, 0x5c

    if-ne p0, v0, :cond_5

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->isStylusKeyDevice(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    return v0

    :cond_5
    const/16 v0, 0x6a

    if-eq p0, v0, :cond_8

    const/16 v0, 0x8e

    if-ne p0, v0, :cond_9

    goto :goto_2

    :cond_6
    :goto_0
    const/4 v0, 0x3

    return v0

    :cond_7
    :goto_1
    const/4 v0, 0x4

    return v0

    :cond_8
    :goto_2
    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->isStylusKeyDevice(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x4

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method private static onButtonDown(I)V
    .locals 5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    sput-wide v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1DownTime:J

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1UsedForHold:Z

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    if-ne p0, v4, :cond_4

    sput-wide v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2DownTime:J

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2UsedForHold:Z

    :goto_0
    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-lez v0, :cond_3

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sTouchDown:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->markActiveButtonsUsedForHold()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelLongPress()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->cancelPendingSingleClick()V

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-nez v0, :cond_2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    const/4 v2, 0x0

    sget-object v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveConnector:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    :cond_1
    if-eqz v0, :cond_2

    if-eqz v1, :cond_2

    iget-object v3, v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v4, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-ne v3, v4, :cond_2

    invoke-static {v0, v2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->enterHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)Z

    :cond_2
    return-void

    :cond_3
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->dispatchClickWithDoubleCheck(I)V

    :cond_4
    return-void
.end method

.method private static onButtonUp(I)V
    .locals 5

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->isHoldButtonPressed()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveConnector:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/view/View;

    :cond_0
    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sTouchDown:Z

    if-eqz v1, :cond_1

    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->exitHoldMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;)V

    :cond_2
    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-gtz v0, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1UsedForHold:Z

    sget-wide v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1DownTime:J

    goto :goto_1

    :cond_4
    const/4 v0, 0x2

    if-ne p0, v0, :cond_6

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2UsedForHold:Z

    sget-wide v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2DownTime:J

    :goto_1
    if-nez v0, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v1

    const-wide/16 v0, 0x1f4

    cmp-long v0, v3, v0

    if-gez v0, :cond_5

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->dispatchClickWithDoubleCheck(I)V

    :cond_5
    return-void

    :cond_6
    return-void
.end method

.method public static onGenericMotionEvent(Lcom/flexcil/flexcilnote/activities/WritingViewActivity;Landroid/view/MotionEvent;)Z
    .locals 4

    if-eqz p0, :cond_1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;->g:Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sFragment:Ljava/lang/ref/WeakReference;

    :cond_0
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    :cond_1
    const/4 v0, 0x0

    if-nez p1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    const/16 v1, 0x4002

    invoke-virtual {p1, v1}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_3
    invoke-static {p0, p1}, Lpersonal/HonorPen;->motion(Landroid/app/Activity;Landroid/view/MotionEvent;)Z
    move-result v1
    if-nez v1, :honor_motion
    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->updateMotionButtons(Landroid/view/MotionEvent;)V
    :honor_motion

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/16 v2, 0xb

    if-eq v1, v2, :cond_4

    const/16 v2, 0xc

    if-ne v1, v2, :cond_8

    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionButton()I

    move-result v1

    const/16 v2, 0x20

    const/4 v3, 0x1

    if-ne v1, v2, :cond_6

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    if-gtz v2, :cond_5

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-gtz v2, :cond_5

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-lez v2, :cond_6

    :cond_5
    return v3

    :cond_6
    const/16 v2, 0x40

    if-ne v1, v2, :cond_8

    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    if-gtz v1, :cond_7

    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-lez v1, :cond_8

    :cond_7
    return v3

    :cond_8
    return v0
.end method

.method public static onKeyDown(Lcom/flexcil/flexcilnote/activities/WritingViewActivity;ILandroid/view/KeyEvent;)Z
    .locals 3

    if-eqz p0, :cond_1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;->g:Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sFragment:Ljava/lang/ref/WeakReference;

    :cond_0
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    :cond_1
    invoke-static {p1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->matchButtonForKey(ILandroid/view/KeyEvent;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    return v1

    :cond_2
    const/4 v2, 0x3

    if-ne v0, v2, :cond_6

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-gtz p0, :cond_3

    return v1

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    goto :goto_0

    :cond_4
    if-nez p2, :cond_5

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    :cond_5
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 v2, 0x4

    if-ne v0, v2, :cond_a

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    if-gtz p0, :cond_7

    return v1

    :cond_7
    if-eqz p2, :cond_8

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_9

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    goto :goto_1

    :cond_8
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    :cond_9
    :goto_1
    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    if-gtz p0, :cond_c

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-gtz p0, :cond_c

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-gtz p0, :cond_c

    return v1

    :cond_b
    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    if-gtz p0, :cond_c

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-gtz p0, :cond_c

    return v1

    :cond_c
    if-eqz p2, :cond_d

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p0

    if-nez p0, :cond_f

    :cond_d
    if-ne v0, v2, :cond_e

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-nez p0, :cond_f

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-nez p0, :cond_f

    invoke-static {v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonDown(I)V

    goto :goto_2

    :cond_e
    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-nez p0, :cond_f

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-nez p0, :cond_f

    const/4 p0, 0x2

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonDown(I)V

    :cond_f
    :goto_2
    return v2
.end method

.method public static onKeyUp(Lcom/flexcil/flexcilnote/activities/WritingViewActivity;ILandroid/view/KeyEvent;)Z
    .locals 2

    invoke-static {p1, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->matchButtonForKey(ILandroid/view/KeyEvent;)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 p0, 0x3

    const/4 p1, 0x1

    if-ne v0, p0, :cond_2

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-lez p0, :cond_1

    return p1

    :cond_1
    return v1

    :cond_2
    const/4 p0, 0x4

    if-ne v0, p0, :cond_4

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    if-lez p0, :cond_3

    return p1

    :cond_3
    return v1

    :cond_4
    if-ne v0, p1, :cond_7

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-eqz p0, :cond_5

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-nez p0, :cond_5

    invoke-static {p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonUp(I)V

    :cond_5
    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    if-gtz p0, :cond_6

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-gtz p0, :cond_6

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    if-lez p0, :cond_a

    :cond_6
    return p1

    :cond_7
    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    sput-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-eqz p0, :cond_8

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-nez p0, :cond_8

    const/4 p0, 0x2

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonUp(I)V

    :cond_8
    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    if-gtz p0, :cond_9

    sget p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    if-lez p0, :cond_a

    :cond_9
    return p1

    :cond_a
    return v1
.end method

.method public static onLongPressTimerFired()V
    .locals 5

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressPending:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressPending:Z

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveHoldMode:I

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActiveConnector:Ljava/lang/ref/WeakReference;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flexcil/flexcilnote/writingView/gesture/GestureConnectorView;

    goto :goto_0

    :cond_3
    move-object v1, v2

    :goto_0
    sget-object v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    if-eqz v1, :cond_7

    if-nez v3, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {}, LU4/k;->j()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-static {}, Li8/f;->t()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-static {}, Li8/f;->q()Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    iget-object v2, v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->g0:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    sget-object v4, Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;->NONE:Lcom/flexcil/flexcilnote/writingView/WritingFragment$o;

    if-eq v2, v4, :cond_6

    return-void

    :cond_6
    const/4 v2, 0x1

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEraseActive:Z

    invoke-static {v0, v1, v3, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->reenterToolMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;Z)V

    :cond_7
    :goto_1
    return-void
.end method

.method public static onPendingSingleClickFired()V
    .locals 2

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPendingSingleClickBtn:I

    const/4 v1, 0x0

    sput v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sPendingSingleClickBtn:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    if-lez v0, :cond_0

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    :cond_0
    return-void
.end method

.method public static openAddPageActivity(Landroid/view/View;)V
    .locals 1

    const-class v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

    invoke-static {p0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openXiaomiActivity(Landroid/view/View;Ljava/lang/Class;)V

    return-void
.end method

.method public static openPageMarginActivity(Landroid/view/View;)V
    .locals 0
    invoke-static {p0}, Lpersonal/PageMarginPanel;->open(Landroid/view/View;)V
    return-void
.end method

.method public static openStylusSettingsActivity(Landroid/view/View;)V
    .locals 0
    invoke-static {p0}, Lpersonal/StylusSettings;->open(Landroid/view/View;)V
    return-void
.end method

.method public static openTemplatesActivity(Landroid/view/View;)V
    .locals 1

    const-class v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    invoke-static {p0, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->openXiaomiActivity(Landroid/view/View;Ljava/lang/Class;)V

    return-void
.end method

.method private static openXiaomiActivity(Landroid/view/View;Ljava/lang/Class;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lpersonal/ToolbarShortcuts;->ownerContext(Landroid/view/View;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    instance-of v1, p0, Landroid/app/Activity;

    if-nez v1, :cond_2

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_2
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static reenterToolMode(Lcom/flexcil/flexcilnote/writingView/WritingFragment;Landroid/view/View;Landroid/view/MotionEvent;Z)V
    .locals 1

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->clearActiveInk(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V

    invoke-virtual {p0, p2}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->k1(Landroid/view/MotionEvent;)V

    sput-boolean p3, Li8/f;->f:Z

    if-eqz p3, :cond_0

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    :cond_0
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->setAction(I)V

    invoke-virtual {p0, p1}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->O(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method private static refreshAllSettingsViews()V
    .locals 3

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSettingsRoots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    invoke-static {v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->refreshSettingsView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static refreshSettingsView(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "xiaomi_longpress_switch"

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/CompoundButton;

    if-eqz v2, :cond_2

    check-cast v1, Landroid/widget/CompoundButton;

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v2

    sget-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    if-eq v2, v3, :cond_2

    invoke-virtual {v1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_2
    const-string v2, "xiaomi_hold_delay_val"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_3

    check-cast v2, Landroid/widget/TextView;

    sget v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I

    invoke-static {v0, v1}, Lpersonal/StylusSettings;->formatHoldDelay(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getHoldModeLabels(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "xiaomi_btnhold_val"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_4

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    array-length v4, v1

    add-int/lit8 v4, v4, -0x1

    invoke-static {v3, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v3

    check-cast v2, Landroid/widget/TextView;

    aget-object v1, v1, v3

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getClickActionLabels(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    const-string v2, "xiaomi_btn1_btn"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_5

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    invoke-static {v3, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v3

    check-cast v2, Landroid/widget/TextView;

    aget-object v3, v0, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    const-string v2, "xiaomi_btn2_btn"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_6

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    invoke-static {v3, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v3

    check-cast v2, Landroid/widget/TextView;

    aget-object v3, v0, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    const-string v2, "xiaomi_doubleclick_val"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    sget v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    invoke-static {v3, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v3

    check-cast v2, Landroid/widget/TextView;

    aget-object v3, v0, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    const-string v2, "xiaomi_squeeze_val"

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p0

    instance-of v2, p0, Landroid/widget/TextView;

    if-eqz v2, :cond_8

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    invoke-static {v2, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result v1

    check-cast p0, Landroid/widget/TextView;

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    return-void
.end method

.method public static resolveActivityPublic()Lcom/flexcil/flexcilnote/activities/WritingViewActivity;
    .locals 1

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static resolveActionPdf(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    .locals 2
    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->i()Lcom/flexcil/flexcilnote/writingView/writingContent/popupnote/PopupNoteContainerLayout;
    move-result-object v0
    invoke-static {v0}, Lpersonal/StylusPopup;->isTarget(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :main_pdf
    invoke-virtual {v0}, Lcom/flexcil/flexcilnote/writingView/writingContent/popupnote/PopupNoteContainerLayout;->getPopupNotePDFView()Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;
    move-result-object v0
    if-nez v0, :found_pdf

    :main_pdf
    iget-object v0, p0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->y:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    :found_pdf
    return-object v0
.end method

.method private static resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;
    .locals 2

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sFragment:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;->g:Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    return-object v0

    :cond_1
    return-object v1
.end method

.method public static resolveFragmentPublic()Lcom/flexcil/flexcilnote/writingView/WritingFragment;
    .locals 1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragment()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    return-object v0
.end method

.method private static restoreLastPenSlot()V
    .locals 3

    sget v0, Li8/i;->a:I

    invoke-static {}, Li8/f;->i()I

    move-result v1

    if-ltz v0, :cond_0

    if-lt v0, v1, :cond_1

    :cond_0
    sget v0, Li8/f;->c:I

    :cond_1
    if-ltz v0, :cond_2

    if-lt v0, v1, :cond_3

    :cond_2
    const/4 v0, 0x0

    :cond_3
    if-lez v1, :cond_4

    const/4 v1, 0x1

    invoke-static {v0, v1}, Li8/f;->E(IZ)V

    :cond_4
    return-void
.end method

.method private static sanitizeRange(II)I
    .locals 0
    invoke-static {p0, p1}, Lpersonal/StylusSettings;->sanitizeAction(II)I
    move-result p0
    return p0
.end method

.method private static saveLastEvent(Landroid/view/MotionEvent;)V
    .locals 1

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_0
    invoke-static {p0}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p0

    sput-object p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLastEvent:Landroid/view/MotionEvent;

    return-void
.end method

.method private static savePrefs()V
    .locals 3

    sget-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sAppContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "xiaomi_pen_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "longpress_erase_enabled"

    sget-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "hold_delay_ms"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sHoldDelayMs:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "btn_hold_action"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "doubleclick_action"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "btn1_single_action"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "btn2_single_action"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "squeeze_action"

    sget v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setLongPressEnabledFromUi(Landroid/view/View;Z)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    :cond_0
    sput-boolean p1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->savePrefs()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->refreshAllSettingsViews()V

    return-void
.end method

.method public static setOptionFromUi(Landroid/view/View;II)V
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    :cond_0
    if-nez p1, :cond_4

    return-void

    :cond_4
    const/4 p0, 0x4

    if-ne p1, p0, :cond_5

    invoke-static {p2, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result p0

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    goto :goto_1

    :cond_5
    const/16 p0, 0xd

    invoke-static {p2, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sanitizeRange(II)I

    move-result p0

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    goto :goto_1

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    goto :goto_1

    :cond_7
    const/4 v0, 0x3

    if-ne p1, v0, :cond_8

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    goto :goto_1

    :cond_8
    const/4 v0, 0x5

    if-ne p1, v0, :cond_9

    sput p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    :cond_9
    :goto_1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->savePrefs()V

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->refreshAllSettingsViews()V

    return-void
.end method

.method public static shouldSuppressSystemLongPress(Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    sget-boolean p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sLongPressEnabled:Z

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static showPicker(Landroid/view/View;Landroid/view/View;I)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->ensureInit(Landroid/content/Context;)V

    if-nez p2, :cond_2

    invoke-static {p1}, Lpersonal/StylusSettings;->chooseHoldDelay(Landroid/view/View;)V

    return-void

    :cond_2
    const/4 v1, 0x4

    if-ne p2, v1, :cond_3

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getHoldModeLabels(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    sget v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtnHoldAction:I

    const-string v2, "xiaomi_pen_btnhold_title"

    const-string v3, "Button (Press and hold)"

    goto :goto_0

    :cond_3
    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getClickActionLabels(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-ne p2, v2, :cond_4

    sget v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1Action:I

    const-string v2, "xiaomi_pen_primary_click_title"

    const-string v3, "Primary key (Single click)"

    goto :goto_0

    :cond_4
    const/4 v2, 0x2

    if-ne p2, v2, :cond_5

    sget v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2Action:I

    const-string v2, "xiaomi_pen_secondary_click_title"

    const-string v3, "Secondary key (Single click)"

    goto :goto_0

    :cond_5
    const/4 v2, 0x3

    if-ne p2, v2, :cond_6

    sget v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sDoubleClickAction:I

    const-string v2, "xiaomi_pen_doubleclick_title"

    const-string v3, "Stylus pen (Double click)"

    goto :goto_0

    :cond_6
    sget v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    const-string v2, "xiaomi_pen_squeeze_title"

    const-string v3, "Squeeze"

    :goto_0
    invoke-static {v0, v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getStringByName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;
    invoke-direct {v0, p0, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper$DialogClickListener;-><init>(Landroid/view/View;I)V
    invoke-static {p1, v2, v1, v4, v0}, Lpersonal/StylusSettings;->chooseAction(Landroid/view/View;Ljava/lang/String;[Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method private static switchPenBrush(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V
    .locals 3

    invoke-static {}, LU4/k;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_0
    invoke-static {}, Li8/f;->q()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Li8/f;->s()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->restoreLastPenSlot()V

    :cond_2
    sget p0, Li8/f;->c:I

    invoke-static {p0}, Li8/f;->h(I)LH4/c;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, LH4/c;->f()LF4/k;

    move-result-object v1

    sget-object v2, LF4/k;->ballPen:LF4/k;

    if-ne v1, v2, :cond_4

    sget-object v1, LF4/k;->fountain:LF4/k;

    goto :goto_0

    :cond_4
    sget-object v2, LF4/k;->fountain:LF4/k;

    if-ne v1, v2, :cond_5

    sget-object v1, LF4/k;->pencil:LF4/k;

    goto :goto_0

    :cond_5
    sget-object v2, LF4/k;->pencil:LF4/k;

    if-ne v1, v2, :cond_6

    sget-object v1, LF4/k;->highlighter:LF4/k;

    goto :goto_0

    :cond_6
    sget-object v1, LF4/k;->ballPen:LF4/k;

    :goto_0
    invoke-virtual {v0, v1}, LH4/c;->l(LF4/k;)V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Li8/f;->E(IZ)V

    invoke-static {}, Li8/f;->y()V

    return-void
.end method

.method private static switchPenColor(Lcom/flexcil/flexcilnote/writingView/WritingFragment;)V
    .locals 7

    invoke-static {}, LU4/k;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->D1()V

    :cond_0
    invoke-static {}, Li8/f;->q()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-static {}, Li8/f;->s()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->restoreLastPenSlot()V

    :cond_2
    sget p0, Li8/f;->c:I

    invoke-static {p0}, Li8/f;->h(I)LH4/c;

    move-result-object v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    invoke-virtual {v0}, LH4/c;->b()I

    move-result v1

    const v2, 0xffffff

    and-int v3, v1, v2

    const/4 v4, 0x6

    new-array v5, v4, [I

    const/4 v6, 0x0

    aput v6, v5, v6

    const/4 v6, 0x1

    const v4, 0x1e50ff

    aput v4, v5, v6

    const/4 v6, 0x2

    const v4, 0xe53935

    aput v4, v5, v6

    const/4 v6, 0x3

    const v4, 0x2e7d32

    aput v4, v5, v6

    const/4 v6, 0x4

    const v4, 0x8e24aa

    aput v4, v5, v6

    const/4 v6, 0x5

    const v4, 0xef6c00

    aput v4, v5, v6

    const/4 v4, 0x0

    :goto_0
    const/4 v6, 0x6

    if-ge v4, v6, :cond_5

    aget v2, v5, v4

    if-ne v3, v2, :cond_4

    add-int/lit8 v4, v4, 0x1

    rem-int/2addr v4, v6

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    const/4 v4, 0x0

    :goto_1
    aget v2, v5, v4

    const/high16 v3, -0x1000000

    and-int/2addr v1, v3

    if-nez v1, :cond_6

    const/high16 v1, -0x1000000

    :cond_6
    or-int/2addr v1, v2

    invoke-virtual {v0, v1}, LH4/c;->h(I)V

    const/4 v0, 0x1

    invoke-static {p0, v0}, Li8/f;->E(IZ)V

    invoke-static {}, Li8/f;->y()V

    return-void
.end method

.method private static updateMotionButtons(Landroid/view/MotionEvent;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getButtonState()I

    move-result v0

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    and-int/lit8 v4, v0, 0x40

    if-eqz v4, :cond_2

    move v4, v2

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    and-int/lit16 v0, v0, 0x84

    if-eqz v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v3

    :goto_2
    if-eqz v1, :cond_4

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-nez v1, :cond_5

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-nez v1, :cond_5

    invoke-static {v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonDown(I)V

    goto :goto_3

    :cond_4
    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    sput-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1MotionDown:Z

    if-eqz v1, :cond_5

    sget-boolean v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn1KeyDown:Z

    if-nez v1, :cond_5

    invoke-static {v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonUp(I)V

    :cond_5
    :goto_3
    const/4 v1, 0x2

    if-eqz v4, :cond_6

    sget-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-nez v4, :cond_7

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    sget-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-nez v4, :cond_7

    invoke-static {v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonDown(I)V

    goto :goto_4

    :cond_6
    sget-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    sput-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2MotionDown:Z

    if-eqz v4, :cond_7

    sget-boolean v4, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn2KeyDown:Z

    if-nez v4, :cond_7

    invoke-static {v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->onButtonUp(I)V

    :cond_7
    :goto_4
    if-eqz v0, :cond_8

    sget-boolean v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn3MotionDown:Z

    if-nez v0, :cond_9

    sput-boolean v2, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn3MotionDown:Z

    sget v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sSqueezeAction:I

    if-lez v0, :cond_9

    invoke-static {v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->executeAction(I)V

    goto :goto_5

    :cond_8
    sput-boolean v3, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sBtn3MotionDown:Z

    :cond_9
    :goto_5
    return-void
.end method

.method public static bindEditor(Landroid/app/Activity;)V
    .locals 2
    instance-of v0, p0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;
    if-eqz v0, :done
    check-cast p0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sActivity:Ljava/lang/ref/WeakReference;
    iget-object v1, p0, Lcom/flexcil/flexcilnote/activities/WritingViewActivity;->g:Lcom/flexcil/flexcilnote/writingView/WritingFragment;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->sFragment:Ljava/lang/ref/WeakReference;
    :done
    return-void
.end method

.method public static isCompactToolbar()Z
    .locals 2
    sget-object v0, LU4/k;->d:LU4/j;
    invoke-virtual {v0}, LU4/j;->q()LS4/j;
    move-result-object v0
    sget-object v1, LS4/j;->FULL:LS4/j;
    if-eq v0, v1, :other
    const/4 v0, 0x1
    return v0
    :other
    const/4 v0, 0x0
    return v0
.end method

.method public static getEditorActivity()Landroid/app/Activity;
    .locals 1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveActivityPublic()Lcom/flexcil/flexcilnote/activities/WritingViewActivity;
    move-result-object v0
    return-object v0
.end method

.method public static getEditorNightMode(Landroid/app/Activity;)I
    .locals 1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->getEditorActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :editor_found
    move-object v0, p0
    :editor_found
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 0x30
    return v0
.end method
