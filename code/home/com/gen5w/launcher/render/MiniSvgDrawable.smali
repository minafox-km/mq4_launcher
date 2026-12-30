.class public final Lcom/gen5w/launcher/render/MiniSvgDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MiniSvgDrawable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;,
        Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;,
        Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;,
        Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;
    }
.end annotation


# instance fields
.field private final fillPaint:Landroid/graphics/Paint;

.field private mutated:Z

.field private final state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

.field private final strokePaint:Landroid/graphics/Paint;


# direct methods
.method private constructor <init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;)V
    .registers 4

    .line 82
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    .line 79
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->mutated:Z

    .line 83
    iput-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    .line 84
    iget-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 86
    iget-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 87
    iget-object p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;Lcom/gen5w/launcher/render/MiniSvgDrawable$1;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;-><init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;)V

    return-void
.end method

.method private static arcToBeziers(Landroid/graphics/Path;FFFFFZZFF)V
    .registers 61

    move/from16 v2, p7

    move/from16 v3, p8

    move/from16 v4, p9

    cmpl-float v5, p1, v3

    if-nez v5, :cond_f

    cmpl-float v5, p2, v4

    if-nez v5, :cond_f

    return-void

    .line 478
    :cond_f
    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->abs(F)F

    move-result v5

    .line 479
    invoke-static/range {p4 .. p4}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v7, 0x38d1b717    # 1.0E-4f

    cmpg-float v8, v5, v7

    if-lez v8, :cond_1e3

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_28

    move-object/from16 v0, p0

    move v5, v3

    move v15, v4

    goto/16 :goto_1e7

    :cond_28
    move/from16 v7, p5

    float-to-double v7, v7

    const-wide v9, 0x4076800000000000L    # 360.0

    rem-double/2addr v7, v9

    .line 484
    invoke-static {v7, v8}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    .line 485
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    .line 486
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    sub-float v11, p1, v3

    float-to-double v11, v11

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    mul-double v11, v11, v13

    sub-float v15, p2, v4

    float-to-double v0, v15

    mul-double v0, v0, v13

    mul-double v18, v9, v11

    mul-double v20, v7, v0

    add-double v13, v18, v20

    neg-double v3, v7

    mul-double v3, v3, v11

    mul-double v0, v0, v9

    add-double/2addr v3, v0

    float-to-double v0, v5

    mul-double v11, v0, v0

    move-wide/from16 v26, v7

    float-to-double v7, v6

    mul-double v18, v7, v7

    mul-double v20, v13, v13

    mul-double v28, v3, v3

    div-double v30, v20, v11

    div-double v32, v28, v18

    move/from16 v34, v5

    move/from16 v35, v6

    add-double v5, v30, v32

    const-wide/high16 v30, 0x3ff0000000000000L    # 1.0

    cmpl-double v15, v5, v30

    if-lez v15, :cond_85

    .line 500
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double v0, v0, v5

    double-to-float v0, v0

    mul-double v5, v5, v7

    double-to-float v6, v5

    float-to-double v7, v0

    mul-double v11, v7, v7

    float-to-double v7, v6

    mul-double v18, v7, v7

    move v1, v0

    move/from16 v0, p6

    goto :goto_8b

    :cond_85
    move/from16 v0, p6

    move/from16 v1, v34

    move/from16 v6, v35

    :goto_8b
    if-ne v0, v2, :cond_8f

    const-wide/high16 v30, -0x4010000000000000L    # -1.0

    :cond_8f
    mul-double v7, v11, v18

    mul-double v11, v11, v28

    const/4 v0, 0x0

    sub-double/2addr v7, v11

    mul-double v18, v18, v20

    sub-double v7, v7, v18

    add-double v11, v11, v18

    div-double/2addr v7, v11

    const-wide/16 v11, 0x0

    .line 510
    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double v30, v30, v7

    float-to-double v0, v1

    mul-double v7, v0, v3

    float-to-double v5, v6

    div-double/2addr v7, v5

    mul-double v7, v7, v30

    mul-double v18, v5, v13

    div-double v11, v18, v0

    neg-double v11, v11

    mul-double v30, v30, v11

    mul-double v11, v9, v7

    mul-double v18, v26, v30

    sub-double v11, v11, v18

    move/from16 v2, p8

    add-float v15, p1, v2

    move-wide/from16 v39, v5

    float-to-double v5, v15

    const-wide/high16 v15, 0x3fe0000000000000L    # 0.5

    mul-double v5, v5, v15

    add-double/2addr v11, v5

    mul-double v5, v26, v7

    mul-double v18, v9, v30

    add-double v5, v5, v18

    move/from16 v15, p9

    add-float v2, p2, v15

    move-wide/from16 v41, v11

    float-to-double v11, v2

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    mul-double v11, v11, v16

    add-double/2addr v5, v11

    sub-double v11, v13, v7

    div-double/2addr v11, v0

    sub-double v16, v3, v30

    move-wide/from16 v43, v5

    div-double v5, v16, v39

    neg-double v13, v13

    sub-double/2addr v13, v7

    div-double/2addr v13, v0

    neg-double v2, v3

    sub-double v2, v2, v30

    div-double v2, v2, v39

    .line 522
    invoke-static {v5, v6, v11, v12}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v7

    mul-double v16, v11, v2

    mul-double v18, v5, v13

    move-wide/from16 v45, v0

    sub-double v0, v16, v18

    mul-double v11, v11, v13

    mul-double v5, v5, v2

    add-double/2addr v11, v5

    .line 523
    invoke-static {v0, v1, v11, v12}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    move/from16 v4, p7

    move/from16 v5, p8

    if-nez v4, :cond_113

    const-wide/16 v11, 0x0

    cmpl-double v6, v0, v11

    if-lez v6, :cond_115

    sub-double/2addr v0, v2

    goto :goto_11c

    :cond_113
    const-wide/16 v11, 0x0

    :cond_115
    if-eqz v4, :cond_11c

    cmpg-double v4, v0, v11

    if-gez v4, :cond_11c

    add-double/2addr v0, v2

    .line 530
    :cond_11c
    :goto_11c
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    const-wide v11, 0x3ff921fb54442d18L    # 1.5707963267948966

    div-double/2addr v2, v11

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-double v3, v2

    div-double/2addr v0, v3

    const-wide v3, 0x4005555555555555L    # 2.6666666666666665

    const-wide/high16 v11, 0x3fd0000000000000L    # 0.25

    mul-double v11, v11, v0

    .line 532
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double v13, v13, v3

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double v13, v13, v3

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    mul-double v3, v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    div-double/2addr v13, v3

    .line 535
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    .line 536
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    const/4 v6, 0x0

    :goto_159
    if-ge v6, v2, :cond_1e2

    add-double/2addr v7, v0

    .line 539
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    .line 540
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v18

    mul-double v20, v13, v11

    sub-double v20, v3, v20

    mul-double v3, v3, v13

    add-double/2addr v11, v3

    mul-double v3, v13, v18

    add-double v3, v16, v3

    mul-double v22, v13, v16

    sub-double v22, v18, v22

    mul-double v24, v9, v45

    mul-double v28, v24, v20

    add-double v28, v41, v28

    mul-double v30, v26, v39

    mul-double v32, v30, v11

    move-wide/from16 v47, v0

    sub-double v0, v28, v32

    double-to-float v0, v0

    mul-double v28, v26, v45

    mul-double v20, v20, v28

    add-double v20, v43, v20

    mul-double v32, v9, v39

    mul-double v11, v11, v32

    add-double v11, v20, v11

    double-to-float v1, v11

    mul-double v11, v24, v3

    add-double v11, v41, v11

    mul-double v20, v30, v22

    sub-double v11, v11, v20

    double-to-float v11, v11

    mul-double v3, v3, v28

    add-double v3, v43, v3

    mul-double v22, v22, v32

    add-double v3, v3, v22

    double-to-float v3, v3

    add-int/lit8 v4, v2, -0x1

    if-ne v6, v4, :cond_1aa

    move/from16 v37, v5

    move-wide/from16 v49, v7

    goto :goto_1b8

    :cond_1aa
    mul-double v24, v24, v16

    const/4 v12, 0x0

    add-double v20, v41, v24

    mul-double v30, v30, v18

    move-wide/from16 v49, v7

    sub-double v7, v20, v30

    double-to-float v7, v7

    move/from16 v37, v7

    :goto_1b8
    if-ne v6, v4, :cond_1bd

    move/from16 v38, v15

    goto :goto_1c9

    :cond_1bd
    mul-double v28, v28, v16

    const/4 v4, 0x0

    add-double v7, v43, v28

    mul-double v32, v32, v18

    add-double v7, v7, v32

    double-to-float v4, v7

    move/from16 v38, v4

    :goto_1c9
    move-object/from16 v32, p0

    move/from16 v33, v0

    move/from16 v34, v1

    move/from16 v35, v11

    move/from16 v36, v3

    .line 553
    invoke-virtual/range {v32 .. v38}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v3, v16

    move-wide/from16 v11, v18

    move-wide/from16 v0, v47

    move-wide/from16 v7, v49

    goto/16 :goto_159

    :cond_1e2
    return-void

    :cond_1e3
    move v5, v3

    move v15, v4

    move-object/from16 v0, p0

    .line 481
    :goto_1e7
    invoke-virtual {v0, v5, v15}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method private static attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    .line 283
    invoke-interface {p0, v0, p1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;
    .registers 7

    .line 264
    new-instance v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;-><init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$1;)V

    const-string v2, "fill"

    .line 265
    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_10

    .line 266
    iget-object v2, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->fill:Ljava/lang/String;

    :cond_10
    const-string v3, "stroke"

    .line 267
    invoke-static {p0, v3}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1a

    .line 268
    iget-object v3, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->stroke:Ljava/lang/String;

    :cond_1a
    const-string v4, "stroke-width"

    .line 269
    invoke-static {p0, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_24

    .line 270
    iget-object p0, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->strokeWidth:Ljava/lang/String;

    :cond_24
    const/4 p1, -0x1

    if-nez v2, :cond_30

    if-nez v3, :cond_30

    .line 273
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->fillColor:Ljava/lang/Integer;

    goto :goto_46

    :cond_30
    if-nez v2, :cond_36

    if-eqz v3, :cond_36

    move-object p1, v1

    goto :goto_3a

    .line 275
    :cond_36
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_3a
    invoke-static {v2, p1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseSvgColor(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->fillColor:Ljava/lang/Integer;

    .line 276
    invoke-static {v3, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseSvgColor(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeColor:Ljava/lang/Integer;

    :goto_46
    const/high16 p1, 0x40000000    # 2.0f

    .line 278
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeWidth:F

    return-object v0
.end method

.method private static mergeStyle(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;
    .registers 5

    const-string v0, "fill"

    .line 198
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "stroke"

    .line 199
    invoke-static {p0, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "stroke-width"

    .line 200
    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 201
    new-instance v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;

    if-eqz v0, :cond_17

    goto :goto_19

    .line 202
    :cond_17
    iget-object v0, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->fill:Ljava/lang/String;

    :goto_19
    if-eqz v1, :cond_1c

    goto :goto_1e

    .line 203
    :cond_1c
    iget-object v1, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->stroke:Ljava/lang/String;

    :goto_1e
    if-eqz p0, :cond_21

    goto :goto_23

    .line 204
    :cond_21
    iget-object p0, p1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;->strokeWidth:Ljava/lang/String;

    :goto_23
    invoke-direct {v2, v0, v1, p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public static parse(Ljava/lang/String;)Lcom/gen5w/launcher/render/MiniSvgDrawable;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 105
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 106
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 107
    new-instance v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v3, 0x0

    .line 110
    invoke-interface {v1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 111
    new-instance v2, Ljava/io/StringReader;

    move-object/from16 v4, p0

    invoke-direct {v2, v4}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 113
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    const/high16 v4, 0x42400000    # 48.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v9, 0x42400000    # 48.0f

    const/high16 v10, 0x42400000    # 48.0f

    :goto_33
    const/4 v11, 0x1

    if-eq v2, v11, :cond_2ab

    const/4 v12, 0x3

    const/4 v13, 0x2

    if-ne v2, v13, :cond_27c

    .line 116
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    .line 117
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v14

    sub-int/2addr v14, v11

    invoke-interface {v0, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;

    const-string v15, "svg"

    .line 118
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_ab

    const-string v2, "viewBox"

    .line 119
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8f

    .line 121
    invoke-static {v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->readNumbers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 122
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    const/4 v6, 0x4

    if-lt v15, v6, :cond_a3

    .line 123
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 124
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 125
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v9

    .line 126
    invoke-interface {v2, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v10

    move v8, v7

    move v7, v6

    goto :goto_a3

    :cond_8f
    const-string v2, "width"

    .line 129
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v9

    const-string v2, "height"

    .line 130
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v10

    .line 132
    :cond_a3
    :goto_a3
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->mergeStyle(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ba

    :cond_ab
    const-string v6, "g"

    .line 133
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_be

    .line 134
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->mergeStyle(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_ba
    const/4 v6, 0x0

    :cond_bb
    :goto_bb
    const/4 v14, 0x0

    goto/16 :goto_2a2

    :cond_be
    const-string v6, "path"

    .line 135
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d9

    .line 136
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v2

    const-string v6, "d"

    .line 137
    invoke-static {v1, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v11, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    invoke-static {v6, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parsePathData(Ljava/lang/String;Landroid/graphics/Path;)V

    .line 138
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ba

    :cond_d9
    const-string v6, "rect"

    .line 139
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_134

    .line 140
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v2

    const-string v6, "x"

    .line 141
    invoke-static {v1, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v11, 0x0

    invoke-static {v6, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v6

    const-string v12, "y"

    .line 142
    invoke-static {v1, v12}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v12

    const-string v13, "width"

    .line 143
    invoke-static {v1, v13}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v13

    const-string v14, "height"

    .line 144
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v14

    const-string v15, "rx"

    .line 145
    invoke-static {v1, v15}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v15

    const-string v11, "ry"

    .line 146
    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v15}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v11

    .line 147
    iget-object v4, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    new-instance v3, Landroid/graphics/RectF;

    add-float/2addr v13, v6

    add-float/2addr v14, v12

    invoke-direct {v3, v6, v12, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v3, v15, v11, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 148
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_ba

    :cond_134
    const-string v3, "circle"

    .line 149
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16b

    .line 150
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v2

    const-string v3, "cx"

    .line 151
    invoke-static {v1, v3}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v6, "cy"

    .line 152
    invoke-static {v1, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v6

    const-string v11, "r"

    .line 153
    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v11

    .line 154
    iget-object v4, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    sget-object v12, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v3, v6, v11, v12}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 155
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_ba

    :cond_16b
    const-string v3, "ellipse"

    .line 156
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1b7

    .line 157
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v2

    const-string v3, "cx"

    .line 158
    invoke-static {v1, v3}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v3

    const-string v6, "cy"

    .line 159
    invoke-static {v1, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v6

    const-string v11, "rx"

    .line 160
    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v11

    const-string v12, "ry"

    .line 161
    invoke-static {v1, v12}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v12

    .line 162
    iget-object v4, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    new-instance v13, Landroid/graphics/RectF;

    sub-float v14, v3, v11

    sub-float v15, v6, v12

    add-float/2addr v3, v11

    add-float/2addr v6, v12

    invoke-direct {v13, v14, v15, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v4, v13, v3}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 163
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_ba

    :cond_1b7
    const-string v3, "line"

    .line 164
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_206

    .line 165
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v2

    .line 166
    iget-object v3, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    const-string v4, "x1"

    invoke-static {v1, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    invoke-static {v4, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v4

    const-string v11, "y1"

    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v11

    invoke-virtual {v3, v4, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 167
    iget-object v3, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    const-string v4, "x2"

    invoke-static {v1, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v4

    const-string v11, "y2"

    invoke-static {v1, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->parseFloat(Ljava/lang/String;F)F

    move-result v11

    invoke-virtual {v3, v4, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 168
    iget-object v3, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeColor:Ljava/lang/Integer;

    if-nez v3, :cond_201

    const/4 v3, -0x1

    .line 169
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeColor:Ljava/lang/Integer;

    .line 171
    :cond_201
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_bb

    :cond_206
    const/4 v6, 0x0

    const-string v3, "polygon"

    .line 172
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_217

    const-string v3, "polyline"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_bb

    .line 173
    :cond_217
    invoke-static {v1, v14}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->createCmd(Lorg/xmlpull/v1/XmlPullParser;Lcom/gen5w/launcher/render/MiniSvgDrawable$GroupStyle;)Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    move-result-object v3

    const-string v4, "points"

    .line 174
    invoke-static {v1, v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->attr(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->readNumbers(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    .line 175
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    if-lt v12, v13, :cond_277

    .line 176
    iget-object v12, v3, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v11

    invoke-virtual {v12, v15, v11}, Landroid/graphics/Path;->moveTo(FF)V

    :goto_245
    add-int/lit8 v11, v13, 0x1

    .line 177
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_269

    .line 178
    iget-object v12, v3, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Float;

    invoke-virtual {v11}, Ljava/lang/Float;->floatValue()F

    move-result v11

    invoke-virtual {v12, v15, v11}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v13, v13, 0x2

    goto :goto_245

    :cond_269
    const-string v4, "polygon"

    .line 180
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_278

    .line 181
    iget-object v2, v3, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    goto :goto_278

    :cond_277
    const/4 v14, 0x0

    .line 184
    :cond_278
    :goto_278
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a2

    :cond_27c
    const/4 v6, 0x0

    const/4 v14, 0x0

    if-ne v2, v12, :cond_2a2

    .line 187
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "g"

    .line 188
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_294

    const-string v3, "svg"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a2

    :cond_294
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v11, :cond_2a2

    .line 189
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v11

    invoke-interface {v0, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 192
    :cond_2a2
    :goto_2a2
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v3, 0x0

    const/high16 v4, 0x42400000    # 48.0f

    goto/16 :goto_33

    .line 194
    :cond_2ab
    new-instance v6, Lcom/gen5w/launcher/render/MiniSvgDrawable;

    new-instance v11, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    move-object v0, v11

    move v1, v7

    move v2, v8

    move v3, v9

    move v4, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;-><init>(FFFFLjava/util/List;)V

    invoke-direct {v6, v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable;-><init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;)V

    return-object v6
.end method

.method private static parseFloat(Ljava/lang/String;F)F
    .registers 4

    if-nez p0, :cond_3

    return p1

    :cond_3
    :try_start_3
    const-string v0, "[^0-9.+\\-eE]"

    const-string v1, ""

    .line 313
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_f
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_f} :catch_10

    return p0

    :catch_10
    return p1
.end method

.method private static parsePathData(Ljava/lang/String;Landroid/graphics/Path;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    if-eqz v0, :cond_22b

    .line 332
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_22b

    .line 335
    :cond_e
    new-instance v11, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;

    invoke-direct {v11, v0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v12, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 342
    :goto_1d
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->skipSeparators()Z

    move-result v4

    if-eqz v4, :cond_22a

    .line 343
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->peek()C

    move-result v4

    const/16 v5, 0x41

    const/16 v6, 0x7a

    const/16 v7, 0x5a

    if-lt v4, v5, :cond_31

    if-le v4, v7, :cond_37

    :cond_31
    const/16 v5, 0x61

    if-lt v4, v5, :cond_49

    if-gt v4, v6, :cond_49

    .line 346
    :cond_37
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->advance()V

    if-eq v4, v7, :cond_41

    if-ne v4, v6, :cond_3f

    goto :goto_41

    :cond_3f
    move v9, v4

    goto :goto_60

    .line 348
    :cond_41
    :goto_41
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Path;->close()V

    move v0, v4

    move v1, v0

    move v2, v13

    move v3, v14

    goto :goto_1d

    :cond_49
    if-nez v0, :cond_4d

    goto/16 :goto_22a

    :cond_4d
    const/16 v4, 0x4d

    if-ne v0, v4, :cond_56

    const/16 v0, 0x4c

    const/16 v9, 0x4c

    goto :goto_60

    :cond_56
    const/16 v4, 0x6d

    if-ne v0, v4, :cond_5f

    const/16 v0, 0x6c

    const/16 v9, 0x6c

    goto :goto_60

    :cond_5f
    move v9, v0

    .line 362
    :goto_60
    invoke-static {v9}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v0

    .line 363
    invoke-static {v9}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    .line 364
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->hasNextNumber()Z

    move-result v5

    if-nez v5, :cond_70

    goto/16 :goto_22a

    :cond_70
    const/high16 v5, 0x40000000    # 2.0f

    sparse-switch v4, :sswitch_data_22c

    move/from16 v19, v9

    .line 466
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->advance()V

    goto/16 :goto_225

    .line 391
    :sswitch_7c
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_83

    goto :goto_84

    :cond_83
    const/4 v3, 0x0

    :goto_84
    add-float/2addr v3, v1

    .line 392
    invoke-virtual {v10, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto/16 :goto_18f

    :sswitch_8a
    const/16 v4, 0x74

    const/16 v6, 0x54

    const/16 v7, 0x71

    const/16 v8, 0x51

    if-eq v1, v8, :cond_9d

    if-eq v1, v7, :cond_9d

    if-eq v1, v6, :cond_9d

    if-ne v1, v4, :cond_9b

    goto :goto_9d

    :cond_9b
    move v15, v2

    goto :goto_a1

    :cond_9d
    :goto_9d
    mul-float v17, v2, v5

    sub-float v15, v17, v15

    :goto_a1
    if-eq v1, v8, :cond_ac

    if-eq v1, v7, :cond_ac

    if-eq v1, v6, :cond_ac

    if-ne v1, v4, :cond_aa

    goto :goto_ac

    :cond_aa
    move v1, v3

    goto :goto_b0

    :cond_ac
    :goto_ac
    mul-float v5, v5, v3

    sub-float v1, v5, v16

    .line 443
    :goto_b0
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v4

    if-eqz v0, :cond_b7

    goto :goto_b8

    :cond_b7
    const/4 v2, 0x0

    :goto_b8
    add-float/2addr v2, v4

    .line 444
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v4

    if-eqz v0, :cond_c0

    goto :goto_c1

    :cond_c0
    const/4 v3, 0x0

    :goto_c1
    add-float/2addr v3, v4

    .line 445
    invoke-virtual {v10, v15, v1, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    move/from16 v16, v1

    goto/16 :goto_18f

    :sswitch_c9
    const/16 v4, 0x73

    const/16 v6, 0x53

    const/16 v7, 0x63

    const/16 v8, 0x43

    if-eq v1, v8, :cond_dd

    if-eq v1, v7, :cond_dd

    if-eq v1, v6, :cond_dd

    if-ne v1, v4, :cond_da

    goto :goto_dd

    :cond_da
    move/from16 v17, v2

    goto :goto_e1

    :cond_dd
    :goto_dd
    mul-float v17, v2, v5

    sub-float v17, v17, v15

    :goto_e1
    if-eq v1, v8, :cond_ec

    if-eq v1, v7, :cond_ec

    if-eq v1, v6, :cond_ec

    if-ne v1, v4, :cond_ea

    goto :goto_ec

    :cond_ea
    move v5, v3

    goto :goto_f0

    :cond_ec
    :goto_ec
    mul-float v5, v5, v3

    sub-float v5, v5, v16

    .line 415
    :goto_f0
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_f8

    move v4, v2

    goto :goto_f9

    :cond_f8
    const/4 v4, 0x0

    :goto_f9
    add-float v7, v1, v4

    .line 416
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_103

    move v4, v3

    goto :goto_104

    :cond_103
    const/4 v4, 0x0

    :goto_104
    add-float v8, v1, v4

    .line 417
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_10d

    goto :goto_10e

    :cond_10d
    const/4 v2, 0x0

    :goto_10e
    add-float v15, v1, v2

    .line 418
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_117

    goto :goto_118

    :cond_117
    const/4 v3, 0x0

    :goto_118
    add-float v16, v1, v3

    move-object v0, v10

    move/from16 v1, v17

    move v2, v5

    move v3, v7

    move v4, v8

    move v5, v15

    move/from16 v6, v16

    .line 419
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto/16 :goto_1db

    .line 427
    :sswitch_128
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_130

    move v4, v2

    goto :goto_131

    :cond_130
    const/4 v4, 0x0

    :goto_131
    add-float/2addr v1, v4

    .line 428
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v4

    if-eqz v0, :cond_13a

    move v5, v3

    goto :goto_13b

    :cond_13a
    const/4 v5, 0x0

    :goto_13b
    add-float/2addr v4, v5

    .line 429
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    if-eqz v0, :cond_143

    goto :goto_144

    :cond_143
    const/4 v2, 0x0

    :goto_144
    add-float/2addr v2, v5

    .line 430
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    if-eqz v0, :cond_14c

    goto :goto_14d

    :cond_14c
    const/4 v3, 0x0

    :goto_14d
    add-float/2addr v3, v5

    .line 431
    invoke-virtual {v10, v1, v4, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    move v15, v1

    move/from16 v16, v4

    goto :goto_18f

    .line 369
    :sswitch_155
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_15c

    goto :goto_15d

    :cond_15c
    const/4 v2, 0x0

    :goto_15d
    add-float/2addr v2, v1

    .line 370
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_165

    goto :goto_166

    :cond_165
    const/4 v3, 0x0

    :goto_166
    add-float/2addr v3, v1

    .line 371
    invoke-virtual {v10, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    move v13, v2

    move v14, v3

    goto :goto_18f

    .line 377
    :sswitch_16d
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_174

    goto :goto_175

    :cond_174
    const/4 v2, 0x0

    :goto_175
    add-float/2addr v2, v1

    .line 378
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_17d

    goto :goto_17e

    :cond_17d
    const/4 v3, 0x0

    :goto_17e
    add-float/2addr v3, v1

    .line 379
    invoke-virtual {v10, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_18f

    .line 385
    :sswitch_183
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_18a

    goto :goto_18b

    :cond_18a
    const/4 v2, 0x0

    :goto_18b
    add-float/2addr v2, v1

    .line 386
    invoke-virtual {v10, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_18f
    move/from16 v19, v9

    goto/16 :goto_225

    .line 397
    :sswitch_193
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_19b

    move v4, v2

    goto :goto_19c

    :cond_19b
    const/4 v4, 0x0

    :goto_19c
    add-float/2addr v1, v4

    .line 398
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v4

    if-eqz v0, :cond_1a5

    move v5, v3

    goto :goto_1a6

    :cond_1a5
    const/4 v5, 0x0

    :goto_1a6
    add-float/2addr v4, v5

    .line 399
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    if-eqz v0, :cond_1af

    move v6, v2

    goto :goto_1b0

    :cond_1af
    const/4 v6, 0x0

    :goto_1b0
    add-float v7, v5, v6

    .line 400
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    if-eqz v0, :cond_1ba

    move v6, v3

    goto :goto_1bb

    :cond_1ba
    const/4 v6, 0x0

    :goto_1bb
    add-float v8, v5, v6

    .line 401
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    if-eqz v0, :cond_1c4

    goto :goto_1c5

    :cond_1c4
    const/4 v2, 0x0

    :goto_1c5
    add-float v15, v5, v2

    .line 402
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v2

    if-eqz v0, :cond_1ce

    goto :goto_1cf

    :cond_1ce
    const/4 v3, 0x0

    :goto_1cf
    add-float v16, v2, v3

    move-object v0, v10

    move v2, v4

    move v3, v7

    move v4, v8

    move v5, v15

    move/from16 v6, v16

    .line 403
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    :goto_1db
    move/from16 v19, v9

    move v2, v15

    move/from16 v3, v16

    move v15, v7

    move/from16 v16, v8

    goto :goto_225

    .line 453
    :sswitch_1e4
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v4

    .line 454
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v5

    .line 455
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v6

    .line 456
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextArcFlag()Z

    move-result v7

    .line 457
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextArcFlag()Z

    move-result v8

    .line 458
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_201

    move/from16 v17, v2

    goto :goto_203

    :cond_201
    const/16 v17, 0x0

    :goto_203
    add-float v17, v1, v17

    .line 459
    invoke-virtual {v11}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result v1

    if-eqz v0, :cond_20d

    move v0, v3

    goto :goto_20e

    :cond_20d
    const/4 v0, 0x0

    :goto_20e
    add-float v18, v1, v0

    move-object v0, v10

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move/from16 v8, v17

    move/from16 v19, v9

    move/from16 v9, v18

    .line 460
    invoke-static/range {v0 .. v9}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->arcToBeziers(Landroid/graphics/Path;FFFFFZZFF)V

    move/from16 v2, v17

    move/from16 v3, v18

    :goto_225
    move/from16 v0, v19

    move v1, v0

    goto/16 :goto_1d

    :cond_22a
    :goto_22a
    return-void

    :cond_22b
    :goto_22b
    return-void

    :sswitch_data_22c
    .sparse-switch
        0x41 -> :sswitch_1e4
        0x43 -> :sswitch_193
        0x48 -> :sswitch_183
        0x4c -> :sswitch_16d
        0x4d -> :sswitch_155
        0x51 -> :sswitch_128
        0x53 -> :sswitch_c9
        0x54 -> :sswitch_8a
        0x56 -> :sswitch_7c
    .end sparse-switch
.end method

.method private static parseSvgColor(Ljava/lang/String;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 6

    if-nez p0, :cond_3

    return-object p1

    .line 290
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 291
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_74

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_74

    const-string v0, "transparent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_74

    :cond_1e
    const-string v0, "currentColor"

    .line 294
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 p0, -0x1

    .line 295
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_2c
    const-string v0, "#"

    .line 297
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6a

    const/4 v0, 0x1

    .line 298
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    .line 299
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 302
    :cond_6a
    :try_start_6a
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_72
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6a .. :try_end_72} :catch_73

    return-object p0

    :catch_73
    return-object p1

    :cond_74
    :goto_74
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readNumbers(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_26

    .line 320
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_26

    .line 323
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 324
    new-instance v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;-><init>(Ljava/lang/String;)V

    .line 325
    :goto_13
    invoke-virtual {v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->hasNextNumber()Z

    move-result p0

    if-eqz p0, :cond_25

    .line 326
    invoke-virtual {v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable$PathParserTokenizer;->nextFloat()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_25
    return-object v0

    .line 321
    :cond_26
    :goto_26
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 219
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    .line 223
    :cond_b
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v2, v2, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbW:F

    div-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v3, v3, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbH:F

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 224
    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v4, v4, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbW:F

    mul-float v4, v4, v1

    sub-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v3, v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v3, v3, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbX:F

    mul-float v3, v3, v1

    sub-float/2addr v2, v3

    .line 225
    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v0, v0

    iget-object v5, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v5, v5, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbH:F

    mul-float v5, v5, v1

    sub-float/2addr v0, v5

    mul-float v0, v0, v4

    add-float/2addr v3, v0

    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v0, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbY:F

    mul-float v0, v0, v1

    sub-float/2addr v3, v0

    .line 227
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 228
    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 229
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 230
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget-object v0, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->shapes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_68
    :goto_68
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_af

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;

    .line 231
    iget-object v2, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->fillColor:Ljava/lang/Integer;

    if-eqz v2, :cond_8a

    .line 232
    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->fillColor:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 233
    iget-object v2, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 235
    :cond_8a
    iget-object v2, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeColor:Ljava/lang/Integer;

    if-eqz v2, :cond_68

    iget v2, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeWidth:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_68

    .line 236
    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeColor:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 237
    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    iget v3, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->strokeWidth:F

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 238
    iget-object v1, v1, Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_68

    .line 241
    :cond_af
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .registers 2

    .line 92
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    return-object v0
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 214
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v0, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbH:F

    float-to-int v0, v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 209
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->state:Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;

    iget v0, v0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbW:F

    float-to-int v0, v0

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public mutate()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 97
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->mutated:Z

    if-nez v0, :cond_7

    const/4 v0, 0x1

    .line 98
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->mutated:Z

    :cond_7
    return-object p0
.end method

.method public setAlpha(I)V
    .registers 3

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 247
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 248
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 254
    iget-object v0, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 255
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MiniSvgDrawable;->invalidateSelf()V

    return-void
.end method
