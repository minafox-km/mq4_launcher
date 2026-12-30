.class public final Lcom/gen5w/launcher/model/PanelSpec;
.super Lcom/gen5w/launcher/model/LayoutNode;
.source "PanelSpec.java"


# instance fields
.field public final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/model/LayoutNode;",
            ">;"
        }
    .end annotation
.end field

.field public columns:I

.field public gapPx:I

.field public layout:Ljava/lang/String;

.field public paddingPx:[I

.field public pageTitle:Ljava/lang/String;

.field public rows:I

.field public showDots:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 12
    invoke-direct {p0}, Lcom/gen5w/launcher/model/LayoutNode;-><init>()V

    const-string v0, "flex_col"

    .line 13
    iput-object v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->pageTitle:Ljava/lang/String;

    const/4 v0, 0x1

    .line 15
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->showDots:Z

    const/4 v0, 0x3

    .line 16
    iput v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->columns:I

    const/4 v0, 0x2

    .line 17
    iput v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->rows:I

    const/16 v0, 0x10

    .line 18
    iput v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->gapPx:I

    const/4 v0, 0x4

    .line 19
    new-array v0, v0, [I

    fill-array-data v0, :array_28

    iput-object v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    return-void

    :array_28
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/PanelSpec;
    .registers 6

    .line 23
    new-instance v0, Lcom/gen5w/launcher/model/PanelSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/PanelSpec;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    .line 27
    :cond_8
    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/model/PanelSpec;->parseCommon(Lorg/json/JSONObject;)V

    const-string v1, "layout"

    .line 28
    iget-object v2, v0, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    const-string v1, "pageTitle"

    const-string v2, "title"

    const-string v3, ""

    .line 29
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->pageTitle:Ljava/lang/String;

    const-string v1, "showDots"

    const/4 v2, 0x1

    .line 30
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->showDots:Z

    const-string v1, "columns"

    .line 31
    iget v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->columns:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->columns:I

    const-string v1, "rows"

    .line 32
    iget v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->rows:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->rows:I

    const-string v1, "gapPx"

    .line 33
    iget v2, v0, Lcom/gen5w/launcher/model/PanelSpec;->gapPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->gapPx:I

    const-string v1, "paddingPx"

    .line 34
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    iget-object v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/LayoutNode;->parseInsets(Ljava/lang/Object;[I)V

    const-string v1, "paddingPx"

    .line 35
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_80

    iget-object v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    if-eqz v1, :cond_80

    iget-object v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    if-eqz v1, :cond_80

    .line 36
    iget-object v1, v0, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    iget-object v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v4, 0x4

    invoke-static {v1, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_80
    const-string v1, "children"

    .line 39
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_cc

    .line 41
    :goto_88
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_cc

    .line 42
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_95

    goto :goto_c9

    :cond_95
    const-string v3, "type"

    const-string v4, ""

    .line 46
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "panel"

    .line 47
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c0

    const-string v3, "children"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c0

    const-string v3, "layout"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b6

    goto :goto_c0

    .line 50
    :cond_b6
    iget-object v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-static {v1}, Lcom/gen5w/launcher/model/WidgetSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/WidgetSpec;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c9

    .line 48
    :cond_c0
    :goto_c0
    iget-object v3, v0, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-static {v1}, Lcom/gen5w/launcher/model/PanelSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/PanelSpec;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_c9
    add-int/lit8 v2, v2, 0x1

    goto :goto_88

    :cond_cc
    return-object v0
.end method
