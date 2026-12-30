.class public final Lcom/gen5w/launcher/ipc/TemperatureNormalizer;
.super Ljava/lang/Object;
.source "TemperatureNormalizer.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static convertClimateTemp(FLjava/lang/String;Ljava/lang/String;)F
    .registers 7

    .line 103
    invoke-static {p0, p1}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->isClimateValueCelsius(FLjava/lang/String;)Z

    move-result p1

    if-nez p2, :cond_9

    const-string p2, ""

    goto :goto_13

    .line 104
    :cond_9
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_13
    const-string v0, "F"

    .line 105
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_27

    const-string v0, "C"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    :goto_28
    const-string v3, "C"

    .line 106
    invoke-virtual {p2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_39

    const-string v3, "F"

    invoke-virtual {p2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_39

    const/4 v1, 0x1

    :cond_39
    const/high16 p2, 0x42000000    # 32.0f

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41100000    # 9.0f

    if-eqz v0, :cond_4d

    if-eqz p1, :cond_4d

    mul-float p0, p0, v3

    div-float/2addr p0, v2

    add-float/2addr p0, p2

    .line 108
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-float p0, p0

    return p0

    :cond_4d
    if-eqz v1, :cond_60

    if-nez p1, :cond_60

    sub-float/2addr p0, p2

    mul-float p0, p0, v2

    div-float/2addr p0, v3

    const/high16 p1, 0x40000000    # 2.0f

    mul-float p0, p0, p1

    .line 111
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, p1

    return p0

    :cond_60
    return p0
.end method

.method public static formatCompact(F)Ljava/lang/String;
    .registers 5

    .line 117
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    sub-float v0, p0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3d4ccccd    # 0.05f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1b

    .line 118
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :cond_1b
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/4 v3, 0x0

    aput-object p0, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".0"

    .line 121
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_3f
    return-object p0
.end method

.method public static isClimateValueCelsius(FLjava/lang/String;)Z
    .registers 4

    const-string v0, "C"

    .line 97
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const-string v0, "F"

    .line 98
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_14

    return v0

    :cond_14
    const/high16 p1, 0x42280000    # 42.0f

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0
.end method

.method public static normalizeVehicleMap(Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_c5

    .line 69
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_c5

    :cond_a
    const-string v0, "outside_temp"

    .line 72
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    const-string v1, "outside_temp_f"

    .line 73
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "climate.temp_unit"

    .line 74
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    if-eqz v0, :cond_3f

    if-eqz v1, :cond_3f

    .line 76
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/4 v6, 0x0

    move-object v8, p0

    invoke-static/range {v3 .. v8}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->resolveAmbientPair(FIFILjava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_c4

    :cond_3f
    const/high16 v2, 0x42000000    # 32.0f

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x41100000    # 9.0f

    if-eqz v0, :cond_72

    .line 78
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, -0x3db80000    # -50.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_c4

    const/high16 v1, 0x42820000    # 65.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_c4

    const-string v1, "outside_temp"

    .line 80
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "outside_temp_f"

    mul-float v0, v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, v2

    .line 81
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    :cond_72
    if-eqz v1, :cond_c4

    .line 84
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const-string v1, "C"

    .line 86
    invoke-virtual {v1, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_94

    const/high16 v1, 0x42200000    # 40.0f

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v5, 0x3f333333    # 0.7f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_94

    const-string v0, "outside_temp_f"

    .line 87
    invoke-interface {p0, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c4

    :cond_94
    const/high16 v1, -0x3d900000    # -60.0f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_c4

    const/high16 v1, 0x43160000    # 150.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_c4

    const-string v1, "outside_temp_f"

    .line 89
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sub-float/2addr v0, v2

    mul-float v0, v0, v3

    div-float/2addr v0, v4

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v0, v0, v1

    .line 90
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    const-string v1, "outside_temp"

    .line 91
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c4
    :goto_c4
    return-void

    :cond_c5
    :goto_c5
    return-void
.end method

.method private static parseFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 126
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 127
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "-"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "--"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_38

    .line 129
    :cond_1f
    :try_start_1f
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    .line 130
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_35

    invoke-static {p0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_35

    :cond_30
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0
    :try_end_34
    .catch Ljava/lang/NumberFormatException; {:try_start_1f .. :try_end_34} :catch_37

    goto :goto_36

    :cond_35
    :goto_35
    move-object p0, v0

    :goto_36
    return-object p0

    :catch_37
    return-object v0

    :cond_38
    :goto_38
    return-object v0
.end method

.method public static resolveAmbientPair(FIFILjava/lang/String;Ljava/util/Map;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FIFI",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move/from16 v1, p1

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    if-nez v5, :cond_b

    return-void

    :cond_b
    const/4 v6, 0x1

    const/4 v7, -0x1

    const/16 v8, 0xff

    const/4 v9, 0x0

    if-eq v1, v8, :cond_28

    if-eq v1, v7, :cond_28

    .line 29
    invoke-static/range {p0 .. p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_28

    const/high16 v1, -0x3db80000    # -50.0f

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_28

    const/high16 v1, 0x42820000    # 65.0f

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_28

    const/4 v1, 0x1

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :goto_29
    if-eq v3, v8, :cond_40

    if-eq v3, v7, :cond_40

    .line 30
    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_40

    const/high16 v3, -0x3d900000    # -60.0f

    cmpl-float v3, p2, v3

    if-ltz v3, :cond_40

    const/high16 v3, 0x43160000    # 150.0f

    cmpg-float v3, p2, v3

    if-gtz v3, :cond_40

    goto :goto_41

    :cond_40
    const/4 v6, 0x0

    :goto_41
    const-string v3, "C"

    .line 31
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    const-string v7, "F"

    .line 32
    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v8, 0x42000000    # 32.0f

    const/high16 v10, 0x40a00000    # 5.0f

    const/high16 v11, 0x41100000    # 9.0f

    if-eqz v1, :cond_9e

    if-eqz v6, :cond_9e

    mul-float v12, p0, v11

    div-float/2addr v12, v10

    add-float/2addr v12, v8

    sub-float v12, p2, v12

    .line 36
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v13, 0x40600000    # 3.5f

    cmpl-float v12, v12, v13

    if-lez v12, :cond_9e

    const/high16 v12, 0x42200000    # 40.0f

    add-float v14, p2, v12

    .line 37
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v15

    const v16, 0x3f333333    # 0.7f

    cmpg-float v15, v15, v16

    if-gez v15, :cond_84

    add-float v15, p0, v12

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpl-float v15, v15, v7

    if-lez v15, :cond_84

    :goto_82
    const/4 v6, 0x0

    goto :goto_9e

    :cond_84
    add-float v12, p0, v12

    .line 40
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpg-float v12, v12, v16

    if-gez v12, :cond_98

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v12

    cmpl-float v12, v12, v13

    if-lez v12, :cond_98

    :goto_96
    const/4 v1, 0x0

    goto :goto_9e

    :cond_98
    if-eqz v3, :cond_9b

    goto :goto_82

    :cond_9b
    if-eqz v4, :cond_9e

    goto :goto_96

    :cond_9e
    :goto_9e
    if-eqz v1, :cond_bd

    if-nez v6, :cond_bd

    const-string v1, "outside_temp"

    .line 52
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "outside_temp_f"

    mul-float v0, p0, v11

    div-float/2addr v0, v10

    add-float/2addr v0, v8

    .line 53
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ff

    :cond_bd
    if-eqz v6, :cond_e5

    if-nez v1, :cond_e5

    const-string v0, "outside_temp_f"

    .line 55
    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sub-float v0, p2, v8

    mul-float v0, v0, v10

    div-float/2addr v0, v11

    mul-float v0, v0, v7

    .line 56
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v7

    const-string v1, "outside_temp"

    .line 57
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ff

    :cond_e5
    if-eqz v1, :cond_ff

    if-eqz v6, :cond_ff

    const-string v1, "outside_temp"

    .line 59
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "outside_temp_f"

    .line 60
    invoke-static/range {p2 .. p2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ff
    :goto_ff
    return-void
.end method
