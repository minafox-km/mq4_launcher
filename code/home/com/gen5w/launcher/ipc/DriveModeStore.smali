.class public final Lcom/gen5w/launcher/ipc/DriveModeStore;
.super Ljava/lang/Object;
.source "DriveModeStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;
    }
.end annotation


# static fields
.field public static final SETTING:Ljava/lang/String; = "drivemode_notification"

.field private static final TAG:Ljava/lang/String; = "Gen5WDrive"

.field private static final VALUES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static listener:Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;

.field private static logFile:Ljava/io/File;

.field private static observer:Landroid/database/ContentObserver;

.field private static resolver:Landroid/content/ContentResolver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Z)V
    .registers 1

    .line 27
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->read(Z)V

    return-void
.end method

.method public static current()Ljava/lang/String;
    .registers 3

    .line 107
    sget-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    monitor-enter v0

    .line 108
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v2, "drive.mode"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_f
    move-exception v1

    .line 109
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public static mergeInto(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 113
    sget-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    monitor-enter v0

    .line 114
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    invoke-interface {p0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 115
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method static normalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 96
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "ECO"

    .line 97
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_80

    const-string v1, "\uc5d0\ucf54"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_80

    :cond_1f
    const-string v1, "SPORT"

    .line 98
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7d

    const-string v1, "\uc2a4\ud3ec\uce20"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_7d

    :cond_30
    const-string v1, "SMART"

    .line 99
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    const-string v1, "\uc2a4\ub9c8\ud2b8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_41

    goto :goto_7a

    :cond_41
    const-string v1, "NORMAL"

    .line 100
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_77

    const-string v1, "\ub178\uba40"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_77

    const-string v1, "COMFORT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_77

    const-string v1, "\ucef4\ud3ec\ud2b8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    goto :goto_77

    :cond_62
    const-string v1, "SNOW"

    .line 101
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_74

    const-string v1, "\uc2a4\ub178\uc6b0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_73

    goto :goto_74

    :cond_73
    return-object v0

    :cond_74
    :goto_74
    const-string p0, "SNOW"

    return-object p0

    :cond_77
    :goto_77
    const-string p0, "NORMAL"

    return-object p0

    :cond_7a
    :goto_7a
    const-string p0, "SMART"

    return-object p0

    :cond_7d
    :goto_7d
    const-string p0, "SPORT"

    return-object p0

    :cond_80
    :goto_80
    const-string p0, "ECO"

    return-object p0
.end method

.method private static note(Ljava/lang/String;)V
    .registers 8

    const-string v0, "Gen5WDrive"

    .line 119
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    sget-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->logFile:Ljava/io/File;

    if-nez v0, :cond_a

    return-void

    :cond_a
    const/4 v1, 0x0

    .line 124
    :try_start_b
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x10000

    cmp-long v6, v2, v4

    if-lez v6, :cond_19

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 125
    :cond_19
    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_1f} :catch_63
    .catchall {:try_start_b .. :try_end_1f} :catchall_5b

    .line 126
    :try_start_1f
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_1f .. :try_end_53} :catch_64
    .catchall {:try_start_1f .. :try_end_53} :catchall_59

    if-eqz v2, :cond_67

    .line 132
    :goto_55
    :try_start_55
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_58
    .catch Ljava/lang/Throwable; {:try_start_55 .. :try_end_58} :catch_67

    goto :goto_67

    :catchall_59
    move-exception p0

    goto :goto_5d

    :catchall_5b
    move-exception p0

    move-object v2, v1

    :goto_5d
    if-eqz v2, :cond_62

    :try_start_5f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_5f .. :try_end_62} :catch_62

    .line 136
    :catch_62
    :cond_62
    throw p0

    :catch_63
    move-object v2, v1

    :catch_64
    if-eqz v2, :cond_67

    goto :goto_55

    :catch_67
    :cond_67
    :goto_67
    return-void
.end method

.method private static read(Z)V
    .registers 7

    .line 77
    :try_start_0
    sget-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->resolver:Landroid/content/ContentResolver;

    const-string v1, "drivemode_notification"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_a

    :catch_9
    const/4 v0, 0x0

    .line 80
    :goto_a
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 81
    sget-object v2, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v3, "drive.mode"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 82
    sget-object v3, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    monitor-enter v3

    if-eqz v0, :cond_27

    .line 83
    :try_start_1d
    sget-object v4, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v5, "drive.mode_raw"

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2e

    :catchall_25
    move-exception p0

    goto :goto_7d

    :cond_27
    sget-object v4, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v5, "drive.mode_raw"

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2e
    if-eqz v1, :cond_38

    .line 84
    sget-object v4, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v5, "drive.mode"

    invoke-interface {v4, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3f

    :cond_38
    sget-object v4, Lcom/gen5w/launcher/ipc/DriveModeStore;->VALUES:Ljava/util/Map;

    const-string v5, "drive.mode"

    invoke-interface {v4, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :goto_3f
    monitor-exit v3
    :try_end_40
    .catchall {:try_start_1d .. :try_end_40} :catchall_25

    .line 86
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p0, :cond_4a

    const-string v4, "change "

    goto :goto_4c

    :cond_4a
    const-string v4, "start "

    :goto_4c
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "drivemode_notification"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->note(Ljava/lang/String;)V

    .line 87
    sget-object v0, Lcom/gen5w/launcher/ipc/DriveModeStore;->listener:Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;

    if-eqz p0, :cond_7c

    if-eqz v0, :cond_7c

    if-eqz v1, :cond_7c

    .line 88
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7c

    .line 89
    invoke-interface {v0, v1}, Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;->onDriveModeChanged(Ljava/lang/String;)V

    :cond_7c
    return-void

    .line 85
    :goto_7d
    :try_start_7d
    monitor-exit v3
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_25

    throw p0
.end method

.method public static declared-synchronized start(Landroid/content/Context;Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;)V
    .registers 6

    const-class v0, Lcom/gen5w/launcher/ipc/DriveModeStore;

    monitor-enter v0

    .line 44
    :try_start_3
    sput-object p1, Lcom/gen5w/launcher/ipc/DriveModeStore;->listener:Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;

    .line 45
    sget-object p1, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_5d

    if-eqz p1, :cond_b

    monitor-exit v0

    return-void

    .line 46
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sput-object p1, Lcom/gen5w/launcher/ipc/DriveModeStore;->resolver:Landroid/content/ContentResolver;

    .line 47
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "drivemode_log.txt"

    invoke-direct {p1, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object p1, Lcom/gen5w/launcher/ipc/DriveModeStore;->logFile:Ljava/io/File;

    .line 48
    new-instance p0, Lcom/gen5w/launcher/ipc/DriveModeStore$1;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/ipc/DriveModeStore$1;-><init>(Landroid/os/Handler;)V

    sput-object p0, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;
    :try_end_32
    .catchall {:try_start_b .. :try_end_32} :catchall_5d

    const/4 p0, 0x0

    :try_start_33
    const-string p1, "drivemode_notification"

    .line 55
    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 56
    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->resolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, p1, p0, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_33 .. :try_end_40} :catch_41
    .catchall {:try_start_33 .. :try_end_40} :catchall_5d

    goto :goto_58

    :catch_41
    move-exception p1

    :try_start_42
    const-string v1, "Gen5WDrive"

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot watch drivemode_notification: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    :goto_58
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/DriveModeStore;->read(Z)V
    :try_end_5b
    .catchall {:try_start_42 .. :try_end_5b} :catchall_5d

    .line 61
    monitor-exit v0

    return-void

    :catchall_5d
    move-exception p0

    .line 43
    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized stop()V
    .registers 3

    const-class v0, Lcom/gen5w/launcher/ipc/DriveModeStore;

    monitor-enter v0

    .line 64
    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;

    if-eqz v1, :cond_12

    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->resolver:Landroid/content/ContentResolver;
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_19

    if-eqz v1, :cond_12

    .line 66
    :try_start_b
    sget-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->resolver:Landroid/content/ContentResolver;

    sget-object v2, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_12} :catch_12
    .catchall {:try_start_b .. :try_end_12} :catchall_19

    :catch_12
    :cond_12
    const/4 v1, 0x0

    .line 70
    :try_start_13
    sput-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->observer:Landroid/database/ContentObserver;

    .line 71
    sput-object v1, Lcom/gen5w/launcher/ipc/DriveModeStore;->listener:Lcom/gen5w/launcher/ipc/DriveModeStore$Listener;
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_19

    .line 72
    monitor-exit v0

    return-void

    :catchall_19
    move-exception v1

    .line 63
    monitor-exit v0

    throw v1
.end method
