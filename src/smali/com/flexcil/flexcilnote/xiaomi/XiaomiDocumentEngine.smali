.class public final Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;
.super Ljava/lang/Object;
.source "XiaomiDocumentEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyMarginSinglePage(Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;Lorg/json/JSONObject;Lorg/json/JSONObject;)Z
    .locals 15

    move-object/from16 v0, p1

    invoke-virtual {v0}, LH4/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->o()LM4/b;

    move-result-object v2

    invoke-virtual {v0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->p()LM4/h;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    if-nez v3, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v5, 0x1

    new-array v6, v5, [I

    invoke-virtual {v2}, LM4/b;->c()I

    move-result v7

    aput v7, v6, v4

    const/16 v7, 0xa

    new-array v7, v7, [F

    invoke-virtual {v3}, LM4/h;->c()F

    move-result v8

    const/4 v9, 0x4

    aput v8, v7, v9

    invoke-virtual {v3}, LM4/h;->b()F

    move-result v9

    const/4 v10, 0x5

    aput v9, v7, v10

    aput v8, v7, v4

    aput v9, v7, v5

    invoke-virtual {v2}, LM4/b;->b()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, p2

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_1

    const-string v11, "origKey"

    invoke-virtual {v10, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v11, "origIdx"

    aget v12, v6, v4

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    aput v11, v6, v4

    const-string v11, "origW"

    float-to-double v12, v8

    invoke-virtual {v10, v11, v12, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v8, v11

    aput v8, v7, v4

    const-string v8, "origH"

    float-to-double v11, v9

    invoke-virtual {v10, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float v8, v8

    aput v8, v7, v5

    const-string v8, "prevLeftPt"

    const-wide/16 v11, 0x0

    invoke-virtual {v10, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v9, 0x2

    aput v8, v7, v9

    const-string v8, "prevTopPt"

    invoke-virtual {v10, v8, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v9, 0x3

    aput v8, v7, v9

    :cond_1
    aget v8, v7, v4

    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-lez v8, :cond_5

    aget v8, v7, v5

    cmpg-float v8, v8, v9

    if-gtz v8, :cond_2

    goto/16 :goto_1

    :cond_2
    move-object/from16 v8, p3

    const-string v10, "left"

    const-wide/16 v11, 0x0

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    double-to-float v10, v13

    const/4 v13, 0x6

    aput v10, v7, v13

    const-string v13, "top"

    invoke-virtual {v8, v13, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    double-to-float v13, v13

    const/4 v14, 0x7

    aput v13, v7, v14

    const-string v14, "right"

    invoke-virtual {v8, v14, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v14, v11

    const-wide/16 v11, 0x0

    const/16 v4, 0x8

    aput v14, v7, v4

    const-string v4, "bottom"

    invoke-virtual {v8, v4, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    double-to-float v4, v11

    const/16 v11, 0x9

    aput v4, v7, v11

    cmpg-float v10, v10, v9

    if-gtz v10, :cond_3

    cmpg-float v10, v13, v9

    if-gtz v10, :cond_3

    cmpg-float v10, v14, v9

    if-gtz v10, :cond_3

    cmpg-float v4, v4, v9

    if-gtz v4, :cond_3

    new-instance v4, LM4/b;

    const/4 v8, 0x0

    aget v6, v6, v8

    invoke-direct {v4, v2, v6}, LM4/b;-><init>(Ljava/lang/String;I)V

    new-instance v2, LM4/h;

    aget v6, v7, v8

    aget v10, v7, v5

    invoke-direct {v2, v9, v9, v6, v10}, LM4/h;-><init>(FFFF)V

    invoke-virtual {v0, v4, v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->u(LM4/b;LM4/h;)V

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    const/4 v0, 0x5

    new-array v0, v0, [F

    const/4 v2, 0x4

    aget v2, v7, v2

    aput v2, v0, v8

    const/4 v2, 0x5

    aget v2, v7, v2

    aput v2, v0, v5

    aget v2, v7, v8

    const/4 v3, 0x2

    aput v2, v0, v3

    aget v2, v7, v3

    neg-float v2, v2

    const/4 v3, 0x3

    aput v2, v0, v3

    aget v2, v7, v3

    neg-float v2, v2

    const/4 v3, 0x4

    aput v2, v0, v3

    invoke-virtual/range {p0 .. p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->y()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->transformPageObjects(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    return v5

    :cond_3
    const/4 v4, 0x0

    aget v6, v6, v4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "xiaomi_m_"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".pdf"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x4

    new-array v11, v3, [F

    move-object/from16 v12, p0

    move-object v13, v1

    move-object v14, v2

    move-object v5, v11

    move-object v4, v8

    move-object v3, v7

    move-object v2, v10

    move v1, v6

    move-object v10, v0

    move-object v0, v9

    invoke-static/range {v0 .. v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->compositeMarginFile(Ljava/lang/String;ILjava/lang/String;[FLorg/json/JSONObject;[F)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    return v0

    :cond_4
    const/4 v0, 0x0

    :try_start_0
    const-string v2, ""

    const/4 v4, 0x1

    invoke-virtual {v12, v10, v2, v4}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->l(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v4, 0x1

    :goto_0
    aget v2, v5, v0

    aget v6, v5, v4

    const/4 v8, 0x2

    aget v9, v5, v8

    const/4 v8, 0x3

    aget v5, v5, v8

    new-instance v8, LM4/b;

    invoke-direct {v8, v10, v0}, LM4/b;-><init>(Ljava/lang/String;I)V

    new-instance v0, LM4/h;

    const/4 v10, 0x0

    invoke-direct {v0, v10, v10, v2, v6}, LM4/h;-><init>(FFFF)V

    move-object/from16 v6, p1

    invoke-virtual {v6, v8, v0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->u(LM4/b;LM4/h;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v6, "paper"
    move-object/from16 v8, p3
    invoke-virtual {v0, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "origKey"

    invoke-virtual {v0, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "origIdx"

    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "origW"

    const/4 v6, 0x0

    aget v8, v3, v6

    float-to-double v10, v8

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "origH"

    aget v6, v3, v4

    float-to-double v10, v6

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "prevLeftPt"

    float-to-double v10, v9

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "prevTopPt"

    float-to-double v10, v5

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "left"

    const/4 v6, 0x6

    aget v6, v3, v6

    float-to-double v10, v6

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "top"

    const/4 v6, 0x7

    aget v6, v3, v6

    float-to-double v10, v6

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "right"

    const/16 v6, 0x8

    aget v6, v3, v6

    float-to-double v10, v6

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v1, "bottom"

    const/16 v6, 0x9

    aget v6, v3, v6

    float-to-double v10, v6

    invoke-virtual {v0, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    move-object/from16 v1, p2

    invoke-virtual {v1, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    const/4 v0, 0x2

    aget v1, v3, v0

    sub-float/2addr v9, v1

    const/4 v0, 0x3

    aget v1, v3, v0

    sub-float/2addr v5, v1

    const/4 v0, 0x5

    new-array v0, v0, [F

    const/4 v1, 0x4

    aget v6, v3, v1

    const/4 v8, 0x0

    aput v6, v0, v8

    const/4 v6, 0x5

    aget v6, v3, v6

    aput v6, v0, v4

    const/4 v6, 0x2

    aput v2, v0, v6

    const/4 v2, 0x3

    aput v9, v0, v2

    aput v5, v0, v1

    invoke-virtual {v12}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v13, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->transformPageObjects(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    return v4

    :cond_5
    :goto_1
    return v4
.end method

.method public static applyMarginToPages(ZIIIF[FZ)Z
    .locals 14

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v1

    const/4 v0, 0x0

    if-nez v1, :cond_0

    return v0

    :cond_0
    iget-object v2, v1, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v3, v1, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_a

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v6


    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    :cond_2
    new-instance v6, Ljava/io/File;

    const-string v7, "xiaomi_margins.json"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->readJsonFile(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v7

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v9, "bg"

    invoke-virtual {v8, v9, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v9, "pattern"

    move/from16 v10, p2

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v9, "lineColor"

    move/from16 v10, p3

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v9, "spacingMm"

    move/from16 v10, p4

    float-to-double v10, v10

    invoke-virtual {v8, v9, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v9, "left"

    move-object/from16 v10, p5

    aget v11, v10, v0

    float-to-double v11, v11

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v9, "top"

    const/4 v11, 0x1

    aget v11, v10, v11

    float-to-double v11, v11

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v9, "right"

    const/4 v11, 0x2

    aget v11, v10, v11

    float-to-double v11, v11

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v9, "bottom"

    const/4 v11, 0x3

    aget v11, v10, v11

    float-to-double v11, v11

    invoke-virtual {v8, v9, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    if-eqz p6, :cond_3

    const-string v9, "includeNewPages"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_3
    const-string v9, "includeNewPages"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I

    move-result v9

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-lt v9, v10, :cond_4

    add-int/lit8 v9, v10, -0x1

    :cond_4
    if-gez v9, :cond_5

    const/4 v9, 0x0

    :cond_5
    if-eqz p0, :cond_6

    const/4 v11, 0x0

    add-int/lit8 v10, v10, -0x1

    goto :goto_1

    :cond_6
    move v11, v9

    move v10, v9

    :goto_1
    move v12, v11

    const/4 v11, 0x0

    :goto_2
    if-gt v12, v10, :cond_8

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    if-eqz v13, :cond_7

    invoke-static {v2, v13, v7, v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->applyMarginSinglePage(Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v13

    if-nez v13, :personal_page_changed

    return v0

    :personal_page_changed
    const/4 v11, 0x1

    :cond_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_8
    if-nez v11, :cond_9

    return v0

    :cond_9
    invoke-static {v6, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->writeJsonFile(Ljava/io/File;Lorg/json/JSONObject;)V

    invoke-static {v4, v5, v3}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V


    const/4 v0, 0x1

    return v0

    :cond_a
    :goto_3
    return v0
.end method

.method private static buildMarginBgPdfBytes(FFLandroid/graphics/RectF;IIFI)[B
    .locals 11

    :try_start_0
    new-instance v0, Landroid/graphics/pdf/PdfDocument;

    invoke-direct {v0}, Landroid/graphics/pdf/PdfDocument;-><init>()V

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-instance v4, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;

    invoke-direct {v4, v1, v3, v2}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;-><init>(III)V

    invoke-virtual {v4}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;->create()Landroid/graphics/pdf/PdfDocument$PageInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfDocument;->startPage(Landroid/graphics/pdf/PdfDocument$PageInfo;)Landroid/graphics/pdf/PdfDocument$Page;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v3

    move v4, p0

    move v5, p1

    move-object v6, p2

    move v7, p3

    move v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-static/range {v3 .. v10}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->drawPaperPattern(Landroid/graphics/Canvas;FFLandroid/graphics/RectF;IIFI)V

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/pdf/PdfDocument;->writeTo(Ljava/io/OutputStream;)V

    invoke-virtual {v0}, Landroid/graphics/pdf/PdfDocument;->close()V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static compositeMarginFile(Ljava/lang/String;ILjava/lang/String;[FLorg/json/JSONObject;[F)Z
    .locals 14

    const/4 v0, 0x0

    aget v1, p3, v0

    const/4 v2, 0x1

    aget v3, p3, v2

    const/4 v4, 0x6

    aget v4, p3, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    mul-float/2addr v4, v1

    const/4 v6, 0x7

    aget v6, p3, v6

    div-float/2addr v6, v5

    mul-float/2addr v6, v3

    const/16 v7, 0x8

    aget v7, p3, v7

    div-float/2addr v7, v5

    mul-float/2addr v7, v1

    const/16 v8, 0x9

    aget v8, p3, v8

    div-float/2addr v8, v5

    mul-float/2addr v8, v3

    add-float v5, v1, v4

    add-float/2addr v5, v7

    add-float v7, v3, v6

    add-float/2addr v7, v8

    aput v5, p5, v0

    aput v7, p5, v2

    const/4 v9, 0x2

    aput v4, p5, v9

    const/4 v9, 0x3

    aput v6, p5, v9

    new-instance v9, Landroid/graphics/RectF;

    add-float/2addr v1, v4

    add-float/2addr v3, v6

    invoke-direct {v9, v4, v6, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-string v1, "bg"

    const/4 v2, -0x1

    move-object/from16 v3, p4

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    const-string v1, "pattern"

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    const-string v1, "lineColor"

    const v2, -0x38322a

    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const-wide/high16 v1, 0x401c000000000000L    # 7.0

    const-string v13, "spacingMm"

    invoke-virtual {v3, v13, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x40356c8b

    mul-float v6, v1, v2

    move v1, v5

    move v2, v7

    move-object v3, v9

    move v7, v12

    move v5, v11

    move v11, v4

    move v4, v10

    invoke-static/range {v1 .. v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->buildMarginBgPdfBytes(FFLandroid/graphics/RectF;IIFI)[B

    move-result-object v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    invoke-static {v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeLoadMemoryDocument([B)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    return v0

    :cond_1
    invoke-static {}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCreateNewDocument()J

    move-result-wide v5

    cmp-long v7, v5, v3

    if-nez v7, :cond_2

    invoke-static {v1, v2}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    return v0

    :cond_2
    invoke-static {v5, v6, v1, v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->importPage0(JJ)Z

    move-result v7

    invoke-static {v1, v2}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    if-nez v7, :cond_3

    invoke-static {v5, v6}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    return v0

    :cond_3
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeLoadDocument(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v9

    cmp-long v1, v9, v3

    if-nez v1, :cond_4

    invoke-static {v5, v6}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    return v0

    :cond_4
    move/from16 v0, p1
    invoke-static {v9, v10, v0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->hasSourceAnnotations(JI)Z
    move-result v0
    if-eqz v0, :source_safe
    invoke-static {v9, v10}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V
    invoke-static {v5, v6}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V
    const/4 v0, 0x0
    return v0
    :source_safe
    const/4 v0, 0x2

    new-array v12, v0, [F

    const/4 v0, 0x0

    aput v11, v12, v0

    const/4 v0, 0x1

    aput v8, v12, v0

    move-wide v7, v5

    move v11, p1

    invoke-static/range {v7 .. v12}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->placeXObjectOnPage0(JJI[F)Z
    move-result v0
    if-nez v0, :personal_save
    invoke-static {v9, v10}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V
    invoke-static {v5, v6}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V
    return v0
    :personal_save
    move-object/from16 v0, p2

    invoke-static {v5, v6, v0, v3, v4}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeSaveAsCopy(JLjava/lang/String;J)Z

    move-result v0

    invoke-static {v9, v10}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    invoke-static {v5, v6}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseDocument(J)V

    return v0
.end method

.method private static computeInsertIndex(IILjava/util/ArrayList;)I
    .locals 2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    if-gtz p2, :cond_0

    return v0

    :cond_0
    if-nez p0, :cond_1

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_1
    const/4 v1, 0x1

    if-ne p0, v1, :cond_2

    add-int/2addr p1, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_2
    return p2
.end method

.method public static createTemplatePdfFile(Ljava/lang/String;FFIIFI)Z
    .locals 7

    const/4 v2, 0x0

    move v0, p1

    move v1, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->buildMarginBgPdfBytes(FFLandroid/graphics/RectF;IIFI)[B

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    return v1
.end method

.method public static createTemplatePdfFromJson(Ljava/lang/String;FFLorg/json/JSONObject;)Z
    .locals 7

    const-string v0, "bg"

    const/4 v1, -0x1

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    const-string v0, "pattern"

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v0, "spacing"

    const-wide/high16 v1, 0x4034000000000000L    # 20.0

    invoke-virtual {p3, v0, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float v5, v0

    const-string v0, "lineColor"

    const v1, -0x2f2a23

    invoke-virtual {p3, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v6}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->createTemplatePdfFile(Ljava/lang/String;FFIIFI)Z

    move-result v0

    return v0
.end method

.method public static drawPaperPattern(Landroid/graphics/Canvas;FFLandroid/graphics/RectF;IIFI)V
    .locals 14

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_a

    cmpg-float v1, p2, v0

    if-gtz v1, :cond_0

    goto/16 :goto_7

    :cond_0
    new-instance v5, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    if-eqz p3, :cond_1

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, -0x1

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->getWidth()I

    move-object/from16 v1, p3

    invoke-virtual {p0, v1, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p0, v1}, Landroid/graphics/Canvas;->clipOutRect(Landroid/graphics/RectF;)Z

    :cond_1
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move/from16 v1, p4

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move v3, p1

    move/from16 v4, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_9

    const/high16 v0, 0x40800000    # 4.0f

    move/from16 v1, p6

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move/from16 v0, p7

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3d23d70a    # 0.04f

    mul-float/2addr v0, v6

    const v1, 0x3f4ccccd    # 0.8f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    move-object v7, p0
    move/from16 v8, p1
    move/from16 v9, p2
    move/from16 v10, p5
    move v11, v6
    move-object v12, v5
    invoke-static/range {v7 .. v12}, Lpersonal/PaperDots;->tryDrawLines(Landroid/graphics/Canvas;FFIFLandroid/graphics/Paint;)Z
    move-result v0
    if-eqz v0, :draw_individual_lines

    # Column paper's center divider uses a different stroke width.
    const/4 v0, 0x4
    if-eq v10, v0, :cond_8
    goto/16 :cond_9

    :draw_individual_lines
    const/4 v0, 0x1

    move/from16 v1, p5

    if-eq v1, v0, :cond_7

    const/4 v0, 0x4

    if-ne v1, v0, :cond_2

    goto/16 :goto_5

    :cond_2
    const/4 v0, 0x2

    if-ne v1, v0, :cond_4

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move v7, v6

    :goto_0
    cmpg-float v0, v7, p1

    if-gez v0, :cond_3

    const/4 v2, 0x0

    move-object v0, p0

    move v1, v7

    move v3, v7

    move/from16 v4, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v7, v6

    goto :goto_0

    :cond_3
    move v7, v6

    :goto_1
    cmpg-float v0, v7, p2

    if-gez v0, :cond_9

    const/4 v1, 0x0

    move-object v0, p0

    move v2, v7

    move v3, p1

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v7, v6

    goto :goto_1

    :cond_4
    const/4 v0, 0x3

    if-ne v1, v0, :cond_6

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, v6

    const v1, 0x3f666666    # 0.9f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    move-object v7, p0
    move/from16 v8, p1
    move/from16 v9, p2
    move v10, v6
    move-object v11, v5
    invoke-static/range {v7 .. v11}, Lpersonal/PaperDots;->tryDrawPreview(Landroid/graphics/Canvas;FFFLandroid/graphics/Paint;)Z
    move-result v1
    if-nez v1, :cond_9

    move v1, v6

    :goto_2
    cmpg-float v2, v1, p2

    if-gez v2, :cond_9

    move v2, v6

    :goto_3
    cmpg-float v3, v2, p1

    if-gez v3, :cond_5

    invoke-virtual {p0, v2, v1, v0, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-float/2addr v2, v6

    goto :goto_3

    :cond_5
    add-float/2addr v1, v6

    goto :goto_2

    :cond_6
    const/4 v0, 0x5

    if-ne v1, v0, :cond_9

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3df5c28f    # 0.12f

    mul-float v7, p2, v0

    const v0, 0x3e8f5c29    # 0.28f

    mul-float v8, p1, v0

    const v0, 0x3f51eb85    # 0.82f

    mul-float v9, p2, v0

    const/4 v1, 0x0

    move-object v0, p0

    move v2, v7

    move v3, p1

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v8

    move v3, v8

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    move v2, v9

    move v3, p1

    move v4, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v7, v7, v6

    :goto_4
    cmpg-float v0, v7, v9

    if-gez v0, :cond_9

    move-object v0, p0

    move v1, v8

    move v2, v7

    move v3, p1

    move v4, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v7, v6

    goto :goto_4

    :cond_7
    :goto_5
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3fcccccd    # 1.6f

    mul-float v7, v6, v0

    move v8, v7

    :goto_6
    const/high16 v0, 0x40000000    # 2.0f

    sub-float v1, p2, v0

    cmpg-float v1, v8, v1

    if-gez v1, :cond_8

    const/4 v1, 0x0

    move-object v0, p0

    move v2, v8

    move v3, p1

    move v4, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v8, v6

    goto :goto_6

    :cond_8
    const/4 v0, 0x4

    move/from16 v1, p5

    if-ne v1, v0, :cond_9

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v1, p1, v0

    const v0, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v6

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v2, 0x0

    move-object v0, p0

    move v3, v1

    move/from16 v4, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_9
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    :cond_a
    :goto_7
    return-void
.end method

.method public static flushDocObjects(Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0}, Ld8/a;->d(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld8/h;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ld8/h;->v()V

    goto :goto_0

    :cond_2
    sget-object v0, Ld8/a;->b:Landroid/util/ArrayMap;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p0}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    return-void
.end method

.method public static getActiveDocItem()Lv8/b;
    .locals 2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveFrag()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->y:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lr8/d;->getPdfDocumentItem()Lv8/b;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {v0}, Lr8/d;->getCurDocumentKey()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lq5/e;->I(Ljava/lang/String;)Lv8/b;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getActiveDocKey()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveFrag()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->y:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lr8/d;->getCurDocumentKey()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getActiveFrag()Lcom/flexcil/flexcilnote/writingView/WritingFragment;
    .locals 1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiPenHelper;->resolveFragmentPublic()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    return-object v0
.end method

.method public static getActivePageCount()I
    .locals 1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static getActivePageIndex()I
    .locals 2

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveFrag()Lcom/flexcil/flexcilnote/writingView/WritingFragment;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/flexcil/flexcilnote/writingView/WritingFragment;->y:Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/flexcil/flexcilnote/writingView/writingContent/AnnotationPDFView;->I1(Z)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method public static getActivePageSize(I)Landroid/util/SizeF;
    .locals 3

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    if-ltz p0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p0, v1, :cond_0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->p()LM4/h;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, LM4/h;->c()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_0

    invoke-virtual {p0}, LM4/h;->b()F

    move-result p0

    cmpl-float v1, p0, v1

    if-lez v1, :cond_0

    new-instance v1, Landroid/util/SizeF;

    invoke-direct {v1, v0, p0}, Landroid/util/SizeF;-><init>(FF)V

    return-object v1

    :cond_0
    new-instance p0, Landroid/util/SizeF;

    const v0, 0x4414c000    # 595.0f

    const v1, 0x44528000    # 842.0f

    invoke-direct {p0, v0, v1}, Landroid/util/SizeF;-><init>(FF)V

    return-object p0
.end method

.method public static getSavedPageMargins(I)Lorg/json/JSONObject;
    .locals 3

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, v0, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v0, v0, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;

    move-result-object v1

    const-string p0, "xiaomi_margins.json"

    invoke-direct {v2, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->readJsonFile(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I

    move-result v2

    if-ltz v2, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ge v2, p0, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, LH4/a;->e()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "includeNewPages"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static importPage0(JJ)Z
    .locals 6

    move-wide v0, p0

    move-wide v2, p2

    const-string v4, ""

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeImportPages(JJLjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method public static insertPdfFile(Ljava/io/File;II)Z
    .locals 12

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v2, v0, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v3, v0, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_8

    if-nez v3, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "xiaomi_imp_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".pdf"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v11, 0x2000

    new-array v11, v11, [B

    :goto_0
    invoke-virtual {v7, v11}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_3

    invoke-virtual {v10, v11, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_3
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    new-instance v0, Lcom/flexcil/androidpdfium/PdfDocument;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    const/4 v10, 0x0

    invoke-direct {v0, v7, v10}, Lcom/flexcil/androidpdfium/PdfDocument;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/flexcil/androidpdfium/PdfDocument;->getPageCount()I

    move-result v7

    if-gtz v7, :cond_4

    invoke-virtual {v0}, Lcom/flexcil/androidpdfium/PdfDocument;->close()V

    return v1

    :cond_4
    invoke-static {v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->flushDocObjects(Ljava/lang/String;)V

    invoke-static {p1, p2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->computeInsertIndex(IILjava/util/ArrayList;)I

    move-result v9

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v7, :cond_7

    invoke-virtual {v0, v10}, Lcom/flexcil/androidpdfium/PdfDocument;->getPageSize(I)Lcom/flexcil/androidpdfium/util/Size;

    move-result-object v11

    if-eqz v11, :cond_5

    invoke-virtual {v11}, Lcom/flexcil/androidpdfium/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v11}, Lcom/flexcil/androidpdfium/util/Size;->getHeight()I

    move-result v11

    int-to-float v11, v11

    const/4 v6, 0x0

    cmpl-float p0, v1, v6

    if-lez p0, :cond_5

    cmpl-float p0, v11, v6

    if-gtz p0, :cond_6

    :cond_5
    const v1, 0x4414c000    # 595.0f

    const v11, 0x44528000    # 842.0f

    :cond_6
    new-instance v6, LM4/b;

    invoke-direct {v6, v8, v10}, LM4/b;-><init>(Ljava/lang/String;I)V

    new-instance p0, LM4/h;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1, v1, v11}, LM4/h;-><init>(FFFF)V

    new-instance v1, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    invoke-static {}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->a()Lr/b;

    move-result-object v11

    invoke-direct {v1, v6, p0, v11}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;-><init>(LM4/b;LM4/h;Ljava/util/Set;)V

    add-int v6, v9, v10

    invoke-virtual {v3, v6, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v1, 0x0

    goto :goto_1

    :cond_7
    invoke-virtual {v0}, Lcom/flexcil/androidpdfium/PdfDocument;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :try_start_2
    const-string v0, ""

    const/4 v1, 0x1

    invoke-virtual {v2, v8, v0, v1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->l(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    invoke-static {v4, v5, v3}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-static {v4, v9}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->reloadDoc(Ljava/lang/String;I)V

    const/4 v0, 0x1

    return v0

    :catch_1
    const/4 v0, 0x0

    return v0

    :catch_2
    return v1

    :cond_8
    :goto_2
    return v1
.end method

.method public static insertTemplatePaper(IILorg/json/JSONObject;)Z
    .locals 12

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    const-string v1, "pdfPath"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v2, p0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertPdfFile(Ljava/io/File;II)Z

    move-result v0

    return v0

    :cond_1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    iget-object v2, v1, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v1, v1, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_7

    if-nez v1, :cond_3

    goto/16 :goto_1

    :cond_3
    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v5

    const-string v6, "landscape"

    invoke-virtual {p2, v6, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    const v6, 0x44528000    # 842.0f

    const v7, 0x4414c000    # 595.0f

    goto :goto_0

    :cond_4
    const v6, 0x4414c000    # 595.0f

    const v7, 0x44528000    # 842.0f

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "xiaomi_tpl_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v9}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".pdf"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v5, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6, v7, p2}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->createTemplatePdfFromJson(Ljava/lang/String;FFLorg/json/JSONObject;)Z

    move-result v5

    if-nez v5, :cond_5

    return v0

    :cond_5
    invoke-static {v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->flushDocObjects(Ljava/lang/String;)V

    invoke-static {p0, p1, v1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->computeInsertIndex(IILjava/util/ArrayList;)I

    move-result v5

    new-instance v9, LM4/b;

    invoke-direct {v9, v8, v0}, LM4/b;-><init>(Ljava/lang/String;I)V

    new-instance v10, LM4/h;

    const/4 v11, 0x0

    invoke-direct {v10, v11, v11, v6, v7}, LM4/h;-><init>(FFFF)V

    new-instance v6, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    invoke-static {}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->a()Lr/b;

    move-result-object v7

    invoke-direct {v6, v9, v10, v7}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;-><init>(LM4/b;LM4/h;Ljava/util/Set;)V

    invoke-virtual {v1, v5, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v7, 0x1

    :try_start_0
    const-string v9, ""

    invoke-virtual {v2, v8, v9, v7}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->l(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    new-instance v8, Ljava/io/File;

    const-string v9, "xiaomi_margins.json"

    invoke-direct {v8, v4, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-static {v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->readJsonFile(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "includeNewPages"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v10, :cond_6

    invoke-static {v2, v6, v9, v10}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->applyMarginSinglePage(Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v8, v9}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->writeJsonFile(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_6
    invoke-static {v3, v4, v1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-static {v3, v5}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->reloadDoc(Ljava/lang/String;I)V

    return v7

    :cond_7
    :goto_1
    return v0
.end method

.method public static insertUriContent(Landroid/content/Context;Landroid/net/Uri;ZII)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    if-nez p1, :cond_0

    goto/16 :goto_5

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "xiaomi_import_tmp.pdf"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez p2, :cond_3

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x2000

    new-array p1, p1, [B

    :goto_0
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result p2

    if-lez p2, :cond_2

    invoke-virtual {p0, p1, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-static {v2, p3, p4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertPdfFile(Ljava/io/File;II)Z

    move-result p0

    return p0

    :cond_3
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x2000

    new-array v3, v3, [B

    :goto_1
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {p2, v3, v0, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length v4, p2

    invoke-static {p2, v0, v4, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v4, :cond_9

    if-gtz v5, :cond_5

    goto/16 :goto_4

    :cond_5
    const/4 v6, 0x1

    :goto_2
    div-int v7, v4, v6

    const/16 v8, 0x800

    if-gt v7, v8, :cond_8

    div-int v7, v5, v6

    if-le v7, v8, :cond_6

    goto/16 :goto_3

    :cond_6
    iput-boolean v0, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iput v6, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    array-length v4, p2

    invoke-static {p2, v0, v4, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-nez p2, :cond_7

    return v0

    :cond_7
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const v5, 0x4414c000    # 595.0f

    int-to-float v6, v4

    int-to-float v1, v1

    div-float/2addr v6, v1

    mul-float/2addr v6, v5

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v5, 0x253

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v6, Landroid/graphics/pdf/PdfDocument;

    invoke-direct {v6}, Landroid/graphics/pdf/PdfDocument;-><init>()V

    new-instance v7, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;

    invoke-direct {v7, v5, v1, v3}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;-><init>(III)V

    invoke-virtual {v7}, Landroid/graphics/pdf/PdfDocument$PageInfo$Builder;->create()Landroid/graphics/pdf/PdfDocument$PageInfo;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/graphics/pdf/PdfDocument;->startPage(Landroid/graphics/pdf/PdfDocument$PageInfo;)Landroid/graphics/pdf/PdfDocument$Page;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/pdf/PdfDocument$Page;->getCanvas()Landroid/graphics/Canvas;

    move-result-object v7

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v8, Landroid/graphics/RectF;

    int-to-float v5, v5

    int-to-float v1, v1

    const/4 v9, 0x0

    invoke-direct {v8, v9, v9, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v1, 0x0

    invoke-virtual {v7, p2, v1, v8, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v6, v3}, Landroid/graphics/pdf/PdfDocument;->finishPage(Landroid/graphics/pdf/PdfDocument$Page;)V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v6, p2}, Landroid/graphics/pdf/PdfDocument;->writeTo(Ljava/io/OutputStream;)V

    invoke-virtual {v6}, Landroid/graphics/pdf/PdfDocument;->close()V

    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    invoke-static {v2, p3, p4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->insertPdfFile(Ljava/io/File;II)Z

    move-result p0

    return p0

    :cond_8
    :goto_3
    mul-int/lit8 v6, v6, 0x2

    goto :goto_2

    :cond_9
    :goto_4
    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0

    :cond_a
    :goto_5
    return v0
.end method

.method private static placeXObjectOnPage0(JJI[F)Z
    .locals 14

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeLoadPage(JI)J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v1, v10, v12

    if-nez v1, :cond_0

    const/4 v0, 0x0
    return v0

    :cond_0
    move-wide v1, p0

    move-wide/from16 v3, p2

    move/from16 v5, p4

    invoke-static {v1, v2, v3, v4, v5}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeXObjectFromPage(JJI)J

    move-result-wide v0

    cmp-long v2, v0, v12

    if-eqz v2, :personal_bad_xobject

    invoke-static {v0, v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeFormFromXObject(J)J

    move-result-wide v2

    cmp-long v4, v2, v12

    if-eqz v4, :personal_bad_form

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    aget v8, p5, v8

    const/4 v9, 0x1

    aget v9, p5, v9

    invoke-static/range {v2 .. v9}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativePageObjSetMatrix(JFFFFFF)Z
    move-result v5
    if-nez v5, :personal_insert
    invoke-static {v2, v3}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeDestroyPageObject(J)V
    goto :personal_bad_form
    :personal_insert
    invoke-static {v10, v11, v2, v3}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativePageInsertObject(JJ)V
    invoke-static {v10, v11}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeGenerateContent(J)Z
    move-result v5
    goto :personal_close_form
    :personal_bad_form
    const/4 v5, 0x0
    :personal_close_form
    invoke-static {v0, v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeCloseXObject(J)V
    goto :personal_close_page
    :personal_bad_xobject
    const/4 v5, 0x0
    :personal_close_page
    invoke-static {v10, v11}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeClosePage(J)V
    return v5
.end method

.method public static readJsonFile(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 4

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array p0, p0, [B

    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    if-lez v1, :cond_0

    new-instance v0, Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "UTF-8"

    invoke-direct {v0, p0, v2, v1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0

    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    return-object p0
.end method

.method public static reloadDoc(Ljava/lang/String;I)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;

    invoke-direct {v1, p0, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine$ReloadRunnable;-><init>(Ljava/lang/String;I)V

    const-wide/16 p0, 0x40

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static renderSlideThumb(I)Landroid/graphics/Bitmap;
    .locals 9

    const/4 v0, 0x0

    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v2, v1, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v1, v1, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_4

    if-eqz v1, :cond_4

    if-ltz p0, :cond_4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt p0, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getSavedPageMargins(I)Lorg/json/JSONObject;
    move-result-object v8
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-virtual {p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->o()LM4/b;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, LM4/b;->b()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {p0}, LM4/b;->c()I
    move-result v4
    if-eqz v8, :personal_append
    const-string v5, "origKey"
    invoke-virtual {v8, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    const-string v5, "origIdx"
    invoke-virtual {v8, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    move-result v4
    :personal_append
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_0
    new-instance v3, Lcom/flexcil/androidpdfium/PdfDocument;

    invoke-direct {v3, v1, v0}, Lcom/flexcil/androidpdfium/PdfDocument;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lcom/flexcil/androidpdfium/PdfDocument;->getPageSize(I)Lcom/flexcil/androidpdfium/util/Size;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Lcom/flexcil/androidpdfium/util/Size;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/flexcil/androidpdfium/util/Size;->getHeight()I

    move-result p0

    int-to-float p0, p0

    const/high16 v2, 0x43960000    # 300.0f

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v2, v5

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v5, 0x1

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    new-instance v5, Lcom/flexcil/androidpdfium/util/Size;

    invoke-direct {v5, v1, p0}, Lcom/flexcil/androidpdfium/util/Size;-><init>(II)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {v3 .. v8}, Lcom/flexcil/androidpdfium/PdfDocument;->imageForPage(ILcom/flexcil/androidpdfium/util/Size;Lcom/flexcil/androidpdfium/util/Rect;ILjava/util/List;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v3}, Lcom/flexcil/androidpdfium/PdfDocument;->close()V

    return-object p0

    :cond_3
    invoke-virtual {v3}, Lcom/flexcil/androidpdfium/PdfDocument;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_0
    return-object v0
.end method

.method public static replaceCurrentPagePaper(ILorg/json/JSONObject;)Z
    .locals 12

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object v2, v1, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;

    iget-object v1, v1, Lv8/b;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_9

    if-eqz v1, :cond_9

    if-ltz p0, :cond_9

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lt p0, v3, :cond_2

    goto/16 :goto_2

    :cond_2
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;

    if-nez v3, :cond_3

    return v0

    :cond_3
    invoke-static {v2, v3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->canReplacePaper(Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;)Z
    move-result v4
    if-nez v4, :replace_allowed
    return v0
    :replace_allowed
    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->n()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->p()LM4/h;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, LM4/h;->c()F

    move-result v8

    invoke-virtual {v7}, LM4/h;->b()F

    move-result v7

    const/4 v9, 0x0

    cmpl-float v10, v8, v9

    if-lez v10, :cond_4

    cmpl-float v9, v7, v9

    if-gtz v9, :cond_5

    :cond_4
    const v8, 0x4414c000    # 595.0f

    const v7, 0x44528000    # 842.0f

    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "xiaomi_rep_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ".pdf"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v6, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "pdfPath"

    const/4 v11, 0x0

    invoke-virtual {p1, v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_7

    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_7

    :try_start_0
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v10, 0x2000

    new-array v10, v10, [B

    :goto_0
    invoke-virtual {p1, v10}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_6

    invoke-virtual {v6, v10, v0, v11}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_6
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    return v0

    :cond_7
    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v8, v7, p1}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->createTemplatePdfFromJson(Ljava/lang/String;FFLorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_8

    return v0

    :cond_8
    :goto_1

    new-instance p1, LM4/b;

    invoke-direct {p1, v9, v0}, LM4/b;-><init>(Ljava/lang/String;I)V

    new-instance v0, LM4/h;

    const/4 v6, 0x0

    invoke-direct {v0, v6, v6, v8, v7}, LM4/h;-><init>(FFFF)V

    invoke-virtual {v3, p1, v0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->u(LM4/b;LM4/h;)V

    const/4 p1, 0x1

    :try_start_1
    const-string v0, ""

    invoke-virtual {v2, v9, v0, p1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->l(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-static {v4, v5, v1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b$a;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-static {v4, p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->reloadDoc(Ljava/lang/String;I)V

    return p1

    :cond_9
    :goto_2
    return v0
.end method

.method private static safeStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p0
.end method

.method private static shiftAnnotations(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 14

    move-object/from16 v0, p2

    invoke-static {p0, v0}, Ld8/b$a;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v2, Landroid/util/SizeF;

    const/4 v3, 0x0

    aget v4, p3, v3

    const/4 v5, 0x1

    aget v6, p3, v5

    invoke-direct {v2, v4, v6}, Landroid/util/SizeF;-><init>(FF)V

    new-instance v4, Landroid/util/SizeF;

    const/4 v6, 0x2

    aget v6, p3, v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v6, v7}, Landroid/util/SizeF;-><init>(FF)V

    const/4 v6, 0x3

    aget v6, p3, v6

    const/4 v7, 0x4

    aget v7, p3, v7

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LL4/b;

    new-instance v10, LL4/b;

    invoke-direct {v10, v9, v2, v3}, LL4/b;-><init>(LL4/b;Landroid/util/SizeF;Z)V

    invoke-static {v9, v10}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->preserveObjectIdentity(LH4/a;LH4/a;)V
    invoke-virtual {v10}, LL4/b;->x()LM4/h;

    move-result-object v9

    if-eqz v9, :cond_1

    invoke-virtual {v9, v6, v7}, LM4/h;->f(FF)V

    :cond_1
    invoke-virtual {v10}, LL4/b;->C()Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_3

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LM4/e;

    invoke-virtual {v11}, LM4/e;->a()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LM4/f;

    invoke-virtual {v12}, LM4/f;->a()F

    move-result v13

    add-float/2addr v13, v6

    invoke-virtual {v12, v13}, LM4/f;->c(F)V

    invoke-virtual {v12}, LM4/f;->b()F

    move-result v13

    add-float/2addr v13, v7

    invoke-virtual {v12, v13}, LM4/f;->d(F)V

    goto :goto_1

    :cond_3
    new-instance v9, LL4/b;

    invoke-direct {v9, v10, v4, v5}, LL4/b;-><init>(LL4/b;Landroid/util/SizeF;Z)V

    invoke-static {v10, v9}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->preserveObjectIdentity(LH4/a;LH4/a;)V
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-static {p0, p1, v0, v8}, Ld8/b$a;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_5
    :goto_2
    return-void
.end method

.method private static shiftMaskingAnnots(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 14

    invoke-static/range {p0 .. p0}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->safeStr(Ljava/lang/String;)Ljava/lang/String;

    move-object/from16 v0, p2

    invoke-static {p0, v0}, Ld8/b$a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v2, 0x0

    aget v2, p3, v2

    const/4 v3, 0x1

    aget v3, p3, v3

    const/4 v4, 0x2

    aget v4, p3, v4

    const/4 v5, 0x3

    aget v5, p3, v5

    const/4 v6, 0x4

    aget v6, p3, v6

    div-float/2addr v2, v4

    div-float/2addr v3, v4

    div-float/2addr v5, v4

    div-float/2addr v6, v4

    new-instance v4, Landroid/util/SizeF;

    invoke-direct {v4, v2, v3}, Landroid/util/SizeF;-><init>(FF)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LL4/f;

    new-instance v7, LL4/f;

    invoke-direct {v7, v3, v4}, LL4/f;-><init>(LL4/f;Landroid/util/SizeF;)V
    invoke-static {v3, v7}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->preserveObjectIdentity(LH4/a;LH4/a;)V

    invoke-virtual {v7}, LL4/f;->A()LM4/h;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3, v5, v6}, LM4/h;->f(FF)V

    :cond_1
    invoke-virtual {v7}, LL4/f;->z()LM4/h;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3, v5, v6}, LM4/h;->f(FF)V

    :cond_2
    invoke-virtual {v7}, LL4/f;->D()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LM4/e;

    invoke-virtual {v8}, LM4/e;->a()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LM4/f;

    invoke-virtual {v9}, LM4/f;->a()F

    move-result v10

    add-float/2addr v10, v5

    invoke-virtual {v9, v10}, LM4/f;->c(F)V

    invoke-virtual {v9}, LM4/f;->b()F

    move-result v10

    add-float/2addr v10, v6

    invoke-virtual {v9, v10}, LM4/f;->d(F)V

    goto :goto_1

    :cond_4
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-static {p0, p1, v0, v2}, Ld8/b$a;->p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_6
    :goto_2
    return-void
.end method

.method private static shiftMaskings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 8

    invoke-static {p0, p2}, Ld8/b$a;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    aget v1, p3, v1

    const/4 v2, 0x1

    aget v2, p3, v2

    const/4 v3, 0x2

    aget v3, p3, v3

    const/4 v4, 0x3

    aget v4, p3, v4

    const/4 v5, 0x4

    aget v5, p3, v5

    new-instance v6, Landroid/util/SizeF;

    div-float/2addr v1, v3

    div-float/2addr v2, v3

    invoke-direct {v6, v1, v2}, Landroid/util/SizeF;-><init>(FF)V

    new-instance v1, Landroid/util/SizeF;

    div-float/2addr v4, v3

    div-float/2addr v5, v3

    invoke-direct {v1, v4, v5}, Landroid/util/SizeF;-><init>(FF)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LL4/e;

    new-instance v4, LL4/e;

    invoke-direct {v4, v3, v6, v1}, LL4/e;-><init>(LL4/e;Landroid/util/SizeF;Landroid/util/SizeF;)V

    invoke-static {v3, v4}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->preserveObjectIdentity(LH4/a;LH4/a;)V
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2, v2}, Ld8/b$a;->o(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static shiftUniformLayer(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 11

    const/4 v0, 0x0

    if-nez p0, :cond_0

    invoke-static {p1, p3}, Ld8/b$a;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne p0, v1, :cond_1

    invoke-static {p1, p3}, Ld8/b$a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p0, v1, :cond_2

    invoke-static {p1, p3}, Ld8/b$a;->h(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p0, v1, :cond_3

    invoke-static {p1, p3}, Ld8/b$a;->i(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-static {p1, p3}, Ld8/b$a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_3

    :cond_4
    const/4 v1, 0x0

    new-instance v2, Landroid/util/SizeF;

    aget v3, p4, v1

    const/4 v4, 0x1

    aget v5, p4, v4

    invoke-direct {v2, v3, v5}, Landroid/util/SizeF;-><init>(FF)V

    new-instance v3, Landroid/util/SizeF;

    const/4 v5, 0x2

    aget v5, p4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v6}, Landroid/util/SizeF;-><init>(FF)V

    const/4 v5, 0x3

    aget v5, p4, v5

    const/4 v6, 0x4

    aget v6, p4, v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8
    move-object v10, v8
    check-cast v10, LH4/a;

    if-nez p0, :cond_5

    new-instance v9, LL4/a;

    check-cast v8, LL4/a;

    invoke-direct {v9, v8, v2, v1}, LL4/a;-><init>(LL4/a;Landroid/util/SizeF;Z)V

    invoke-virtual {v9, v5, v6}, LL4/a;->s(FF)V

    new-instance v8, LL4/a;

    invoke-direct {v8, v9, v3, v4}, LL4/a;-><init>(LL4/a;Landroid/util/SizeF;Z)V

    goto :goto_2

    :cond_5
    if-ne p0, v4, :cond_6

    new-instance v9, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;

    check-cast v8, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;

    invoke-direct {v9, v8, v2, v1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;-><init>(Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;Landroid/util/SizeF;Z)V

    invoke-virtual {v9, v5, v6}, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;->s(FF)V

    new-instance v8, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;

    invoke-direct {v8, v9, v3, v4}, Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;-><init>(Lcom/flexcil/flexciljsonmodel/jsonmodel/objects/page/a;Landroid/util/SizeF;Z)V

    goto :goto_2

    :cond_6
    const/4 v9, 0x2

    if-ne p0, v9, :cond_7

    new-instance v9, LL4/i;

    check-cast v8, LL4/i;

    invoke-direct {v9, v8, v2, v1}, LL4/i;-><init>(LL4/i;Landroid/util/SizeF;Z)V

    invoke-virtual {v9, v5, v6}, LL4/i;->s(FF)V

    new-instance v8, LL4/i;

    invoke-direct {v8, v9, v3, v4}, LL4/i;-><init>(LL4/i;Landroid/util/SizeF;Z)V

    goto :goto_2

    :cond_7
    const/4 v9, 0x3

    if-ne p0, v9, :cond_8

    new-instance v9, LL4/o;

    check-cast v8, LL4/o;

    invoke-direct {v9, v8, v2, v1}, LL4/o;-><init>(LL4/o;Landroid/util/SizeF;Z)V

    invoke-virtual {v9, v5, v6}, LL4/o;->s(FF)V

    new-instance v8, LL4/o;

    invoke-direct {v8, v9, v3, v4}, LL4/o;-><init>(LL4/o;Landroid/util/SizeF;Z)V

    goto :goto_2

    :cond_8
    new-instance v9, LL4/p;

    check-cast v8, LL4/p;

    invoke-direct {v9, v8, v2, v1}, LL4/p;-><init>(LL4/p;Landroid/util/SizeF;Z)V

    invoke-virtual {v9, v5, v6}, LL4/p;->s(FF)V

    new-instance v8, LL4/p;

    invoke-direct {v8, v9, v3, v4}, LL4/p;-><init>(LL4/p;Landroid/util/SizeF;Z)V

    :goto_2
    invoke-static {v10, v8}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->preserveObjectIdentity(LH4/a;LH4/a;)V
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_9
    if-nez p0, :cond_a

    invoke-static {p1, p2, p3, v7}, Ld8/b$a;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void

    :cond_a
    if-ne p0, v4, :cond_b

    invoke-static {p1, p2, p3, v7}, Ld8/b$a;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void

    :cond_b
    const/4 v0, 0x2

    if-ne p0, v0, :cond_c

    invoke-static {p1, p2, p3, v7}, Ld8/b$a;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void

    :cond_c
    const/4 v0, 0x3

    if-ne p0, v0, :cond_d

    invoke-static {p1, p2, p3, v7}, Ld8/b$a;->s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void

    :cond_d
    invoke-static {p1, p2, p3, v7}, Ld8/b$a;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_e
    :goto_3
    return-void
.end method

.method public static transformPageObjects(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V
    .locals 2

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_1

    invoke-static {v0, p0, p1, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->shiftUniformLayer(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {p0, p1, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->shiftAnnotations(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    invoke-static {p0, p1, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->shiftMaskings(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    invoke-static {p0, p1, p2, p3}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->shiftMaskingAnnots(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[F)V

    :cond_2
    :goto_1
    return-void
.end method

.method public static writeJsonFile(Ljava/io/File;Lorg/json/JSONObject;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public static getActiveDocumentFolder()Ljava/lang/String;
    .locals 1
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;
    move-result-object v0
    if-eqz v0, :done
    iget-object v0, v0, Lv8/b;->b:Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;
    if-eqz v0, :done
    invoke-virtual {v0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->t()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :done
    const/4 v0, 0x0
    return-object v0
.end method

.method private static preserveObjectIdentity(LH4/a;LH4/a;)V
    .locals 1
    invoke-virtual {p0}, LH4/a;->e()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v0}, LH4/a;->g(Ljava/lang/String;)V
    invoke-virtual {p0}, LH4/a;->d()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v0}, LH4/a;->h(Ljava/lang/String;)V
    invoke-virtual {p0}, LH4/a;->f()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p1, v0}, LH4/a;->j(Ljava/lang/String;)V
    return-void
.end method

.method public static saveCachedPageObjects(Ljava/lang/String;)V
    .locals 4
    invoke-static {p0}, Ld8/a;->d(Ljava/lang/String;)Ljava/util/Map;
    move-result-object v0
    if-eqz v0, :done
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActiveDocItem()Lv8/b;
    move-result-object v1
    if-eqz v1, :done
    invoke-static {}, Lcom/flexcil/flexcilnote/xiaomi/XiaomiDocumentEngine;->getActivePageIndex()I
    move-result v2
    invoke-virtual {v1, v2}, Lv8/b;->v(I)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :done
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ld8/h;
    if-eqz v0, :done
    iget-boolean v1, v0, Ld8/b;->j:Z
    if-nez v1, :done
    sget-object v1, LF4/q;->drawingBallPen:LF4/q;
    invoke-virtual {v1}, LF4/q;->getValue()I
    move-result v1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2, v2}, Ld8/h;->w(Ljava/util/Set;ZZ)V
    :done
    return-void
.end method

.method private static hasSourceAnnotations(JI)Z
    .locals 4
    invoke-static {p0, p1, p2}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeLoadPage(JI)J
    move-result-wide v0
    const-wide/16 v2, 0x0
    cmp-long v2, v0, v2
    if-eqz v2, :protected
    invoke-static {v0, v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeGetAnnotCount(J)I
    move-result v2
    invoke-static {v0, v1}, Lcom/flexcil/androidpdfium/PdfLibrary;->nativeClosePage(J)V
    if-nez v2, :protected
    const/4 v0, 0x0
    return v0
    :protected
    const/4 v0, 0x1
    return v0
.end method

.method private static canReplacePaper(Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;)Z
    .locals 3
    invoke-virtual {p0}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/a;->D()I
    move-result v0
    sget-object v1, LF4/j;->type_note:LF4/j;
    invoke-virtual {v1}, LF4/j;->getValue()I
    move-result v1
    if-eq v0, v1, :allowed
    invoke-virtual {p1}, Lcom/flexcil/flexciljsonmodel/jsonmodel/document/b;->o()LM4/b;
    move-result-object v0
    if-eqz v0, :allowed
    invoke-virtual {v0}, LM4/b;->b()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :blocked
    const-string v1, "xiaomi_tpl_"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :allowed
    const-string v1, "xiaomi_rep_"
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :allowed
    :blocked
    const/4 v0, 0x0
    return v0
    :allowed
    const/4 v0, 0x1
    return v0
.end method
