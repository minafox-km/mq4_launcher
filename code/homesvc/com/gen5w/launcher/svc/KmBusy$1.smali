.class Lcom/gen5w/launcher/svc/KmBusy$1;
.super Ljava/lang/Thread;
.source "KmBusy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmBusy;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 70
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    .line 73
    new-instance v2, Lcom/gen5w/launcher/svc/KmBusy;

    const-string v0, "/proc"

    new-instance v1, Lcom/gen5w/launcher/svc/KmBusy$1$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/svc/KmBusy$1$1;-><init>(Lcom/gen5w/launcher/svc/KmBusy$1;)V

    invoke-direct {v2, v0, v1}, Lcom/gen5w/launcher/svc/KmBusy;-><init>(Ljava/lang/String;Lcom/gen5w/launcher/svc/KmBusy$Behind;)V

    .line 79
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/svc/KmBusy$1$2;

    const-string v3, "km-busy-back"

    invoke-direct {v1, p0, v3, v2}, Lcom/gen5w/launcher/svc/KmBusy$1$2;-><init>(Lcom/gen5w/launcher/svc/KmBusy$1;Ljava/lang/String;Lcom/gen5w/launcher/svc/KmBusy;)V

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    .line 86
    :goto_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 87
    const-wide/32 v4, 0x94ed0

    cmp-long v0, v0, v4

    if-gez v0, :cond_4c

    const-wide/16 v0, 0x2710

    :goto_27
    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 89
    :try_start_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Lcom/gen5w/launcher/svc/KmBusy;->look(J)V
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_31} :catch_32

    goto :goto_1a

    .line 90
    :catch_32
    move-exception v0

    .line 91
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[busy] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1a

    .line 87
    :cond_4c
    const-wide/32 v0, 0xea60

    goto :goto_27
.end method
