.class Lcom/gen5w/launcher/svc/KmFast$1;
.super Ljava/lang/Thread;
.source "KmFast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmFast;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$up:J


# direct methods
.method constructor <init>(Ljava/lang/String;J)V
    .registers 4

    .prologue
    .line 48
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmFast$1;->val$up:J

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 52
    :try_start_0
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmFast$1;->val$up:J

    const-wide/32 v2, 0x15f90

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    .line 53
    # invokes: Lcom/gen5w/launcher/svc/KmFast;->watch()V
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->access$000()V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_c} :catch_17

    .line 58
    :cond_c
    :goto_c
    const-string v0, "sys.km.bt_on"

    # invokes: Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->access$100(Ljava/lang/String;)V

    .line 59
    const-string v0, "sys.km.bt_phone"

    # invokes: Lcom/gen5w/launcher/svc/KmFast;->prop(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->access$100(Ljava/lang/String;)V

    .line 60
    return-void

    .line 55
    :catch_17
    move-exception v0

    .line 56
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[bt] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_c
.end method
