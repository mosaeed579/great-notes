.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;
.super Ljava/lang/Object;
.source "XiaomiTemplatesActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TplClickListener"
.end annotation


# instance fields
.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

.field private final tpl:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iput-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->tpl:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->tpl:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->onTemplateSelected(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity$TplClickListener;->tpl:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiTemplatesActivity;->onTemplateLongPressed(Lorg/json/JSONObject;)Z

    move-result p1

    return p1
.end method
