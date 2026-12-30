.class final Lcom/gen5w/launcher/svc/DriveFuelTracker;
.super Ljava/lang/Object;
.source "DriveFuelTracker.java"


# static fields
.field private static final MAX_SPEED_DT_MS:J = 0x3a98L

.field private static final MIN_SEG_DIST_KM:D = 0.05

.field private static final MIN_VALID_WALL_MS:J = 0x16f5e66e800L

.field private static final RESET_OFF_MS:J = 0x36ee80L

.field private static final SAVE_ACTIVE_INTERVAL_MS:J = 0x7530L


# instance fields
.field private hasBaselineSlot:Z

.field private lastActiveWallMs:J

.field private lastSavedWallMs:J

.field private lastSlot:I

.field private lastSpeedElapsedMs:J

.field private lastSpeedKmh:F

.field private segDistKm:D

.field private segmentCount:I

.field private final stateFile:Ljava/io/File;

.field private final tmpFile:Ljava/io/File;

.field private totalDistKm:D

.field private totalFuelL:D

.field private wasActive:Z


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSlot:I

    .line 41
    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_12

    .line 42
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 44
    :cond_12
    if-eqz p1, :cond_30

    new-instance v0, Ljava/io/File;

    const-string v2, "drive-fuel.properties"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1b
    iput-object v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    .line 45
    if-eqz p1, :cond_26

    new-instance v1, Ljava/io/File;

    const-string v0, "drive-fuel.properties.tmp"

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_26
    iput-object v1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->tmpFile:Ljava/io/File;

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->load(J)V

    .line 47
    return-void

    :cond_30
    move-object v0, v1

    .line 44
    goto :goto_1b
.end method

.method private declared-synchronized load(J)V
    .registers 14

    .prologue
    const-wide v8, 0x16f5e66e800L

    const-wide/16 v6, 0x0

    .line 131
    monitor-enter p0

    :try_start_8
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_a4

    move-result v0

    if-nez v0, :cond_16

    .line 158
    :cond_14
    :goto_14
    monitor-exit p0

    return-void

    .line 132
    :cond_16
    :try_start_16
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V
    :try_end_1b
    .catchall {:try_start_16 .. :try_end_1b} :catchall_a4

    .line 133
    const/4 v1, 0x0

    .line 135
    :try_start_1c
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_23} :catch_a7
    .catchall {:try_start_1c .. :try_end_23} :catchall_b6

    .line 136
    :try_start_23
    invoke-virtual {v2, v0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 137
    const-string v1, "totalDistKm"

    invoke-virtual {v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v4, 0x0

    invoke-static {v1, v4, v5}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->parseDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    .line 138
    const-string v1, "totalFuelL"

    invoke-virtual {v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v4, 0x0

    invoke-static {v1, v4, v5}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->parseDouble(Ljava/lang/String;D)D

    move-result-wide v4

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    .line 139
    const-string v1, "segmentCount"

    invoke-virtual {v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v4, 0x0

    invoke-static {v1, v4, v5}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->parseLong(Ljava/lang/String;J)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segmentCount:I

    .line 140
    const-string v1, "lastActiveWallMs"

    invoke-virtual {v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->parseLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_5f} :catch_c7
    .catchall {:try_start_23 .. :try_end_5f} :catchall_c3

    .line 145
    if-eqz v0, :cond_64

    .line 146
    :try_start_61
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_64} :catch_bf
    .catchall {:try_start_61 .. :try_end_64} :catchall_a4

    .line 149
    :cond_64
    :goto_64
    :try_start_64
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    cmpg-double v0, v0, v6

    if-ltz v0, :cond_80

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    cmpg-double v0, v0, v6

    if-ltz v0, :cond_80

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_80

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 150
    :cond_80
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->resetLocked()V

    .line 152
    :cond_83
    cmp-long v0, p1, v8

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    cmp-long v0, v0, v8

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    sub-long v0, p1, v0

    const-wide/32 v2, 0x36ee80

    cmp-long v0, v0, v2

    if-lez v0, :cond_14

    .line 154
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->resetLocked()V

    .line 155
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    .line 156
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V
    :try_end_a2
    .catchall {:try_start_64 .. :try_end_a2} :catchall_a4

    goto/16 :goto_14

    .line 131
    :catchall_a4
    move-exception v0

    monitor-exit p0

    throw v0

    .line 141
    :catch_a7
    move-exception v0

    move-object v0, v1

    .line 142
    :goto_a9
    :try_start_a9
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->resetLocked()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_c3

    .line 145
    if-eqz v0, :cond_14

    .line 146
    :try_start_ae
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_b3
    .catchall {:try_start_ae .. :try_end_b1} :catchall_a4

    goto/16 :goto_14

    :catch_b3
    move-exception v0

    goto/16 :goto_14

    .line 145
    :catchall_b6
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    :goto_b9
    if-eqz v3, :cond_be

    .line 146
    :try_start_bb
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_be
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_be} :catch_c1
    .catchall {:try_start_bb .. :try_end_be} :catchall_a4

    .line 148
    :cond_be
    :goto_be
    :try_start_be
    throw v2
    :try_end_bf
    .catchall {:try_start_be .. :try_end_bf} :catchall_a4

    .line 146
    :catch_bf
    move-exception v0

    goto :goto_64

    :catch_c1
    move-exception v0

    goto :goto_be

    .line 145
    :catchall_c3
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    goto :goto_b9

    .line 141
    :catch_c7
    move-exception v1

    goto :goto_a9
.end method

.method private static parseDouble(Ljava/lang/String;D)D
    .registers 4

    .prologue
    .line 189
    if-nez p0, :cond_3

    .line 190
    :goto_2
    return-wide p1

    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_a} :catch_c

    move-result-wide p1

    goto :goto_2

    :catch_c
    move-exception v0

    goto :goto_2
.end method

.method private static parseLong(Ljava/lang/String;J)J
    .registers 4

    .prologue
    .line 194
    if-nez p0, :cond_3

    .line 195
    :goto_2
    return-wide p1

    :cond_3
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_a
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_a} :catch_c

    move-result-wide p1

    goto :goto_2

    :catch_c
    move-exception v0

    goto :goto_2
.end method

.method private resetLocked()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    const-wide/16 v0, 0x0

    .line 122
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    .line 123
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    .line 124
    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    .line 125
    iput v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segmentCount:I

    .line 126
    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->hasBaselineSlot:Z

    .line 127
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSlot:I

    .line 128
    return-void
.end method

.method private saveLocked(J)V
    .registers 14

    .prologue
    const/4 v0, 0x0

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 161
    iget-object v1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->tmpFile:Ljava/io/File;

    if-nez v1, :cond_c

    .line 186
    :cond_b
    :goto_b
    return-void

    .line 162
    :cond_c
    new-instance v2, Ljava/util/Properties;

    invoke-direct {v2}, Ljava/util/Properties;-><init>()V

    .line 163
    const-string v1, "totalDistKm"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%.6f"

    new-array v5, v9, [Ljava/lang/Object;

    iget-wide v6, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 164
    const-string v1, "totalFuelL"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%.6f"

    new-array v5, v9, [Ljava/lang/Object;

    iget-wide v6, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    aput-object v6, v5, v8

    invoke-static {v3, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 165
    const-string v1, "segmentCount"

    iget v3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segmentCount:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 166
    const-string v1, "lastActiveWallMs"

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    .line 169
    :try_start_55
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->tmpFile:Ljava/io/File;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_5c} :catch_99
    .catchall {:try_start_55 .. :try_end_5c} :catchall_a4

    .line 170
    :try_start_5c
    const-string v3, "Gen5WLauncher Drive Fuel Tracker"

    invoke-virtual {v2, v1, v3}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 172
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V

    .line 173
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6e
    .catch Ljava/io/IOException; {:try_start_5c .. :try_end_6e} :catch_b3
    .catchall {:try_start_5c .. :try_end_6e} :catchall_af

    .line 174
    const/4 v1, 0x0

    .line 175
    :try_start_6f
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->tmpFile:Ljava/io/File;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_8d

    .line 176
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_86

    iget-object v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 177
    :cond_86
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->tmpFile:Ljava/io/File;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->stateFile:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 179
    :cond_8d
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSavedWallMs:J
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_6f .. :try_end_8f} :catch_99
    .catchall {:try_start_6f .. :try_end_8f} :catchall_a4

    .line 182
    if-eqz v0, :cond_b

    .line 183
    :try_start_91
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_91 .. :try_end_94} :catch_96

    goto/16 :goto_b

    :catch_96
    move-exception v0

    goto/16 :goto_b

    .line 180
    :catch_99
    move-exception v1

    .line 182
    :goto_9a
    if-eqz v0, :cond_b

    .line 183
    :try_start_9c
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9f
    .catch Ljava/io/IOException; {:try_start_9c .. :try_end_9f} :catch_a1

    goto/16 :goto_b

    :catch_a1
    move-exception v0

    goto/16 :goto_b

    .line 182
    :catchall_a4
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_a7
    if-eqz v3, :cond_ac

    .line 183
    :try_start_a9
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_ac
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_ac} :catch_ad

    .line 185
    :cond_ac
    :goto_ac
    throw v2

    .line 183
    :catch_ad
    move-exception v0

    goto :goto_ac

    .line 182
    :catchall_af
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_a7

    .line 180
    :catch_b3
    move-exception v0

    move-object v0, v1

    goto :goto_9a
.end method


# virtual methods
.method declared-synchronized flush()V
    .registers 3

    .prologue
    .line 118
    monitor-enter p0

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 119
    monitor-exit p0

    return-void

    .line 118
    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized getDriveFuelFormatted()Ljava/lang/String;
    .registers 7

    .prologue
    .line 112
    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    const-wide v2, 0x3fa999999999999aL    # 0.05

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_14

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-gtz v0, :cond_18

    :cond_14
    const-string v0, "--"
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_39

    .line 114
    :goto_16
    monitor-exit p0

    return-object v0

    .line 113
    :cond_18
    :try_start_18
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    div-double/2addr v0, v2

    const-wide v2, 0x4058f9999999999aL    # 99.9

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 114
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.1f"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    aput-object v0, v4, v5

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    :try_end_37
    .catchall {:try_start_18 .. :try_end_37} :catchall_39

    move-result-object v0

    goto :goto_16

    .line 112
    :catchall_39
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method declared-synchronized onHevSegmentSample(IIJ)V
    .registers 12

    .prologue
    .line 88
    monitor-enter p0

    if-ltz p1, :cond_7

    const/16 v0, 0xff

    if-lt p1, v0, :cond_9

    .line 109
    :cond_7
    :goto_7
    monitor-exit p0

    return-void

    .line 89
    :cond_9
    :try_start_9
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->hasBaselineSlot:Z

    if-nez v0, :cond_1a

    .line 90
    iput p1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSlot:I

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->hasBaselineSlot:Z

    .line 92
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_17

    goto :goto_7

    .line 88
    :catchall_17
    move-exception v0

    monitor-exit p0

    throw v0

    .line 95
    :cond_1a
    :try_start_1a
    iget v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSlot:I

    if-eq p1, v0, :cond_7

    .line 97
    if-lez p2, :cond_49

    const/16 v0, 0x3e7

    if-ge p2, v0, :cond_49

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    const-wide v2, 0x3fa999999999999aL    # 0.05

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_49

    .line 98
    int-to-double v0, p2

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr v0, v2

    .line 99
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    add-double/2addr v2, v4

    iput-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalDistKm:D

    .line 100
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    div-double v0, v4, v0

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->totalFuelL:D

    .line 101
    iget v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segmentCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segmentCount:I

    .line 103
    :cond_49
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    .line 104
    iput p1, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSlot:I

    .line 105
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->wasActive:Z

    if-eqz v0, :cond_5e

    const-wide v0, 0x16f5e66e800L

    cmp-long v0, p3, v0

    if-ltz v0, :cond_5e

    .line 106
    iput-wide p3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    .line 108
    :cond_5e
    invoke-direct {p0, p3, p4}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V
    :try_end_61
    .catchall {:try_start_1a .. :try_end_61} :catchall_17

    goto :goto_7
.end method

.method declared-synchronized onIgnitionAndSpeed(ZFJJ)V
    .registers 14

    .prologue
    .line 51
    monitor-enter p0

    :try_start_1
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_87

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_87

    const/high16 v0, 0x43960000    # 300.0f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_87

    const/4 v0, 0x1

    move v1, v0

    .line 52
    :goto_14
    if-nez p1, :cond_1e

    if-eqz v1, :cond_8a

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v0, p2, v0

    if-lez v0, :cond_8a

    :cond_1e
    const/4 v0, 0x1

    .line 53
    :goto_1f
    if-eqz v0, :cond_a7

    .line 54
    const-wide v2, 0x16f5e66e800L

    cmp-long v2, p5, v2

    if-ltz v2, :cond_48

    .line 55
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    const-wide v4, 0x16f5e66e800L

    cmp-long v2, v2, v4

    if-ltz v2, :cond_8c

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    sub-long v2, p5, v2

    const-wide/32 v4, 0x36ee80

    cmp-long v2, v2, v4

    if-lez v2, :cond_8c

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->resetLocked()V

    .line 57
    iput-wide p5, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    .line 58
    invoke-direct {p0, p5, p6}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V

    .line 66
    :cond_48
    :goto_48
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->wasActive:Z

    .line 71
    :cond_4b
    :goto_4b
    if-eqz v1, :cond_85

    .line 72
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSpeedElapsedMs:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_81

    .line 73
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSpeedElapsedMs:J

    sub-long v2, p3, v2

    .line 74
    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_81

    const-wide/16 v4, 0x3a98

    cmp-long v1, v2, v4

    if-gtz v1, :cond_81

    if-eqz v0, :cond_81

    .line 75
    iget v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSpeedKmh:F

    add-float/2addr v0, p2

    float-to-double v0, v0

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v4

    .line 76
    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    cmpl-double v4, v0, v4

    if-ltz v4, :cond_81

    .line 77
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    long-to-double v2, v2

    mul-double/2addr v0, v2

    const-wide v2, 0x414b774000000000L    # 3600000.0

    div-double/2addr v0, v2

    add-double/2addr v0, v4

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->segDistKm:D

    .line 81
    :cond_81
    iput p2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSpeedKmh:F

    .line 82
    iput-wide p3, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSpeedElapsedMs:J
    :try_end_85
    .catchall {:try_start_1 .. :try_end_85} :catchall_a4

    .line 84
    :cond_85
    monitor-exit p0

    return-void

    .line 51
    :cond_87
    const/4 v0, 0x0

    move v1, v0

    goto :goto_14

    .line 52
    :cond_8a
    const/4 v0, 0x0

    goto :goto_1f

    .line 60
    :cond_8c
    :try_start_8c
    iput-wide p5, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastActiveWallMs:J

    .line 61
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSavedWallMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_a0

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->lastSavedWallMs:J

    sub-long v2, p5, v2

    const-wide/16 v4, 0x7530

    cmp-long v2, v2, v4

    if-ltz v2, :cond_48

    .line 62
    :cond_a0
    invoke-direct {p0, p5, p6}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V
    :try_end_a3
    .catchall {:try_start_8c .. :try_end_a3} :catchall_a4

    goto :goto_48

    .line 51
    :catchall_a4
    move-exception v0

    monitor-exit p0

    throw v0

    .line 67
    :cond_a7
    :try_start_a7
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->wasActive:Z

    if-eqz v2, :cond_4b

    .line 68
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/DriveFuelTracker;->wasActive:Z

    .line 69
    invoke-direct {p0, p5, p6}, Lcom/gen5w/launcher/svc/DriveFuelTracker;->saveLocked(J)V
    :try_end_b1
    .catchall {:try_start_a7 .. :try_end_b1} :catchall_a4

    goto :goto_4b
.end method
