.class public final Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;
.super Landroid/view/View;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LinearGaugeView"
.end annotation


# instance fields
.field private final borderPaint:Landroid/graphics/Paint;

.field private final borderPx:I

.field private final cornerRadiusPx:F

.field private final fillEndColor:I

.field private final fillPaint:Landroid/graphics/Paint;

.field private final fillStartColor:I

.field private lastShaderH:I

.field private lastShaderW:I

.field private overlayText:Ljava/lang/String;

.field private progressPct:F

.field private final rect:Landroid/graphics/RectF;

.field private final showText:Z

.field private final textPaint:Landroid/graphics/Paint;

.field private final trackPaint:Landroid/graphics/Paint;

.field private final vertical:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZIIIIIFZILandroid/graphics/Typeface;F)V
    .registers 14

    .line 2286
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2257
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->trackPaint:Landroid/graphics/Paint;

    .line 2258
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPaint:Landroid/graphics/Paint;

    .line 2259
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillPaint:Landroid/graphics/Paint;

    .line 2260
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    .line 2261
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    const/4 p1, 0x0

    .line 2268
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->progressPct:F

    const-string p1, ""

    .line 2269
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->overlayText:Ljava/lang/String;

    const/4 p1, -0x1

    .line 2270
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderW:I

    .line 2271
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderH:I

    .line 2287
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->vertical:Z

    .line 2288
    iput p4, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillStartColor:I

    .line 2289
    iput p5, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillEndColor:I

    .line 2290
    iput p7, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPx:I

    .line 2291
    iput p8, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->cornerRadiusPx:F

    .line 2292
    iput-boolean p9, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->showText:Z

    .line 2294
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 2295
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2296
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2297
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPaint:Landroid/graphics/Paint;

    int-to-float p2, p7

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2298
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 2300
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p10}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p11, :cond_67

    .line 2301
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2302
    :cond_67
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p2, p12}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2303
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2319
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->getWidth()I

    move-result v2

    .line 2320
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->getHeight()I

    move-result v3

    if-lez v2, :cond_12d

    if-gtz v3, :cond_12

    goto/16 :goto_12d

    .line 2323
    :cond_12
    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->cornerRadiusPx:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    const/high16 v6, 0x3f000000    # 0.5f

    if-lez v4, :cond_29

    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->cornerRadiusPx:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v6

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    goto :goto_30

    :cond_29
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, v6

    .line 2324
    :goto_30
    iget-object v7, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    int-to-float v15, v2

    int-to-float v14, v3

    invoke-virtual {v7, v5, v5, v15, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2325
    iget-object v7, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    iget-object v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2327
    iget v7, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->progressPct:F

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    const v8, 0x3a83126f    # 0.001f

    cmpl-float v8, v7, v8

    if-lez v8, :cond_ec

    .line 2329
    iget v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillEndColor:I

    if-eqz v8, :cond_a3

    iget v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderW:I

    if-ne v2, v8, :cond_56

    iget v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderH:I

    if-eq v3, v8, :cond_a3

    .line 2330
    :cond_56
    iput v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderW:I

    .line 2331
    iput v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->lastShaderH:I

    .line 2332
    iget-object v13, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillPaint:Landroid/graphics/Paint;

    iget-boolean v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->vertical:Z

    if-eqz v8, :cond_7f

    .line 2333
    new-instance v8, Landroid/graphics/LinearGradient;

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    iget v9, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillStartColor:I

    iget v10, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillEndColor:I

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v8

    move/from16 v18, v14

    move/from16 v21, v9

    move/from16 v22, v10

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v5, v13

    move/from16 v24, v14

    move/from16 v25, v15

    goto :goto_9f

    .line 2334
    :cond_7f
    new-instance v16, Landroid/graphics/LinearGradient;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    iget v11, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillStartColor:I

    iget v8, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillEndColor:I

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v8

    move-object/from16 v8, v16

    move/from16 v19, v11

    move v11, v15

    move-object v5, v13

    move/from16 v13, v19

    move/from16 v24, v14

    move/from16 v14, v18

    move/from16 v25, v15

    move-object/from16 v15, v17

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 2332
    :goto_9f
    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_a7

    :cond_a3
    move/from16 v24, v14

    move/from16 v25, v15

    .line 2336
    :goto_a7
    iget-boolean v5, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->vertical:Z

    if-eqz v5, :cond_c9

    .line 2337
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v6

    move/from16 v5, v24

    mul-float v14, v5, v7

    invoke-static {v2, v14}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2338
    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    sub-float v14, v5, v2

    const/4 v8, 0x0

    invoke-static {v8, v14}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move/from16 v9, v25

    invoke-virtual {v3, v8, v2, v9, v5}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_e4

    :cond_c9
    move/from16 v5, v24

    move/from16 v9, v25

    const/4 v8, 0x0

    .line 2340
    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v6

    mul-float v15, v9, v7

    invoke-static {v2, v15}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 2341
    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    invoke-static {v9, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v3, v8, v8, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2343
    :goto_e4
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_ee

    :cond_ec
    move v5, v14

    move v9, v15

    .line 2346
    :goto_ee
    iget v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPx:I

    if-lez v2, :cond_107

    .line 2347
    iget v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPx:I

    int-to-float v2, v2

    mul-float v2, v2, v6

    .line 2348
    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    sub-float v15, v9, v2

    sub-float v14, v5, v2

    invoke-virtual {v3, v2, v2, v15, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2349
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->borderPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 2352
    :cond_107
    iget-boolean v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->showText:Z

    if-eqz v2, :cond_12c

    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->overlayText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_12c

    .line 2353
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    mul-float v14, v5, v6

    .line 2354
    iget v3, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v2

    mul-float v3, v3, v6

    sub-float/2addr v14, v3

    .line 2355
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->overlayText:Ljava/lang/String;

    mul-float v15, v9, v6

    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_12c
    return-void

    :cond_12d
    :goto_12d
    return-void
.end method

.method public setTelemetry(FLjava/lang/String;)V
    .registers 5

    .line 2307
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    goto :goto_12

    :cond_8
    const/high16 v0, 0x42c80000    # 100.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :goto_12
    if-nez p2, :cond_16

    const-string p2, ""

    .line 2309
    :cond_16
    iget p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->progressPct:F

    sub-float p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x3c23d70a    # 0.01f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_2e

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->overlayText:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    return-void

    .line 2312
    :cond_2e
    iput v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->progressPct:F

    .line 2313
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->overlayText:Ljava/lang/String;

    .line 2314
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->invalidate()V

    return-void
.end method
