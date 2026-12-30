.class final Lcom/gen5w/launcher/svc/KmCaller;
.super Ljava/lang/Object;
.source "KmCaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmCaller$Told;,
        Lcom/gen5w/launcher/svc/KmCaller$Find;,
        Lcom/gen5w/launcher/svc/KmCaller$Steps;
    }
.end annotation


# static fields
.field private static final LONGEST:J = 0x1b7740L

.field private static final NOTED:J = 0x4e20L

.field private static volatile process:Ljava/lang/Process;


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Process;
    .registers 1

    .prologue
    .line 15
    sget-object v0, Lcom/gen5w/launcher/svc/KmCaller;->process:Ljava/lang/Process;

    return-object v0
.end method

.method static declared-synchronized follow(Lcom/gen5w/launcher/svc/KmCaller$Told;)V
    .registers 11

    .prologue
    .line 39
    const-class v6, Lcom/gen5w/launcher/svc/KmCaller;

    monitor-enter v6

    :try_start_3
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCaller;->stop()V

    .line 40
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x190

    sub-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 41
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v8, 0x5dc

    sub-long/2addr v4, v8

    invoke-direct {v1, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_ad

    move-result-object v3

    .line 44
    :try_start_38
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "logcat"

    aput-object v5, v1, v4

    const/4 v4, 0x1

    const-string v5, "-v"

    aput-object v5, v1, v4

    const/4 v4, 0x2

    const-string v5, "time"

    aput-object v5, v1, v4

    const/4 v4, 0x3

    const-string v5, "-s"

    aput-object v5, v1, v4

    const/4 v4, 0x4

    const-string v5, "CarPlay_:D"

    aput-object v5, v1, v4

    const/4 v4, 0x5

    const-string v5, "KmName:V"

    aput-object v5, v1, v4

    const/4 v4, 0x6

    const-string v5, "Iap2Service:V"

    aput-object v5, v1, v4

    const/4 v4, 0x7

    const-string v5, "iAP2:V"

    aput-object v5, v1, v4

    invoke-direct {v0, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    :try_end_71
    .catch Ljava/lang/Throwable; {:try_start_38 .. :try_end_71} :catch_93
    .catchall {:try_start_38 .. :try_end_71} :catchall_ad

    move-result-object v4

    .line 49
    :try_start_72
    sput-object v4, Lcom/gen5w/launcher/svc/KmCaller;->process:Ljava/lang/Process;

    .line 50
    new-instance v0, Lcom/gen5w/launcher/svc/KmCaller$1;

    const-string v1, "km-caller"

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/svc/KmCaller$1;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Process;Lcom/gen5w/launcher/svc/KmCaller$Told;)V

    .line 88
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 89
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    new-instance v0, Lcom/gen5w/launcher/svc/KmCaller$2;

    const-string v1, "km-caller-end"

    invoke-direct {v0, v1, v4}, Lcom/gen5w/launcher/svc/KmCaller$2;-><init>(Ljava/lang/String;Ljava/lang/Process;)V

    .line 97
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 98
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_91
    .catchall {:try_start_72 .. :try_end_91} :catchall_ad

    .line 99
    :goto_91
    monitor-exit v6

    return-void

    .line 45
    :catch_93
    move-exception v0

    .line 46
    :try_start_94
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[caller] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_ac
    .catchall {:try_start_94 .. :try_end_ac} :catchall_ad

    goto :goto_91

    .line 39
    :catchall_ad
    move-exception v0

    monitor-exit v6

    throw v0
.end method

.method static screen(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/16 v2, 0x12

    const/4 v0, 0x0

    .line 103
    const-string v1, "setDisplay surfaceHolder"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "start DipoActivity"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_24

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_24

    const/4 v0, 0x1

    :cond_24
    return v0
.end method

.method static stop()V
    .registers 2

    .prologue
    .line 107
    sget-object v0, Lcom/gen5w/launcher/svc/KmCaller;->process:Ljava/lang/Process;

    .line 108
    const/4 v1, 0x0

    sput-object v1, Lcom/gen5w/launcher/svc/KmCaller;->process:Ljava/lang/Process;

    .line 109
    if-eqz v0, :cond_a

    .line 110
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 112
    :cond_a
    return-void
.end method

.method static time(Ljava/lang/String;)J
    .registers 6

    .prologue
    .line 31
    :try_start_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    .line 32
    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x12

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J
    :try_end_40
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_40} :catch_42

    move-result-wide v0

    .line 34
    :goto_41
    return-wide v0

    .line 33
    :catch_42
    move-exception v0

    .line 34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    goto :goto_41
.end method
