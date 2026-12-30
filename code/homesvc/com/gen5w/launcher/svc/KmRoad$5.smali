.class Lcom/gen5w/launcher/svc/KmRoad$5;
.super Ljava/lang/Thread;
.source "KmRoad.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmRoad;->ask(Landroid/os/IBinder;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/os/IBinder;)V
    .registers 3

    .prologue
    .line 324
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmRoad$5;->val$b:Landroid/os/IBinder;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v5, 0x0

    .line 328
    :try_start_1
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_46
    .catchall {:try_start_1 .. :try_end_4} :catchall_68

    move-result-object v1

    .line 330
    :try_start_5
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmRoad$5;->val$b:Landroid/os/IBinder;

    const/4 v2, 0x1

    aget-object v2, v1, v2

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/os/IBinder;->dumpAsync(Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_3e

    .line 332
    const/4 v0, 0x1

    :try_start_15
    aget-object v0, v1, v0

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 334
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    new-instance v3, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;

    const/4 v4, 0x0

    aget-object v1, v1, v4

    invoke-direct {v3, v1}, Landroid/os/ParcelFileDescriptor$AutoCloseInputStream;-><init>(Landroid/os/ParcelFileDescriptor;)V

    const-string v1, "UTF-8"

    invoke-direct {v0, v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v1, 0x2000

    invoke-direct {v2, v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_30} :catch_46
    .catchall {:try_start_15 .. :try_end_30} :catchall_68

    .line 336
    :try_start_30
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmRoad;->pick(Ljava/io/BufferedReader;)Ljava/lang/String;

    move-result-object v0

    # setter for: Lcom/gen5w/launcher/svc/KmRoad;->dump:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->access$802(Ljava/lang/String;)Ljava/lang/String;
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_63

    .line 338
    :try_start_37
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_37 .. :try_end_3a} :catch_46
    .catchall {:try_start_37 .. :try_end_3a} :catchall_68

    .line 343
    # setter for: Lcom/gen5w/launcher/svc/KmRoad;->asking:Z
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad;->access$902(Z)Z

    .line 345
    :goto_3d
    return-void

    .line 332
    :catchall_3e
    move-exception v0

    const/4 v2, 0x1

    :try_start_40
    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 333
    throw v0
    :try_end_46
    .catch Ljava/lang/Throwable; {:try_start_40 .. :try_end_46} :catch_46
    .catchall {:try_start_40 .. :try_end_46} :catchall_68

    .line 340
    :catch_46
    move-exception v0

    .line 341
    :try_start_47
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[road] ask: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_5f
    .catchall {:try_start_47 .. :try_end_5f} :catchall_68

    .line 343
    # setter for: Lcom/gen5w/launcher/svc/KmRoad;->asking:Z
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad;->access$902(Z)Z

    goto :goto_3d

    .line 338
    :catchall_63
    move-exception v0

    :try_start_64
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 339
    throw v0
    :try_end_68
    .catch Ljava/lang/Throwable; {:try_start_64 .. :try_end_68} :catch_46
    .catchall {:try_start_64 .. :try_end_68} :catchall_68

    .line 343
    :catchall_68
    move-exception v0

    # setter for: Lcom/gen5w/launcher/svc/KmRoad;->asking:Z
    invoke-static {v5}, Lcom/gen5w/launcher/svc/KmRoad;->access$902(Z)Z

    .line 344
    throw v0
.end method
