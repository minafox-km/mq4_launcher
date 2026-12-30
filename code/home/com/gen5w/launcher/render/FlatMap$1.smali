.class Lcom/gen5w/launcher/render/FlatMap$1;
.super Landroid/content/BroadcastReceiver;
.source "FlatMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FlatMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/FlatMap;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FlatMap;)V
    .registers 2

    .prologue
    .line 107
    iput-object p1, p0, Lcom/gen5w/launcher/render/FlatMap$1;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    .prologue
    .line 110
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 111
    if-nez v0, :cond_7

    .line 118
    :cond_6
    :goto_6
    return-void

    .line 112
    :cond_7
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmGuide;->trip(Landroid/os/Bundle;)V

    const-string v1, "com.hkmc.telematics.gis.extra.LAT"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-wide/high16 v2, 0x4040000000000000L    # 32.0

    const-wide v4, 0x4043c00000000000L    # 39.5

    invoke-static {v1, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/FlatMap;->degrees(Ljava/lang/Object;DD)D

    move-result-wide v2

    const-string v1, "com.hkmc.telematics.gis.extra.LON"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-wide v4, 0x405ec00000000000L    # 123.0

    const-wide v6, 0x4060900000000000L    # 132.5

    invoke-static {v1, v4, v5, v6, v7}, Lcom/gen5w/launcher/render/FlatMap;->degrees(Ljava/lang/Object;DD)D

    move-result-wide v4

    .line 113
    const-string v1, "com.hkmc.telematics.gis.extra.HEADING"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 114
    cmpl-double v1, v2, v2

    if-nez v1, :cond_6

    cmpl-double v1, v4, v4

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/gen5w/launcher/render/FlatMap$1;->this$0:Lcom/gen5w/launcher/render/FlatMap;

    instance-of v6, v0, Ljava/lang/Number;

    if-eqz v6, :cond_64

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v6

    :goto_46
    invoke-virtual/range {v1 .. v6}, Lcom/gen5w/launcher/render/FlatMap;->fix(DDF)V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_49} :catch_4a

    goto :goto_6

    .line 115
    :catch_4a
    move-exception v0

    .line 116
    const-string v1, "KmFlat"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "gps: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 114
    :cond_64
    const/high16 v6, 0x7fc00000    # Float.NaN

    goto :goto_46
.end method
