.class public final Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;
.super Ljava/lang/Object;
.source "LiveAudioAnalyzer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;
    }
.end annotation


# static fields
.field public static final BANDS:I = 0x1e

.field private static final BAND_AVG:[F

.field private static final BAND_PEAK:[F

.field private static final LEVELS:[F

.field private static final LISTENERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_HZ:F = 14000.0f

.field private static final MIN_HZ:F = 50.0f

.field private static final SILENCE_MS:J = 0x5dcL

.field public static final STATE_FALLBACK:I = 0x0

.field public static final STATE_IDLE:I = 0x2

.field public static final STATE_LIVE:I = 0x1

.field private static final TAG:Ljava/lang/String; = "Gen5WViz"

.field private static edges:[I = null

.field private static edgesBins:I = 0x0

.field private static edgesHzPerBin:F = 0.0f

.field private static failed:Z = false

.field private static failedAt:J = 0x0L

.field private static gain:F = 60.0f

.field private static lastSoundAt:J

.field private static live:Z

.field private static state:I

.field private static visualizer:Landroid/media/audiofx/Visualizer;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    const/16 v0, 0x1e

    .line 36
    new-array v1, v0, [F

    sput-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LEVELS:[F

    .line 45
    new-array v1, v0, [F

    sput-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_PEAK:[F

    .line 47
    new-array v0, v0, [F

    sput-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_AVG:[F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addListener(Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;)V
    .registers 2

    if-eqz p0, :cond_f

    .line 56
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

.method private static bandEdges(IF)[I
    .registers 15

    .line 191
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edges:[I

    if-eqz v0, :cond_11

    sget v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edgesBins:I

    if-ne v0, p0, :cond_11

    sget v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edgesHzPerBin:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_11

    sget-object p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edges:[I

    return-object p0

    :cond_11
    const/16 v0, 0x1f

    .line 192
    new-array v0, v0, [I

    add-int/lit8 v1, p0, -0x1

    const/high16 v2, 0x42480000    # 50.0f

    div-float/2addr v2, p1

    .line 194
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x0

    aput v2, v0, v4

    const/4 v2, 0x1

    :goto_27
    const/16 v5, 0x1e

    if-gt v2, v5, :cond_54

    const-wide/high16 v5, 0x4049000000000000L    # 50.0

    const-wide v7, 0x4071800000000000L    # 280.0

    int-to-double v9, v2

    const-wide/high16 v11, 0x403e000000000000L    # 30.0

    div-double/2addr v9, v11

    .line 196
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    mul-double v7, v7, v5

    double-to-float v5, v7

    div-float/2addr v5, p1

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/lit8 v6, v2, -0x1

    .line 197
    aget v6, v0, v6

    add-int/2addr v6, v3

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    aput v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_54
    const/16 v2, 0x1e

    :goto_56
    if-lt v2, v3, :cond_72

    rsub-int/lit8 v6, v2, 0x1e

    sub-int v6, v1, v6

    .line 202
    aget v7, v0, v2

    if-le v7, v6, :cond_62

    aput v6, v0, v2

    :cond_62
    add-int/lit8 v6, v2, -0x1

    .line 203
    aget v7, v0, v6

    aget v8, v0, v2

    if-lt v7, v8, :cond_6f

    aget v7, v0, v2

    sub-int/2addr v7, v3

    aput v7, v0, v6

    :cond_6f
    add-int/lit8 v2, v2, -0x1

    goto :goto_56

    .line 205
    :cond_72
    aget v1, v0, v4

    if-ge v1, v3, :cond_7b

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->fallbackEdges(I)[I

    move-result-object p0

    return-object p0

    .line 206
    :cond_7b
    sput-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edges:[I

    .line 207
    sput p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edgesBins:I

    .line 208
    sput p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->edgesHzPerBin:F

    return-object v0
.end method

.method public static clearListeners()V
    .registers 1

    .line 64
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static dispatch()V
    .registers 4

    const/4 v0, 0x0

    .line 219
    :goto_1
    sget-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 220
    sget-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;

    sget-object v2, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LEVELS:[F

    sget-boolean v3, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->live:Z

    invoke-interface {v1, v2, v3}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;->onLevels([FZ)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    return-void
.end method

.method private static fallbackEdges(I)[I
    .registers 7

    const/16 v0, 0x1f

    .line 213
    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_5
    const/16 v2, 0x1e

    if-gt v1, v2, :cond_1a

    add-int/lit8 v2, p0, -0x2

    int-to-long v2, v2

    int-to-long v4, v1

    mul-long v2, v2, v4

    const-wide/16 v4, 0x1e

    .line 214
    div-long/2addr v2, v4

    long-to-int v2, v2

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_1a
    return-object v0
.end method

.method static process([BI)V
    .registers 13

    if-eqz p0, :cond_119

    .line 148
    array-length v0, p0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_9

    goto/16 :goto_119

    .line 149
    :cond_9
    array-length v0, p0

    div-int/lit8 v0, v0, 0x2

    int-to-float p1, p1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr p1, v1

    .line 150
    array-length v1, p0

    int-to-float v1, v1

    div-float/2addr p1, v1

    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    if-gtz v2, :cond_19

    return-void

    .line 152
    :cond_19
    invoke-static {v0, p1}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->bandEdges(IF)[I

    move-result-object p1

    const/16 v0, 0x1e

    .line 154
    new-array v2, v0, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_24
    const/4 v6, 0x1

    if-ge v4, v0, :cond_55

    .line 157
    aget v7, p1, v4

    const/4 v8, 0x0

    :goto_2a
    add-int/lit8 v9, v4, 0x1

    aget v10, p1, v9

    if-ge v7, v10, :cond_4c

    mul-int/lit8 v9, v7, 0x2

    .line 158
    aget-byte v10, p0, v9

    int-to-float v10, v10

    add-int/2addr v9, v6

    .line 159
    aget-byte v9, p0, v9

    int-to-float v9, v9

    mul-float v10, v10, v10

    mul-float v9, v9, v9

    add-float/2addr v10, v9

    float-to-double v9, v10

    .line 160
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v9, v9

    cmpl-float v10, v9, v8

    if-lez v10, :cond_49

    move v8, v9

    :cond_49
    add-int/lit8 v7, v7, 0x1

    goto :goto_2a

    .line 163
    :cond_4c
    aput v8, v2, v4

    cmpl-float v4, v8, v5

    if-lez v4, :cond_53

    move v5, v8

    :cond_53
    move v4, v9

    goto :goto_24

    .line 166
    :cond_55
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    const/high16 v4, 0x40000000    # 2.0f

    cmpl-float v4, v5, v4

    if-ltz v4, :cond_61

    .line 167
    sput-wide p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->lastSoundAt:J

    .line 168
    :cond_61
    sget-wide v7, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->lastSoundAt:J

    sub-long v9, p0, v7

    const-wide/16 p0, 0x5dc

    cmp-long v4, v9, p0

    if-gez v4, :cond_6c

    goto :goto_6d

    :cond_6c
    const/4 v6, 0x0

    :goto_6d
    const/high16 p0, 0x41000000    # 8.0f

    .line 170
    sget p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->gain:F

    const v4, 0x3f7eb852    # 0.995f

    mul-float p1, p1, v4

    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sput p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->gain:F

    const/high16 p0, 0x3fc00000    # 1.5f

    .line 171
    sget p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->gain:F

    const v4, 0x3ccccccd    # 0.025f

    mul-float p1, p1, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_8d
    if-ge v3, v0, :cond_113

    .line 175
    sget-object p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_PEAK:[F

    aget v4, v2, v3

    sget-object v5, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_PEAK:[F

    aget v5, v5, v3

    const v7, 0x3f7df3b6    # 0.992f

    mul-float v5, v5, v7

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    aput v4, p1, v3

    .line 176
    sget-object p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_PEAK:[F

    aget p1, p1, v3

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 177
    aget v4, v2, v3

    cmpg-float v4, v4, v1

    if-gtz v4, :cond_b2

    const/4 p1, 0x0

    goto :goto_c3

    :cond_b2
    const-wide/high16 v4, 0x4034000000000000L    # 20.0

    aget v7, v2, v3

    div-float/2addr v7, p1

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->log10(D)D

    move-result-wide v7

    mul-double v7, v7, v4

    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    add-double/2addr v7, v4

    div-double/2addr v7, v4

    double-to-float p1, v7

    :goto_c3
    const/high16 v4, 0x3f800000    # 1.0f

    .line 178
    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 180
    sget-object v5, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_AVG:[F

    aget v7, v5, v3

    sget-object v8, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_AVG:[F

    aget v8, v8, v3

    sub-float v8, p1, v8

    const v9, 0x3da3d70a    # 0.08f

    mul-float v8, v8, v9

    add-float/2addr v7, v8

    aput v7, v5, v3

    .line 181
    sget-object v5, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->BAND_AVG:[F

    aget v5, v5, v3

    sub-float v5, p1, v5

    const v7, 0x3f4ccccd    # 0.8f

    mul-float v5, v5, v7

    add-float/2addr p1, v5

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 182
    sget-object v4, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LEVELS:[F

    aget v4, v4, v3

    .line 183
    sget-object v5, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LEVELS:[F

    cmpl-float v7, p1, v4

    if-lez v7, :cond_105

    sub-float/2addr p1, v4

    const v7, 0x3f333333    # 0.7f

    mul-float p1, p1, v7

    add-float/2addr v4, p1

    goto :goto_10d

    :cond_105
    sub-float p1, v4, p1

    const v7, 0x3e99999a    # 0.3f

    mul-float p1, p1, v7

    sub-float/2addr v4, p1

    :goto_10d
    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8d

    .line 185
    :cond_113
    sput-boolean v6, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->live:Z

    .line 186
    invoke-static {}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->dispatch()V

    return-void

    :cond_119
    :goto_119
    return-void
.end method

.method public static removeListener(Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;)V
    .registers 2

    .line 60
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public static setWanted(Z)V
    .registers 1

    .line 69
    invoke-static {p0, p0}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->update(ZZ)V

    return-void
.end method

.method private static start()V
    .registers 6

    .line 100
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->visualizer:Landroid/media/audiofx/Visualizer;

    if-nez v0, :cond_85

    sget-boolean v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failed:Z

    if-eqz v0, :cond_a

    goto/16 :goto_85

    :cond_a
    const/4 v0, 0x1

    .line 102
    :try_start_b
    new-instance v1, Landroid/media/audiofx/Visualizer;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/media/audiofx/Visualizer;-><init>(I)V

    .line 103
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getCaptureSizeRange()[I

    move-result-object v3

    .line 104
    aget v4, v3, v2

    const/16 v5, 0x400

    aget v3, v3, v0

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/media/audiofx/Visualizer;->setCaptureSize(I)I

    .line 105
    invoke-static {}, Landroid/media/audiofx/Visualizer;->getMaxCaptureRate()I

    move-result v3

    const/16 v4, 0x4e20

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 106
    new-instance v4, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$1;

    invoke-direct {v4}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$1;-><init>()V

    invoke-virtual {v1, v4, v3, v2, v0}, Landroid/media/audiofx/Visualizer;->setDataCaptureListener(Landroid/media/audiofx/Visualizer$OnDataCaptureListener;IZZ)I

    .line 116
    invoke-virtual {v1, v0}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I

    .line 117
    sput-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->visualizer:Landroid/media/audiofx/Visualizer;

    const-string v2, "Gen5WViz"

    .line 118
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "live eq started, capture "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/media/audiofx/Visualizer;->getCaptureSize()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " @ "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mHz"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_64} :catch_65

    goto :goto_84

    :catch_65
    move-exception v1

    .line 120
    sput-boolean v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failed:Z

    .line 121
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failedAt:J

    const-string v0, "Gen5WViz"

    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "live eq unavailable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_84
    return-void

    :cond_85
    :goto_85
    return-void
.end method

.method public static state()I
    .registers 1

    .line 96
    sget v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->state:I

    return v0
.end method

.method private static stop()V
    .registers 2

    .line 127
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->visualizer:Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    .line 128
    sput-object v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->visualizer:Landroid/media/audiofx/Visualizer;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 131
    :try_start_8
    invoke-virtual {v0, v1}, Landroid/media/audiofx/Visualizer;->setEnabled(Z)I
    :try_end_b
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_b} :catch_b

    .line 135
    :catch_b
    :try_start_b
    invoke-virtual {v0}, Landroid/media/audiofx/Visualizer;->release()V
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_e} :catch_e

    .line 139
    :catch_e
    :cond_e
    sget-boolean v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->live:Z

    if-eqz v0, :cond_1d

    .line 140
    sput-boolean v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->live:Z

    .line 141
    sget-object v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LEVELS:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 142
    invoke-static {}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->dispatch()V

    :cond_1d
    return-void
.end method

.method public static update(ZZ)V
    .registers 10

    invoke-static {p0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->eqWanted(Z)Z

    move-result p0

    .line 78
    sget-boolean v0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failed:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sget-wide v4, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failedAt:J

    sub-long v6, v2, v4

    const-wide/16 v2, 0x2710

    cmp-long v0, v6, v2

    if-lez v0, :cond_19

    .line 79
    sput-boolean v1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->failed:Z

    :cond_19
    if-eqz p0, :cond_27

    .line 81
    sget-object p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_27

    .line 82
    invoke-static {}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->start()V

    goto :goto_2a

    .line 84
    :cond_27
    invoke-static {}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->stop()V

    :goto_2a
    if-nez p1, :cond_2e

    const/4 p0, 0x2

    goto :goto_35

    .line 86
    :cond_2e
    sget-object p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->visualizer:Landroid/media/audiofx/Visualizer;

    if-eqz p0, :cond_34

    const/4 p0, 0x1

    goto :goto_35

    :cond_34
    const/4 p0, 0x0

    .line 87
    :goto_35
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->eqState(I)I

    move-result p0

    sget p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->state:I

    if-eq p0, p1, :cond_57

    .line 88
    sput p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->state:I

    .line 89
    :goto_3f
    sget-object p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v1, p0, :cond_57

    .line 90
    sget-object p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->LISTENERS:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;

    sget p1, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->state:I

    invoke-interface {p0, p1}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;->onState(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3f

    :cond_57
    return-void
.end method
