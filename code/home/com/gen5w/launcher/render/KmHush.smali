.class public final Lcom/gen5w/launcher/render/KmHush;
.super Landroid/app/Activity;
.source "KmHush.java"


# static fields
.field private static volatile startedAt:J


# direct methods
.method public constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static pass(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 24
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/KmHush;->startedAt:J

    .line 25
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/gen5w/launcher/render/KmHush;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10810000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_17

    .line 30
    :goto_16
    return-void

    .line 26
    :catch_17
    move-exception v0

    .line 27
    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/gen5w/launcher/render/KmHush;->startedAt:J

    .line 28
    const-string v1, "KmHush"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_16
.end method

.method static passing()Z
    .registers 4

    .prologue
    .line 19
    sget-wide v0, Lcom/gen5w/launcher/render/KmHush;->startedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_17

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/render/KmHush;->startedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    const/4 v0, 0x1

    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .prologue
    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHush;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x18

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 36
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .prologue
    .line 47
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/KmHush;->startedAt:J

    .line 48
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 49
    return-void
.end method

.method protected onResume()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 40
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 41
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/KmHush;->finish()V

    .line 42
    invoke-virtual {p0, v0, v0}, Lcom/gen5w/launcher/render/KmHush;->overridePendingTransition(II)V

    .line 43
    return-void
.end method
