.class Lcom/gen5w/launcher/svc/KmCaller$1;
.super Ljava/lang/Thread;
.source "KmCaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmCaller;->follow(Lcom/gen5w/launcher/svc/KmCaller$Told;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$from:Ljava/lang/String;

.field final synthetic val$p:Ljava/lang/Process;

.field final synthetic val$since:Ljava/lang/String;

.field final synthetic val$to:Lcom/gen5w/launcher/svc/KmCaller$Told;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Process;Lcom/gen5w/launcher/svc/KmCaller$Told;)V
    .registers 6

    .prologue
    .line 50
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$from:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$since:Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$p:Ljava/lang/Process;

    iput-object p5, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$to:Lcom/gen5w/launcher/svc/KmCaller$Told;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .prologue
    .line 53
    new-instance v4, Lcom/gen5w/launcher/svc/KmCaller$Find;

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$from:Ljava/lang/String;

    invoke-direct {v4, v0}, Lcom/gen5w/launcher/svc/KmCaller$Find;-><init>(Ljava/lang/String;)V

    .line 54
    new-instance v5, Lcom/gen5w/launcher/svc/KmCaller$Steps;

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$since:Ljava/lang/String;

    invoke-direct {v5, v0}, Lcom/gen5w/launcher/svc/KmCaller$Steps;-><init>(Ljava/lang/String;)V

    .line 55
    const/4 v0, 0x0

    .line 56
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 58
    :try_start_13
    new-instance v8, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$p:Ljava/lang/Process;

    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v2, 0x2000

    invoke-direct {v8, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 59
    :cond_27
    :goto_27
    # getter for: Lcom/gen5w/launcher/svc/KmCaller;->process:Ljava/lang/Process;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCaller;->access$000()Ljava/lang/Process;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$p:Ljava/lang/Process;

    if-ne v1, v2, :cond_79

    invoke-virtual {v8}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_79

    .line 60
    if-nez v0, :cond_4d

    .line 61
    invoke-virtual {v5, v2}, Lcom/gen5w/launcher/svc/KmCaller$Steps;->line(Ljava/lang/String;)V

    .line 62
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    sub-long/2addr v10, v6

    const-wide/16 v12, 0x4e20

    cmp-long v1, v10, v12

    if-lez v1, :cond_4d

    .line 63
    const/4 v0, 0x1

    .line 64
    invoke-virtual {v4}, Lcom/gen5w/launcher/svc/KmCaller$Find;->end()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/gen5w/launcher/svc/KmCaller$Steps;->write(Ljava/lang/String;)V

    .line 67
    :cond_4d
    const-string v1, "HANDLER_MESSAGE_PHONE_DISPLAY"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5a

    .line 68
    const-wide/16 v10, 0x2bc

    invoke-static {v10, v11}, Lcom/gen5w/launcher/svc/KmPhone;->quiet(J)V

    .line 70
    :cond_5a
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$since:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/gen5w/launcher/svc/KmCaller;->screen(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    .line 71
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmCall;->line(Ljava/lang/String;)Z

    .line 73
    :cond_65
    iget-boolean v1, v4, Lcom/gen5w/launcher/svc/KmCaller$Find;->sure:Z

    if-eqz v1, :cond_a4

    const/4 v1, 0x0

    .line 74
    :goto_6a
    if-eqz v1, :cond_27

    .line 75
    iget-object v9, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$to:Lcom/gen5w/launcher/svc/KmCaller$Told;

    iget-boolean v3, v4, Lcom/gen5w/launcher/svc/KmCaller$Find;->sure:Z

    if-eqz v3, :cond_a9

    const-wide/16 v2, 0x0

    :goto_74
    invoke-interface {v9, v1, v2, v3}, Lcom/gen5w/launcher/svc/KmCaller$Told;->name(Ljava/lang/String;J)V
    :try_end_77
    .catch Ljava/lang/Throwable; {:try_start_13 .. :try_end_77} :catch_78

    goto :goto_27

    .line 78
    :catch_78
    move-exception v1

    .line 81
    :cond_79
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[caller] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v4}, Lcom/gen5w/launcher/svc/KmCaller$Find;->end()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 82
    if-nez v0, :cond_9e

    .line 83
    invoke-virtual {v4}, Lcom/gen5w/launcher/svc/KmCaller$Find;->end()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Lcom/gen5w/launcher/svc/KmCaller$Steps;->write(Ljava/lang/String;)V

    .line 85
    :cond_9e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$1;->val$p:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 86
    return-void

    .line 73
    :cond_a4
    :try_start_a4
    invoke-virtual {v4, v2}, Lcom/gen5w/launcher/svc/KmCaller$Find;->line(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6a

    .line 75
    :cond_a9
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmCaller;->time(Ljava/lang/String;)J
    :try_end_ac
    .catch Ljava/lang/Throwable; {:try_start_a4 .. :try_end_ac} :catch_78

    move-result-wide v2

    goto :goto_74
.end method
