.class public final Lcom/gen5w/launcher/svc/KmKeep;
.super Ljava/lang/Object;
.source "KmKeep.java"


# static fields
.field static data:Ljava/lang/String;

.field static keep:Ljava/lang/String;

.field static proc:Ljava/lang/String;

.field static run:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 15
    const-string v0, "/data/local/tmp/km-keep"

    sput-object v0, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    const-string v0, "/data/data"

    sput-object v0, Lcom/gen5w/launcher/svc/KmKeep;->data:Ljava/lang/String;

    const-string v0, "/proc"

    sput-object v0, Lcom/gen5w/launcher/svc/KmKeep;->proc:Ljava/lang/String;

    .line 16
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/system/bin/app_process"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "/system/bin"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-class v2, Lcom/gen5w/launcher/svc/KmKeep;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    return-void
.end method

.method static declared-synchronized back(Ljava/lang/String;)Z
    .registers 11

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 39
    const-class v2, Lcom/gen5w/launcher/svc/KmKeep;

    monitor-enter v2

    :try_start_5
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    invoke-direct {v3, v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmKeep;->count(Ljava/io/File;)I

    move-result v3

    if-eqz v3, :cond_1f

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->data:Ljava/lang/String;

    invoke-direct {v3, v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_1c} :catch_aa
    .catchall {:try_start_5 .. :try_end_1c} :catchall_cf

    move-result v3

    if-nez v3, :cond_21

    .line 81
    :cond_1f
    :goto_1f
    monitor-exit v2

    return v1

    .line 43
    :cond_21
    :try_start_21
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tries"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x3

    cmp-long v4, v4, v6

    if-gez v4, :cond_1f

    .line 47
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x1

    invoke-direct {v4, v3, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 48
    const/16 v3, 0x78

    invoke-virtual {v4, v3}, Ljava/io/FileOutputStream;->write(I)V

    .line 49
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 50
    sget-object v3, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    array-length v3, v3

    add-int/lit8 v3, v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    .line 51
    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    sget-object v7, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    array-length v7, v7

    invoke-static {v4, v5, v3, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 52
    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    array-length v4, v4

    const-string v5, "back"

    aput-object v5, v3, v4

    .line 53
    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->run:[Ljava/lang/String;

    array-length v4, v4

    add-int/lit8 v4, v4, 0x1

    aput-object p0, v3, v4

    .line 54
    new-instance v4, Ljava/lang/ProcessBuilder;

    invoke-direct {v4, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 55
    invoke-virtual {v3}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 56
    new-instance v4, Lcom/gen5w/launcher/svc/KmKeep$1;

    const-string v5, "km-keep-end"

    invoke-direct {v4, v5, v3}, Lcom/gen5w/launcher/svc/KmKeep$1;-><init>(Ljava/lang/String;Ljava/lang/Process;)V

    .line 67
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 68
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 69
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 70
    const/16 v6, 0x800

    new-array v6, v6, [B

    .line 72
    :goto_9d
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_d2

    .line 73
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v9, 0x0

    invoke-virtual {v8, v6, v9, v7}, Ljava/io/PrintStream;->write([BII)V
    :try_end_a9
    .catch Ljava/lang/Throwable; {:try_start_21 .. :try_end_a9} :catch_aa
    .catchall {:try_start_21 .. :try_end_a9} :catchall_cf

    goto :goto_9d

    .line 79
    :catch_aa
    move-exception v0

    .line 80
    :try_start_ab
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[keep] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_cd
    .catchall {:try_start_ab .. :try_end_cd} :catchall_cf

    goto/16 :goto_1f

    .line 39
    :catchall_cf
    move-exception v0

    monitor-exit v2

    throw v0

    .line 75
    :cond_d2
    :try_start_d2
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    move-result v3

    .line 76
    invoke-virtual {v4}, Ljava/lang/Thread;->interrupt()V

    .line 77
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[keep] "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": settings back, rc "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_fb
    .catch Ljava/lang/Throwable; {:try_start_d2 .. :try_end_fb} :catch_aa
    .catchall {:try_start_d2 .. :try_end_fb} :catchall_cf

    .line 78
    if-nez v3, :cond_100

    :goto_fd
    move v1, v0

    goto/16 :goto_1f

    :cond_100
    move v0, v1

    goto :goto_fd
.end method

.method private static become(Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 172
    const-string v0, "libcore.io.Libcore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "os"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 173
    const-string v1, "libcore.io.Os"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "stat"

    new-array v3, v6, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 174
    new-array v2, v6, [Ljava/lang/Object;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->data:Ljava/lang/String;

    invoke-direct {v3, v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 175
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "st_uid"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 176
    const/16 v1, 0x2710

    if-ge v0, v1, :cond_63

    .line 177
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "owner "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 179
    :cond_63
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-ne v1, v0, :cond_6a

    .line 188
    :cond_69
    return-void

    .line 182
    :cond_6a
    const-string v1, "android.os.Process"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 183
    const-string v2, "setGid"

    new-array v3, v6, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {v2, v7, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    const-string v2, "setUid"

    new-array v3, v6, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-virtual {v1, v7, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-eq v1, v0, :cond_69

    .line 186
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "still uid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;Z)I
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 135
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    move v4, v1

    move v3, v1

    .line 137
    :goto_8
    if-eqz v5, :cond_be

    array-length v0, v5

    if-ge v4, v0, :cond_be

    .line 138
    aget-object v0, v5, v4

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 139
    aget-object v0, v5, v4

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_f1

    const-string v0, ".xml"

    invoke-virtual {v6, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f1

    aget-object v0, v5, v4

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-nez v0, :cond_34

    move v0, v3

    .line 137
    :goto_30
    add-int/lit8 v4, v4, 0x1

    move v3, v0

    goto :goto_8

    .line 142
    :cond_34
    new-instance v7, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ".km"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    new-instance v8, Ljava/io/FileInputStream;

    aget-object v0, v5, v4

    invoke-direct {v8, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 145
    :try_start_53
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_58
    .catchall {:try_start_53 .. :try_end_58} :catchall_6c

    .line 147
    const/16 v0, 0x2000

    :try_start_5a
    new-array v0, v0, [B

    .line 149
    :goto_5c
    invoke-virtual {v8, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_71

    .line 150
    const/4 v11, 0x0

    invoke-virtual {v9, v0, v11, v10}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_66
    .catchall {:try_start_5a .. :try_end_66} :catchall_67

    goto :goto_5c

    .line 154
    :catchall_67
    move-exception v0

    :try_start_68
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    .line 155
    throw v0
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_6c

    .line 157
    :catchall_6c
    move-exception v0

    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    .line 158
    throw v0

    .line 152
    :cond_71
    :try_start_71
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_78
    .catchall {:try_start_71 .. :try_end_78} :catchall_67

    .line 154
    :try_start_78
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_7b
    .catchall {:try_start_78 .. :try_end_7b} :catchall_6c

    .line 157
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V

    .line 159
    if-nez p2, :cond_bc

    move v0, v1

    :goto_81
    invoke-virtual {v7, v2, v0}, Ljava/io/File;->setReadable(ZZ)Z

    .line 160
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 161
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, ".bak"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v8, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 162
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    aget-object v6, v5, v4

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v10

    cmp-long v6, v8, v10

    if-nez v6, :cond_f1

    invoke-virtual {v7, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_f1

    .line 163
    add-int/lit8 v0, v3, 0x1

    goto/16 :goto_30

    :cond_bc
    move v0, v2

    .line 159
    goto :goto_81

    .line 166
    :cond_be
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[keep] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " files"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 167
    return v3

    :cond_f1
    move v0, v3

    goto/16 :goto_30
.end method

.method private static count(Ljava/io/File;)I
    .registers 9

    .prologue
    const/4 v2, 0x0

    .line 116
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    move v1, v2

    move v0, v2

    .line 118
    :goto_7
    if-eqz v3, :cond_2b

    array-length v2, v3

    if-ge v1, v2, :cond_2b

    .line 119
    aget-object v2, v3, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, ".xml"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_28

    aget-object v2, v3, v1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-lez v2, :cond_28

    .line 120
    add-int/lit8 v0, v0, 0x1

    .line 118
    :cond_28
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 123
    :cond_2b
    return v0
.end method

.method public static main([Ljava/lang/String;)V
    .registers 6

    .prologue
    const/4 v4, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 22
    .line 24
    :try_start_3
    array-length v2, p0

    if-ne v2, v4, :cond_25

    const/4 v2, 0x0

    aget-object v2, p0, v2

    const-string v3, "save"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 25
    const/4 v2, 0x1

    aget-object v2, p0, v2

    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmKeep;->save(Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_17} :catch_3e

    move-result v2

    if-lez v2, :cond_23

    .line 32
    :cond_1a
    :goto_1a
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v1}, Ljava/io/PrintStream;->flush()V

    .line 33
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 34
    return-void

    :cond_23
    move v0, v1

    .line 25
    goto :goto_1a

    .line 26
    :cond_25
    :try_start_25
    array-length v2, p0

    if-ne v2, v4, :cond_57

    const/4 v2, 0x0

    aget-object v2, p0, v2

    const-string v3, "back"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 27
    const/4 v2, 0x1

    aget-object v2, p0, v2

    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmKeep;->put(Ljava/lang/String;)I
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_39} :catch_3e

    move-result v2

    if-gtz v2, :cond_1a

    move v0, v1

    goto :goto_1a

    .line 29
    :catch_3e
    move-exception v0

    .line 30
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[keep] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_57
    move v0, v1

    goto :goto_1a
.end method

.method private static open(Ljava/io/File;Z)V
    .registers 4

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 127
    invoke-virtual {p0, v1, v0}, Ljava/io/File;->setReadable(ZZ)Z

    .line 128
    invoke-virtual {p0, v1, v0}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 129
    if-eqz p1, :cond_d

    .line 130
    invoke-virtual {p0, v1, v0}, Ljava/io/File;->setWritable(ZZ)Z

    .line 132
    :cond_d
    return-void
.end method

.method static put(Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v0, 0x0

    .line 98
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmKeep;->become(Ljava/lang/String;)V

    .line 100
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmKeep;->stop(Ljava/lang/String;)V

    .line 101
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/gen5w/launcher/svc/KmKeep;->data:Ljava/lang/String;

    invoke-direct {v3, v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "shared_prefs"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 103
    invoke-virtual {v2, v5, v0}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 104
    invoke-static {v1, v2, v5}, Lcom/gen5w/launcher/svc/KmKeep;->copy(Ljava/io/File;Ljava/io/File;Z)I

    move-result v2

    .line 105
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmKeep;->stop(Ljava/lang/String;)V

    .line 106
    if-lez v2, :cond_3d

    .line 107
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 108
    :goto_30
    if-eqz v1, :cond_3d

    array-length v3, v1

    if-ge v0, v3, :cond_3d

    .line 109
    aget-object v3, v1, v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 108
    add-int/lit8 v0, v0, 0x1

    goto :goto_30

    .line 112
    :cond_3d
    return v2
.end method

.method static save(Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x0

    .line 87
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 89
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v5}, Lcom/gen5w/launcher/svc/KmKeep;->open(Ljava/io/File;Z)V

    .line 90
    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmKeep;->open(Ljava/io/File;Z)V

    .line 91
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/gen5w/launcher/svc/KmKeep;->keep:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tries"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 92
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmKeep;->become(Ljava/lang/String;)V

    .line 93
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/gen5w/launcher/svc/KmKeep;->data:Ljava/lang/String;

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "shared_prefs"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v0, v5}, Lcom/gen5w/launcher/svc/KmKeep;->copy(Ljava/io/File;Ljava/io/File;Z)I

    move-result v0

    return v0
.end method

.method private static stop(Ljava/lang/String;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 191
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/gen5w/launcher/svc/KmKeep;->proc:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    move v2, v1

    .line 192
    :goto_d
    if-eqz v3, :cond_7f

    array-length v0, v3

    if-ge v2, v0, :cond_7f

    .line 193
    aget-object v0, v3, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x30

    if-lt v0, v4, :cond_26

    aget-object v0, v3, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x39

    if-le v0, v4, :cond_2a

    .line 192
    :cond_26
    :goto_26
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_d

    .line 197
    :cond_2a
    :try_start_2a
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/gen5w/launcher/svc/KmKeep;->proc:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v7, v3, v2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/cmdline"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 198
    const/16 v4, 0x80

    new-array v4, v4, [B
    :try_end_4f
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_4f} :catch_65

    .line 201
    :try_start_4f
    invoke-virtual {v0, v4}, Ljava/io/FileInputStream;->read([B)I
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_60

    move-result v5

    .line 203
    :try_start_53
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    move v0, v1

    .line 206
    :goto_57
    if-ge v0, v5, :cond_67

    aget-byte v6, v4, v0

    if-eqz v6, :cond_67

    .line 207
    add-int/lit8 v0, v0, 0x1

    goto :goto_57

    .line 203
    :catchall_60
    move-exception v4

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 204
    throw v4

    .line 212
    :catch_65
    move-exception v0

    goto :goto_26

    .line 209
    :cond_67
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "UTF-8"

    invoke-direct {v5, v4, v6, v0, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 210
    aget-object v0, v3, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_7e
    .catch Ljava/lang/Throwable; {:try_start_53 .. :try_end_7e} :catch_65

    goto :goto_26

    .line 216
    :cond_7f
    return-void
.end method
