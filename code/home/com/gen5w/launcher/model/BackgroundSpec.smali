.class public final Lcom/gen5w/launcher/model/BackgroundSpec;
.super Ljava/lang/Object;
.source "BackgroundSpec.java"


# instance fields
.field public accentColor:I

.field public bitmapAsset:Ljava/lang/String;

.field public dimColor:I

.field public fps:I

.field public framesDir:Ljava/lang/String;

.field public gifAsset:Ljava/lang/String;

.field public primaryColor:I

.field public secondaryAccentColor:I

.field public secondaryColor:I

.field public speed:F

.field public type:Ljava/lang/String;

.field public videoAsset:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "animated_aurora"

    .line 9
    iput-object v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    const v0, -0xf8f3ec

    .line 10
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    const v0, -0xf0dfc8

    .line 11
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryColor:I

    const v0, -0xe19462

    .line 12
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    const v0, -0xe9b19d

    .line 13
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryAccentColor:I

    const v0, 0x48060b12

    .line 14
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->gifAsset:Ljava/lang/String;

    const-string v0, ""

    .line 18
    iput-object v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->videoAsset:Ljava/lang/String;

    const/16 v0, 0x10

    .line 19
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->fps:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 20
    iput v0, p0, Lcom/gen5w/launcher/model/BackgroundSpec;->speed:F

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/BackgroundSpec;
    .registers 6

    .line 23
    new-instance v0, Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/BackgroundSpec;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "type"

    .line 27
    iget-object v2, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    const-string v1, "primaryColor"

    const/4 v2, 0x0

    .line 28
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->primaryColor:I

    const-string v1, "secondaryColor"

    .line 29
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryColor:I

    const-string v1, "accentColor"

    .line 30
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->accentColor:I

    const-string v1, "secondaryAccentColor"

    .line 31
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryAccentColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->secondaryAccentColor:I

    const-string v1, "dimColor"

    .line 32
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    invoke-static {v1, v2}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    const-string v1, "bitmapAsset"

    const-string v2, "posterAsset"

    const-string v3, ""

    .line 33
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    const-string v1, "framesDir"

    const-string v2, "animAsset"

    const-string v3, ""

    .line 34
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    const-string v1, "gifAsset"

    const-string v2, ""

    .line 35
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->gifAsset:Ljava/lang/String;

    const-string v1, "videoAsset"

    const-string v2, ""

    .line 36
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->videoAsset:Ljava/lang/String;

    const/4 v1, 0x1

    const/16 v2, 0x1e

    const-string v3, "fps"

    .line 37
    iget v4, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->fps:I

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->fps:I

    const-string v1, "speed"

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    .line 38
    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float p0, v1

    iput p0, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->speed:F

    return-object v0
.end method
