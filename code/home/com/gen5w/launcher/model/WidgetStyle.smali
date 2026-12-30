.class public final Lcom/gen5w/launcher/model/WidgetStyle;
.super Ljava/lang/Object;
.source "WidgetStyle.java"


# instance fields
.field public accentColor:I

.field public bgAnimAsset:Ljava/lang/String;

.field public bgAnimFps:I

.field public bgBitmapAsset:Ljava/lang/String;

.field public bgColor:I

.field public bgDimAlpha:I

.field public bgEndColor:I

.field public borderColor:I

.field public borderWidthPx:I

.field public cornerRadiusPx:I

.field public fontFamily:Ljava/lang/String;

.field public fontItalic:Z

.field public fontWeight:Ljava/lang/String;

.field public gradientAngle:I

.field public hasAccentColorOverride:Z

.field public hasCornerRadiusOverride:Z

.field public iconSizePx:I

.field public iconTint:I

.field public opacity:F

.field public paddingPx:[I

.field public pressedColor:I

.field public subTextColor:I

.field public subtitleSizePx:F

.field public textAlign:Ljava/lang/String;

.field public textColor:I

.field public titleSizePx:F

.field public transparent:Z

.field public verticalAlign:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, -0x2fede5da    # -9.804749E9f

    .line 12
    iput v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    const/16 v1, 0x87

    .line 14
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->gradientAngle:I

    const v1, -0x11e3d2be

    .line 15
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->pressedColor:I

    const v1, 0x44568bb5

    .line 16
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    const v1, -0xc74208

    .line 17
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    const v1, -0xe0a07

    .line 18
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    const v1, -0x6b5c48

    .line 19
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    .line 20
    iput v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->iconTint:I

    const/4 v1, 0x2

    .line 21
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    const/16 v1, 0x14

    .line 22
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    const/16 v1, 0x38

    .line 23
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    const/high16 v1, 0x41d00000    # 26.0f

    .line 24
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    const/high16 v1, 0x41880000    # 17.0f

    .line 25
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->subtitleSizePx:F

    .line 26
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const-string v1, "left"

    .line 27
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const-string v1, "center"

    .line 28
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const-string v1, ""

    .line 29
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    const-string v1, ""

    .line 30
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    .line 31
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 32
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->opacity:F

    const-string v1, ""

    .line 33
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    const-string v1, ""

    .line 34
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    const/16 v1, 0xf

    .line 35
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const/16 v1, 0x5f

    .line 36
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgDimAlpha:I

    .line 38
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->hasCornerRadiusOverride:Z

    .line 39
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->hasAccentColorOverride:Z

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/WidgetStyle;
    .registers 8

    .line 42
    new-instance v0, Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/WidgetStyle;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "cornerRadiusPx"

    .line 46
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->hasCornerRadiusOverride:Z

    const-string v1, "accentColor"

    .line 47
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->hasAccentColorOverride:Z

    const-string v1, "transparent"

    const/4 v2, 0x0

    .line 48
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    .line 49
    iget-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v1, :cond_2b

    .line 50
    iput v2, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    .line 51
    iput v2, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    .line 52
    iput v2, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    :cond_2b
    const-string v1, "bgColor"

    const/4 v3, 0x0

    .line 54
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    const-string v1, "bgEndColor"

    const-string v4, "gradientEndColor"

    .line 55
    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    const-string v1, "gradientAngle"

    .line 56
    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->gradientAngle:I

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->gradientAngle:I

    const-string v1, "pressedColor"

    .line 57
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->pressedColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->pressedColor:I

    const-string v1, "borderColor"

    .line 58
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    const-string v1, "accentColor"

    .line 59
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    const-string v1, "textColor"

    .line 60
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    const-string v1, "subTextColor"

    .line 61
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-static {v1, v4}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    const-string v1, "iconTint"

    .line 62
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconTint:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconTint:I

    const-string v1, "borderWidthPx"

    .line 63
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    const-string v1, "cornerRadiusPx"

    .line 64
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    const-string v1, "iconSizePx"

    .line 65
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    const-string v1, "titleSizePx"

    .line 66
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_df

    const-string v1, "titleSizePx"

    .line 67
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    float-to-double v3, v3

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v1, v3

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    goto :goto_f3

    :cond_df
    const-string v1, "fontSizePx"

    .line 68
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f3

    const-string v1, "fontSizePx"

    .line 69
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    float-to-double v3, v3

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v1, v3

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    :cond_f3
    :goto_f3
    const-string v1, "subtitleSizePx"

    .line 71
    iget v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subtitleSizePx:F

    float-to-double v3, v3

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v1, v3

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subtitleSizePx:F

    const-string v1, "textAlign"

    .line 72
    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const-string v1, "verticalAlign"

    .line 73
    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const-string v1, "fontFamily"

    .line 74
    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    const-string v1, "fontWeight"

    .line 75
    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    const-string v1, "fontItalic"

    .line 76
    iget-boolean v3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const-string v4, "opacity"

    .line 77
    iget v5, v0, Lcom/gen5w/launcher/model/WidgetStyle;->opacity:F

    float-to-double v5, v5

    invoke-virtual {p0, v4, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->opacity:F

    const-string v1, "bgBitmapAsset"

    const-string v3, ""

    .line 78
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    const-string v1, "bgAnimAsset"

    const-string v3, "animAsset"

    const-string v4, ""

    .line 79
    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    const/4 v1, 0x1

    const/16 v3, 0x1e

    const-string v4, "bgAnimFps"

    const-string v5, "animFps"

    .line 80
    iget v6, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const/16 v1, 0xe6

    const-string v3, "bgDimAlpha"

    .line 81
    iget v4, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgDimAlpha:I

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgDimAlpha:I

    const-string v1, "paddingPx"

    .line 82
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1a6

    const/4 v1, 0x4

    .line 84
    new-array v1, v1, [I

    fill-array-data v1, :array_1a8

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    .line 85
    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    invoke-static {p0, v1}, Lcom/gen5w/launcher/model/LayoutNode;->parseInsets(Ljava/lang/Object;[I)V

    :cond_1a6
    return-object v0

    nop

    :array_1a8
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public static parseColor(Ljava/lang/String;I)I
    .registers 4

    if-nez p0, :cond_3

    return p1

    .line 94
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    return p1

    :cond_e
    :try_start_e
    const-string v0, "#"

    .line 99
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 102
    :cond_27
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_2b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_2b} :catch_2c

    return p0

    :catch_2c
    return p1
.end method
