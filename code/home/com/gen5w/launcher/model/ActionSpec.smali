.class public final Lcom/gen5w/launcher/model/ActionSpec;
.super Ljava/lang/Object;
.source "ActionSpec.java"


# instance fields
.field public actionName:Ljava/lang/String;

.field public cls:Ljava/lang/String;

.field public cmd:Ljava/lang/String;

.field public extraIntKey:Ljava/lang/String;

.field public extraIntValue:I

.field public extraKey:Ljava/lang/String;

.field public extraType:Ljava/lang/String;

.field public extraVal:Ljava/lang/String;

.field public fallbackCls:Ljava/lang/String;

.field public fallbackPkg:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "none"

    .line 9
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    const-string v0, ""

    .line 10
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    const-string v0, ""

    .line 11
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    const-string v0, ""

    .line 12
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    const-string v0, ""

    .line 13
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntValue:I

    const-string v0, ""

    .line 15
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->extraKey:Ljava/lang/String;

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->extraType:Ljava/lang/String;

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    const-string v0, ""

    .line 18
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->fallbackPkg:Ljava/lang/String;

    const-string v0, ""

    .line 19
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->fallbackCls:Ljava/lang/String;

    const-string v0, ""

    .line 20
    iput-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/ActionSpec;
    .registers 7

    .line 23
    new-instance v0, Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/ActionSpec;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "type"

    .line 27
    iget-object v2, v0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    const-string v1, "package"

    const-string v2, "pkg"

    const-string v3, ""

    .line 28
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->pkg:Ljava/lang/String;

    const-string v1, "class"

    const-string v2, "cls"

    const-string v3, ""

    .line 29
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->cls:Ljava/lang/String;

    const-string v1, "intentAction"

    const-string v2, "action"

    const-string v3, ""

    .line 30
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->actionName:Ljava/lang/String;

    const-string v1, "extraIntKey"

    const-string v2, ""

    .line 31
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntKey:Ljava/lang/String;

    const-string v1, "extraIntValue"

    const/4 v2, 0x0

    .line 32
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntValue:I

    const-string v1, "extraKey"

    .line 33
    iget-object v2, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntKey:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraKey:Ljava/lang/String;

    const-string v1, "extraType"

    .line 34
    iget-object v2, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntKey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6c

    const-string v2, ""

    goto :goto_6e

    :cond_6c
    const-string v2, "int"

    :goto_6e
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraType:Ljava/lang/String;

    const-string v1, "extraVal"

    .line 35
    iget-object v2, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntKey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_81

    const-string v2, ""

    goto :goto_87

    :cond_81
    iget v2, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraIntValue:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_87
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->extraVal:Ljava/lang/String;

    const-string v1, "fallbackPackage"

    const-string v2, ""

    .line 36
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->fallbackPkg:Ljava/lang/String;

    const-string v1, "fallbackClass"

    const-string v2, ""

    .line 37
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/ActionSpec;->fallbackCls:Ljava/lang/String;

    const-string v1, "cmd"

    const-string v2, "preset"

    const-string v3, "page"

    const-string v4, "tab"

    const-string v5, ""

    .line 38
    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/model/ActionSpec;->cmd:Ljava/lang/String;

    return-object v0
.end method
