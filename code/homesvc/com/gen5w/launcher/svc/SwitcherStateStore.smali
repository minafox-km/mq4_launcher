.class final Lcom/gen5w/launcher/svc/SwitcherStateStore;
.super Ljava/lang/Object;
.source "SwitcherStateStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    }
.end annotation


# instance fields
.field private final stateFile:Ljava/io/File;

.field private final tmpFile:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 4

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_c

    .line 29
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 31
    :cond_c
    new-instance v0, Ljava/io/File;

    const-string v1, "switcher-state.properties"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    .line 32
    new-instance v0, Ljava/io/File;

    const-string v1, "switcher-state.properties.tmp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->tmpFile:Ljava/io/File;

    .line 33
    return-void
.end method

.method private static nonNull(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 109
    if-nez p0, :cond_4

    const-string p0, ""

    :cond_4
    return-object p0
.end method


# virtual methods
.method declared-synchronized load()Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
    .registers 7

    .prologue
    .line 36
    monitor-enter p0

    :try_start_1
    new-instance v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;-><init>()V

    .line 37
    iget-object v1, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_13

    .line 38
    const/4 v1, 0x3

    iput v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_c5

    .line 70
    :cond_11
    :goto_11
    monitor-exit p0

    return-object v0

    .line 41
    :cond_13
    :try_start_13
    new-instance v1, Ljava/util/Properties;

    invoke-direct {v1}, Ljava/util/Properties;-><init>()V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_c5

    .line 42
    const/4 v3, 0x0

    .line 44
    :try_start_19
    new-instance v2, Ljava/io/FileInputStream;

    iget-object v4, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-direct {v2, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_20} :catch_cd
    .catchall {:try_start_19 .. :try_end_20} :catchall_ca

    .line 45
    :try_start_20
    invoke-virtual {v1, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_23} :catch_95
    .catchall {:try_start_20 .. :try_end_23} :catchall_be

    .line 47
    :try_start_23
    const-string v3, "schemaVersion"

    const-string v4, "1"

    invoke-virtual {v1, v3, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I
    :try_end_35
    .catch Ljava/lang/NumberFormatException; {:try_start_23 .. :try_end_35} :catch_90
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_35} :catch_95
    .catchall {:try_start_23 .. :try_end_35} :catchall_be

    .line 51
    :goto_35
    :try_start_35
    const-string v3, "true"

    const-string v4, "homeEnabled"

    const-string v5, "false"

    invoke-virtual {v1, v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    .line 52
    const-string v3, "true"

    const-string v4, "userChoseStock"

    const-string v5, "false"

    invoke-virtual {v1, v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_55} :catch_95
    .catchall {:try_start_35 .. :try_end_55} :catchall_be

    .line 54
    const/4 v3, 0x0

    :try_start_56
    const-string v4, "strikes"

    const-string v5, "0"

    invoke-virtual {v1, v4, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I
    :try_end_6c
    .catch Ljava/lang/NumberFormatException; {:try_start_56 .. :try_end_6c} :catch_b9
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_6c} :catch_95
    .catchall {:try_start_56 .. :try_end_6c} :catchall_be

    .line 58
    :goto_6c
    :try_start_6c
    const-string v3, "trippedReason"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->nonNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 59
    const-string v3, "lastEvent"

    const-string v4, "loaded"

    invoke-virtual {v1, v3, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->nonNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_88} :catch_95
    .catchall {:try_start_6c .. :try_end_88} :catchall_be

    .line 63
    if-eqz v2, :cond_11

    .line 65
    :try_start_8a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_8d} :catch_8e
    .catchall {:try_start_8a .. :try_end_8d} :catchall_c5

    goto :goto_11

    .line 66
    :catch_8e
    move-exception v1

    goto :goto_11

    .line 48
    :catch_90
    move-exception v3

    .line 49
    const/4 v3, 0x1

    :try_start_92
    iput v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_94} :catch_95
    .catchall {:try_start_92 .. :try_end_94} :catchall_be

    goto :goto_35

    .line 60
    :catch_95
    move-exception v1

    .line 61
    :goto_96
    :try_start_96
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "load_error:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;
    :try_end_af
    .catchall {:try_start_96 .. :try_end_af} :catchall_be

    .line 63
    if-eqz v2, :cond_11

    .line 65
    :try_start_b1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_b4} :catch_b6
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_c5

    goto/16 :goto_11

    .line 66
    :catch_b6
    move-exception v1

    goto/16 :goto_11

    .line 55
    :catch_b9
    move-exception v3

    .line 56
    const/4 v3, 0x0

    :try_start_bb
    iput v3, v0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I
    :try_end_bd
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_bd} :catch_95
    .catchall {:try_start_bb .. :try_end_bd} :catchall_be

    goto :goto_6c

    .line 63
    :catchall_be
    move-exception v0

    :goto_bf
    if-eqz v2, :cond_c4

    .line 65
    :try_start_c1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_c4
    .catch Ljava/io/IOException; {:try_start_c1 .. :try_end_c4} :catch_c8
    .catchall {:try_start_c1 .. :try_end_c4} :catchall_c5

    .line 69
    :cond_c4
    :goto_c4
    :try_start_c4
    throw v0
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c5

    .line 36
    :catchall_c5
    move-exception v0

    monitor-exit p0

    throw v0

    .line 66
    :catch_c8
    move-exception v1

    goto :goto_c4

    .line 63
    :catchall_ca
    move-exception v0

    move-object v2, v3

    goto :goto_bf

    .line 60
    :catch_cd
    move-exception v1

    move-object v2, v3

    goto :goto_96
.end method

.method declared-synchronized save(Lcom/gen5w/launcher/svc/SwitcherStateStore$State;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 74
    monitor-enter p0

    :try_start_2
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 75
    const-string v2, "schemaVersion"

    const/4 v3, 0x3

    iget v4, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 76
    const-string v2, "homeEnabled"

    iget-boolean v3, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->homeEnabled:Z

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 77
    const-string v2, "userChoseStock"

    iget-boolean v3, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->userChoseStock:Z

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 78
    const-string v2, "strikes"

    const/4 v3, 0x0

    iget v4, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->strikes:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 79
    const-string v2, "trippedReason"

    iget-object v3, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    invoke-static {v3}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->nonNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 80
    const-string v2, "lastEvent"

    iget-object v3, p1, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    invoke-static {v3}, Lcom/gen5w/launcher/svc/SwitcherStateStore;->nonNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    :try_end_53
    .catchall {:try_start_2 .. :try_end_53} :catchall_ba

    .line 84
    :try_start_53
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->tmpFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_5a} :catch_92
    .catchall {:try_start_53 .. :try_end_5a} :catchall_b3

    .line 85
    :try_start_5a
    const-string v3, "Gen5WLauncher HomeSwitcher Failsafe State"

    invoke-virtual {v0, v2, v3}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 86
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 87
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    .line 88
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_6c} :catch_c4
    .catchall {:try_start_5a .. :try_end_6c} :catchall_c1

    .line 89
    const/4 v0, 0x0

    .line 90
    :try_start_6d
    iget-object v2, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->tmpFile:Ljava/io/File;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_8b

    .line 91
    iget-object v2, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_84

    .line 92
    iget-object v2, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 94
    :cond_84
    iget-object v2, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->tmpFile:Ljava/io/File;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore;->stateFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_8b
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_8b} :catch_92
    .catchall {:try_start_6d .. :try_end_8b} :catchall_b3

    .line 99
    :cond_8b
    if-eqz v1, :cond_90

    .line 101
    :try_start_8d
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_90} :catch_bd
    .catchall {:try_start_8d .. :try_end_90} :catchall_ba

    .line 106
    :cond_90
    :goto_90
    monitor-exit p0

    return-void

    .line 96
    :catch_92
    move-exception v0

    .line 97
    :goto_93
    :try_start_93
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[HomeSwitcher] failed to save state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_ab
    .catchall {:try_start_93 .. :try_end_ab} :catchall_b3

    .line 99
    if-eqz v1, :cond_90

    .line 101
    :try_start_ad
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_b0} :catch_b1
    .catchall {:try_start_ad .. :try_end_b0} :catchall_ba

    goto :goto_90

    .line 102
    :catch_b1
    move-exception v0

    goto :goto_90

    .line 99
    :catchall_b3
    move-exception v0

    :goto_b4
    if-eqz v1, :cond_b9

    .line 101
    :try_start_b6
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_b6 .. :try_end_b9} :catch_bf
    .catchall {:try_start_b6 .. :try_end_b9} :catchall_ba

    .line 105
    :cond_b9
    :goto_b9
    :try_start_b9
    throw v0
    :try_end_ba
    .catchall {:try_start_b9 .. :try_end_ba} :catchall_ba

    .line 74
    :catchall_ba
    move-exception v0

    monitor-exit p0

    throw v0

    .line 102
    :catch_bd
    move-exception v0

    goto :goto_90

    :catch_bf
    move-exception v1

    goto :goto_b9

    .line 99
    :catchall_c1
    move-exception v0

    move-object v1, v2

    goto :goto_b4

    .line 96
    :catch_c4
    move-exception v0

    move-object v1, v2

    goto :goto_93
.end method
