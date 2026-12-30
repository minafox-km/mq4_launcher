.class final Lkm/mq4/side/DialPage$Gauge;
.super Landroid/view/View;
.source "DialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/DialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gauge"
.end annotation


# instance fields
.field private final kind:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private seen:Ljava/lang/String;

.field private shownRpm:F

.field private shownSpeed:F

.field private final t:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 121
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 115
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Gauge;->p:Landroid/graphics/Paint;

    .line 116
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Gauge;->r:Landroid/graphics/RectF;

    .line 118
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/DialPage$Gauge;->seen:Ljava/lang/String;

    .line 122
    iput p2, p0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    .line 123
    return-void
.end method

.method private static drive()Ljava/lang/String;
    .registers 2

    .prologue
    .line 126
    const-string v0, "drive.mode"

    invoke-static {v0}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "NONE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string v1, "NORMAL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    :cond_22
    const/4 v0, 0x0

    :cond_23
    return-object v0
.end method


# virtual methods
.method fresh()Z
    .registers 3

    .prologue
    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lkm/mq4/side/CarFeed;->speed:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lkm/mq4/side/CarFeed;->rpm:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasSpeed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasRpm:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lkm/mq4/side/DialPage$Gauge;->drive()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "drive.mode_live"

    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "hev.mode_text"

    .line 132
    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "hev.battery_level"

    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "hev.drive_fuel"

    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    iget-object v1, p0, Lkm/mq4/side/DialPage$Gauge;->seen:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6d

    const/4 v0, 0x0

    .line 135
    :goto_6c
    return v0

    .line 134
    :cond_6d
    iput-object v0, p0, Lkm/mq4/side/DialPage$Gauge;->seen:Ljava/lang/String;

    .line 135
    const/4 v0, 0x1

    goto :goto_6c
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .prologue
    .line 139
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/DialPage$Gauge;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44200000    # 640.0f

    div-float/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/DialPage$Gauge;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44340000    # 720.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v14

    .line 140
    const/4 v1, 0x0

    cmpg-float v1, v14, v1

    if-gtz v1, :cond_1a

    .line 178
    :goto_19
    return-void

    .line 141
    :cond_1a
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v15

    .line 142
    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasSpeed:Z

    if-eqz v1, :cond_21f

    sget v1, Lkm/mq4/side/CarFeed;->speed:F

    :goto_24
    sget-boolean v2, Lkm/mq4/side/CarFeed;->hasRpm:Z

    if-eqz v2, :cond_222

    sget v2, Lkm/mq4/side/CarFeed;->rpm:F

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    .line 143
    :goto_2d
    const/4 v3, 0x0

    .line 144
    move-object/from16 v0, p0

    iget v4, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    sub-float v4, v1, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3ecccccd    # 0.4f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_228

    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    move-object/from16 v0, p0

    iget v4, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    sub-float/2addr v1, v4

    const v4, 0x3f19999a    # 0.6f

    mul-float/2addr v1, v4

    add-float/2addr v1, v3

    move-object/from16 v0, p0

    iput v1, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    const/4 v3, 0x1

    if-eq v1, v3, :cond_225

    const/4 v1, 0x1

    .line 145
    :goto_59
    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3cf5c28f    # 0.03f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_232

    move-object/from16 v0, p0

    iget v3, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    move-object/from16 v0, p0

    iget v4, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    sub-float/2addr v2, v4

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    add-float/2addr v2, v3

    move-object/from16 v0, p0

    iput v2, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    move-object/from16 v0, p0

    iget v2, v0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    if-eqz v2, :cond_22f

    const/4 v2, 0x1

    :goto_82
    or-int/2addr v1, v2

    .line 146
    :goto_83
    if-eqz v1, :cond_88

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/DialPage$Gauge;->postInvalidateOnAnimation()V

    .line 147
    :cond_88
    const/high16 v1, 0x44140000    # 592.0f

    mul-float/2addr v1, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 148
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 149
    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/DialPage$Gauge;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x44200000    # 640.0f

    mul-float/2addr v3, v14

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    invoke-virtual/range {p0 .. p0}, Lkm/mq4/side/DialPage$Gauge;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x44340000    # 720.0f

    mul-float/2addr v4, v14

    sub-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 150
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 151
    const/high16 v1, 0x41c00000    # 24.0f

    mul-float/2addr v1, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x41f00000    # 30.0f

    mul-float/2addr v3, v14

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 152
    const-string v1, "hev.mode_text"

    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 153
    move-object/from16 v0, p0

    iget v4, v0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    move-object/from16 v0, p0

    iget v5, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    move-object/from16 v0, p0

    iget v6, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasSpeed:Z

    if-eqz v1, :cond_238

    sget v1, Lkm/mq4/side/CarFeed;->speed:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    .line 154
    :goto_e7
    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasRpm:Z

    if-eqz v1, :cond_23c

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%,d"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    sget v10, Lkm/mq4/side/CarFeed;->rpm:F

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    invoke-static {v1, v3, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    :goto_103
    sget-boolean v1, Lkm/mq4/side/CarFeed;->hasRpm:Z

    if-eqz v1, :cond_240

    sget v1, Lkm/mq4/side/CarFeed;->rpm:F

    const/high16 v3, 0x42480000    # 50.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_240

    const/4 v9, 0x1

    .line 155
    :goto_110
    invoke-static {}, Lkm/mq4/side/DialPage$Gauge;->drive()Ljava/lang/String;

    move-result-object v10

    const-string v1, "0"

    const-string v3, "drive.mode_live"

    invoke-static {v3}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_243

    const/4 v11, 0x1

    :goto_123
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12a

    const/4 v12, 0x0

    :cond_12a
    const v13, -0x1d1710

    move-object/from16 v1, p1

    move v3, v2

    .line 153
    invoke-static/range {v1 .. v13}, Lkm/mq4/side/SteelDial;->draw(Landroid/graphics/Canvas;IIIFFLjava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLjava/lang/String;I)V

    .line 156
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 157
    move-object/from16 v0, p1

    invoke-virtual {v0, v14, v14}, Landroid/graphics/Canvas;->scale(FF)V

    .line 158
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 159
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    const/high16 v2, 0x41980000    # 19.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 160
    move-object/from16 v0, p0

    iget-object v1, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 161
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    if-eqz v15, :cond_246

    const v1, -0xb5a99e

    :goto_15f
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_24b

    const-string v1, "SPEED & RPM"

    :goto_16b
    const/high16 v2, 0x41d00000    # 26.0f

    const/high16 v3, 0x42280000    # 42.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 163
    const-string v1, "\ud558\uc774\ube0c\ub9ac\ub4dc \ubc30\ud130\ub9ac"

    const/high16 v2, 0x42700000    # 60.0f

    const/high16 v3, 0x44250000    # 660.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 164
    const-string v1, "hev.drive_fuel"

    invoke-static {v1}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 165
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 166
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 167
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " km/L"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x44110000    # 580.0f

    const/high16 v3, 0x44250000    # 660.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lkm/mq4/side/DialPage$Gauge;->t:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 168
    :cond_1c5
    const/4 v1, 0x0

    .line 169
    const/4 v2, 0x0

    const/16 v3, 0x8

    :try_start_1c9
    const-string v4, "hev.battery_level"

    invoke-static {v4}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I
    :try_end_1de
    .catch Ljava/lang/Exception; {:try_start_1c9 .. :try_end_1de} :catch_268

    move-result v1

    .line 170
    :goto_1df
    const v4, 0x426b8000    # 58.875f

    .line 171
    const/4 v2, 0x0

    move v3, v2

    :goto_1e4
    const/16 v2, 0x8

    if-ge v3, v2, :cond_263

    .line 172
    const/high16 v2, 0x42700000    # 60.0f

    int-to-float v5, v3

    const/high16 v6, 0x40e00000    # 7.0f

    add-float/2addr v6, v4

    mul-float/2addr v5, v6

    add-float/2addr v5, v2

    .line 173
    move-object/from16 v0, p0

    iget-object v6, v0, Lkm/mq4/side/DialPage$Gauge;->p:Landroid/graphics/Paint;

    if-ge v3, v1, :cond_259

    const v2, -0xc74207

    :goto_1f9
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/DialPage$Gauge;->r:Landroid/graphics/RectF;

    const/high16 v6, 0x44290000    # 676.0f

    add-float v7, v5, v4

    const v8, 0x442b4000    # 685.0f

    invoke-virtual {v2, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 175
    move-object/from16 v0, p0

    iget-object v2, v0, Lkm/mq4/side/DialPage$Gauge;->r:Landroid/graphics/RectF;

    const/high16 v5, 0x40900000    # 4.5f

    const/high16 v6, 0x40900000    # 4.5f

    move-object/from16 v0, p0

    iget-object v7, v0, Lkm/mq4/side/DialPage$Gauge;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 171
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_1e4

    .line 142
    :cond_21f
    const/4 v1, 0x0

    goto/16 :goto_24

    :cond_222
    const/4 v2, 0x0

    goto/16 :goto_2d

    .line 144
    :cond_225
    const/4 v1, 0x0

    goto/16 :goto_59

    :cond_228
    move-object/from16 v0, p0

    iput v1, v0, Lkm/mq4/side/DialPage$Gauge;->shownSpeed:F

    move v1, v3

    goto/16 :goto_59

    .line 145
    :cond_22f
    const/4 v2, 0x0

    goto/16 :goto_82

    :cond_232
    move-object/from16 v0, p0

    iput v2, v0, Lkm/mq4/side/DialPage$Gauge;->shownRpm:F

    goto/16 :goto_83

    .line 153
    :cond_238
    const-string v7, "--"

    goto/16 :goto_e7

    .line 154
    :cond_23c
    const-string v8, "--"

    goto/16 :goto_103

    :cond_240
    const/4 v9, 0x0

    goto/16 :goto_110

    .line 155
    :cond_243
    const/4 v11, 0x0

    goto/16 :goto_123

    .line 161
    :cond_246
    const v1, -0x362e27

    goto/16 :goto_15f

    .line 162
    :cond_24b
    move-object/from16 v0, p0

    iget v1, v0, Lkm/mq4/side/DialPage$Gauge;->kind:I

    if-nez v1, :cond_255

    const-string v1, "SPEED"

    goto/16 :goto_16b

    :cond_255
    const-string v1, "RPM"

    goto/16 :goto_16b

    .line 173
    :cond_259
    if-eqz v15, :cond_25f

    const v2, 0x241e252d

    goto :goto_1f9

    :cond_25f
    const v2, 0x24ffffff

    goto :goto_1f9

    .line 177
    :cond_263
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_19

    .line 169
    :catch_268
    move-exception v2

    goto/16 :goto_1df
.end method
