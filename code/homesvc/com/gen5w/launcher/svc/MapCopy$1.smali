.class Lcom/gen5w/launcher/svc/MapCopy$1;
.super Ljava/lang/Thread;
.source "MapCopy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/MapCopy;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 29
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .prologue
    .line 31
    const-wide/16 v0, 0x1f40

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 32
    const/4 v0, 0x0

    move v2, v0

    .line 34
    :goto_7
    :try_start_7
    invoke-static {}, Lcom/gen5w/launcher/svc/MapCopy;->once()Z
    :try_end_a
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_a} :catch_e

    move-result v0

    if-eqz v0, :cond_27

    return-void

    .line 35
    :catch_e
    move-exception v0

    .line 36
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[map] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 38
    :cond_27
    const/16 v0, 0xc8

    if-ge v2, v0, :cond_34

    const-wide/16 v0, 0x1388

    :goto_2d
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 32
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_7

    .line 38
    :cond_34
    const-wide/16 v0, 0x4e20

    goto :goto_2d
.end method
