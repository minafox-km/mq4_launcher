.class final Lcom/gen5w/launcher/svc/PreferredHomeHelper;
.super Ljava/lang/Object;
.source "PreferredHomeHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
    }
.end annotation


# static fields
.field static final CUSTOM_HOME:Landroid/content/ComponentName;

.field private static final MATCH_CATEGORY_EMPTY:I = 0x100000

.field static final STOCK_HOME:Landroid/content/ComponentName;

.field private static final USER_OWNER:I


# instance fields
.field private mClearPackagePreferredActivities:Ljava/lang/reflect/Method;

.field private mGetPackageInfo:Ljava/lang/reflect/Method;

.field private mGetPackageUid:Ljava/lang/reflect/Method;

.field private mQueryIntentActivities:Ljava/lang/reflect/Method;

.field private mReplacePreferredActivity:Ljava/lang/reflect/Method;

.field private mResolveIntent:Ljava/lang/reflect/Method;

.field private pm:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 31
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.launcher3"

    const-string v2, "com.android.launcher3.view.Launcher"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    .line 33
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.gen5w.launcher"

    const-string v2, "com.gen5w.launcher.MainActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .prologue
    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .registers 2

    .prologue
    .line 470
    if-eqz p0, :cond_5

    .line 472
    :try_start_2
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_5} :catch_6

    .line 476
    :cond_5
    :goto_5
    return-void

    .line 473
    :catch_6
    move-exception v0

    goto :goto_5
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 169
    .line 172
    :try_start_2
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_7} :catch_52
    .catchall {:try_start_2 .. :try_end_7} :catchall_35

    .line 173
    :try_start_7
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_c} :catch_56
    .catchall {:try_start_7 .. :try_end_c} :catchall_4d

    .line 174
    const/high16 v2, 0x10000

    :try_start_e
    new-array v2, v2, [B

    .line 176
    :goto_10
    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_27

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1a
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_1a} :catch_1b
    .catchall {:try_start_e .. :try_end_1a} :catchall_50

    goto :goto_10

    .line 178
    :catch_1b
    move-exception v2

    .line 182
    :goto_1c
    if-eqz v3, :cond_21

    :try_start_1e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_21} :catch_45

    .line 186
    :cond_21
    :goto_21
    if-eqz v1, :cond_26

    :try_start_23
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_23 .. :try_end_26} :catch_47

    .line 179
    :cond_26
    :goto_26
    return v0

    .line 177
    :cond_27
    const/4 v0, 0x1

    .line 182
    if-eqz v3, :cond_2d

    :try_start_2a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_2a .. :try_end_2d} :catch_43

    .line 186
    :cond_2d
    :goto_2d
    if-eqz v1, :cond_26

    :try_start_2f
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_32
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_32} :catch_33

    goto :goto_26

    .line 187
    :catch_33
    move-exception v1

    goto :goto_26

    .line 181
    :catchall_35
    move-exception v0

    move-object v1, v2

    move-object v3, v2

    .line 182
    :goto_38
    if-eqz v3, :cond_3d

    :try_start_3a
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_3d} :catch_49

    .line 186
    :cond_3d
    :goto_3d
    if-eqz v1, :cond_42

    :try_start_3f
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_3f .. :try_end_42} :catch_4b

    .line 189
    :cond_42
    :goto_42
    throw v0

    .line 183
    :catch_43
    move-exception v2

    goto :goto_2d

    :catch_45
    move-exception v2

    goto :goto_21

    .line 187
    :catch_47
    move-exception v1

    goto :goto_26

    .line 183
    :catch_49
    move-exception v2

    goto :goto_3d

    .line 187
    :catch_4b
    move-exception v1

    goto :goto_42

    .line 181
    :catchall_4d
    move-exception v0

    move-object v1, v2

    goto :goto_38

    :catchall_50
    move-exception v0

    goto :goto_38

    .line 178
    :catch_52
    move-exception v1

    move-object v1, v2

    move-object v3, v2

    goto :goto_1c

    :catch_56
    move-exception v1

    move-object v1, v2

    goto :goto_1c
.end method

.method static createHomeIntent()Landroid/content/Intent;
    .registers 2

    .prologue
    .line 82
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 83
    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    const-string v1, "android.intent.category.DEFAULT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 85
    return-object v0
.end method

.method private declared-synchronized ensurePm()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 48
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->pm:Ljava/lang/Object;

    if-eqz v0, :cond_9

    .line 49
    iget-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->pm:Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_36

    .line 69
    :goto_7
    monitor-exit p0

    return-object v0

    .line 51
    :cond_9
    :try_start_9
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 52
    const-string v1, "getService"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 53
    const/4 v1, 0x0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "package"

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 54
    if-nez v0, :cond_39

    .line 55
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ServiceManager.getService(\"package\") returned null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_36
    .catchall {:try_start_9 .. :try_end_36} :catchall_36

    .line 48
    :catchall_36
    move-exception v0

    monitor-exit p0

    throw v0

    .line 57
    :cond_39
    :try_start_39
    const-string v1, "android.content.pm.IPackageManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 58
    const-string v2, "asInterface"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Landroid/os/IBinder;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->pm:Ljava/lang/Object;

    .line 60
    const-string v0, "android.content.pm.IPackageManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 61
    const-string v1, "resolveIntent"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Intent;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mResolveIntent:Ljava/lang/reflect/Method;

    .line 62
    const-string v1, "queryIntentActivities"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/Intent;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mQueryIntentActivities:Ljava/lang/reflect/Method;

    .line 63
    const-string v1, "replacePreferredActivity"

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/content/IntentFilter;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-class v4, [Landroid/content/ComponentName;

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-class v4, Landroid/content/ComponentName;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mReplacePreferredActivity:Ljava/lang/reflect/Method;

    .line 66
    const-string v1, "clearPackagePreferredActivities"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mClearPackagePreferredActivities:Ljava/lang/reflect/Method;

    .line 67
    const-string v1, "getPackageInfo"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    const/4 v3, 0x2

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mGetPackageInfo:Ljava/lang/reflect/Method;

    .line 68
    const-string v1, "getPackageUid"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mGetPackageUid:Ljava/lang/reflect/Method;

    .line 69
    iget-object v0, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->pm:Ljava/lang/Object;
    :try_end_fe
    .catchall {:try_start_39 .. :try_end_fe} :catchall_36

    goto/16 :goto_7
.end method

.method private static runCommand([Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 375
    const-wide/16 v0, 0x1f40

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v0

    iget v0, v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    return v0
.end method

.method static runCommandCapture([Ljava/lang/String;)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
    .registers 3

    .prologue
    .line 379
    const-wide/16 v0, 0x1f40

    invoke-static {p0, v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v0

    return-object v0
.end method

.method static runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
    .registers 16

    .prologue
    const/4 v3, 0x0

    .line 383
    .line 386
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 388
    :try_start_6
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    :try_end_13
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_13} :catch_182
    .catchall {:try_start_6 .. :try_end_13} :catchall_176

    move-result-object v5

    .line 389
    :try_start_14
    invoke-virtual {v5}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 390
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_1e} :catch_189
    .catchall {:try_start_14 .. :try_end_1e} :catchall_17b

    move-result-object v4

    .line 391
    :try_start_1f
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_29
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_29} :catch_18f
    .catchall {:try_start_1f .. :try_end_29} :catchall_17f

    .line 393
    :try_start_29
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;

    invoke-direct {v1, v2, v6}, Lcom/gen5w/launcher/svc/PreferredHomeHelper$1;-><init>(Ljava/io/BufferedReader;Ljava/lang/StringBuilder;)V

    const-string v7, "cmd-capture-reader"

    invoke-direct {v0, v1, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 410
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 411
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 413
    const-wide/16 v8, 0xfa

    invoke-static {v8, v9, p1, p2}, Ljava/lang/Math;->max(JJ)J
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_41} :catch_ab
    .catchall {:try_start_29 .. :try_end_41} :catchall_115

    move-result-wide v8

    .line 415
    :try_start_42
    invoke-virtual {v0, v8, v9}, Ljava/lang/Thread;->join(J)V
    :try_end_45
    .catch Ljava/lang/InterruptedException; {:try_start_42 .. :try_end_45} :catch_a2
    .catch Ljava/lang/Throwable; {:try_start_42 .. :try_end_45} :catch_ab
    .catchall {:try_start_42 .. :try_end_45} :catchall_115

    .line 420
    :goto_45
    :try_start_45
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_45 .. :try_end_4c} :catch_ab
    .catchall {:try_start_45 .. :try_end_4c} :catchall_115

    move-result v0

    if-eqz v0, :cond_f6

    const-wide/16 v0, 0x0

    :goto_51
    add-long/2addr v0, v10

    .line 424
    :goto_52
    :try_start_52
    invoke-virtual {v5}, Ljava/lang/Process;->exitValue()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_59
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_52 .. :try_end_59} :catch_fb
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_59} :catch_ab
    .catchall {:try_start_52 .. :try_end_59} :catchall_115

    move-result-object v3

    .line 438
    :cond_5a
    :goto_5a
    if-nez v3, :cond_137

    .line 440
    :try_start_5c
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_5c .. :try_end_5f} :catch_16e
    .catchall {:try_start_5c .. :try_end_5f} :catchall_115

    .line 443
    :goto_5f
    :try_start_5f
    invoke-static {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 444
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    const/4 v1, -0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Timed out after "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "ms"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;-><init>(ILjava/lang/String;)V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_5f .. :try_end_81} :catch_ab
    .catchall {:try_start_5f .. :try_end_81} :catchall_115

    .line 455
    invoke-static {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 456
    invoke-static {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 457
    if-eqz v5, :cond_a1

    .line 458
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 459
    invoke-virtual {v5}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 460
    invoke-virtual {v5}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 462
    :try_start_9e
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V
    :try_end_a1
    .catch Ljava/lang/Throwable; {:try_start_9e .. :try_end_a1} :catch_171

    .line 453
    :cond_a1
    :goto_a1
    return-object v0

    .line 416
    :catch_a2
    move-exception v1

    .line 417
    :try_start_a3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_a3 .. :try_end_aa} :catch_ab
    .catchall {:try_start_a3 .. :try_end_aa} :catchall_115

    goto :goto_45

    .line 451
    :catch_ab
    move-exception v0

    move-object v1, v0

    .line 452
    :goto_ad
    :try_start_ad
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[HomeSwitcher] cmd error: "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 453
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    const/4 v3, -0x1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;-><init>(ILjava/lang/String;)V
    :try_end_d3
    .catchall {:try_start_ad .. :try_end_d3} :catchall_115

    .line 455
    invoke-static {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 456
    invoke-static {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 457
    if-eqz v5, :cond_a1

    .line 458
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 459
    invoke-virtual {v5}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 460
    invoke-virtual {v5}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 462
    :try_start_f0
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V
    :try_end_f3
    .catch Ljava/lang/Throwable; {:try_start_f0 .. :try_end_f3} :catch_f4

    goto :goto_a1

    .line 463
    :catch_f4
    move-exception v1

    goto :goto_a1

    .line 420
    :cond_f6
    const-wide/32 v0, 0x8f0d180

    goto/16 :goto_51

    .line 426
    :catch_fb
    move-exception v7

    .line 427
    :try_start_fc
    invoke-static {}, Ljava/lang/System;->nanoTime()J
    :try_end_ff
    .catch Ljava/lang/Throwable; {:try_start_fc .. :try_end_ff} :catch_ab
    .catchall {:try_start_fc .. :try_end_ff} :catchall_115

    move-result-wide v10

    cmp-long v7, v10, v0

    if-gez v7, :cond_5a

    .line 431
    const-wide/16 v10, 0xf

    :try_start_106
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_109
    .catch Ljava/lang/InterruptedException; {:try_start_106 .. :try_end_109} :catch_10b
    .catch Ljava/lang/Throwable; {:try_start_106 .. :try_end_109} :catch_ab
    .catchall {:try_start_106 .. :try_end_109} :catchall_115

    goto/16 :goto_52

    .line 432
    :catch_10b
    move-exception v0

    .line 433
    :try_start_10c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_113
    .catch Ljava/lang/Throwable; {:try_start_10c .. :try_end_113} :catch_ab
    .catchall {:try_start_10c .. :try_end_113} :catchall_115

    goto/16 :goto_5a

    .line 455
    :catchall_115
    move-exception v0

    :goto_116
    invoke-static {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 456
    invoke-static {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 457
    if-eqz v5, :cond_136

    .line 458
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 459
    invoke-virtual {v5}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 460
    invoke-virtual {v5}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 462
    :try_start_133
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V
    :try_end_136
    .catch Ljava/lang/Throwable; {:try_start_133 .. :try_end_136} :catch_174

    .line 466
    :cond_136
    :goto_136
    throw v0

    .line 447
    :cond_137
    :try_start_137
    monitor-enter v6
    :try_end_138
    .catch Ljava/lang/Throwable; {:try_start_137 .. :try_end_138} :catch_ab
    .catchall {:try_start_137 .. :try_end_138} :catchall_115

    .line 448
    :try_start_138
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 449
    monitor-exit v6
    :try_end_13d
    .catchall {:try_start_138 .. :try_end_13d} :catchall_16b

    .line 450
    :try_start_13d
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v0, v3, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;-><init>(ILjava/lang/String;)V
    :try_end_146
    .catch Ljava/lang/Throwable; {:try_start_13d .. :try_end_146} :catch_ab
    .catchall {:try_start_13d .. :try_end_146} :catchall_115

    .line 455
    invoke-static {v2}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 456
    invoke-static {v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 457
    if-eqz v5, :cond_a1

    .line 458
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 459
    invoke-virtual {v5}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 460
    invoke-virtual {v5}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->closeQuietly(Ljava/io/Closeable;)V

    .line 462
    :try_start_163
    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V
    :try_end_166
    .catch Ljava/lang/Throwable; {:try_start_163 .. :try_end_166} :catch_168

    goto/16 :goto_a1

    .line 463
    :catch_168
    move-exception v1

    goto/16 :goto_a1

    .line 449
    :catchall_16b
    move-exception v0

    :try_start_16c
    monitor-exit v6
    :try_end_16d
    .catchall {:try_start_16c .. :try_end_16d} :catchall_16b

    :try_start_16d
    throw v0
    :try_end_16e
    .catch Ljava/lang/Throwable; {:try_start_16d .. :try_end_16e} :catch_ab
    .catchall {:try_start_16d .. :try_end_16e} :catchall_115

    .line 441
    :catch_16e
    move-exception v0

    goto/16 :goto_5f

    .line 463
    :catch_171
    move-exception v1

    goto/16 :goto_a1

    :catch_174
    move-exception v1

    goto :goto_136

    .line 455
    :catchall_176
    move-exception v0

    move-object v2, v3

    move-object v4, v3

    move-object v5, v3

    goto :goto_116

    :catchall_17b
    move-exception v0

    move-object v2, v3

    move-object v4, v3

    goto :goto_116

    :catchall_17f
    move-exception v0

    move-object v2, v3

    goto :goto_116

    .line 451
    :catch_182
    move-exception v0

    move-object v1, v0

    move-object v2, v3

    move-object v4, v3

    move-object v5, v3

    goto/16 :goto_ad

    :catch_189
    move-exception v0

    move-object v1, v0

    move-object v2, v3

    move-object v4, v3

    goto/16 :goto_ad

    :catch_18f
    move-exception v0

    move-object v1, v0

    move-object v2, v3

    goto/16 :goto_ad
.end method


# virtual methods
.method bringHomeToFront(Landroid/content/ComponentName;)Z
    .registers 8

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 348
    if-nez p1, :cond_5

    .line 359
    :goto_4
    return v1

    .line 351
    :cond_5
    const/16 v2, 0x9

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "/system/bin/am"

    aput-object v3, v2, v1

    const-string v3, "start"

    aput-object v3, v2, v0

    const/4 v3, 0x2

    const-string v4, "-a"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "android.intent.action.MAIN"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "-c"

    aput-object v4, v2, v3

    const/4 v3, 0x5

    const-string v4, "android.intent.category.HOME"

    aput-object v4, v2, v3

    const/4 v3, 0x6

    const-string v4, "-n"

    aput-object v4, v2, v3

    const/4 v3, 0x7

    .line 355
    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/16 v3, 0x8

    const-string v4, "--activity-clear-top"

    aput-object v4, v2, v3

    .line 358
    const-wide/16 v4, 0x1f40

    invoke-static {v2, v4, v5}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v2

    .line 359
    iget v2, v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    if-nez v2, :cond_43

    :goto_41
    move v1, v0

    goto :goto_4

    :cond_43
    move v0, v1

    goto :goto_41
.end method

.method clearHomePreferredActivities()Z
    .registers 11

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 290
    :try_start_2
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v4

    .line 291
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v5

    .line 292
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 293
    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    if-eqz v5, :cond_3e

    invoke-virtual {p0, v5}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_3e

    .line 296
    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 297
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3e

    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    .line 298
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    :cond_3e
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->queryHomeSet(Landroid/content/ComponentName;)[Landroid/content/ComponentName;

    move-result-object v6

    .line 302
    array-length v7, v6

    move v0, v1

    :goto_45
    if-ge v0, v7, :cond_69

    aget-object v8, v6, v0

    .line 303
    if-eqz v8, :cond_66

    invoke-virtual {p0, v8}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v9

    if-nez v9, :cond_66

    .line 304
    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 305
    if-eqz v8, :cond_66

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_66

    invoke-interface {v2, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_66

    .line 306
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    :cond_66
    add-int/lit8 v0, v0, 0x1

    goto :goto_45

    .line 310
    :cond_69
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_79
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_79} :catch_a9

    .line 312
    :try_start_79
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mClearPackagePreferredActivities:Ljava/lang/reflect/Method;

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v0, v7, v8

    invoke-virtual {v2, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_84
    .catch Ljava/lang/Throwable; {:try_start_79 .. :try_end_84} :catch_85

    goto :goto_6d

    .line 313
    :catch_85
    move-exception v2

    .line 314
    :try_start_86
    sget-object v7, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[HomeSwitcher] clearPackagePreferredActivities("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ") failed: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_a8
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_a8} :catch_a9

    goto :goto_6d

    .line 326
    :catch_a9
    move-exception v0

    .line 327
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] clearHomePreferredActivities error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v1

    .line 328
    :goto_c3
    return v0

    .line 317
    :cond_c4
    :try_start_c4
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v4

    .line 318
    invoke-virtual {p0, v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isResolverComponent(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_e0

    if-eqz v4, :cond_129

    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->STOCK_HOME:Landroid/content/ComponentName;

    .line 319
    invoke-virtual {v0, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_129

    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_129

    :cond_e0
    move v0, v3

    .line 320
    :goto_e1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearHomePreferredActivities(before="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 321
    if-nez v5, :cond_12b

    const-string v2, "null"

    :goto_f0
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ") -> resolved="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 322
    if-nez v4, :cond_130

    const-string v2, "null"

    :goto_fe
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " chooserReady="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 324
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[HomeSwitcher] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_c3

    :cond_129
    move v0, v1

    .line 319
    goto :goto_e1

    .line 321
    :cond_12b
    invoke-virtual {v5}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f0

    .line 322
    :cond_130
    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    :try_end_133
    .catch Ljava/lang/Throwable; {:try_start_c4 .. :try_end_133} :catch_a9

    move-result-object v2

    goto :goto_fe
.end method

.method getPackageInfo(Ljava/lang/String;)Landroid/content/pm/PackageInfo;
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 118
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v0

    .line 119
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mGetPackageInfo:Ljava/lang/reflect/Method;

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 120
    instance-of v2, v0, Landroid/content/pm/PackageInfo;

    if-eqz v2, :cond_28

    check-cast v0, Landroid/content/pm/PackageInfo;
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_27} :catch_2a

    .line 122
    :goto_27
    return-object v0

    :cond_28
    move-object v0, v1

    .line 120
    goto :goto_27

    .line 121
    :catch_2a
    move-exception v0

    move-object v0, v1

    .line 122
    goto :goto_27
.end method

.method getPackageUid(Ljava/lang/String;)I
    .registers 8

    .prologue
    const/4 v1, -0x1

    .line 208
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v0

    .line 209
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mGetPackageUid:Ljava/lang/reflect/Method;

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 210
    instance-of v2, v0, Ljava/lang/Integer;

    if-eqz v2, :cond_24

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_22} :catch_26

    move-result v0

    .line 212
    :goto_23
    return v0

    :cond_24
    move v0, v1

    .line 210
    goto :goto_23

    .line 211
    :catch_26
    move-exception v0

    move v0, v1

    .line 212
    goto :goto_23
.end method

.method getPackageVersionCode(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 127
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageInfo(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 128
    if-nez v0, :cond_8

    const/4 v0, -0x1

    :goto_7
    return v0

    :cond_8
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I

    goto :goto_7
.end method

.method getPackageVersionName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 132
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->getPackageInfo(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 133
    if-eqz v0, :cond_a

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v1, :cond_d

    :cond_a
    const-string v0, ""

    :goto_c
    return-object v0

    :cond_d
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    goto :goto_c
.end method

.method installApkReplace(Ljava/io/File;)Z
    .registers 14

    .prologue
    const-wide/16 v10, 0x1388

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 137
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_10

    :cond_e
    move v0, v1

    .line 165
    :goto_f
    return v0

    .line 142
    :cond_10
    new-instance v3, Ljava/io/File;

    const-string v2, "/data/local/tmp/gen5w-launcher-update.apk"

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 144
    invoke-static {p1, v3}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 145
    invoke-virtual {v3, v0, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 146
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 154
    :cond_28
    const/4 v4, 0x3

    :try_start_29
    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "/system/bin/setprop"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "sys.boot_completed"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "0"

    aput-object v6, v4, v5

    const-wide/16 v6, 0x1388

    invoke-static {v4, v6, v7}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    .line 155
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "/system/bin/pm"

    aput-object v6, v4, v5

    const/4 v5, 0x1

    const-string v6, "install"

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const-string v6, "-r"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    aput-object v2, v4, v5

    const-wide/32 v6, 0xea60

    invoke-static {v4, v6, v7}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
    :try_end_5a
    .catchall {:try_start_29 .. :try_end_5a} :catchall_b3

    move-result-object v2

    .line 159
    new-array v4, v9, [Ljava/lang/String;

    const-string v5, "/system/bin/setprop"

    aput-object v5, v4, v1

    const-string v5, "sys.boot_completed"

    aput-object v5, v4, v0

    const-string v5, "1"

    aput-object v5, v4, v8

    invoke-static {v4, v10, v11}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    .line 161
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 162
    iget v3, v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    if-nez v3, :cond_c6

    iget-object v3, v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    const-string v4, "Success"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_c6

    .line 163
    :goto_7d
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] installApkReplace("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") rc="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " out="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v2, v2, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto/16 :goto_f

    .line 159
    :catchall_b3
    move-exception v2

    new-array v3, v9, [Ljava/lang/String;

    const-string v4, "/system/bin/setprop"

    aput-object v4, v3, v1

    const-string v1, "sys.boot_completed"

    aput-object v1, v3, v0

    const-string v0, "1"

    aput-object v0, v3, v8

    invoke-static {v3, v10, v11}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    .line 160
    throw v2

    :cond_c6
    move v0, v1

    .line 162
    goto :goto_7d
.end method

.method isPackageInstalled(Ljava/lang/String;)Z
    .registers 9

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 109
    :try_start_2
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v2

    .line 110
    iget-object v3, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mGetPackageInfo:Ljava/lang/reflect/Method;

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_21} :catch_27

    move-result-object v2

    if-eqz v2, :cond_25

    .line 112
    :goto_24
    return v0

    :cond_25
    move v0, v1

    .line 110
    goto :goto_24

    .line 111
    :catch_27
    move-exception v0

    move v0, v1

    .line 112
    goto :goto_24
.end method

.method isResolverComponent(Landroid/content/ComponentName;)Z
    .registers 6

    .prologue
    const/4 v0, 0x0

    .line 73
    if-nez p1, :cond_4

    .line 78
    :cond_3
    :goto_3
    return v0

    .line 76
    :cond_4
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 77
    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    .line 78
    const-string v3, "android"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    if-eqz v2, :cond_3

    const-string v1, "ResolverActivity"

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_1e
    const/4 v0, 0x1

    goto :goto_3
.end method

.method promptHomeChooserNow()Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 337
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->clearHomePreferredActivities()Z

    move-result v2

    .line 338
    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "/system/bin/am"

    aput-object v4, v3, v1

    const-string v4, "start"

    aput-object v4, v3, v0

    const/4 v4, 0x2

    const-string v5, "-a"

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const-string v5, "android.intent.action.MAIN"

    aput-object v5, v3, v4

    const/4 v4, 0x4

    const-string v5, "-c"

    aput-object v5, v3, v4

    const/4 v4, 0x5

    const-string v5, "android.intent.category.HOME"

    aput-object v5, v3, v4

    .line 343
    const-wide/16 v4, 0x1f40

    invoke-static {v3, v4, v5}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;J)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v3

    .line 344
    if-eqz v2, :cond_32

    iget v2, v3, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    if-nez v2, :cond_32

    :goto_31
    return v0

    :cond_32
    move v0, v1

    goto :goto_31
.end method

.method queryHomeSet(Landroid/content/ComponentName;)[Landroid/content/ComponentName;
    .registers 8

    .prologue
    .line 218
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 220
    :try_start_5
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v0

    .line 221
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mQueryIntentActivities:Ljava/lang/reflect/Method;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->createHomeIntent()Landroid/content/Intent;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const/high16 v5, 0x10000

    .line 222
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 221
    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 223
    instance-of v2, v0, Ljava/util/List;

    if-eqz v2, :cond_78

    .line 224
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_38
    :goto_38
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_78

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 225
    instance-of v3, v0, Landroid/content/pm/ResolveInfo;

    if-eqz v3, :cond_38

    .line 226
    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 227
    if-eqz v0, :cond_38

    .line 228
    new-instance v3, Landroid/content/ComponentName;

    iget-object v4, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v3, v4, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 230
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5e
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5e} :catch_5f

    goto :goto_38

    .line 236
    :catch_5f
    move-exception v0

    .line 237
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] queryHomeSet failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 239
    :cond_78
    if-eqz p1, :cond_83

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_83

    .line 240
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 242
    :cond_83
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Landroid/content/ComponentName;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/content/ComponentName;

    return-object v0
.end method

.method resolveCurrentHome()Landroid/content/ComponentName;
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 90
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v0

    .line 91
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mResolveIntent:Ljava/lang/reflect/Method;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->createHomeIntent()Landroid/content/Intent;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const/4 v5, 0x0

    aput-object v5, v3, v4

    const/4 v4, 0x2

    const/high16 v5, 0x10000

    .line 92
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    .line 91
    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 93
    instance-of v2, v0, Landroid/content/pm/ResolveInfo;

    if-nez v2, :cond_30

    move-object v0, v1

    .line 103
    :goto_2f
    return-object v0

    .line 96
    :cond_30
    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 97
    iget-object v2, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v2, :cond_38

    move-object v0, v1

    .line 98
    goto :goto_2f

    .line 100
    :cond_38
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v2, v3, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_45} :catch_47

    move-object v0, v2

    goto :goto_2f

    .line 101
    :catch_47
    move-exception v0

    .line 102
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] resolveCurrentHome failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object v0, v1

    .line 103
    goto :goto_2f
.end method

.method runRootCommand([Ljava/lang/String;)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
    .registers 3

    .prologue
    .line 203
    invoke-static {p1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommandCapture([Ljava/lang/String;)Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;

    move-result-object v0

    return-object v0
.end method

.method setPreferredHome(Landroid/content/ComponentName;)Z
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 246
    if-nez p1, :cond_5

    .line 280
    :goto_4
    return v0

    .line 250
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->ensurePm()Ljava/lang/Object;

    move-result-object v3

    .line 251
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->queryHomeSet(Landroid/content/ComponentName;)[Landroid/content/ComponentName;

    move-result-object v4

    .line 253
    array-length v5, v4

    move v2, v0

    :goto_f
    if-ge v2, v5, :cond_f4

    aget-object v6, v4, v2

    .line 254
    invoke-virtual {p1, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6f

    .line 259
    :goto_19
    if-eqz v1, :cond_25

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->isPackageInstalled(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_72

    .line 260
    :cond_25
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[HomeSwitcher] target HOME not installed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_41} :catch_42

    goto :goto_4

    .line 277
    :catch_42
    move-exception v1

    .line 278
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] setPreferredHome("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 279
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    goto :goto_4

    .line 253
    :cond_6f
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 264
    :cond_72
    :try_start_72
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 265
    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 266
    const-string v2, "android.intent.category.DEFAULT"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 268
    iget-object v2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->mReplacePreferredActivity:Ljava/lang/reflect/Method;

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    const/high16 v6, 0x100000

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v1

    const/4 v1, 0x2

    aput-object v4, v5, v1

    const/4 v1, 0x3

    aput-object p1, v5, v1

    invoke-virtual {v2, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->resolveCurrentHome()Landroid/content/ComponentName;

    move-result-object v2

    .line 271
    invoke-virtual {p1, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 272
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setPreferredHome("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") -> resolved="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 273
    if-nez v2, :cond_ef

    const-string v2, "null"

    :goto_c2
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ok="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 275
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[HomeSwitcher] "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move v0, v1

    .line 276
    goto/16 :goto_4

    .line 273
    :cond_ef
    invoke-virtual {v2}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;
    :try_end_f2
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_f2} :catch_42

    move-result-object v2

    goto :goto_c2

    :cond_f4
    move v1, v0

    goto/16 :goto_19
.end method

.method showToast(Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 363
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 372
    :cond_8
    :goto_8
    return-void

    .line 366
    :cond_9
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "/system/bin/am"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "broadcast"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "-a"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "com.hkmc.intent.action.TOAST"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "-e"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "com.hkmc.intent.extra.TOAST_MESSAGE"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    aput-object p1, v0, v1

    const/4 v1, 0x7

    const-string v2, "--ez"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "com.hkmc.intent.extra.TOAST_POPUPSHOWING"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "true"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->runCommand([Ljava/lang/String;)I

    goto :goto_8
.end method
