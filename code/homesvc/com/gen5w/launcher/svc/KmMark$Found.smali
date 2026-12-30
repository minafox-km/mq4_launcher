.class final Lcom/gen5w/launcher/svc/KmMark$Found;
.super Ljava/lang/Object;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmMark;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Found"
.end annotation


# instance fields
.field final at:J

.field final before:[B

.field gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

.field final pid:I

.field private final when:Ljava/lang/String;


# direct methods
.method constructor <init>(IJ[B)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 378
    iput p1, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    .line 379
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->at:J

    .line 380
    iput-object p4, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->before:[B

    .line 381
    invoke-static {p1}, Lcom/gen5w/launcher/svc/KmMark$Found;->when(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->when:Ljava/lang/String;

    .line 382
    return-void
.end method

.method private look(Ljava/io/RandomAccessFile;)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/16 v6, 0x10

    .line 414
    const/16 v0, 0x14

    new-array v1, v0, [B

    .line 415
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->at:J

    const-wide/16 v4, 0x10

    sub-long/2addr v2, v4

    invoke-virtual {p1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 416
    invoke-virtual {p1, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 417
    const/4 v0, 0x0

    :goto_12
    if-ge v0, v6, :cond_27

    .line 418
    aget-byte v2, v1, v0

    iget-object v3, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->before:[B

    aget-byte v3, v3, v0

    if-eq v2, v3, :cond_24

    .line 419
    new-instance v0, Ljava/io/IOException;

    const-string v1, "moved"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 417
    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 422
    :cond_27
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    .line 423
    if-eqz v0, :cond_53

    const/4 v1, 0x1

    if-eq v0, v1, :cond_53

    .line 424
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "value "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 426
    :cond_53
    return v0
.end method

.method private static when(I)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 394
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/stat"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 396
    :try_start_23
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 398
    const/16 v2, 0x29

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x13

    aget-object v0, v0, v2
    :try_end_3d
    .catchall {:try_start_23 .. :try_end_3d} :catchall_41

    .line 400
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 398
    return-object v0

    .line 400
    :catchall_41
    move-exception v0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 401
    throw v0
.end method


# virtual methods
.method alive()Z
    .registers 3

    .prologue
    .line 387
    :try_start_0
    iget v0, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark$Found;->when(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->when:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_d

    move-result v0

    .line 389
    :goto_c
    return v0

    .line 388
    :catch_d
    move-exception v0

    .line 389
    const/4 v0, 0x0

    goto :goto_c
.end method

.method get()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 405
    new-instance v0, Ljava/io/RandomAccessFile;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->pid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/mem"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    :try_start_22
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmMark$Found;->look(Ljava/io/RandomAccessFile;)I
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_2a

    move-result v1

    .line 409
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 407
    return v1

    .line 409
    :catchall_2a
    move-exception v1

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 410
    throw v1
.end method

.method set(I)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 430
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

    .line 432
    :try_start_22
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/KmMark$Found;->look(Ljava/io/RandomAccessFile;)I

    .line 433
    iget-wide v2, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->at:J

    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 434
    const/4 v0, 0x4

    new-array v0, v0, [B

    const/4 v2, 0x0

    int-to-byte v3, p1

    aput-byte v3, v0, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    aput-byte v3, v0, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    aput-byte v3, v0, v2

    const/4 v2, 0x3

    const/4 v3, 0x0

    aput-byte v3, v0, v2

    invoke-virtual {v1, v0}, Ljava/io/RandomAccessFile;->write([B)V

    .line 435
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/svc/KmMark$Found;->look(Ljava/io/RandomAccessFile;)I

    move-result v0

    if-eq v0, p1, :cond_53

    .line 436
    new-instance v0, Ljava/io/IOException;

    const-string v2, "not taken"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4e
    .catchall {:try_start_22 .. :try_end_4e} :catchall_4e

    .line 439
    :catchall_4e
    move-exception v0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 440
    throw v0

    .line 439
    :cond_53
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 441
    return-void
.end method
