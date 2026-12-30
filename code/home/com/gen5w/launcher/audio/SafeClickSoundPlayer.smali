.class public final Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
.super Ljava/lang/Object;
.source "SafeClickSoundPlayer.java"


# static fields
.field public static final MODE_OFF:Ljava/lang/String; = "off"

.field public static final MODE_SOFT:Ljava/lang/String; = "soft"

.field public static final MODE_SYSTEM:Ljava/lang/String; = "system"


# instance fields
.field private final appContext:Landroid/content/Context;

.field private final audioManager:Landroid/media/AudioManager;

.field private volatile mode:Ljava/lang/String;

.field private softClickSoundId:I

.field private softReady:Z

.field private soundPool:Landroid/media/SoundPool;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 26
    iput v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softClickSoundId:I

    .line 27
    iput-boolean v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z

    const-string v0, "system"

    .line 28
    iput-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    .line 31
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->appContext:Landroid/content/Context;

    .line 32
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->appContext:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->audioManager:Landroid/media/AudioManager;

    return-void
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Z)Z
    .registers 2

    .line 18
    iput-boolean p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z

    return p1
.end method

.method private initSoftSynthSound(Landroid/content/Context;)V
    .registers 6

    const/4 v0, 0x0

    .line 119
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v2, "gen5w_soft_click.wav"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 120
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_15

    .line 121
    invoke-static {v1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->writeSoftClickWav(Ljava/io/File;)V

    .line 123
    :cond_15
    new-instance p1, Landroid/media/SoundPool;

    const/4 v2, 0x2

    const/4 v3, 0x3

    invoke-direct {p1, v2, v3, v0}, Landroid/media/SoundPool;-><init>(III)V

    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    .line 124
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    new-instance v2, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer$1;

    invoke-direct {v2, p0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer$1;-><init>(Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;)V

    invoke-virtual {p1, v2}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 130
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v2}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softClickSoundId:I
    :try_end_35
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_35} :catch_36

    goto :goto_38

    .line 132
    :catch_36
    iput-boolean v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z

    :goto_38
    return-void
.end method

.method private isCallOrVrActive()Z
    .registers 5

    .line 103
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 107
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_c} :catch_17

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v2, :cond_15

    const/4 v2, 0x3

    if-eq v0, v2, :cond_15

    if-ne v0, v3, :cond_16

    :cond_15
    const/4 v1, 0x1

    :cond_16
    return v1

    :catch_17
    return v1
.end method

.method private static putIntLE([BII)V
    .registers 5

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 188
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 189
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 190
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 191
    aput-byte p2, p0, p1

    return-void
.end method

.method private static putShortLE([BII)V
    .registers 4

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 195
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 196
    aput-byte p2, p0, p1

    return-void
.end method

.method private static writeSoftClickWav(Ljava/io/File;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x3f6

    .line 141
    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v2, 0x52

    aput-byte v2, v0, v1

    const/4 v2, 0x1

    const/16 v3, 0x49

    aput-byte v3, v0, v2

    const/16 v3, 0x46

    const/4 v4, 0x2

    aput-byte v3, v0, v4

    const/4 v5, 0x3

    aput-byte v3, v0, v5

    const/4 v3, 0x4

    const/16 v5, 0x3ee

    .line 145
    invoke-static {v0, v3, v5}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putIntLE([BII)V

    const/16 v3, 0x8

    const/16 v5, 0x57

    aput-byte v5, v0, v3

    const/16 v3, 0x9

    const/16 v5, 0x41

    aput-byte v5, v0, v3

    const/16 v3, 0xa

    const/16 v5, 0x56

    aput-byte v5, v0, v3

    const/16 v3, 0xb

    const/16 v5, 0x45

    aput-byte v5, v0, v3

    const/16 v3, 0xc

    const/16 v5, 0x66

    aput-byte v5, v0, v3

    const/16 v3, 0xd

    const/16 v5, 0x6d

    aput-byte v5, v0, v3

    const/16 v3, 0x74

    const/16 v5, 0xe

    aput-byte v3, v0, v5

    const/16 v5, 0x20

    const/16 v6, 0xf

    aput-byte v5, v0, v6

    const/16 v6, 0x10

    .line 148
    invoke-static {v0, v6, v6}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putIntLE([BII)V

    const/16 v7, 0x14

    .line 149
    invoke-static {v0, v7, v2}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putShortLE([BII)V

    const/16 v7, 0x16

    .line 150
    invoke-static {v0, v7, v2}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putShortLE([BII)V

    const/16 v2, 0x18

    const/16 v7, 0x5622

    .line 151
    invoke-static {v0, v2, v7}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putIntLE([BII)V

    const/16 v2, 0x1c

    const v7, 0xac44

    .line 152
    invoke-static {v0, v2, v7}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putIntLE([BII)V

    .line 153
    invoke-static {v0, v5, v4}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putShortLE([BII)V

    const/16 v2, 0x22

    .line 154
    invoke-static {v0, v2, v6}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putShortLE([BII)V

    const/16 v2, 0x24

    const/16 v4, 0x64

    aput-byte v4, v0, v2

    const/16 v2, 0x61

    const/16 v4, 0x25

    aput-byte v2, v0, v4

    const/16 v4, 0x26

    aput-byte v3, v0, v4

    const/16 v3, 0x27

    aput-byte v2, v0, v3

    const/16 v2, 0x28

    const/16 v3, 0x3ca

    .line 156
    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putIntLE([BII)V

    :goto_8d
    const/16 v2, 0x1e5

    if-ge v1, v2, :cond_f7

    int-to-double v2, v1

    const-wide v4, 0x40d5888000000000L    # 22050.0

    div-double/2addr v2, v4

    neg-double v4, v2

    const-wide/high16 v6, 0x4064000000000000L    # 160.0

    mul-double v6, v6, v4

    .line 160
    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide v10, 0x4095e00000000000L    # 1400.0

    mul-double v4, v4, v10

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    sub-double/2addr v8, v4

    mul-double v6, v6, v8

    const-wide v4, 0x40b51b8a13c541dfL    # 5403.539364174444

    mul-double v4, v4, v2

    .line 161
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    const-wide v8, 0x3fe4cccccccccccdL    # 0.65

    mul-double v4, v4, v8

    const-wide v8, 0x40c0ef65da47f063L    # 8670.79572390783

    mul-double v2, v2, v8

    .line 162
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide v8, 0x3fd6666666666666L    # 0.35

    mul-double v2, v2, v8

    add-double/2addr v4, v2

    const/16 v2, -0x7fff

    const/16 v3, 0x7fff

    mul-double v4, v4, v6

    const-wide v6, 0x40cb580000000000L    # 14000.0

    mul-double v4, v4, v6

    double-to-int v4, v4

    .line 163
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-short v2, v2

    mul-int/lit8 v3, v1, 0x2

    add-int/lit8 v3, v3, 0x2c

    .line 164
    invoke-static {v0, v3, v2}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->putShortLE([BII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8d

    .line 167
    :cond_f7
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 170
    :try_start_126
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 171
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_12c
    .catchall {:try_start_126 .. :try_end_12c} :catchall_14d

    .line 173
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 175
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_14c

    .line 176
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 178
    :try_start_13a
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 179
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_140
    .catchall {:try_start_13a .. :try_end_140} :catchall_147

    .line 181
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 183
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_14c

    :catchall_147
    move-exception p0

    .line 181
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 182
    throw p0

    :cond_14c
    :goto_14c
    return-void

    :catchall_14d
    move-exception p0

    .line 173
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 174
    throw p0
.end method


# virtual methods
.method public cycleMode()Ljava/lang/String;
    .registers 3

    const-string v0, "system"

    .line 51
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "soft"

    .line 52
    iput-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    .line 53
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    if-nez v0, :cond_2b

    .line 54
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->appContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->initSoftSynthSound(Landroid/content/Context;)V

    goto :goto_2b

    :cond_18
    const-string v0, "soft"

    .line 56
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "off"

    .line 57
    iput-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    goto :goto_2b

    :cond_27
    const-string v0, "system"

    .line 59
    iput-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    .line 61
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public getMode()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public getModeDisplayLabel()Ljava/lang/String;
    .registers 3

    const-string v0, "soft"

    .line 65
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "Soft Synth"

    return-object v0

    :cond_d
    const-string v0, "off"

    .line 68
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "Muted"

    return-object v0

    :cond_1a
    const-string v0, "System"

    return-object v0
.end method

.method public playClick(Landroid/view/View;)V
    .registers 10

    const-string v0, "off"

    .line 75
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-direct {p0}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->isCallOrVrActive()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_4c

    :cond_11
    const-string v0, "soft"

    .line 78
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_39

    iget-boolean v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z

    if-eqz v0, :cond_39

    iget v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softClickSoundId:I

    if-eqz v0, :cond_39

    .line 79
    iget-object v1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    iget v2, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softClickSoundId:I

    const v3, 0x3eb33333    # 0.35f

    const v4, 0x3eb33333    # 0.35f

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v7}, Landroid/media/SoundPool;->play(IFFIIF)I

    return-void

    .line 84
    :cond_39
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_46

    .line 88
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->audioManager:Landroid/media/AudioManager;

    const/high16 v0, -0x40800000    # -1.0f

    invoke-virtual {p1, v1, v0}, Landroid/media/AudioManager;->playSoundEffect(IF)V

    goto :goto_4b

    :cond_46
    if-eqz p1, :cond_4b

    .line 90
    invoke-virtual {p1, v1}, Landroid/view/View;->playSoundEffect(I)V

    :cond_4b
    :goto_4b
    return-void

    :cond_4c
    :goto_4c
    return-void
.end method

.method public release()V
    .registers 2

    .line 95
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    if-eqz v0, :cond_c

    .line 96
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    invoke-virtual {v0}, Landroid/media/SoundPool;->release()V

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    :cond_c
    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z

    return-void
.end method

.method public setMode(Ljava/lang/String;)V
    .registers 3

    const-string v0, "soft"

    .line 40
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_16

    :cond_11
    const-string p1, "system"

    .line 43
    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    goto :goto_18

    .line 41
    :cond_16
    :goto_16
    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    :goto_18
    const-string p1, "soft"

    .line 45
    iget-object v0, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->mode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->soundPool:Landroid/media/SoundPool;

    if-nez p1, :cond_2b

    .line 46
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->appContext:Landroid/content/Context;

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->initSoftSynthSound(Landroid/content/Context;)V

    :cond_2b
    return-void
.end method
