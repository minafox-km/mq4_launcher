.class public final Lcom/gen5w/launcher/model/ThemePack;
.super Ljava/lang/Object;
.source "ThemePack.java"


# instance fields
.field public author:Ljava/lang/String;

.field public background:Lcom/gen5w/launcher/model/BackgroundSpec;

.field public baseDir:Ljava/lang/String;

.field public description:Ljava/lang/String;

.field public driveModePalettes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public formatVersion:I

.field public id:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public paletteAccents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public paletteCount:I

.field public paletteIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public paletteIndex:I

.field public paletteName:Ljava/lang/String;

.field public referenceHeight:I

.field public referenceWidth:I

.field public root:Lcom/gen5w/launcher/model/PanelSpec;

.field public shortcutAssigned:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public shortcutOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/model/ShortcutSlots$Option;",
            ">;"
        }
    .end annotation
.end field

.field public shortcutSlotIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sourceLabel:Ljava/lang/String;

.field public tokens:Lcom/gen5w/launcher/model/ThemeTokens;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 10
    iput v0, p0, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    const-string v0, "default"

    .line 11
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    const-string v0, "Gen5W Default EV"

    .line 12
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    const-string v0, "Gen5WLauncher"

    .line 13
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    const-string v0, "0.2.0"

    .line 14
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    const-string v0, "assets"

    .line 16
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->baseDir:Ljava/lang/String;

    const/16 v0, 0x780

    .line 18
    iput v0, p0, Lcom/gen5w/launcher/model/ThemePack;->referenceWidth:I

    const/16 v0, 0x2d0

    .line 19
    iput v0, p0, Lcom/gen5w/launcher/model/ThemePack;->referenceHeight:I

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/gen5w/launcher/model/ThemePack;->paletteCount:I

    .line 22
    iput v0, p0, Lcom/gen5w/launcher/model/ThemePack;->paletteIndex:I

    const-string v0, ""

    .line 23
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->paletteName:Ljava/lang/String;

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->paletteIds:Ljava/util/List;

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->paletteAccents:Ljava/util/List;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->driveModePalettes:Ljava/util/Map;

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->shortcutSlotIds:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->shortcutAssigned:Ljava/util/Map;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->shortcutOptions:Ljava/util/List;

    .line 32
    new-instance v0, Lcom/gen5w/launcher/model/ThemeTokens;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ThemeTokens;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    .line 33
    new-instance v0, Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/BackgroundSpec;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    .line 34
    new-instance v0, Lcom/gen5w/launcher/model/PanelSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/PanelSpec;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    return-void
.end method

.method public static fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 37
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 38
    new-instance v1, Lcom/gen5w/launcher/model/ThemePack;

    invoke-direct {v1}, Lcom/gen5w/launcher/model/ThemePack;-><init>()V

    .line 39
    invoke-static {v0}, Lcom/gen5w/launcher/model/ThemePalettes;->palettesOf(Lorg/json/JSONObject;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_c5

    const-string v4, "id"

    const-string v5, ""

    .line 41
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-static {v4, v5}, Lcom/gen5w/launcher/model/ThemePalettes;->selectedIndex(Ljava/lang/String;I)I

    move-result v4

    .line 42
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_48

    .line 44
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {p0, v5}, Lcom/gen5w/launcher/model/ThemePalettes;->expand(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 45
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    iput p0, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteCount:I

    .line 46
    iput v4, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteIndex:I

    const-string p0, "name"

    const-string v4, "id"

    const-string v6, ""

    .line 47
    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteName:Ljava/lang/String;

    :cond_48
    const/4 p0, 0x0

    .line 49
    :goto_49
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge p0, v4, :cond_84

    .line 50
    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_57

    const/4 v5, 0x0

    goto :goto_5d

    :cond_57
    const-string v5, "colors"

    .line 51
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 52
    :goto_5d
    iget-object v6, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteIds:Ljava/util/List;

    if-nez v4, :cond_64

    const-string v4, ""

    goto :goto_6c

    :cond_64
    const-string v7, "id"

    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_6c
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->paletteAccents:Ljava/util/List;

    if-nez v5, :cond_76

    const-string v5, ""

    goto :goto_7e

    :cond_76
    const-string v6, "accent"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_7e
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p0, p0, 0x1

    goto :goto_49

    :cond_84
    const-string p0, "driveModePalettes"

    .line 55
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_c5

    const/4 v2, 0x0

    .line 57
    :goto_8d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_c5

    .line 58
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_c2

    const-string v5, "mode"

    const-string v6, ""

    .line 59
    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c2

    .line 60
    iget-object v5, v1, Lcom/gen5w/launcher/model/ThemePack;->driveModePalettes:Ljava/util/Map;

    const-string v6, "mode"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "palette"

    const-string v8, ""

    .line 61
    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 60
    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c2
    add-int/lit8 v2, v2, 0x1

    goto :goto_8d

    :cond_c5
    const-string p0, "shortcutCatalog"

    .line 66
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_e2

    .line 67
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "id"

    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2, v1}, Lcom/gen5w/launcher/model/ShortcutSlots;->expand(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Lcom/gen5w/launcher/model/ThemePack;)Ljava/lang/String;

    move-result-object p0

    .line 68
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    :cond_e2
    const-string p0, "formatVersion"

    const/4 v2, 0x1

    .line 70
    invoke-virtual {v0, p0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v1, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    const-string p0, "id"

    .line 71
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    const-string p0, "name"

    .line 72
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    const-string p0, "author"

    .line 73
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    const-string p0, "version"

    .line 74
    iget-object v4, v1, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    const-string p0, "description"

    const-string v4, ""

    .line 75
    invoke-virtual {v0, p0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    .line 76
    iput-object p1, v1, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    if-nez p2, :cond_123

    const-string p2, ""

    .line 77
    :cond_123
    iput-object p2, v1, Lcom/gen5w/launcher/model/ThemePack;->baseDir:Ljava/lang/String;

    const/16 p0, 0x140

    const-string p1, "referenceWidth"

    const/16 p2, 0x780

    .line 78
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v1, Lcom/gen5w/launcher/model/ThemePack;->referenceWidth:I

    const/16 p0, 0xf0

    const-string p1, "referenceHeight"

    const/16 p2, 0x2d0

    .line 79
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v1, Lcom/gen5w/launcher/model/ThemePack;->referenceHeight:I

    const-string p0, "tokens"

    .line 80
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/model/ThemeTokens;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/ThemeTokens;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    const-string p0, "background"

    .line 81
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/model/BackgroundSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/BackgroundSpec;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    const-string p0, "root"

    .line 83
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_16c

    .line 85
    invoke-static {p0}, Lcom/gen5w/launcher/model/PanelSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/PanelSpec;

    move-result-object p0

    iput-object p0, v1, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    goto :goto_1a7

    :cond_16c
    const-string p0, "pages"

    .line 86
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1a8

    const-string p0, "pages"

    .line 88
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 89
    new-instance p1, Lcom/gen5w/launcher/model/PanelSpec;

    invoke-direct {p1}, Lcom/gen5w/launcher/model/PanelSpec;-><init>()V

    const-string p2, "root_pager"

    .line 90
    iput-object p2, p1, Lcom/gen5w/launcher/model/PanelSpec;->id:Ljava/lang/String;

    const-string p2, "pager"

    .line 91
    iput-object p2, p1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    .line 92
    iget-object p2, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iput-boolean v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz p0, :cond_1a5

    .line 94
    :goto_18d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v3, p2, :cond_1a5

    .line 95
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_1a2

    .line 97
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-static {p2}, Lcom/gen5w/launcher/model/PanelSpec;->fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/PanelSpec;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1a2
    add-int/lit8 v3, v3, 0x1

    goto :goto_18d

    .line 101
    :cond_1a5
    iput-object p1, v1, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    :goto_1a7
    return-object v1

    .line 103
    :cond_1a8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ThemePack missing root panel or pages"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
