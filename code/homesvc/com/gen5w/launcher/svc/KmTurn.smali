.class final Lcom/gen5w/launcher/svc/KmTurn;
.super Ljava/lang/Object;
.source "KmTurn.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmTurn$Lib;
    }
.end annotation


# static fields
.field private static final LIB:Ljava/lang/String; = "libExSLNavi.so"

.field private static final MODE:Ljava/lang/String; = "_ZN15CMapModeControl16updateSSViewModeEbbb"

.field private static final ROOM:Ljava/lang/String; = "WebPPictureCrop"

.field private static final ROUTE:Ljava/lang/String; = "_ZN4red27mdRoute6UpdateERKNS_15stTransformInfoERKNS_15rmBoundingBox2DIN3glm3vecILi2EdLNS5_9qualifierE0EEEEERKNS_18stRouteUpdateParamE"

.field private static final SCREEN:Ljava/lang/String; = "_ZN4red211mdTransform12World2ScreenERN3glm3vecILi2EfLNS1_9qualifierE0EEERKNS2_ILi3EfLS3_0EEERKNS_15stTransformInfoE"

.field private static final ZERO:I = 0x100f04f

.field private static falls:I

.field private static last:I

.field private static when:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method static synthetic access$000(Ljava/io/RandomAccessFile;JI)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 21
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    return-object v0
.end method

.method static call(JJ)I
    .registers 14

    .prologue
    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 214
    const-wide/16 v2, 0x4

    add-long/2addr v2, p0

    sub-long v2, p2, v2

    .line 215
    const-wide/32 v4, -0x1000000

    cmp-long v4, v2, v4

    if-ltz v4, :cond_15

    const-wide/32 v4, 0x1000000

    cmp-long v4, v2, v4

    if-ltz v4, :cond_16

    .line 223
    :cond_15
    :goto_15
    return v0

    .line 218
    :cond_16
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gez v4, :cond_1d

    move v0, v1

    .line 219
    :cond_1d
    const/16 v4, 0x17

    shr-long v4, v2, v4

    long-to-int v4, v4

    and-int/lit8 v4, v4, 0x1

    .line 220
    const/16 v5, 0x16

    shr-long v6, v2, v5

    long-to-int v5, v6

    and-int/lit8 v5, v5, 0x1

    .line 221
    const v6, 0xf000

    shl-int/lit8 v7, v0, 0xa

    or-int/2addr v6, v7

    const/16 v7, 0xc

    shr-long v8, v2, v7

    long-to-int v7, v8

    and-int/lit16 v7, v7, 0x3ff

    or-int/2addr v6, v7

    .line 222
    const v7, 0xd000

    xor-int/lit8 v4, v4, 0x1

    xor-int/2addr v4, v0

    shl-int/lit8 v4, v4, 0xd

    or-int/2addr v4, v7

    xor-int/lit8 v5, v5, 0x1

    xor-int/2addr v0, v5

    shl-int/lit8 v0, v0, 0xb

    or-int/2addr v0, v4

    shr-long/2addr v2, v1

    long-to-int v1, v2

    and-int/lit16 v1, v1, 0x7ff

    or-int/2addr v0, v1

    .line 223
    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v6

    goto :goto_15
.end method

.method private static half([B)[I
    .registers 5

    .prologue
    .line 287
    array-length v0, p0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [I

    .line 288
    const/4 v0, 0x0

    :goto_6
    array-length v2, v1

    if-ge v0, v2, :cond_1f

    .line 289
    mul-int/lit8 v2, v0, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    mul-int/lit8 v3, v0, 0x2

    add-int/lit8 v3, v3, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    aput v2, v1, v0

    .line 288
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 291
    :cond_1f
    return-object v1
.end method

.method private static halt(IZ)V
    .registers 6

    .prologue
    .line 237
    if-eqz p1, :cond_1c

    const/16 v0, 0x13

    :goto_4
    invoke-static {p0, v0}, Landroid/os/Process;->sendSignal(II)V

    .line 238
    const/4 v0, 0x0

    :goto_8
    if-eqz p1, :cond_1f

    const/16 v1, 0x28

    if-ge v0, v1, :cond_1f

    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmTurn;->stopped(I)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 239
    const-wide/16 v2, 0x1

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    .line 238
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 237
    :cond_1c
    const/16 v0, 0x12

    goto :goto_4

    .line 241
    :cond_1f
    return-void
.end method

.method static number(III)I
    .registers 6

    .prologue
    .line 228
    shl-int/lit8 v0, p0, 0x3

    or-int/2addr v0, p1

    .line 229
    const/4 v1, 0x4

    if-ge v0, v1, :cond_b

    .line 230
    if-nez v0, :cond_9

    .line 232
    :goto_8
    return p2

    .line 230
    :cond_9
    const/4 p2, -0x1

    goto :goto_8

    .line 232
    :cond_b
    or-int/lit16 v1, p2, 0x80

    shl-int/lit8 v0, v0, 0x1

    shr-int/lit8 v2, p2, 0x7

    or-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Integer;->rotateRight(II)I

    move-result p2

    goto :goto_8
.end method

.method static put(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 39
    sget v0, Lcom/gen5w/launcher/svc/KmTurn;->last:I

    if-eq p0, v0, :cond_34

    sget v0, Lcom/gen5w/launcher/svc/KmTurn;->last:I

    if-eqz v0, :cond_34

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/svc/KmTurn;->when:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x15f90

    cmp-long v0, v0, v2

    if-gez v0, :cond_34

    .line 40
    sget v0, Lcom/gen5w/launcher/svc/KmTurn;->falls:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/gen5w/launcher/svc/KmTurn;->falls:I

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "map: navigation gone soon after, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/svc/KmTurn;->falls:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 43
    :cond_34
    sget v0, Lcom/gen5w/launcher/svc/KmTurn;->falls:I

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3c

    .line 44
    const-string v0, "left alone"

    .line 73
    :goto_3b
    return-object v0

    .line 47
    :cond_3c
    :try_start_3c
    new-instance v2, Ljava/io/RandomAccessFile;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/proc/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/mem"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "rw"

    invoke-direct {v2, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5c
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_5c} :catch_67

    .line 49
    :try_start_5c
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->in(I)Lcom/gen5w/launcher/svc/KmTurn$Lib;
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_fc

    move-result-object v1

    .line 50
    if-nez v1, :cond_96

    .line 51
    const/4 v0, 0x0

    .line 69
    :try_start_63
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_66
    .catch Ljava/lang/Throwable; {:try_start_63 .. :try_end_66} :catch_67

    goto :goto_3b

    .line 71
    :catch_67
    move-exception v0

    .line 72
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "map: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3b

    .line 56
    :cond_96
    :try_start_96
    invoke-static {v1, v2, p0}, Lcom/gen5w/launcher/svc/KmTurn;->turn(Lcom/gen5w/launcher/svc/KmTurn$Lib;Ljava/io/RandomAccessFile;I)Ljava/lang/String;

    move-result-object v3

    .line 57
    invoke-static {v1, v2, p0}, Lcom/gen5w/launcher/svc/KmTurn;->thin(Lcom/gen5w/launcher/svc/KmTurn$Lib;Ljava/io/RandomAccessFile;I)Ljava/lang/String;
    :try_end_9d
    .catchall {:try_start_96 .. :try_end_9d} :catchall_f5

    move-result-object v4

    .line 59
    :try_start_9e
    iget-object v0, v1, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 61
    sget v0, Lcom/gen5w/launcher/svc/KmTurn;->last:I

    if-eq p0, v0, :cond_af

    .line 62
    sput p0, Lcom/gen5w/launcher/svc/KmTurn;->last:I

    .line 63
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/svc/KmTurn;->when:J

    .line 65
    :cond_af
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v3, :cond_101

    const-string v0, ""

    :goto_b8
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v3, :cond_115

    if-eqz v4, :cond_115

    const-string v0, ", "

    :goto_c2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez v4, :cond_118

    const-string v0, ""

    :goto_ca
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "map: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_12c

    const-string v1, "turned and thin"

    :goto_e5
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V
    :try_end_f0
    .catchall {:try_start_9e .. :try_end_f0} :catchall_fc

    .line 69
    :try_start_f0
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f3
    .catch Ljava/lang/Throwable; {:try_start_f0 .. :try_end_f3} :catch_67

    goto/16 :goto_3b

    .line 59
    :catchall_f5
    move-exception v0

    :try_start_f6
    iget-object v1, v1, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 60
    throw v0
    :try_end_fc
    .catchall {:try_start_f6 .. :try_end_fc} :catchall_fc

    .line 69
    :catchall_fc
    move-exception v0

    :try_start_fd
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 70
    throw v0
    :try_end_101
    .catch Ljava/lang/Throwable; {:try_start_fd .. :try_end_101} :catch_67

    .line 65
    :cond_101
    :try_start_101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "turn: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b8

    :cond_115
    const-string v0, ""

    goto :goto_c2

    :cond_118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "thin: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_12a
    .catchall {:try_start_101 .. :try_end_12a} :catchall_fc

    move-result-object v0

    goto :goto_ca

    :cond_12c
    move-object v1, v0

    .line 66
    goto :goto_e5
.end method

.method private static read(Ljava/io/RandomAccessFile;JI)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 276
    new-array v0, p3, [B

    .line 277
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 278
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 279
    return-object v0
.end method

.method private static stopped(I)Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 252
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/stat"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_24} :catch_44

    .line 254
    :try_start_24
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 255
    const/16 v3, 0x29

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C
    :try_end_33
    .catchall {:try_start_24 .. :try_end_33} :catchall_3f

    move-result v0

    const/16 v3, 0x54

    if-ne v0, v3, :cond_3d

    const/4 v0, 0x1

    .line 257
    :goto_39
    :try_start_39
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 260
    :goto_3c
    return v0

    :cond_3d
    move v0, v1

    .line 255
    goto :goto_39

    .line 257
    :catchall_3f
    move-exception v0

    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 258
    throw v0
    :try_end_44
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_44} :catch_44

    .line 259
    :catch_44
    move-exception v0

    move v0, v1

    .line 260
    goto :goto_3c
.end method

.method private static thin(Lcom/gen5w/launcher/svc/KmTurn$Lib;Ljava/io/RandomAccessFile;I)Ljava/lang/String;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 125
    const-string v2, "_ZN4red27mdRoute6UpdateERKNS_15stTransformInfoERKNS_15rmBoundingBox2DIN3glm3vecILi2EdLNS5_9qualifierE0EEEEERKNS_18stRouteUpdateParamE"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->find(Ljava/lang/String;)[J

    move-result-object v6

    .line 126
    const-string v2, "_ZN4red211mdTransform12World2ScreenERN3glm3vecILi2EfLNS1_9qualifierE0EEERKNS2_ILi3EfLS3_0EEERKNS_15stTransformInfoE"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->find(Ljava/lang/String;)[J

    move-result-object v4

    .line 127
    const-string v2, "WebPPictureCrop"

    move-object/from16 v0, p0

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->find(Ljava/lang/String;)[J

    move-result-object v7

    .line 128
    if-eqz v6, :cond_1e

    if-eqz v4, :cond_1e

    if-nez v7, :cond_21

    .line 129
    :cond_1e
    const-string v2, "no name"

    .line 209
    :goto_20
    return-object v2

    .line 131
    :cond_21
    move-object/from16 v0, p0

    iget-wide v2, v0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v5, 0x0

    aget-wide v8, v6, v5

    add-long/2addr v2, v8

    const/16 v5, 0xa0

    move-object/from16 v0, p1

    invoke-static {v0, v2, v3, v5}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v2

    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmTurn;->half([B)[I

    move-result-object v8

    .line 133
    const/4 v2, -0x1

    .line 134
    const/4 v3, 0x0

    :goto_37
    const/16 v5, 0x18

    if-ge v3, v5, :cond_58

    .line 135
    aget v5, v8, v3

    const v9, 0xff78

    and-int/2addr v5, v9

    const/16 v9, 0x4608

    if-ne v5, v9, :cond_52

    .line 136
    if-gez v2, :cond_55

    aget v2, v8, v3

    and-int/lit8 v2, v2, 0x7

    aget v5, v8, v3

    shr-int/lit8 v5, v5, 0x4

    and-int/lit8 v5, v5, 0x8

    or-int/2addr v2, v5

    .line 134
    :cond_52
    :goto_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 136
    :cond_55
    const/16 v2, 0x63

    goto :goto_52

    .line 139
    :cond_58
    const/4 v3, 0x4

    if-lt v2, v3, :cond_5f

    const/16 v3, 0xb

    if-le v2, v3, :cond_62

    .line 140
    :cond_5f
    const-string v2, "no view"

    goto :goto_20

    .line 143
    :cond_62
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v3, 0x0

    aget-wide v12, v4, v3

    add-long/2addr v10, v12

    const/4 v3, 0x1

    aget-wide v4, v4, v3

    const-wide/16 v12, 0x28

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v3, v4

    move-object/from16 v0, p1

    invoke-static {v0, v10, v11, v3}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmTurn;->half([B)[I

    move-result-object v5

    .line 144
    const/4 v4, -0x1

    .line 145
    const/4 v3, 0x0

    :goto_80
    add-int/lit8 v9, v3, 0x1

    array-length v10, v5

    if-ge v9, v10, :cond_bb

    .line 146
    aget v9, v5, v3

    const v10, 0xfbff

    and-int/2addr v9, v10

    const v10, 0xf102

    if-ne v9, v10, :cond_b6

    add-int/lit8 v9, v3, 0x1

    aget v9, v5, v9

    const v10, 0x8f00

    and-int/2addr v9, v10

    const/16 v10, 0x200

    if-ne v9, v10, :cond_b6

    .line 147
    if-gez v4, :cond_b9

    aget v4, v5, v3

    shr-int/lit8 v4, v4, 0xa

    and-int/lit8 v4, v4, 0x1

    add-int/lit8 v9, v3, 0x1

    aget v9, v5, v9

    shr-int/lit8 v9, v9, 0xc

    and-int/lit8 v9, v9, 0x7

    add-int/lit8 v10, v3, 0x1

    aget v10, v5, v10

    and-int/lit16 v10, v10, 0xff

    invoke-static {v4, v9, v10}, Lcom/gen5w/launcher/svc/KmTurn;->number(III)I

    move-result v4

    .line 145
    :cond_b6
    :goto_b6
    add-int/lit8 v3, v3, 0x1

    goto :goto_80

    .line 147
    :cond_b9
    const/4 v4, 0x0

    goto :goto_b6

    .line 150
    :cond_bb
    const/16 v3, 0x100

    if-lt v4, v3, :cond_c7

    const/16 v3, 0x400

    if-gt v4, v3, :cond_c7

    and-int/lit8 v3, v4, 0x3

    if-eqz v3, :cond_cb

    .line 151
    :cond_c7
    const-string v2, "no screen"

    goto/16 :goto_20

    .line 154
    :cond_cb
    const/4 v5, -0x1

    .line 155
    const/4 v3, 0x0

    :goto_cd
    add-int/lit8 v9, v3, 0x3

    array-length v10, v8

    if-ge v9, v10, :cond_eb

    .line 156
    add-int/lit8 v9, v3, 0x2

    aget v9, v8, v9

    const v10, 0xf8c0

    if-ne v9, v10, :cond_e6

    add-int/lit8 v9, v3, 0x3

    aget v9, v8, v9

    const/16 v10, 0x310c

    if-ne v9, v10, :cond_e6

    .line 157
    if-gez v5, :cond_e9

    move v5, v3

    .line 155
    :cond_e6
    :goto_e6
    add-int/lit8 v3, v3, 0x1

    goto :goto_cd

    .line 157
    :cond_e9
    const/4 v5, 0x0

    goto :goto_e6

    .line 160
    :cond_eb
    if-gtz v5, :cond_f1

    .line 161
    const-string v2, "no share"

    goto/16 :goto_20

    .line 163
    :cond_f1
    move-object/from16 v0, p0

    iget-wide v10, v0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v3, 0x0

    aget-wide v12, v6, v3

    add-long/2addr v10, v12

    mul-int/lit8 v3, v5, 0x2

    int-to-long v12, v3

    add-long/2addr v10, v12

    .line 164
    move-object/from16 v0, p0

    iget-wide v12, v0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v3, 0x0

    aget-wide v14, v7, v3

    const-wide/16 v16, 0x3

    add-long v14, v14, v16

    const-wide/16 v16, -0x4

    and-long v14, v14, v16

    add-long/2addr v12, v14

    .line 165
    invoke-static {v10, v11, v12, v13}, Lcom/gen5w/launcher/svc/KmTurn;->call(JJ)I

    move-result v6

    .line 166
    if-nez v6, :cond_117

    .line 167
    const-string v2, "too far"

    goto/16 :goto_20

    .line 169
    :cond_117
    aget v3, v8, v5

    add-int/lit8 v5, v5, 0x1

    aget v5, v8, v5

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v5, v3

    .line 171
    if-ne v5, v6, :cond_138

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13}, Lcom/gen5w/launcher/svc/KmTurn;->word(Ljava/io/RandomAccessFile;J)I

    move-result v3

    .line 172
    :goto_128
    and-int/lit8 v8, v3, -0x10

    const v9, 0x305cf8d0

    if-ne v8, v9, :cond_134

    and-int/lit8 v8, v3, 0xf

    const/4 v9, 0x4

    if-ge v8, v9, :cond_13a

    .line 173
    :cond_134
    const-string v2, "other share"

    goto/16 :goto_20

    :cond_138
    move v3, v5

    .line 171
    goto :goto_128

    .line 175
    :cond_13a
    const/16 v8, 0x9

    new-array v8, v8, [I

    const/4 v9, 0x0

    aput v3, v8, v9

    const/4 v3, 0x1

    const v9, 0x2000f8d0

    or-int/2addr v2, v9

    add-int/lit8 v4, v4, 0x8

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v2, v4

    aput v2, v8, v3

    const/4 v2, 0x2

    const v3, 0x7f7af5b2

    aput v3, v8, v2

    const/4 v2, 0x3

    const v3, 0x4770bf88

    aput v3, v8, v2

    const/4 v2, 0x4

    const v3, 0x3a90ee07

    aput v3, v8, v2

    const/4 v2, 0x5

    const v3, 0x7a04eeb6

    aput v3, v8, v2

    const/4 v2, 0x6

    const v3, 0x7a87ee67

    aput v3, v8, v2

    const/4 v2, 0x7

    const v3, 0x3a90ee17

    aput v3, v8, v2

    const/16 v2, 0x8

    const v3, -0x40ffb890

    aput v3, v8, v2

    .line 180
    const/4 v2, 0x1

    aget-wide v2, v7, v2

    array-length v4, v8

    mul-int/lit8 v4, v4, 0x4

    add-int/lit8 v4, v4, 0x4

    int-to-long v14, v4

    cmp-long v2, v2, v14

    if-gez v2, :cond_189

    .line 181
    const-string v2, "no room"

    goto/16 :goto_20

    .line 183
    :cond_189
    if-ne v5, v6, :cond_1a7

    .line 184
    const/4 v2, 0x0

    :goto_18c
    array-length v3, v8

    if-ge v2, v3, :cond_1a4

    .line 185
    mul-int/lit8 v3, v2, 0x4

    int-to-long v4, v3

    add-long/2addr v4, v12

    move-object/from16 v0, p1

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/svc/KmTurn;->word(Ljava/io/RandomAccessFile;J)I

    move-result v3

    aget v4, v8, v2

    if-eq v3, v4, :cond_1a1

    .line 186
    const-string v2, "other room"

    goto/16 :goto_20

    .line 184
    :cond_1a1
    add-int/lit8 v2, v2, 0x1

    goto :goto_18c

    .line 189
    :cond_1a4
    const/4 v2, 0x0

    goto/16 :goto_20

    .line 191
    :cond_1a7
    array-length v2, v8

    mul-int/lit8 v2, v2, 0x4

    move-object/from16 v0, p1

    invoke-static {v0, v12, v13, v2}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v3

    .line 192
    const/4 v2, 0x0

    aget-wide v14, v7, v2

    const-wide/16 v16, 0x3

    add-long v14, v14, v16

    const-wide/16 v16, -0x4

    and-long v14, v14, v16

    array-length v2, v8

    mul-int/lit8 v2, v2, 0x4

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v15, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->bytes(JI)[B

    move-result-object v4

    .line 193
    const/4 v2, 0x0

    :goto_1c5
    array-length v7, v8

    if-ge v2, v7, :cond_1f5

    .line 194
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    sget-object v9, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    mul-int/lit8 v9, v2, 0x4

    invoke-virtual {v7, v9}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    .line 195
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v9

    sget-object v14, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v9, v14}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    mul-int/lit8 v14, v2, 0x4

    invoke-virtual {v9, v14}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v9

    if-eq v7, v9, :cond_1f2

    aget v9, v8, v2

    if-eq v7, v9, :cond_1f2

    .line 196
    const-string v2, "room taken"

    goto/16 :goto_20

    .line 193
    :cond_1f2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c5

    .line 200
    :cond_1f5
    const/4 v2, 0x0

    :goto_1f6
    array-length v4, v8

    if-ge v2, v4, :cond_217

    .line 201
    mul-int/lit8 v4, v2, 0x4

    int-to-long v14, v4

    add-long/2addr v14, v12

    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    mul-int/lit8 v7, v2, 0x4

    invoke-virtual {v4, v7}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    aget v7, v8, v2

    move-object/from16 v0, p1

    invoke-static {v0, v14, v15, v4, v7}, Lcom/gen5w/launcher/svc/KmTurn;->write(Ljava/io/RandomAccessFile;JII)V

    .line 200
    add-int/lit8 v2, v2, 0x1

    goto :goto_1f6

    .line 203
    :cond_217
    const/4 v2, 0x1

    move/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 205
    :try_start_21d
    move-object/from16 v0, p1

    invoke-static {v0, v10, v11, v5, v6}, Lcom/gen5w/launcher/svc/KmTurn;->write(Ljava/io/RandomAccessFile;JII)V
    :try_end_222
    .catchall {:try_start_21d .. :try_end_222} :catchall_22b

    .line 207
    const/4 v2, 0x0

    move/from16 v0, p2

    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 209
    const/4 v2, 0x0

    goto/16 :goto_20

    .line 207
    :catchall_22b
    move-exception v2

    const/4 v3, 0x0

    move/from16 v0, p2

    invoke-static {v0, v3}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 208
    throw v2
.end method

.method private static turn(Lcom/gen5w/launcher/svc/KmTurn$Lib;Ljava/io/RandomAccessFile;I)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 79
    const-string v0, "_ZN15CMapModeControl16updateSSViewModeEbbb"

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->find(Ljava/lang/String;)[J

    move-result-object v7

    .line 80
    if-nez v7, :cond_b

    .line 81
    const-string v0, "no name"

    .line 120
    :goto_a
    return-object v0

    .line 83
    :cond_b
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v2, 0x0

    aget-wide v2, v7, v2

    add-long/2addr v0, v2

    const/4 v2, 0x1

    aget-wide v2, v7, v2

    long-to-int v2, v2

    invoke-static {p1, v0, v1, v2}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmTurn;->half([B)[I

    move-result-object v8

    .line 84
    const/4 v0, 0x4

    new-array v9, v0, [I

    .line 85
    const/4 v5, 0x0

    .line 86
    const/4 v4, 0x0

    .line 87
    const/4 v3, -0x1

    .line 88
    const/16 v2, 0x1000

    .line 89
    const/4 v1, 0x0

    .line 90
    const/4 v0, 0x0

    :goto_27
    add-int/lit8 v6, v0, 0x1

    array-length v10, v8

    if-ge v6, v10, :cond_7c

    .line 91
    aget v6, v8, v0

    const v10, 0xf04f

    if-ne v6, v10, :cond_3d

    add-int/lit8 v6, v0, 0x1

    aget v6, v8, v6

    const/16 v10, 0x100

    if-ne v6, v10, :cond_3d

    .line 92
    add-int/lit8 v4, v4, 0x1

    .line 95
    :cond_3d
    aget v6, v8, v0

    const v10, 0xfff0

    and-int/2addr v6, v10

    const v10, 0xf8b0

    if-ne v6, v10, :cond_79

    add-int/lit8 v6, v0, 0x1

    aget v6, v8, v6

    shr-int/lit8 v6, v6, 0xc

    const/4 v10, 0x1

    if-ne v6, v10, :cond_79

    .line 96
    const/4 v6, 0x3

    if-eq v5, v6, :cond_5c

    if-ltz v3, :cond_5f

    aget v6, v8, v0

    and-int/lit8 v6, v6, 0xf

    if-eq v3, v6, :cond_5f

    .line 97
    :cond_5c
    const-string v0, "other places"

    goto :goto_a

    .line 99
    :cond_5f
    aget v3, v8, v0

    and-int/lit8 v3, v3, 0xf

    .line 100
    add-int/lit8 v6, v0, 0x1

    aget v6, v8, v6

    and-int/lit16 v6, v6, 0xfff

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 101
    add-int/lit8 v6, v0, 0x1

    aget v6, v8, v6

    and-int/lit16 v6, v6, 0xfff

    add-int/2addr v1, v6

    .line 102
    add-int/lit8 v6, v5, 0x1

    aput v0, v9, v5

    move v5, v6

    .line 90
    :cond_79
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 105
    :cond_7c
    if-nez v5, :cond_83

    const/4 v0, 0x3

    if-ne v4, v0, :cond_83

    .line 106
    const/4 v0, 0x0

    goto :goto_a

    .line 108
    :cond_83
    const/4 v0, 0x3

    if-ne v5, v0, :cond_8e

    if-nez v4, :cond_8e

    mul-int/lit8 v0, v2, 0x3

    add-int/lit8 v0, v0, 0x6

    if-eq v1, v0, :cond_a3

    .line 109
    :cond_8e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " places"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a

    .line 111
    :cond_a3
    const/4 v0, 0x1

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 113
    const/4 v0, 0x0

    :goto_a8
    const/4 v1, 0x3

    if-ge v0, v1, :cond_cd

    .line 114
    :try_start_ab
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    const/4 v1, 0x0

    aget-wide v4, v7, v1

    add-long/2addr v2, v4

    aget v1, v9, v0

    mul-int/lit8 v1, v1, 0x2

    int-to-long v4, v1

    add-long/2addr v2, v4

    .line 115
    aget v1, v9, v0

    aget v1, v8, v1

    aget v4, v9, v0

    add-int/lit8 v4, v4, 0x1

    aget v4, v8, v4

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v1, v4

    const v4, 0x100f04f

    invoke-static {p1, v2, v3, v1, v4}, Lcom/gen5w/launcher/svc/KmTurn;->write(Ljava/io/RandomAccessFile;JII)V
    :try_end_ca
    .catchall {:try_start_ab .. :try_end_ca} :catchall_d4

    .line 113
    add-int/lit8 v0, v0, 0x1

    goto :goto_a8

    .line 118
    :cond_cd
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 120
    const/4 v0, 0x0

    goto/16 :goto_a

    .line 118
    :catchall_d4
    move-exception v0

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lcom/gen5w/launcher/svc/KmTurn;->halt(IZ)V

    .line 119
    throw v0
.end method

.method static wake(I)V
    .registers 2

    .prologue
    .line 245
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmTurn;->stopped(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 246
    const/16 v0, 0x12

    invoke-static {p0, v0}, Landroid/os/Process;->sendSignal(II)V

    .line 248
    :cond_b
    return-void
.end method

.method private static word(Ljava/io/RandomAccessFile;J)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 283
    const/4 v0, 0x4

    invoke-static {p0, p1, p2, v0}, Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    return v0
.end method

.method private static write(Ljava/io/RandomAccessFile;JII)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 265
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmTurn;->word(Ljava/io/RandomAccessFile;J)I

    move-result v0

    if-eq v0, p3, :cond_e

    .line 266
    new-instance v0, Ljava/io/IOException;

    const-string v1, "other word"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 268
    :cond_e
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 269
    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v1, 0x0

    int-to-byte v2, p4

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    shr-int/lit8 v2, p4, 0x8

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x2

    shr-int/lit8 v2, p4, 0x10

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x3

    shr-int/lit8 v2, p4, 0x18

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 270
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmTurn;->word(Ljava/io/RandomAccessFile;J)I

    move-result v0

    if-eq v0, p4, :cond_3b

    .line 271
    new-instance v0, Ljava/io/IOException;

    const-string v1, "word not taken"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 273
    :cond_3b
    return-void
.end method
