.class Lcom/gen5w/launcher/svc/DriveModeTail$1;
.super Ljava/lang/Object;
.source "DriveModeTail.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/DriveModeTail;->ensureStarted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 42
    :goto_2
    const/4 v0, 0x0

    .line 44
    :try_start_3
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "logcat"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "-v"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "brief"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string v6, "-s"

    aput-object v6, v4, v5

    const/4 v5, 0x4

    const-string v6, "SystemService:D"

    aput-object v6, v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 45
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "UTF-8"

    invoke-direct {v1, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 47
    :cond_37
    :goto_37
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_83

    .line 48
    const-string v5, "SYS_DRIVE_MODE_DATA_M_RESP:"

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 49
    if-ltz v5, :cond_37

    .line 50
    const-string v6, "SYS_DRIVE_MODE_DATA_M_RESP:"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v5, v6

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/DriveModeTail;->parseThirdByte(Ljava/lang/String;)I

    move-result v5

    .line 51
    if-lez v5, :cond_37

    .line 52
    # getter for: Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode:I
    invoke-static {}, Lcom/gen5w/launcher/svc/DriveModeTail;->access$000()I

    move-result v1

    if-eq v5, v1, :cond_81

    move v1, v2

    .line 53
    :goto_5d
    # setter for: Lcom/gen5w/launcher/svc/DriveModeTail;->lastCode:I
    invoke-static {v5}, Lcom/gen5w/launcher/svc/DriveModeTail;->access$002(I)I

    .line 54
    const/4 v6, 0x1

    # setter for: Lcom/gen5w/launcher/svc/DriveModeTail;->live:Z
    invoke-static {v6}, Lcom/gen5w/launcher/svc/DriveModeTail;->access$102(Z)Z

    .line 55
    # operator++ for: Lcom/gen5w/launcher/svc/DriveModeTail;->seq:J
    invoke-static {}, Lcom/gen5w/launcher/svc/DriveModeTail;->access$208()J

    .line 56
    if-eqz v1, :cond_37

    invoke-static {v5}, Lcom/gen5w/launcher/svc/DriveModeTail;->name(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_37

    # invokes: Lcom/gen5w/launcher/svc/DriveModeTail;->save(I)V
    invoke-static {v5}, Lcom/gen5w/launcher/svc/DriveModeTail;->access$300(I)V
    :try_end_72
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_72} :catch_73
    .catchall {:try_start_3 .. :try_end_72} :catchall_89

    goto :goto_37

    .line 59
    :catch_73
    move-exception v1

    .line 61
    if-eqz v0, :cond_79

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 64
    :cond_79
    :goto_79
    const-wide/16 v0, 0x1388

    :try_start_7b
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7e
    .catch Ljava/lang/InterruptedException; {:try_start_7b .. :try_end_7e} :catch_7f

    goto :goto_2

    .line 65
    :catch_7f
    move-exception v0

    .line 66
    return-void

    :cond_81
    move v1, v3

    .line 52
    goto :goto_5d

    .line 61
    :cond_83
    if-eqz v0, :cond_79

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    goto :goto_79

    :catchall_89
    move-exception v1

    if-eqz v0, :cond_8f

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    .line 62
    :cond_8f
    throw v1
.end method
