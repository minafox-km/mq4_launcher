.class public final Lcom/gen5w/launcher/model/AnimationSpec;
.super Ljava/lang/Object;
.source "AnimationSpec.java"


# instance fields
.field public enterDelayMs:I

.field public enterDurationMs:I

.field public idleEffect:Ljava/lang/String;

.field public idleIntensity:F

.field public idleSpeed:F

.field public pressScale:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3f75c28f    # 0.96f

    .line 9
    iput v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDelayMs:I

    const/16 v0, 0xf0

    .line 11
    iput v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDurationMs:I

    const-string v0, "none"

    .line 12
    iput-object v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 13
    iput v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->idleSpeed:F

    .line 14
    iput v0, p0, Lcom/gen5w/launcher/model/AnimationSpec;->idleIntensity:F

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/gen5w/launcher/model/AnimationSpec;
    .registers 9

    .line 17
    new-instance v0, Lcom/gen5w/launcher/model/AnimationSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/AnimationSpec;-><init>()V

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    const-string v1, "pressScale"

    .line 21
    iget v2, v0, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    float-to-double v2, v2

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/gen5w/launcher/model/AnimationSpec;->pressScale:F

    const-string v1, "enterDelayMs"

    .line 22
    iget v2, v0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDelayMs:I

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDelayMs:I

    const-string v1, "enterDurationMs"

    .line 23
    iget v3, v0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDurationMs:I

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/model/AnimationSpec;->enterDurationMs:I

    const-string v1, "idleEffect"

    .line 24
    iget-object v2, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    const-wide v1, 0x3fc999999999999aL    # 0.2

    const-wide/high16 v3, 0x4010000000000000L    # 4.0

    const-string v5, "idleSpeed"

    .line 25
    iget v6, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleSpeed:F

    float-to-double v6, v6

    invoke-virtual {p0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleSpeed:F

    const-wide v1, 0x3fb999999999999aL    # 0.1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    const-string v5, "idleIntensity"

    .line 26
    iget v6, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleIntensity:F

    float-to-double v6, v6

    invoke-virtual {p0, v5, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-float p0, v1

    iput p0, v0, Lcom/gen5w/launcher/model/AnimationSpec;->idleIntensity:F

    return-object v0
.end method
