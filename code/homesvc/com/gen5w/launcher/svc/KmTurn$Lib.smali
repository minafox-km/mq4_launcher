.class final Lcom/gen5w/launcher/svc/KmTurn$Lib;
.super Ljava/lang/Object;
.source "KmTurn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmTurn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Lib"
.end annotation


# instance fields
.field private at:J

.field final base:J

.field private buckets:I

.field private chains:I

.field final f:Ljava/io/RandomAccessFile;

.field private hash:J

.field private in:J

.field private names:J

.field private size:J

.field private text:J


# direct methods
.method private constructor <init>(Ljava/lang/String;J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 308
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    .line 310
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->base:J

    .line 312
    :try_start_e
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->open()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_11} :catch_12

    .line 317
    return-void

    .line 313
    :catch_12
    move-exception v0

    .line 314
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 315
    throw v0
.end method

.method private get(JI)Ljava/nio/ByteBuffer;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 337
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    # invokes: Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B
    invoke-static {v0, p1, p2, p3}, Lcom/gen5w/launcher/svc/KmTurn;->access$000(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method static in(I)Lcom/gen5w/launcher/svc/KmTurn$Lib;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 320
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/maps"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 322
    :cond_23
    :try_start_23
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_75

    .line 323
    const-string v2, "/libExSLNavi.so"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 324
    const-string v2, " +"

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 325
    const/4 v0, 0x1

    aget-object v0, v2, v0

    const-string v3, "r-x"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v0, 0x2

    aget-object v0, v2, v0

    const/16 v3, 0x10

    invoke-static {v0, v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_23

    .line 326
    new-instance v0, Lcom/gen5w/launcher/svc/KmTurn$Lib;

    const/4 v3, 0x5

    aget-object v3, v2, v3

    const/4 v4, 0x0

    aget-object v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    aget-object v2, v2, v6

    const/16 v6, 0x2d

    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    invoke-direct {v0, v3, v4, v5}, Lcom/gen5w/launcher/svc/KmTurn$Lib;-><init>(Ljava/lang/String;J)V
    :try_end_71
    .catchall {:try_start_23 .. :try_end_71} :catchall_7a

    .line 331
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 333
    :goto_74
    return-object v0

    .line 331
    :cond_75
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 333
    const/4 v0, 0x0

    goto :goto_74

    .line 331
    :catchall_7a
    move-exception v0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 332
    throw v0
.end method

.method private open()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v6, 0x1

    const/4 v14, 0x4

    const-wide v12, 0xffffffffL

    const/4 v1, 0x0

    const-wide/16 v10, 0x0

    .line 341
    const/16 v0, 0x34

    invoke-direct {p0, v10, v11, v0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 342
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    const v3, 0x464c457f

    if-ne v2, v3, :cond_29

    invoke-virtual {v0, v14}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-ne v2, v6, :cond_29

    const/16 v2, 0x12

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    const/16 v3, 0x28

    if-eq v2, v3, :cond_31

    .line 343
    :cond_29
    new-instance v0, Ljava/io/IOException;

    const-string v1, "not a library"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 345
    :cond_31
    const/16 v2, 0x1c

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x2c

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    mul-int/lit8 v0, v0, 0x20

    invoke-direct {p0, v2, v3, v0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v3

    move v0, v1

    .line 346
    :goto_45
    add-int/lit8 v2, v0, 0x20

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    if-gt v2, v4, :cond_7e

    .line 347
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    if-ne v2, v6, :cond_7b

    add-int/lit8 v2, v0, 0x18

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_7b

    .line 348
    add-int/lit8 v2, v0, 0x4

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v4, v2

    and-long/2addr v4, v12

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->in:J

    .line 349
    add-int/lit8 v2, v0, 0x8

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v4, v2

    and-long/2addr v4, v12

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->at:J

    .line 350
    add-int/lit8 v2, v0, 0x10

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v4, v2

    and-long/2addr v4, v12

    iput-wide v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->size:J

    .line 346
    :cond_7b
    add-int/lit8 v0, v0, 0x20

    goto :goto_45

    :cond_7e
    move v0, v1

    .line 354
    :goto_7f
    add-int/lit8 v2, v0, 0x20

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    if-gt v2, v4, :cond_df

    .line 355
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_dc

    .line 356
    add-int/lit8 v2, v0, 0x4

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v4, v2

    and-long/2addr v4, v12

    add-int/lit8 v2, v0, 0x10

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    invoke-direct {p0, v4, v5, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v4

    move v2, v1

    .line 357
    :goto_a1
    add-int/lit8 v5, v2, 0x8

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v6

    if-gt v5, v6, :cond_dc

    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_dc

    .line 358
    add-int/lit8 v5, v2, 0x4

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    int-to-long v6, v5

    and-long/2addr v6, v12

    iget-wide v8, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->at:J

    sub-long/2addr v6, v8

    iget-wide v8, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->in:J

    add-long/2addr v6, v8

    .line 359
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    if-ne v5, v14, :cond_c8

    .line 360
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->hash:J

    .line 357
    :cond_c5
    :goto_c5
    add-int/lit8 v2, v2, 0x8

    goto :goto_a1

    .line 361
    :cond_c8
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    const/4 v8, 0x5

    if-ne v5, v8, :cond_d2

    .line 362
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->text:J

    goto :goto_c5

    .line 363
    :cond_d2
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v5

    const/4 v8, 0x6

    if-ne v5, v8, :cond_c5

    .line 364
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->names:J

    goto :goto_c5

    .line 354
    :cond_dc
    add-int/lit8 v0, v0, 0x20

    goto :goto_7f

    .line 369
    :cond_df
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->at:J

    cmp-long v0, v2, v10

    if-nez v0, :cond_fd

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->in:J

    cmp-long v0, v2, v10

    if-nez v0, :cond_fd

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->hash:J

    cmp-long v0, v2, v10

    if-eqz v0, :cond_fd

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->text:J

    cmp-long v0, v2, v10

    if-eqz v0, :cond_fd

    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->names:J

    cmp-long v0, v2, v10

    if-nez v0, :cond_105

    .line 370
    :cond_fd
    new-instance v0, Ljava/io/IOException;

    const-string v1, "library without names"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 372
    :cond_105
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->hash:J

    const/16 v0, 0x8

    invoke-direct {p0, v2, v3, v0}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 373
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    iput v1, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->buckets:I

    .line 374
    invoke-virtual {v0, v14}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->chains:I

    .line 375
    return-void
.end method


# virtual methods
.method bytes(JI)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 378
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    # invokes: Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B
    invoke-static {v0, p1, p2, p3}, Lcom/gen5w/launcher/svc/KmTurn;->access$000(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v0

    return-object v0
.end method

.method find(Ljava/lang/String;)[J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 383
    const-wide/16 v2, 0x0

    .line 384
    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_29

    .line 385
    const/4 v1, 0x4

    shl-long/2addr v2, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    int-to-long v4, v1

    add-long/2addr v2, v4

    .line 386
    const-wide v4, 0xf0000000L

    and-long/2addr v4, v2

    .line 387
    const/16 v1, 0x18

    shr-long v6, v4, v1

    xor-long/2addr v2, v6

    const-wide/16 v6, -0x1

    xor-long/2addr v4, v6

    and-long/2addr v2, v4

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    .line 384
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 389
    :cond_29
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->hash:J

    const-wide/16 v4, 0x8

    add-long/2addr v0, v4

    iget v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->buckets:I

    int-to-long v4, v4

    rem-long/2addr v2, v4

    const-wide/16 v4, 0x4

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    const/4 v2, 0x4

    invoke-direct {p0, v0, v1, v2}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    .line 390
    const/4 v0, 0x0

    :goto_41
    if-lez v1, :cond_ff

    iget v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->chains:I

    if-ge v1, v2, :cond_ff

    const/16 v2, 0x2710

    if-ge v0, v2, :cond_ff

    .line 391
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->names:J

    int-to-long v4, v1

    const-wide/16 v6, 0x10

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    const/16 v4, 0x10

    invoke-direct {p0, v2, v3, v4}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 392
    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->f:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->text:J

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    add-long/2addr v4, v6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    # invokes: Lcom/gen5w/launcher/svc/KmTurn;->read(Ljava/io/RandomAccessFile;JI)[B
    invoke-static {v3, v4, v5, v6}, Lcom/gen5w/launcher/svc/KmTurn;->access$000(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v3

    .line 393
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    aget-byte v4, v3, v4

    if-nez v4, :cond_e3

    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const-string v7, "US-ASCII"

    invoke-direct {v4, v3, v5, v6, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e3

    .line 394
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const-wide v4, 0xffffffffL

    and-long/2addr v4, v0

    .line 396
    const/16 v0, 0xc

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    and-int/lit8 v0, v0, 0xf

    const/4 v1, 0x2

    if-ne v0, v1, :cond_cd

    const-wide/16 v0, 0x1

    and-long/2addr v0, v4

    const-wide/16 v6, 0x0

    cmp-long v0, v0, v6

    if-eqz v0, :cond_cd

    const/16 v0, 0xe

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    if-eqz v0, :cond_cd

    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_cd

    const/16 v0, 0x8

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v0, v4

    iget-wide v6, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->size:J

    cmp-long v0, v0, v6

    if-lez v0, :cond_cf

    .line 397
    :cond_cd
    const/4 v0, 0x0

    .line 403
    :goto_ce
    return-object v0

    .line 399
    :cond_cf
    const/4 v0, 0x2

    new-array v0, v0, [J

    const/4 v1, 0x0

    const-wide/16 v6, -0x2

    and-long/2addr v4, v6

    aput-wide v4, v0, v1

    const/4 v1, 0x1

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    aput-wide v2, v0, v1

    goto :goto_ce

    .line 401
    :cond_e3
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->hash:J

    const-wide/16 v4, 0x8

    add-long/2addr v2, v4

    iget v4, p0, Lcom/gen5w/launcher/svc/KmTurn$Lib;->buckets:I

    int-to-long v4, v4

    int-to-long v6, v1

    add-long/2addr v4, v6

    const-wide/16 v6, 0x4

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    const/4 v1, 0x4

    invoke-direct {p0, v2, v3, v1}, Lcom/gen5w/launcher/svc/KmTurn$Lib;->get(JI)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    .line 390
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_41

    .line 403
    :cond_ff
    const/4 v0, 0x0

    goto :goto_ce
.end method
