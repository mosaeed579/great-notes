.class final Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;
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
    name = "TplClickListener"
.end annotation


# instance fields
.field private final activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

.field private final tpl:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

    iput-object p2, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;->tpl:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;->activity:Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;

    iget-object v0, p0, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity$TplClickListener;->tpl:Lorg/json/JSONObject;

    invoke-virtual {p1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiAddPageActivity;->onTemplatePicked(Lorg/json/JSONObject;)V

    return-void
.end method
