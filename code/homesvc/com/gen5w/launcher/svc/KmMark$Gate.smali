.class final Lcom/gen5w/launcher/svc/KmMark$Gate;
.super Ljava/lang/Object;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmMark;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Gate"
.end annotation


# instance fields
.field final key:J

.field final send:I

.field final was:I

.field final way:J


# direct methods
.method constructor <init>(JJII)V
    .registers 8

    .prologue
    .line 285
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 286
    iput-wide p1, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->key:J

    .line 287
    iput-wide p3, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->way:J

    .line 288
    iput p5, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->was:I

    .line 289
    iput p6, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->send:I

    .line 290
    return-void
.end method

.method static in([BIJ)Lcom/gen5w/launcher/svc/KmMark$Gate;
    .registers 16

    .prologue
    .line 328
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 329
    const/4 v1, -0x1

    .line 330
    const/4 v0, 0x0

    move v2, v1

    :goto_d
    add-int/lit8 v1, v0, 0x4

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v4

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x8

    add-int/2addr v1, v4

    if-gt v1, p1, :cond_76

    .line 331
    aget-byte v1, p0, v0

    if-nez v1, :cond_122

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_122

    add-int/lit8 v1, v0, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v4

    array-length v4, v4

    if-ne v1, v4, :cond_122

    add-int/lit8 v1, v0, 0x3

    aget-byte v1, p0, v1

    if-eqz v1, :cond_3c

    move v1, v2

    .line 330
    :goto_38
    add-int/lit8 v0, v0, 0x4

    move v2, v1

    goto :goto_d

    .line 334
    :cond_3c
    const/4 v1, 0x0

    .line 335
    :goto_3d
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v4

    array-length v4, v4

    if-ge v1, v4, :cond_69

    add-int/lit8 v4, v0, 0x4

    mul-int/lit8 v5, v1, 0x4

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v5

    aget v5, v5, v1

    if-eq v4, v5, :cond_66

    const/16 v4, 0x2d

    if-ne v1, v4, :cond_69

    add-int/lit8 v4, v0, 0x4

    mul-int/lit8 v5, v1, 0x4

    add-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    const/16 v5, 0x1389

    if-ne v4, v5, :cond_69

    .line 336
    :cond_66
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    .line 338
    :cond_69
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v4

    array-length v4, v4

    if-ne v1, v4, :cond_122

    .line 339
    if-ltz v2, :cond_74

    .line 340
    const/4 v1, 0x0

    .line 364
    :goto_73
    return-object v1

    :cond_74
    move v1, v0

    .line 342
    goto :goto_38

    .line 345
    :cond_76
    if-gez v2, :cond_7a

    .line 346
    const/4 v1, 0x0

    goto :goto_73

    .line 348
    :cond_7a
    add-int/lit8 v0, v2, 0x4

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v1

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    add-int v4, v0, v1

    .line 349
    add-int/lit16 v0, v4, 0xb8

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    .line 350
    add-int/lit8 v0, v4, 0x58

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v7

    .line 351
    add-int/lit16 v0, v4, 0xb4

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    .line 352
    if-eq v0, v6, :cond_9d

    if-eq v0, v7, :cond_9d

    .line 353
    const/4 v1, 0x0

    goto :goto_73

    .line 356
    :cond_9d
    const/4 v0, 0x0

    const v1, 0x9c40

    sub-int v1, v2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_a7
    if-ge v0, v2, :cond_11f

    .line 357
    aget-byte v1, p0, v0

    const/16 v5, 0x2c

    if-ne v1, v5, :cond_11c

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    const/4 v5, 0x7

    if-ne v1, v5, :cond_11c

    add-int/lit8 v1, v0, 0x2

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    int-to-long v8, v1

    const-wide/16 v10, 0x2

    mul-long/2addr v8, v10

    sub-int v1, v2, v0

    int-to-long v10, v1

    cmp-long v1, v8, v10

    if-nez v1, :cond_11c

    .line 358
    mul-int/lit8 v1, v7, 0x2

    add-int/2addr v1, v0

    .line 359
    if-le v1, v0, :cond_117

    add-int/lit8 v0, v1, 0xc

    if-gt v0, p1, :cond_117

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const/16 v5, 0x12

    if-ne v0, v5, :cond_117

    add-int/lit8 v0, v1, 0x2

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const/16 v5, 0x112

    if-ne v0, v5, :cond_117

    add-int/lit8 v0, v1, 0x4

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const/16 v5, 0x212

    if-ne v0, v5, :cond_117

    add-int/lit8 v0, v1, 0x6

    .line 360
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const/16 v5, 0x5271

    if-ne v0, v5, :cond_117

    add-int/lit8 v0, v1, 0xa

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    const/16 v1, 0x1097

    if-ne v0, v1, :cond_117

    const/4 v0, 0x1

    .line 361
    :goto_101
    if-eqz v0, :cond_119

    new-instance v1, Lcom/gen5w/launcher/svc/KmMark$Gate;

    int-to-long v2, v2

    add-long/2addr v2, p2

    const-wide/16 v8, 0x4

    add-long/2addr v2, v8

    const-wide/16 v8, 0xb4

    add-long/2addr v2, v8

    int-to-long v4, v4

    add-long/2addr v4, p2

    const-wide/16 v8, 0xb4

    add-long/2addr v4, v8

    invoke-direct/range {v1 .. v7}, Lcom/gen5w/launcher/svc/KmMark$Gate;-><init>(JJII)V

    goto/16 :goto_73

    .line 360
    :cond_117
    const/4 v0, 0x0

    goto :goto_101

    .line 361
    :cond_119
    const/4 v1, 0x0

    goto/16 :goto_73

    .line 356
    :cond_11c
    add-int/lit8 v0, v0, 0x2

    goto :goto_a7

    .line 364
    :cond_11f
    const/4 v1, 0x0

    goto/16 :goto_73

    :cond_122
    move v1, v2

    goto/16 :goto_38
.end method

.method private static put(Lcom/gen5w/launcher/svc/KmMark$Found;JII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 304
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/KmMark$Found;->alive()Z

    move-result v0

    if-nez v0, :cond_e

    .line 305
    new-instance v0, Ljava/io/IOException;

    const-string v1, "navigation is not there"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 307
    :cond_e
    new-instance v1, Ljava/io/RandomAccessFile;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/mem"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    :try_start_30
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->word(Ljava/io/RandomAccessFile;J)I
    invoke-static {v1, p1, p2}, Lcom/gen5w/launcher/svc/KmMark;->access$1100(Ljava/io/RandomAccessFile;J)I
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_55

    move-result v0

    .line 310
    if-ne v0, p4, :cond_3a

    .line 322
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 324
    :goto_39
    return-void

    .line 313
    :cond_3a
    if-eq v0, p3, :cond_5a

    .line 314
    :try_start_3c
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "table "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_55
    .catchall {:try_start_3c .. :try_end_55} :catchall_55

    .line 322
    :catchall_55
    move-exception v0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 323
    throw v0

    .line 316
    :cond_5a
    :try_start_5a
    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 317
    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v2, 0x0

    int-to-byte v3, p4

    aput-byte v3, v0, v2

    const/4 v2, 0x1

    shr-int/lit8 v3, p4, 0x8

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x2

    shr-int/lit8 v3, p4, 0x10

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    const/4 v2, 0x3

    shr-int/lit8 v3, p4, 0x18

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 318
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->word(Ljava/io/RandomAccessFile;J)I
    invoke-static {v1, p1, p2}, Lcom/gen5w/launcher/svc/KmMark;->access$1100(Ljava/io/RandomAccessFile;J)I

    move-result v0

    if-eq v0, p4, :cond_87

    .line 319
    new-instance v0, Ljava/io/IOException;

    const-string v2, "table not taken"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_87
    .catchall {:try_start_5a .. :try_end_87} :catchall_55

    .line 322
    :cond_87
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_39
.end method


# virtual methods
.method close(Lcom/gen5w/launcher/svc/KmMark$Found;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 298
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->way:J

    iget v2, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->send:I

    iget v3, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->was:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/KmMark$Gate;->put(Lcom/gen5w/launcher/svc/KmMark$Found;JII)V

    .line 299
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->key:J

    const/16 v2, 0x1389

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v3

    const/16 v4, 0x2d

    aget v3, v3, v4

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/KmMark$Gate;->put(Lcom/gen5w/launcher/svc/KmMark$Found;JII)V

    .line 300
    return-void
.end method

.method open(Lcom/gen5w/launcher/svc/KmMark$Found;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 293
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->key:J

    # getter for: Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$1000()[I

    move-result-object v2

    const/16 v3, 0x2d

    aget v2, v2, v3

    const/16 v3, 0x1389

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/KmMark$Gate;->put(Lcom/gen5w/launcher/svc/KmMark$Found;JII)V

    .line 294
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->way:J

    iget v2, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->was:I

    iget v3, p0, Lcom/gen5w/launcher/svc/KmMark$Gate;->send:I

    invoke-static {p1, v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/KmMark$Gate;->put(Lcom/gen5w/launcher/svc/KmMark$Found;JII)V

    .line 295
    return-void
.end method
