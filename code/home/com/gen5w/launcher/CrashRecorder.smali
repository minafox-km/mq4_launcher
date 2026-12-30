.class final Lcom/gen5w/launcher/CrashRecorder;
.super Ljava/lang/Object;
.source "CrashRecorder.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field private final out:Ljava/io/File;

.field private final previous:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method private constructor <init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/gen5w/launcher/CrashRecorder;->out:Ljava/io/File;

    .line 23
    iput-object p2, p0, Lcom/gen5w/launcher/CrashRecorder;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method

.method static install(Landroid/content/Context;)V
    .registers 5

    .line 27
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 28
    instance-of v1, v0, Lcom/gen5w/launcher/CrashRecorder;

    if-eqz v1, :cond_9

    return-void

    .line 31
    :cond_9
    new-instance v1, Lcom/gen5w/launcher/CrashRecorder;

    new-instance v2, Ljava/io/File;

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "last_crash.txt"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/gen5w/launcher/CrashRecorder;-><init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 31
    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 9

    .line 38
    :try_start_0
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 39
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 40
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyy-MM-dd HH:mm:ss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " thread="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 40
    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 43
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 44
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/gen5w/launcher/CrashRecorder;->out:Ljava/io/File;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_45} :catch_61

    .line 46
    :try_start_45
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_52
    .catchall {:try_start_45 .. :try_end_52} :catchall_5c

    .line 48
    :try_start_52
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 50
    iget-object v0, p0, Lcom/gen5w/launcher/CrashRecorder;->out:Ljava/io/File;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v3}, Ljava/io/File;->setReadable(ZZ)Z

    goto :goto_61

    :catchall_5c
    move-exception v0

    .line 48
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 49
    throw v0
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_61} :catch_61

    .line 53
    :catch_61
    :goto_61
    iget-object v0, p0, Lcom/gen5w/launcher/CrashRecorder;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_6a

    .line 54
    iget-object v0, p0, Lcom/gen5w/launcher/CrashRecorder;->previous:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_6a
    return-void
.end method
