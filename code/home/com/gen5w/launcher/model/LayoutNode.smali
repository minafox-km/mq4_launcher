.class public abstract Lcom/gen5w/launcher/model/LayoutNode;
.super Ljava/lang/Object;
.source "LayoutNode.java"


# instance fields
.field public action:Lcom/gen5w/launcher/model/ActionSpec;

.field public animation:Lcom/gen5w/launcher/model/AnimationSpec;

.field public bounds:[F

.field public colSpan:I

.field public flexWeight:F

.field public height:I

.field public horizontalAlign:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field public indicator:Lcom/gen5w/launcher/model/IndicatorStyle;

.field public marginPx:[I

.field public rowSpan:I

.field public slot:Ljava/lang/String;

.field public style:Lcom/gen5w/launcher/model/WidgetStyle;

.field public verticalAlign:Ljava/lang/String;

.field public width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 11
    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    const-string v0, ""

    .line 13
    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->slot:Ljava/lang/String;

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    .line 16
    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    const/4 v0, 0x1

    .line 18
    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->colSpan:I

    .line 19
    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->rowSpan:I

    const-string v0, ""

    .line 21
    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    const-string v0, ""

    .line 22
    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    .line 23
    new-instance v0, Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/WidgetStyle;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    .line 25
    new-instance v0, Lcom/gen5w/launcher/model/AnimationSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/AnimationSpec;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    .line 26
    new-instance v0, Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ActionSpec;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->action:Lcom/gen5w/launcher/model/ActionSpec;

    return-void
.end method

.method public static parseInsets(Ljava/lang/Object;[I)V
    .registers 8

    if-eqz p1, :cond_5d

    .line 65
    array-length v0, p1

    const/4 v1, 0x4

    if-ge v0, v1, :cond_7

    goto :goto_5d

    .line 68
    :cond_7
    instance-of v0, p0, Ljava/lang/Number;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_22

    .line 69
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 70
    aput p0, p1, v2

    aput p0, p1, v3

    aput p0, p1, v4

    aput p0, p1, v5

    goto :goto_5c

    .line 71
    :cond_22
    instance-of v0, p0, Lorg/json/JSONArray;

    if-eqz v0, :cond_5c

    .line 72
    check-cast p0, Lorg/json/JSONArray;

    .line 73
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lt v0, v1, :cond_3e

    const/4 v0, 0x0

    :goto_2f
    if-ge v0, v1, :cond_5c

    .line 75
    invoke-virtual {p0, v0, v5}, Lorg/json/JSONArray;->optInt(II)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 77
    :cond_3e
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ne v0, v3, :cond_5c

    .line 78
    invoke-virtual {p0, v5, v5}, Lorg/json/JSONArray;->optInt(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 79
    invoke-virtual {p0, v4, v5}, Lorg/json/JSONArray;->optInt(II)I

    move-result p0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 80
    aput v0, p1, v3

    aput v0, p1, v5

    .line 81
    aput p0, p1, v2

    aput p0, p1, v4

    :cond_5c
    :goto_5c
    return-void

    :cond_5d
    :goto_5d
    return-void
.end method


# virtual methods
.method protected parseCommon(Lorg/json/JSONObject;)V
    .registers 11

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "id"

    .line 32
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    const-string v0, "bounds"

    .line 33
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-eqz v0, :cond_42

    .line 34
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt v3, v1, :cond_42

    .line 35
    new-array v3, v1, [F

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    .line 36
    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v7

    double-to-float v7, v7

    aput v7, v3, v4

    .line 37
    invoke-virtual {v0, v2, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v7

    double-to-float v4, v7

    aput v4, v3, v2

    const/4 v4, 0x2

    .line 38
    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v7

    double-to-float v7, v7

    aput v7, v3, v4

    const/4 v4, 0x3

    .line 39
    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v5

    double-to-float v0, v5

    aput v0, v3, v4

    iput-object v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    :cond_42
    const-string v0, "width"

    .line 42
    iget v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    const-string v0, "height"

    .line 43
    iget v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    const-string v0, "flexWeight"

    .line 44
    iget v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    float-to-double v3, v3

    invoke-virtual {p1, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float v0, v3

    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    const-string v0, "colSpan"

    .line 45
    iget v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->colSpan:I

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->colSpan:I

    const-string v0, "rowSpan"

    .line 46
    iget v3, p0, Lcom/gen5w/launcher/model/LayoutNode;->rowSpan:I

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->rowSpan:I

    const-string v0, "marginPx"

    .line 47
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_92

    .line 49
    new-array v1, v1, [I

    fill-array-data v1, :array_e4

    iput-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    .line 50
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/model/LayoutNode;->parseInsets(Ljava/lang/Object;[I)V

    :cond_92
    const-string v0, "horizontalAlign"

    .line 52
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    const-string v0, "verticalAlign"

    .line 53
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    const-string v0, "style"

    .line 54
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/model/WidgetStyle;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/WidgetStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const-string v0, "indicator"

    .line 55
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_c0

    .line 57
    invoke-static {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/IndicatorStyle;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->indicator:Lcom/gen5w/launcher/model/IndicatorStyle;

    :cond_c0
    const-string v0, "animation"

    .line 59
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/model/AnimationSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/AnimationSpec;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    const-string v0, "action"

    .line 60
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/model/ActionSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/ActionSpec;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->action:Lcom/gen5w/launcher/model/ActionSpec;

    const-string v0, "slot"

    const-string v1, ""

    .line 61
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/model/LayoutNode;->slot:Ljava/lang/String;

    return-void

    nop

    :array_e4
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method
