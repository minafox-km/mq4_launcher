.class public final Lcom/gen5w/launcher/ipc/TemperatureNormalizer;
.super Ljava/lang/Object;
.source "TemperatureNormalizer.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    return-void
.end method

.method public static convertClimateTemp(FLjava/lang/String;Ljava/lang/String;)F
    .registers 12

    .prologue
    const/4 v2, 0x0

    const/high16 v8, 0x42000000    # 32.0f

    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v5, 0x40000000    # 2.0f

    .line 103
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->isClimateValueCelsius(FLjava/lang/String;)Z

    move-result v3

    .line 104
    if-nez p2, :cond_41

    const-string v0, ""

    .line 105
    :goto_11
    const-string v1, "F"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4c

    const-string v1, "C"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4c

    const/4 v1, 0x1

    .line 106
    :goto_22
    const-string v4, "C"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_33

    const-string v4, "F"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_33

    const/4 v2, 0x1

    .line 107
    :cond_33
    if-eqz v1, :cond_4e

    if-eqz v3, :cond_4e

    .line 108
    mul-float v0, p0, v7

    div-float/2addr v0, v6

    add-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float p0, v0

    .line 113
    :cond_40
    :goto_40
    return p0

    .line 104
    :cond_41
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_4c
    move v1, v2

    .line 105
    goto :goto_22

    .line 110
    :cond_4e
    if-eqz v2, :cond_40

    if-nez v3, :cond_40

    .line 111
    sub-float v0, p0, v8

    mul-float/2addr v0, v6

    div-float/2addr v0, v7

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float p0, v0, v5

    goto :goto_40
.end method

.method public static formatCompact(F)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v4, 0x0

    .line 117
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1c

    .line 118
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 121
    :cond_1b
    :goto_1b
    return-object v0

    .line 120
    :cond_1c
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 121
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b
.end method

.method public static isClimateValueCelsius(FLjava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 97
    const-string v2, "C"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 99
    :cond_a
    :goto_a
    return v0

    .line 98
    :cond_b
    const-string v2, "F"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    move v0, v1

    goto :goto_a

    .line 99
    :cond_15
    const/high16 v2, 0x42280000    # 42.0f

    cmpg-float v2, p0, v2

    if-lez v2, :cond_a

    move v0, v1

    goto :goto_a
.end method

.method public static normalizeVehicleMap(Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    const/high16 v8, 0x42000000    # 32.0f

    const/high16 v7, 0x41100000    # 9.0f

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v5, 0x40000000    # 2.0f

    .line 69
    if-eqz p0, :cond_11

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 94
    :cond_11
    :goto_11
    return-void

    .line 72
    :cond_12
    const-string v0, "outside_temp"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    .line 73
    const-string v0, "outside_temp_f"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v3

    .line 74
    const-string v0, "climate.temp_unit"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 75
    if-eqz v2, :cond_44

    if-eqz v3, :cond_44

    .line 76
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move v3, v1

    move-object v5, p0

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->resolveAmbientPair(FIFILjava/lang/String;Ljava/util/Map;)V

    goto :goto_11

    .line 77
    :cond_44
    if-eqz v2, :cond_70

    .line 78
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 79
    const/high16 v1, -0x3db80000    # -50.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_11

    const/high16 v1, 0x42820000    # 65.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_11

    .line 80
    const-string v1, "outside_temp"

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    const-string v1, "outside_temp_f"

    mul-float/2addr v0, v7

    div-float/2addr v0, v6

    add-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 83
    :cond_70
    if-eqz v3, :cond_11

    .line 84
    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 86
    const-string v1, "C"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_92

    const/high16 v1, 0x42200000    # 40.0f

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3f333333    # 0.7f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_92

    .line 87
    const-string v0, "outside_temp_f"

    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    .line 88
    :cond_92
    const/high16 v1, -0x3d900000    # -60.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_11

    const/high16 v1, 0x43160000    # 150.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_11

    .line 89
    const-string v1, "outside_temp_f"

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    sub-float/2addr v0, v8

    mul-float/2addr v0, v6

    div-float/2addr v0, v7

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    .line 91
    const-string v1, "outside_temp"

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_11
.end method

.method private static parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 125
    if-nez p0, :cond_4

    .line 132
    :cond_3
    :goto_3
    return-object v0

    .line 126
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 127
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "-"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "--"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 129
    :try_start_1e
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 130
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    :try_end_31
    .catch Ljava/lang/NumberFormatException; {:try_start_1e .. :try_end_31} :catch_33

    move-result-object v0

    goto :goto_3

    .line 131
    :catch_33
    move-exception v1

    goto :goto_3
.end method

.method public static resolveAmbientPair(FIFILjava/lang/String;Ljava/util/Map;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FIFI",
            "Ljava/lang/String;",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 26
    if-nez p5, :cond_3

    .line 62
    :cond_2
    :goto_2
    return-void

    .line 29
    :cond_3
    const/16 v0, 0xff

    if-eq p1, v0, :cond_9d

    const/4 v0, -0x1

    if-eq p1, v0, :cond_9d

    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_9d

    const/high16 v0, -0x3db80000    # -50.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_9d

    const/high16 v0, 0x42820000    # 65.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_9d

    const/4 v1, 0x1

    .line 30
    :goto_1d
    const/16 v0, 0xff

    if-eq p3, v0, :cond_a0

    const/4 v0, -0x1

    if-eq p3, v0, :cond_a0

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_a0

    const/high16 v0, -0x3d900000    # -60.0f

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_a0

    const/high16 v0, 0x43160000    # 150.0f

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_a0

    const/4 v0, 0x1

    .line 31
    :goto_37
    const-string v2, "C"

    invoke-virtual {v2, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 32
    const-string v3, "F"

    invoke-virtual {v3, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    .line 34
    if-eqz v1, :cond_78

    if-eqz v0, :cond_78

    .line 35
    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, p0

    const/high16 v5, 0x40a00000    # 5.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x42000000    # 32.0f

    add-float/2addr v4, v5

    .line 36
    sub-float v4, p2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x40600000    # 3.5f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_78

    .line 37
    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3f333333    # 0.7f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_a2

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_a2

    .line 39
    const/4 v0, 0x0

    .line 51
    :cond_78
    :goto_78
    if-eqz v1, :cond_c7

    if-nez v0, :cond_c7

    .line 52
    const-string v0, "outside_temp"

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-string v0, "outside_temp_f"

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v1, p0

    const/high16 v2, 0x40a00000    # 5.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x42000000    # 32.0f

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    .line 29
    :cond_9d
    const/4 v1, 0x0

    goto/16 :goto_1d

    .line 30
    :cond_a0
    const/4 v0, 0x0

    goto :goto_37

    .line 40
    :cond_a2
    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3f333333    # 0.7f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_bf

    const/high16 v4, 0x42200000    # 40.0f

    add-float/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x40600000    # 3.5f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_bf

    .line 42
    const/4 v1, 0x0

    goto :goto_78

    .line 43
    :cond_bf
    if-eqz v2, :cond_c3

    .line 44
    const/4 v0, 0x0

    goto :goto_78

    .line 45
    :cond_c3
    if-eqz v3, :cond_78

    .line 46
    const/4 v1, 0x0

    goto :goto_78

    .line 54
    :cond_c7
    if-eqz v0, :cond_f8

    if-nez v1, :cond_f8

    .line 55
    const-string v0, "outside_temp_f"

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    const/high16 v0, 0x42000000    # 32.0f

    sub-float v0, p2, v0

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41100000    # 9.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 57
    const-string v1, "outside_temp"

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    .line 58
    :cond_f8
    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 59
    const-string v0, "outside_temp"

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    const-string v0, "outside_temp_f"

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2
.end method
