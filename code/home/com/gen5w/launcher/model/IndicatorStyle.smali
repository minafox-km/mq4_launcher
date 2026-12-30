.class public final Lcom/gen5w/launcher/model/IndicatorStyle;
.super Ljava/lang/Object;
.source "IndicatorStyle.java"


# instance fields
.field public activeBorderColor:I

.field public activeDotWidthPx:I

.field public activeFillColor:I

.field public activeTextColor:I

.field public align:Ljava/lang/String;

.field public borderWidthPx:I

.field public cornerRadiusPx:I

.field public dotHeightPx:I

.field public dotWidthPx:I

.field public fontFamily:Ljava/lang/String;

.field public fontItalic:Z

.field public fontWeight:Ljava/lang/String;

.field public gapPx:I

.field public inactiveBorderColor:I

.field public inactiveFillColor:I

.field public inactiveTextColor:I

.field public mode:Ljava/lang/String;

.field public padXPx:I

.field public padYPx:I

.field public textSizePx:F


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "pills"

    .line 9
    iput-object v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    const-string v0, ""

    .line 10
    iput-object v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    const v1, 0x3c1e293b

    .line 12
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    .line 13
    iput v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    const v1, 0x5a64748b

    .line 14
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    const/4 v1, -0x1

    .line 15
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    const v1, -0x342a1f

    .line 16
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    const-string v1, ""

    .line 17
    iput-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    const-string v1, "bold"

    .line 18
    iput-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    .line 19
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    const/high16 v1, 0x41500000    # 13.0f

    .line 20
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    const/16 v1, 0xc

    .line 21
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    const/4 v1, 0x1

    .line 22
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    const/16 v1, 0xa

    .line 23
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    const/16 v2, 0xe

    .line 24
    iput v2, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    const/4 v2, 0x4

    .line 25
    iput v2, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    const/16 v2, 0x1c

    .line 26
    iput v2, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    .line 27
    iput v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    .line 28
    iput v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/IndicatorStyle;
    .registers 7

    .line 31
    new-instance v0, Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "mode"

    .line 35
    iget-object v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    .line 36
    iget-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "pills"

    .line 37
    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    :cond_22
    const-string v1, "align"

    .line 39
    iget-object v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    const-string v1, "activeFillColor"

    const/4 v2, 0x0

    .line 40
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    const-string v1, "inactiveFillColor"

    .line 41
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    const-string v1, "activeBorderColor"

    .line 42
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    const-string v1, "inactiveBorderColor"

    .line 43
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    const-string v1, "activeTextColor"

    .line 44
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    const-string v1, "inactiveTextColor"

    .line 45
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    invoke-static {v1, v2}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    const-string v1, "fontFamily"

    .line 46
    iget-object v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    const-string v1, "fontWeight"

    .line 47
    iget-object v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    const-string v1, "fontItalic"

    .line 48
    iget-boolean v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    const-string v1, "textSizePx"

    .line 49
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c2

    const-string v1, "textSizePx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c2

    const/high16 v1, 0x40c00000    # 6.0f

    const-string v2, "textSizePx"

    .line 50
    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    float-to-double v4, v4

    invoke-virtual {p0, v2, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v2, v4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    :cond_c2
    const-string v1, "cornerRadiusPx"

    .line 52
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e0

    const-string v1, "cornerRadiusPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e0

    const-string v1, "cornerRadiusPx"

    .line 53
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    :cond_e0
    const-string v1, "borderWidthPx"

    .line 55
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_fe

    const-string v1, "borderWidthPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_fe

    const-string v1, "borderWidthPx"

    .line 56
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    :cond_fe
    const-string v1, "gapPx"

    .line 58
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11c

    const-string v1, "gapPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11c

    const-string v1, "gapPx"

    .line 59
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    :cond_11c
    const-string v1, "padXPx"

    .line 61
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13a

    const-string v1, "padXPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13a

    const-string v1, "padXPx"

    .line 62
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    :cond_13a
    const-string v1, "padYPx"

    .line 64
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_158

    const-string v1, "padYPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_158

    const-string v1, "padYPx"

    .line 65
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    :cond_158
    const-string v1, "dotWidthPx"

    .line 67
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_177

    const-string v1, "dotWidthPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_177

    const-string v1, "dotWidthPx"

    .line 68
    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    :cond_177
    const-string v1, "dotHeightPx"

    .line 70
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_195

    const-string v1, "dotHeightPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_195

    const-string v1, "dotHeightPx"

    .line 71
    iget v4, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    :cond_195
    const-string v1, "activeDotWidthPx"

    .line 73
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b3

    const-string v1, "activeDotWidthPx"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b3

    const-string v1, "activeDotWidthPx"

    .line 74
    iget v2, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    :cond_1b3
    return-object v0
.end method


# virtual methods
.method public copy()Lcom/gen5w/launcher/model/IndicatorStyle;
    .registers 3

    .line 99
    new-instance v0, Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;-><init>()V

    .line 100
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    .line 101
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    .line 102
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    .line 103
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    .line 104
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    .line 105
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    .line 106
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    .line 107
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    .line 108
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    .line 109
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    .line 110
    iget-boolean v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    .line 111
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    .line 112
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    .line 113
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    .line 114
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    .line 115
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    .line 116
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    .line 117
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    .line 118
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    .line 119
    iget v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    return-object v0
.end method

.method public isDisabled()Z
    .registers 3

    const-string v0, "none"

    .line 80
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "hidden"

    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "off"

    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 v0, 0x0

    goto :goto_22

    :cond_21
    :goto_21
    const/4 v0, 0x1

    :goto_22
    return v0
.end method

.method public resolveActiveBorderColor(I)I
    .registers 3

    .line 84
    iget v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    if-eqz v0, :cond_6

    iget p1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeBorderColor:I

    :cond_6
    return p1
.end method

.method public resolveActiveFillColor(I)I
    .registers 4

    .line 88
    iget v0, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    if-eqz v0, :cond_7

    .line 89
    iget p1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeFillColor:I

    return p1

    .line 91
    :cond_7
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/model/IndicatorStyle;->resolveActiveBorderColor(I)I

    move-result p1

    const-string v0, "dots"

    .line 92
    iget-object v1, p0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    return p1

    :cond_16
    const v0, 0xffffff

    and-int/2addr p1, v0

    const/high16 v0, 0x64000000

    or-int/2addr p1, v0

    return p1
.end method
