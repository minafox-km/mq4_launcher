.class Lcom/gen5w/launcher/svc/KmRoad$Hold$1;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad$Hold;->follow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 514
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 517
    :goto_0
    # invokes: Lcom/gen5w/launcher/svc/KmRoad$Hold;->more()Z
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->access$1000()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 519
    :try_start_6
    # invokes: Lcom/gen5w/launcher/svc/KmRoad$Hold;->listen()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->access$1100()V
    :try_end_9
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_9} :catch_1a

    .line 523
    :goto_9
    const/4 v0, -0x1

    # invokes: Lcom/gen5w/launcher/svc/KmRoad$Hold;->told(I)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->access$1200(I)V

    .line 524
    # getter for: Lcom/gen5w/launcher/svc/KmRoad$Hold;->GAPS:Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad$Hold;->access$1300()Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmRoad$Hold$Gaps;->silence()V

    .line 525
    const-wide/16 v0, 0xbb8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 520
    :catch_1a
    move-exception v0

    .line 521
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[road] hold: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_9

    .line 527
    :cond_34
    return-void
.end method
