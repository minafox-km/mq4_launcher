.class Lcom/gen5w/launcher/render/KmWeather$6;
.super Ljava/lang/Object;
.source "KmWeather.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmWeather;->start(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 294
    :try_start_0
    # getter for: Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->access$700()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.hkmc.intent.action.request_weather_from_navi"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_e} :catch_2f

    .line 296
    :goto_e
    # getter for: Lcom/gen5w/launcher/render/KmWeather;->tempAt:J
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->access$800()J

    move-result-wide v0

    # getter for: Lcom/gen5w/launcher/render/KmWeather;->briefAt:J
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->access$900()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    # invokes: Lcom/gen5w/launcher/render/KmWeather;->fresh(JJ)Z
    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/KmWeather;->access$1000(JJ)Z

    move-result v0

    .line 297
    # getter for: Lcom/gen5w/launcher/render/KmWeather;->main:Landroid/os/Handler;
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->access$200()Landroid/os/Handler;

    move-result-object v2

    if-eqz v0, :cond_49

    const-wide/32 v0, 0x124f80

    :goto_2b
    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 298
    return-void

    .line 294
    :catch_2f
    move-exception v0

    const-string v1, "KmWeather"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e

    .line 297
    :cond_49
    const-wide/32 v0, 0xea60

    goto :goto_2b
.end method
