.class public final Lcom/gen5w/launcher/model/WidgetSpec;
.super Lcom/gen5w/launcher/model/LayoutNode;
.source "WidgetSpec.java"


# instance fields
.field public animIcon:Ljava/lang/String;

.field public animPlayKey:Ljava/lang/String;

.field public animSwitchCases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public animSwitchDefault:Ljava/lang/String;

.field public animSwitchKey:Ljava/lang/String;

.field public badgeText:Ljava/lang/String;

.field public bitmapAsset:Ljava/lang/String;

.field public icon:Ljava/lang/String;

.field public kind:Ljava/lang/String;

.field public liveEq:Z

.field public liveEqHighColor:I

.field public liveEqLowColor:I

.field public marquee:Z

.field public maxLines:I

.field public maxValue:Ljava/lang/Double;

.field public minValue:Ljava/lang/Double;

.field public orientation:Ljava/lang/String;

.field public scaleType:Ljava/lang/String;

.field public showText:Z

.field public subtitle:Ljava/lang/String;

.field public telemetryKey:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public unit:Ljava/lang/String;

.field public wrapText:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 9
    invoke-direct {p0}, Lcom/gen5w/launcher/model/LayoutNode;-><init>()V

    const-string v0, "tile"

    .line 10
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    const-string v0, ""

    .line 11
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    const-string v0, ""

    .line 12
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    const-string v0, ""

    .line 13
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->icon:Ljava/lang/String;

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->bitmapAsset:Ljava/lang/String;

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->animPlayKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEq:Z

    const v1, -0xc74208

    .line 24
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqLowColor:I

    const v1, -0x440dc

    .line 25
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqHighColor:I

    const-string v1, ""

    .line 26
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchKey:Ljava/lang/String;

    const-string v1, ""

    .line 27
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchDefault:Ljava/lang/String;

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchCases:Ljava/util/Map;

    const-string v1, ""

    .line 29
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    const-string v1, ""

    .line 30
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    const-string v1, ""

    .line 31
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    const-string v1, "horizontal"

    .line 34
    iput-object v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->orientation:Ljava/lang/String;

    .line 35
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->showText:Z

    .line 36
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->wrapText:Z

    const/4 v1, 0x1

    .line 37
    iput v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;->maxLines:I

    .line 39
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->marquee:Z

    const-string v0, "fit"

    .line 40
    iput-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/WidgetSpec;
    .registers 11

    .line 43
    new-instance v0, Lcom/gen5w/launcher/model/WidgetSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/WidgetSpec;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 47
    :cond_8
    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/model/WidgetSpec;->parseCommon(Lorg/json/JSONObject;)V

    const-string v1, "kind"

    const-string v2, "type"

    .line 48
    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    const-string v1, "title"

    const-string v2, ""

    .line 49
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    const-string v1, "subtitle"

    const-string v2, ""

    .line 50
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    const-string v1, "icon"

    const-string v2, ""

    .line 51
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->icon:Ljava/lang/String;

    const-string v1, "bitmapAsset"

    const-string v2, ""

    .line 52
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->bitmapAsset:Ljava/lang/String;

    const-string v1, "animIcon"

    const-string v2, ""

    .line 53
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    const-string v1, "animPlayKey"

    const-string v2, ""

    .line 54
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animPlayKey:Ljava/lang/String;

    const-string v1, "liveEq"

    .line 55
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_7f

    .line 57
    iput-boolean v2, v0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEq:Z

    const-string v3, "lowColor"

    const/4 v4, 0x0

    .line 58
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v5, v0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqLowColor:I

    invoke-static {v3, v5}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqLowColor:I

    const-string v3, "highColor"

    .line 59
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqHighColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqHighColor:I

    :cond_7f
    const-string v1, "animSwitch"

    .line 61
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_f1

    const-string v4, "key"

    const-string v5, ""

    .line 63
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchKey:Ljava/lang/String;

    const-string v4, "default"

    const-string v5, ""

    .line 64
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchDefault:Ljava/lang/String;

    const-string v4, "cases"

    .line 65
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_e5

    const/4 v4, 0x0

    .line 67
    :goto_a5
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_e5

    .line 68
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_e2

    const-string v6, "when"

    const-string v7, ""

    .line 69
    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_e2

    const-string v6, "asset"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_e2

    .line 70
    iget-object v6, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchCases:Ljava/util/Map;

    const-string v7, "when"

    const-string v8, ""

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "asset"

    const-string v9, ""

    invoke-virtual {v5, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e2
    add-int/lit8 v4, v4, 0x1

    goto :goto_a5

    .line 74
    :cond_e5
    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f1

    .line 75
    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchDefault:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    :cond_f1
    const-string v1, "badgeText"

    const-string v4, ""

    .line 78
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    const-string v1, "telemetryKey"

    const-string v4, ""

    .line 79
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    const-string v1, "unit"

    const-string v4, ""

    .line 80
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    const-string v1, "minValue"

    .line 81
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12d

    const-string v1, "minValue"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12d

    const-string v1, "minValue"

    const-wide/16 v4, 0x0

    .line 82
    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->minValue:Ljava/lang/Double;

    :cond_12d
    const-string v1, "maxValue"

    .line 84
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14b

    const-string v1, "maxValue"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14b

    const-string v1, "maxValue"

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    .line 85
    invoke-virtual {p0, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->maxValue:Ljava/lang/Double;

    :cond_14b
    const-string v1, "orientation"

    .line 87
    iget-object v4, v0, Lcom/gen5w/launcher/model/WidgetSpec;->orientation:Ljava/lang/String;

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->orientation:Ljava/lang/String;

    const-string v1, "showText"

    .line 88
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->showText:Z

    const-string v1, "wrapText"

    .line 89
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->wrapText:Z

    const-string v1, "maxLines"

    .line 90
    iget-boolean v4, v0, Lcom/gen5w/launcher/model/WidgetSpec;->wrapText:Z

    if-eqz v4, :cond_16d

    const/4 v4, 0x4

    goto :goto_16e

    :cond_16d
    const/4 v4, 0x1

    :goto_16e
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->maxLines:I

    const-string v1, "marquee"

    .line 91
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->marquee:Z

    const-string v1, "scaleType"

    .line 92
    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    return-object v0
.end method
