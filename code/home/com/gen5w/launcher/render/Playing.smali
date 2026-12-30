.class final Lcom/gen5w/launcher/render/Playing;
.super Ljava/lang/Object;
.source "Playing.java"


# static fields
.field static volatile radioArt:Ljava/lang/String;

.field static volatile radioArtFrq:F


# instance fields
.field art:Ljava/lang/String;

.field artist:Ljava/lang/String;

.field end:Ljava/lang/String;

.field now:Ljava/lang/String;

.field part:I

.field playing:Z

.field source:Ljava/lang/String;

.field station:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 22
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/Playing;->radioArt:Ljava/lang/String;

    .line 23
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Lcom/gen5w/launcher/render/Playing;->radioArtFrq:F

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->station:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    .line 26
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/Playing;->part:I

    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 30
    if-nez p0, :cond_1f

    const-string v0, ""

    .line 31
    :goto_4
    const-string v1, "--"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "-"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    const-string v1, "null"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    :cond_1c
    const-string v0, ""

    :cond_1e
    return-object v0

    .line 30
    :cond_1f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_4
.end method

.method static fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 151
    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    cmpg-float v0, v0, p2

    if-gtz v0, :cond_a

    .line 154
    :goto_9
    return-object p0

    .line 152
    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 153
    :goto_e
    if-lez v0, :cond_36

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v1, v1, p2

    if-lez v1, :cond_36

    add-int/lit8 v0, v0, -0x1

    goto :goto_e

    .line 154
    :cond_36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_9
.end method

.method static note(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V
    .registers 16

    .prologue
    const/high16 v9, 0x41400000    # 12.0f

    const/high16 v8, 0x40c00000    # 6.0f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v6, 0x41a00000    # 20.0f

    const/high16 v5, 0x40e00000    # 7.0f

    .line 130
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    invoke-virtual {p5, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 132
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 133
    const/high16 v1, 0x41880000    # 17.0f

    mul-float/2addr v1, p3

    sub-float v1, p1, v1

    mul-float v2, v8, p3

    add-float/2addr v2, p2

    mul-float v3, v7, p3

    sub-float v3, p1, v3

    const/high16 v4, 0x41900000    # 18.0f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 134
    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 135
    mul-float v1, v8, p3

    add-float/2addr v1, p1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v2, p3

    add-float/2addr v2, p2

    mul-float v3, v6, p3

    add-float/2addr v3, p1

    const/high16 v4, 0x41500000    # 13.0f

    mul-float/2addr v4, p3

    add-float/2addr v4, p2

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 136
    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 137
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 138
    mul-float v1, v5, p3

    sub-float v1, p1, v1

    mul-float v2, v9, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 139
    mul-float v1, v5, p3

    sub-float v1, p1, v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 140
    mul-float v1, v6, p3

    add-float/2addr v1, p1

    mul-float v2, v6, p3

    sub-float v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 141
    mul-float v1, v6, p3

    add-float/2addr v1, p1

    mul-float v2, v5, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 142
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    mul-float v2, v5, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 143
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, p3

    add-float/2addr v1, p1

    const/high16 v2, 0x41300000    # 11.0f

    mul-float/2addr v2, p3

    sub-float v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 144
    mul-float v1, v7, p3

    sub-float v1, p1, v1

    mul-float v2, v5, p3

    sub-float v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 145
    mul-float v1, v7, p3

    sub-float v1, p1, v1

    mul-float v2, v9, p3

    add-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 146
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 147
    invoke-virtual {p0, v0, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 148
    return-void
.end method

.method static of(Ljava/util/Map;)Lcom/gen5w/launcher/render/Playing;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/gen5w/launcher/render/Playing;"
        }
    .end annotation

    .prologue
    const/4 v7, 0x1

    const/4 v6, 0x0

    .line 45
    new-instance v4, Lcom/gen5w/launcher/render/Playing;

    invoke-direct {v4}, Lcom/gen5w/launcher/render/Playing;-><init>()V

    .line 46
    const-string v0, "media.source"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    .line 47
    const-string v0, "1"

    const-string v1, "media.playing"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, v4, Lcom/gen5w/launcher/render/Playing;->playing:Z

    .line 48
    const-string v0, "media.now"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "media.artist"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "media.sub"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 49
    const-string v3, "radio"

    iget-object v5, v4, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f0

    .line 50
    const-string v0, "media.station"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 51
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 52
    if-lez v1, :cond_173

    invoke-virtual {v0, v6, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 53
    :goto_6e
    const-string v0, "media.freq"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v0

    .line 54
    invoke-static {v1}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_9c

    const-string v2, "(?i)((FM|AM)\\s*)?[0-9.]+\\s*([MK]HZ)?"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9c

    .line 55
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_9a

    invoke-static {v1}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v0

    .line 56
    :cond_9a
    const-string v1, ""

    .line 58
    :cond_9c
    iput-object v1, v4, Lcom/gen5w/launcher/render/Playing;->station:Ljava/lang/String;

    .line 59
    invoke-static {v0}, Lcom/gen5w/launcher/render/RadioCard;->tuneText(F)Ljava/lang/String;

    move-result-object v3

    .line 60
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_d0

    move-object v2, v1

    :goto_a9
    iput-object v2, v4, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    .line 61
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_db

    :goto_b1
    iput-object v3, v4, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    .line 62
    sget-object v1, Lcom/gen5w/launcher/render/Playing;->radioArt:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v7, :cond_ed

    sget v1, Lcom/gen5w/launcher/render/Playing;->radioArtFrq:F

    sub-float v0, v1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_ed

    sget-object v0, Lcom/gen5w/launcher/render/Playing;->radioArt:Ljava/lang/String;

    :goto_cc
    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    move-object v0, v4

    .line 78
    :goto_cf
    return-object v0

    .line 60
    :cond_d0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_d8

    move-object v2, v3

    goto :goto_a9

    :cond_d8
    const-string v2, "\ub77c\ub514\uc624"

    goto :goto_a9

    .line 61
    :cond_db
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_e7

    const/high16 v1, 0x43480000    # 200.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_ea

    :cond_e7
    const-string v3, "FM \ub77c\ub514\uc624"

    goto :goto_b1

    :cond_ea
    const-string v3, "AM \ub77c\ub514\uc624"

    goto :goto_b1

    .line 62
    :cond_ed
    const-string v0, ""

    goto :goto_cc

    .line 65
    :cond_f0
    iput-object v2, v4, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    .line 66
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_162

    move-object v0, v1

    :cond_f9
    :goto_f9
    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    .line 67
    iget-object v0, v4, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->cover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    .line 69
    :try_start_107
    const-string v0, "media.time"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 70
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_15f

    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[0-9:]*[1-9][0-9:]*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15f

    .line 71
    const/4 v1, 0x0

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    .line 72
    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    .line 73
    const/4 v1, 0x0

    const/16 v2, 0x3e8

    const-string v0, "media.progress"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, v4, Lcom/gen5w/launcher/render/Playing;->part:I
    :try_end_15f
    .catch Ljava/lang/NumberFormatException; {:try_start_107 .. :try_end_15f} :catch_16b

    :cond_15f
    :goto_15f
    move-object v0, v4

    .line 78
    goto/16 :goto_cf

    .line 66
    :cond_162
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f9

    const-string v0, ""

    goto :goto_f9

    .line 75
    :catch_16b
    move-exception v0

    .line 76
    const-string v0, ""

    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->end:Ljava/lang/String;

    iput-object v0, v4, Lcom/gen5w/launcher/render/Playing;->now:Ljava/lang/String;

    goto :goto_15f

    :cond_173
    move-object v1, v0

    goto/16 :goto_6e
.end method

.method static read()Lcom/gen5w/launcher/render/Playing;
    .registers 2

    .prologue
    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 37
    :try_start_5
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->mergeInto(Ljava/util/Map;)V
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_8} :catch_d

    .line 41
    :goto_8
    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->of(Ljava/util/Map;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    return-object v0

    .line 38
    :catch_d
    move-exception v1

    goto :goto_8
.end method

.method static square(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZLandroid/graphics/Paint;)V
    .registers 14

    .prologue
    .line 114
    if-eqz p1, :cond_2c

    .line 115
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 116
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 117
    sub-int v4, v0, v2

    div-int/lit8 v4, v4, 0x2

    sub-int v5, v1, v2

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v3, v4, v5, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 118
    const/4 v0, -0x1

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 119
    invoke-virtual {p0, p1, v3, p2, p5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 127
    :goto_2b
    return-void

    .line 122
    :cond_2c
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 123
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    if-eqz p4, :cond_6b

    const v5, -0x1c1610

    :goto_40
    if-eqz p4, :cond_6f

    const v6, -0x392f25

    :goto_45
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 124
    invoke-virtual {p0, p2, p5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 125
    const/4 v0, 0x0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 126
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v3, 0x42b40000    # 90.0f

    div-float v3, v0, v3

    move-object v0, p0

    move v4, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/Playing;->note(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    goto :goto_2b

    .line 123
    :cond_6b
    const v5, -0xd4ccc2

    goto :goto_40

    :cond_6f
    const v6, -0xe9e4de

    goto :goto_45
.end method


# virtual methods
.method cover(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .registers 7

    .prologue
    const/4 v0, 0x1

    .line 94
    :try_start_1
    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 95
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 96
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 97
    iget-object v2, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    invoke-static {v2, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 99
    :goto_18
    iget v2, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    mul-int/lit8 v3, v0, 0x2

    div-int/2addr v2, v3

    if-lt v2, p2, :cond_28

    mul-int/lit8 v0, v0, 0x2

    goto :goto_18

    .line 100
    :cond_28
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 101
    iput v0, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 102
    iget-object v0, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 103
    if-eqz v0, :cond_38

    .line 109
    :goto_37
    return-object v0

    .line 105
    :cond_38
    const-string v0, "radio"

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/gen5w/launcher/render/Playing;->station:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/RadioCard;->logo(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_47} :catch_49

    move-result-object v0

    goto :goto_37

    .line 106
    :catch_49
    move-exception v0

    .line 109
    :cond_4a
    const/4 v0, 0x0

    goto :goto_37
.end method

.method key()Ljava/lang/String;
    .registers 3

    .prologue
    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/Playing;->playing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->station:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method picture()Ljava/lang/String;
    .registers 4

    .prologue
    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/render/Playing;->art:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v0, "radio"

    iget-object v2, p0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/gen5w/launcher/render/Playing;->station:Ljava/lang/String;

    :goto_1d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_26
    const-string v0, ""

    goto :goto_1d
.end method

.method sourceName()Ljava/lang/String;
    .registers 3

    .prologue
    .line 87
    iget-object v0, p0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmText;->source(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    const-string v0, "\ubbf8\ub514\uc5b4"

    :cond_e
    return-object v0
.end method
