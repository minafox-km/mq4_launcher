.class public final Lcom/gen5w/launcher/model/ThemeTokens;
.super Ljava/lang/Object;
.source "ThemeTokens.java"


# instance fields
.field public accentColor:I

.field public cornerRadiusPx:I

.field public dangerColor:I

.field public okColor:I

.field public showSystemBar:Z

.field public soundMode:Ljava/lang/String;

.field public speedUnit:Ljava/lang/String;

.field public tempUnit:Ljava/lang/String;

.field public warnColor:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->showSystemBar:Z

    const-string v0, "system"

    .line 10
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->soundMode:Ljava/lang/String;

    const-string v0, "kmh"

    .line 11
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->speedUnit:Ljava/lang/String;

    const-string v0, "F"

    .line 12
    iput-object v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->tempUnit:Ljava/lang/String;

    const/16 v0, 0x14

    .line 13
    iput v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->cornerRadiusPx:I

    const v0, -0xc74208

    .line 14
    iput v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    const v0, -0x10bbbc

    .line 15
    iput v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->dangerColor:I

    const v0, -0xef467f

    .line 16
    iput v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->okColor:I

    const v0, -0xa61f5

    .line 17
    iput v0, p0, Lcom/gen5w/launcher/model/ThemeTokens;->warnColor:I

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/ThemeTokens;
    .registers 5

    .line 20
    new-instance v0, Lcom/gen5w/launcher/model/ThemeTokens;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ThemeTokens;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "showSystemBar"

    .line 24
    iget-boolean v2, v0, Lcom/gen5w/launcher/model/ThemeTokens;->showSystemBar:Z

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->showSystemBar:Z

    const-string v1, "soundMode"

    .line 25
    iget-object v2, v0, Lcom/gen5w/launcher/model/ThemeTokens;->soundMode:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->soundMode:Ljava/lang/String;

    const-string v1, "speedUnit"

    .line 26
    iget-object v2, v0, Lcom/gen5w/launcher/model/ThemeTokens;->speedUnit:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->speedUnit:Ljava/lang/String;

    const-string v1, "tempUnit"

    .line 27
    iget-object v2, v0, Lcom/gen5w/launcher/model/ThemeTokens;->tempUnit:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->tempUnit:Ljava/lang/String;

    const-string v1, "cornerRadiusPx"

    .line 28
    iget v2, v0, Lcom/gen5w/launcher/model/ThemeTokens;->cornerRadiusPx:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->cornerRadiusPx:I

    const-string v1, "accentColor"

    const/4 v2, 0x0

    .line 29
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    const-string v1, "dangerColor"

    .line 30
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/ThemeTokens;->dangerColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->dangerColor:I

    const-string v1, "okColor"

    .line 31
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lcom/gen5w/launcher/model/ThemeTokens;->okColor:I

    invoke-static {v1, v3}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->okColor:I

    const-string v1, "warnColor"

    .line 32
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iget v1, v0, Lcom/gen5w/launcher/model/ThemeTokens;->warnColor:I

    invoke-static {p0, v1}, Lcom/gen5w/launcher/model/WidgetStyle;->parseColor(Ljava/lang/String;I)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/model/ThemeTokens;->warnColor:I

    return-object v0
.end method
