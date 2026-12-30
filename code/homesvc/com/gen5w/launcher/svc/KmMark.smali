.class final Lcom/gen5w/launcher/svc/KmMark;
.super Ljava/lang/Object;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmMark$Found;,
        Lcom/gen5w/launcher/svc/KmMark$Gate;,
        Lcom/gen5w/launcher/svc/KmMark$Part;
    }
.end annotation


# static fields
.field private static final APP:Ljava/lang/String; = "com.mnsoft.navi"

.field static final CLASS:Ljava/lang/String; = "Lcom/mnsoft/navi/b/i;|Lcom/mnsoft/navi/util/NaviConfig;"

.field static final FIELD:Ljava/lang/String; = "hL|hU"

.field private static final FILE:Ljava/lang/String; = "HKMC_Navi_ExSL"

.field private static final HAND_OVER:I = 0xbb8

.field private static final LENT:I = 0x2d

.field private static final LIKE:I = 0x16

.field static final SOCKET:Ljava/lang/String; = "km.names"

.field private static final SPLIT:I = 0x1389

.field private static final TABLE:[I

.field private static found:Lcom/gen5w/launcher/svc/KmMark$Found;

.field private static lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

.field private static volatile now:Landroid/net/LocalSocket;

.field private static owner:I

.field private static volatile serves:Ljava/lang/Thread;

.field private static told:Ljava/lang/String;

.field private static trouble:Ljava/lang/String;

.field private static final why:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 38
    const/16 v0, 0x33

    new-array v0, v0, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I

    .line 114
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->told:Ljava/lang/String;

    .line 560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    .line 561
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->trouble:Ljava/lang/String;

    return-void

    .line 38
    nop

    :array_1a
    .array-data 4
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x2c
        0x12c
        0x12d
        0x12f
        0x130
        0x136
        0x137
        0x138
        0x13d
        0x13f
        0x141
        0x144
        0x145
        0x146
        0x255
        0x384
        0x385
        0x386
        0x387
        0x388
        0x396
        0x150c304
        0x150c305
        0x150ea00
        0x150ea02
        0x1605351
        0x1605352
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    return-void
.end method

.method static synthetic access$000(I)Z
    .registers 2

    .prologue
    .line 30
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmMark;->ours(I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$100()I
    .registers 1

    .prologue
    .line 30
    sget v0, Lcom/gen5w/launcher/svc/KmMark;->owner:I

    return v0
.end method

.method static synthetic access$1000()[I
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->TABLE:[I

    return-object v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .prologue
    .line 30
    sput p0, Lcom/gen5w/launcher/svc/KmMark;->owner:I

    return p0
.end method

.method static synthetic access$1100(Ljava/io/RandomAccessFile;J)I
    .registers 4

    .prologue
    .line 30
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmMark;->word(Ljava/io/RandomAccessFile;J)I

    move-result v0

    return v0
.end method

.method static synthetic access$200()Landroid/net/LocalSocket;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;

    return-object v0
.end method

.method static synthetic access$202(Landroid/net/LocalSocket;)Landroid/net/LocalSocket;
    .registers 1

    .prologue
    .line 30
    sput-object p0, Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;

    return-object p0
.end method

.method static synthetic access$300(Landroid/net/LocalSocket;)V
    .registers 1

    .prologue
    .line 30
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmMark;->hold(Landroid/net/LocalSocket;)V

    return-void
.end method

.method static synthetic access$400()Lcom/gen5w/launcher/svc/KmMark$Found;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;

    return-object v0
.end method

.method static synthetic access$402(Lcom/gen5w/launcher/svc/KmMark$Found;)Lcom/gen5w/launcher/svc/KmMark$Found;
    .registers 1

    .prologue
    .line 30
    sput-object p0, Lcom/gen5w/launcher/svc/KmMark;->found:Lcom/gen5w/launcher/svc/KmMark$Found;

    return-object p0
.end method

.method static synthetic access$500()I
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 30
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->pid()I

    move-result v0

    return v0
.end method

.method static synthetic access$600()Ljava/lang/StringBuilder;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 30
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmMark;->send(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static synthetic access$800()Ljava/lang/String;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->told:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 30
    sput-object p0, Lcom/gen5w/launcher/svc/KmMark;->told:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$900(Landroid/net/LocalSocket;I)I
    .registers 3

    .prologue
    .line 30
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/KmMark;->word(Landroid/net/LocalSocket;I)I

    move-result v0

    return v0
.end method

.method static find(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/svc/KmMark$Found;
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 456
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 457
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v0, p0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/maps"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 459
    :cond_2a
    :goto_2a
    :try_start_2a
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_96

    .line 460
    const-string v4, " +"

    const/4 v5, 0x6

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 461
    const/4 v2, 0x0

    aget-object v2, v4, v2

    const/16 v5, 0x2d

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 462
    new-instance v5, Lcom/gen5w/launcher/svc/KmMark$Part;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/gen5w/launcher/svc/KmMark$Part;-><init>(Lcom/gen5w/launcher/svc/KmMark$1;)V

    .line 463
    const/16 v6, 0x8

    if-gt v2, v6, :cond_2a

    .line 467
    const/4 v6, 0x0

    aget-object v6, v4, v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/gen5w/launcher/svc/KmMark$Part;->from:J

    .line 468
    const/4 v6, 0x0

    aget-object v6, v4, v6

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v6, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x10

    invoke-static {v2, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    iput-wide v6, v5, Lcom/gen5w/launcher/svc/KmMark$Part;->to:J

    .line 469
    array-length v2, v4

    const/4 v6, 0x5

    if-le v2, v6, :cond_93

    const/4 v2, 0x5

    aget-object v2, v4, v2

    :goto_72
    iput-object v2, v5, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    .line 470
    const/4 v2, 0x1

    aget-object v2, v4, v2

    const-string v6, "rw"

    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, v5, Lcom/gen5w/launcher/svc/KmMark$Part;->writes:Z

    .line 471
    const/4 v2, 0x1

    aget-object v2, v4, v2

    const-string v4, "r"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 472
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8d
    .catchall {:try_start_2a .. :try_end_8d} :catchall_8e

    goto :goto_2a

    .line 476
    :catchall_8e
    move-exception v2

    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 477
    throw v2

    .line 469
    :cond_93
    :try_start_93
    const-string v2, ""
    :try_end_95
    .catchall {:try_start_93 .. :try_end_95} :catchall_8e

    goto :goto_72

    .line 476
    :cond_96
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    .line 478
    new-instance v3, Ljava/io/RandomAccessFile;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v0, p0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/mem"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "r"

    invoke-direct {v3, v2, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    :try_start_bb
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 481
    const/4 v2, 0x0

    sput-object v2, Lcom/gen5w/launcher/svc/KmMark;->lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

    .line 482
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " parts;"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    const/4 v4, 0x0

    .line 485
    const/4 v2, 0x0

    move v10, v2

    move-object v12, v4

    :goto_dd
    const/4 v2, 0x2

    if-ge v10, v2, :cond_19b

    if-nez v12, :cond_19b

    .line 486
    const/4 v2, 0x0

    move v11, v2

    move-object v4, v12

    :goto_e5
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v2

    if-ge v11, v2, :cond_195

    if-nez v4, :cond_195

    .line 487
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/svc/KmMark$Part;

    .line 488
    if-nez v10, :cond_105

    iget-object v5, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_11d

    move-object v2, v4

    .line 486
    :goto_100
    add-int/lit8 v5, v11, 0x1

    move v11, v5

    move-object v4, v2

    goto :goto_e5

    .line 488
    :cond_105
    iget-boolean v5, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->writes:Z

    if-nez v5, :cond_192

    iget-object v5, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    move-object/from16 v0, p1

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_192

    iget-wide v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->from:J

    invoke-static {v3, v6, v7}, Lcom/gen5w/launcher/svc/KmMark;->starts(Ljava/io/RandomAccessFile;J)Z

    move-result v5

    if-nez v5, :cond_11d

    move-object v2, v4

    .line 489
    goto :goto_100

    .line 491
    :cond_11d
    iget-wide v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->to:J

    .line 492
    add-int/lit8 v4, v11, 0x1

    move v5, v4

    :goto_122
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v4

    if-ge v5, v4, :cond_150

    invoke-interface {v13, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/svc/KmMark$Part;

    iget-wide v8, v4, Lcom/gen5w/launcher/svc/KmMark$Part;->from:J

    cmp-long v4, v8, v6

    if-nez v4, :cond_150

    invoke-interface {v13, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/svc/KmMark$Part;

    iget-object v4, v4, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    iget-object v8, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_150

    .line 493
    invoke-interface {v13, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/svc/KmMark$Part;

    iget-wide v6, v4, Lcom/gen5w/launcher/svc/KmMark$Part;->to:J

    .line 492
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_122

    .line 495
    :cond_150
    if-nez v10, :cond_165

    .line 496
    sget-object v4, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x3a

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 498
    :cond_165
    sget-object v4, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v12

    .line 499
    iget-wide v4, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->from:J

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    invoke-static/range {v3 .. v9}, Lcom/gen5w/launcher/svc/KmMark;->names(Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;)[J

    move-result-object v4

    .line 500
    const/4 v5, 0x1

    if-ne v10, v5, :cond_192

    .line 501
    sget-object v5, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 502
    if-eqz v4, :cond_192

    .line 503
    sget-object v5, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const-string v6, " in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v2, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v5, 0x3b

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_192
    move-object v2, v4

    goto/16 :goto_100

    .line 485
    :cond_195
    add-int/lit8 v2, v10, 0x1

    move v10, v2

    move-object v12, v4

    goto/16 :goto_dd

    .line 508
    :cond_19b
    if-nez v12, :cond_1aa

    .line 509
    new-instance v2, Ljava/io/IOException;

    const-string v4, "program not found"

    invoke-direct {v2, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1a5
    .catchall {:try_start_bb .. :try_end_1a5} :catchall_1a5

    .line 554
    :catchall_1a5
    move-exception v2

    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 555
    throw v2

    .line 511
    :cond_1aa
    const/high16 v2, 0x40000

    :try_start_1ac
    new-array v14, v2, [B

    .line 512
    invoke-static {v14}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v15

    .line 513
    array-length v2, v14

    div-int/lit8 v2, v2, 0x4

    new-array v0, v2, [I

    move-object/from16 v16, v0

    .line 514
    const/4 v2, 0x1

    aget-wide v4, v12, v2

    long-to-int v0, v4

    move/from16 v17, v0

    .line 515
    const/4 v10, 0x0

    .line 516
    const/4 v5, 0x0

    .line 517
    const/4 v4, 0x0

    .line 518
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_1d0
    :goto_1d0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_318

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/svc/KmMark$Part;

    .line 519
    iget-boolean v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->writes:Z

    if-eqz v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    move-object/from16 v0, p2

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "bitmap"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "card"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "mark"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "jit"

    .line 520
    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "Linear"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    iget-object v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->name:Ljava/lang/String;

    const-string v7, "aux"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_1d0

    .line 524
    iget-wide v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->from:J

    move-wide v8, v6

    move v11, v10

    :goto_22a
    iget-wide v6, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->to:J

    cmp-long v6, v8, v6

    if-gez v6, :cond_315

    .line 525
    array-length v6, v14

    int-to-long v6, v6

    iget-wide v0, v2, Lcom/gen5w/launcher/svc/KmMark$Part;->to:J

    move-wide/from16 v18, v0

    sub-long v18, v18, v8

    move-wide/from16 v0, v18

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v7, v6

    .line 526
    invoke-static {v3, v8, v9, v14, v7}, Lcom/gen5w/launcher/svc/KmMark;->pages(Ljava/io/RandomAccessFile;J[BI)I

    move-result v6

    add-int/2addr v11, v6

    .line 527
    shr-int/lit8 v6, v7, 0xa

    add-int v10, v5, v6

    .line 528
    const/4 v5, 0x0

    invoke-virtual {v15, v5}, Ljava/nio/IntBuffer;->position(I)Ljava/nio/Buffer;

    .line 529
    const/4 v5, 0x0

    div-int/lit8 v6, v7, 0x4

    move-object/from16 v0, v16

    invoke-virtual {v15, v0, v5, v6}, Ljava/nio/IntBuffer;->get([III)Ljava/nio/IntBuffer;

    .line 530
    const/4 v5, 0x1

    move v6, v5

    :goto_256
    div-int/lit8 v5, v7, 0x4

    add-int/lit8 v5, v5, -0x7

    if-ge v6, v5, :cond_30c

    .line 531
    aget v5, v16, v6

    move/from16 v0, v17

    if-ne v5, v0, :cond_307

    add-int/lit8 v5, v6, 0x1

    aget v5, v16, v5

    const/16 v18, 0x2

    aget-wide v18, v12, v18

    move-wide/from16 v0, v18

    long-to-int v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    if-ne v5, v0, :cond_307

    add-int/lit8 v5, v6, 0x2

    aget v5, v16, v5

    and-int/lit8 v5, v5, 0x8

    if-eqz v5, :cond_307

    add-int/lit8 v5, v6, 0x3

    aget v5, v16, v5

    if-eqz v5, :cond_28b

    add-int/lit8 v5, v6, 0x3

    aget v5, v16, v5

    const/16 v18, 0x1

    move/from16 v0, v18

    if-ne v5, v0, :cond_307

    .line 533
    :cond_28b
    add-int/lit8 v5, v6, 0x5

    aget v5, v16, v5

    add-int/lit8 v18, v6, -0x1

    aget v18, v16, v18

    move/from16 v0, v18

    if-eq v5, v0, :cond_2a6

    const/4 v5, 0x7

    if-lt v6, v5, :cond_2ff

    add-int/lit8 v5, v6, -0x7

    aget v5, v16, v5

    add-int/lit8 v18, v6, -0x1

    aget v18, v16, v18

    move/from16 v0, v18

    if-ne v5, v0, :cond_2ff

    :cond_2a6
    const/4 v5, 0x1

    .line 534
    :goto_2a7
    add-int/lit8 v4, v4, 0x1

    .line 535
    if-eqz v5, :cond_307

    add-int/lit8 v5, v6, -0x1

    aget v5, v16, v5

    int-to-long v0, v5

    move-wide/from16 v18, v0

    const-wide v20, 0xffffffffL

    and-long v18, v18, v20

    const-wide/16 v20, 0x18

    add-long v18, v18, v20

    move-wide/from16 v0, v18

    invoke-static {v3, v0, v1}, Lcom/gen5w/launcher/svc/KmMark;->word(Ljava/io/RandomAccessFile;J)I

    move-result v5

    const/16 v18, 0x0

    aget-wide v18, v12, v18

    move-wide/from16 v0, v18

    long-to-int v0, v0

    move/from16 v18, v0

    move/from16 v0, v18

    if-ne v5, v0, :cond_307

    .line 536
    const/16 v2, 0x10

    new-array v2, v2, [B

    .line 537
    add-int/lit8 v4, v6, -0x1

    mul-int/lit8 v4, v4, 0x4

    const/4 v5, 0x0

    const/16 v7, 0x10

    invoke-static {v14, v4, v2, v5, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 538
    new-instance v4, Lcom/gen5w/launcher/svc/KmMark$Found;

    add-int/lit8 v5, v6, 0x3

    int-to-long v6, v5

    const-wide/16 v10, 0x4

    mul-long/2addr v6, v10

    add-long/2addr v6, v8

    move/from16 v0, p0

    invoke-direct {v4, v0, v6, v7, v2}, Lcom/gen5w/launcher/svc/KmMark$Found;-><init>(IJ[B)V

    .line 539
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

    iput-object v2, v4, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    .line 540
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

    if-nez v2, :cond_301

    .line 541
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const-string v5, " no table;"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_2fb
    .catchall {:try_start_1ac .. :try_end_2fb} :catchall_1a5

    .line 554
    :goto_2fb
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 546
    return-object v4

    .line 533
    :cond_2ff
    const/4 v5, 0x0

    goto :goto_2a7

    .line 544
    :cond_301
    :try_start_301
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

    invoke-virtual {v2, v4}, Lcom/gen5w/launcher/svc/KmMark$Gate;->close(Lcom/gen5w/launcher/svc/KmMark$Found;)V

    goto :goto_2fb

    .line 530
    :cond_307
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    goto/16 :goto_256

    .line 524
    :cond_30c
    array-length v5, v14

    add-int/lit8 v5, v5, -0x40

    int-to-long v6, v5

    add-long/2addr v6, v8

    move-wide v8, v6

    move v5, v10

    goto/16 :goto_22a

    :cond_315
    move v10, v11

    .line 551
    goto/16 :goto_1d0

    .line 552
    :cond_318
    sget-object v2, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, " %d KB of heap, %d pages lost, %d like it;"

    const/4 v8, 0x3

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v8, v9

    const/4 v5, 0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v5

    const/4 v5, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v8, v5

    invoke-static {v6, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_33d
    .catchall {:try_start_301 .. :try_end_33d} :catchall_1a5

    .line 554
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V

    .line 556
    new-instance v2, Ljava/io/IOException;

    const-string v3, "mark not found"

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method static free()V
    .registers 5

    .prologue
    .line 98
    sget-object v1, Lcom/gen5w/launcher/svc/KmMark;->serves:Ljava/lang/Thread;

    .line 99
    sget-object v0, Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;

    .line 100
    if-eqz v1, :cond_e

    if-eqz v0, :cond_e

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v2

    if-nez v2, :cond_f

    .line 111
    :cond_e
    :goto_e
    return-void

    .line 104
    :cond_f
    :try_start_f
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    const-string v3, "X\n"

    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/OutputStream;->write([B)V

    .line 105
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 106
    const-wide/16 v2, 0xbb8

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_2a
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_2a} :catch_36

    .line 110
    :goto_2a
    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string v0, "the other launcher keeps the map"

    :goto_32
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    goto :goto_e

    .line 107
    :catch_36
    move-exception v0

    .line 108
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "other launcher: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    goto :goto_2a

    .line 110
    :cond_4e
    const-string v0, "the other launcher is done"

    goto :goto_32
.end method

.method private static hold(Landroid/net/LocalSocket;)V
    .registers 3

    .prologue
    .line 118
    new-instance v0, Lcom/gen5w/launcher/svc/KmMark$2;

    const-string v1, "km-names"

    invoke-direct {v0, v1, p0}, Lcom/gen5w/launcher/svc/KmMark$2;-><init>(Ljava/lang/String;Landroid/net/LocalSocket;)V

    .line 223
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 224
    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->serves:Ljava/lang/Thread;

    .line 225
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 226
    return-void
.end method

.method private static is([BILjava/lang/String;)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 663
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    .line 664
    add-int v1, p1, v2

    array-length v3, p0

    if-ge v1, v3, :cond_10

    add-int v1, p1, v2

    aget-byte v1, p0, v1

    if-eqz v1, :cond_11

    .line 672
    :cond_10
    :goto_10
    return v0

    :cond_11
    move v1, v0

    .line 667
    :goto_12
    if-ge v1, v2, :cond_21

    .line 668
    add-int v3, p1, v1

    aget-byte v3, p0, v3

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v3, v4, :cond_10

    .line 667
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 672
    :cond_21
    const/4 v0, 0x1

    goto :goto_10
.end method

.method static name(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 257
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    new-instance v3, Ljava/io/File;

    const-string v4, "cmdline"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_12} :catch_33

    .line 259
    :try_start_12
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 260
    if-nez v0, :cond_20

    .line 261
    :goto_18
    if-nez v0, :cond_26

    const-string v0, ""
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_2e

    .line 263
    :cond_1c
    :goto_1c
    :try_start_1c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1f} :catch_33

    .line 266
    :goto_1f
    return-object v0

    .line 260
    :cond_20
    const/4 v1, 0x0

    :try_start_21
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    goto :goto_18

    .line 261
    :cond_26
    if-ltz v1, :cond_1c

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_2c
    .catchall {:try_start_21 .. :try_end_2c} :catchall_2e

    move-result-object v0

    goto :goto_1c

    .line 263
    :catchall_2e
    move-exception v0

    :try_start_2f
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 264
    throw v0
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_33} :catch_33

    .line 265
    :catch_33
    move-exception v0

    .line 266
    const-string v0, ""

    goto :goto_1f
.end method

.method private static names(Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;)[J
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 607
    sub-long v4, p3, p1

    const-wide/32 v6, 0x1000000

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v7, v4

    .line 608
    const/16 v4, 0xc8

    if-ge v7, v4, :cond_10

    .line 609
    const/4 v4, 0x0

    .line 659
    :goto_f
    return-object v4

    .line 611
    :cond_10
    new-array v8, v7, [B

    .line 612
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    invoke-static {v0, v1, v2, v8, v7}, Lcom/gen5w/launcher/svc/KmMark;->pages(Ljava/io/RandomAccessFile;J[BI)I

    move-result v9

    .line 613
    const/4 v4, 0x0

    aget-byte v4, v8, v4

    const/16 v5, 0x64

    if-ne v4, v5, :cond_2f

    const/4 v4, 0x1

    aget-byte v4, v8, v4

    const/16 v5, 0x65

    if-ne v4, v5, :cond_2f

    const/4 v4, 0x2

    aget-byte v4, v8, v4

    const/16 v5, 0x79

    if-eq v4, v5, :cond_7e

    .line 614
    :cond_2f
    sget-object v4, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, " no program (%02x%02x%02x%02x), %d KB, %d pages lost%s;"

    const/4 v10, 0x7

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    const/4 v12, 0x0

    aget-byte v12, v8, v12

    invoke-static {v12}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x1

    const/4 v12, 0x1

    aget-byte v12, v8, v12

    invoke-static {v12}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x2

    const/4 v12, 0x2

    aget-byte v12, v8, v12

    invoke-static {v12}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v12

    aput-object v12, v10, v11

    const/4 v11, 0x3

    const/4 v12, 0x3

    aget-byte v8, v8, v12

    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    aput-object v8, v10, v11

    const/4 v8, 0x4

    shr-int/lit8 v7, v7, 0xa

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v10, v8

    const/4 v7, 0x5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v10, v7

    const/4 v7, 0x6

    sget-object v8, Lcom/gen5w/launcher/svc/KmMark;->trouble:Ljava/lang/String;

    aput-object v8, v10, v7

    invoke-static {v5, v6, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    const/4 v4, 0x0

    goto :goto_f

    .line 617
    :cond_7e
    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v10

    .line 618
    const/16 v4, 0x8

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v11

    .line 619
    const/16 v4, 0x28

    if-lt v11, v4, :cond_ac

    add-int/lit8 v4, v7, -0x70

    if-gt v11, v4, :cond_ac

    aget-byte v4, v8, v11

    const/16 v5, 0x64

    if-ne v4, v5, :cond_ac

    add-int/lit8 v4, v11, 0x1

    aget-byte v4, v8, v4

    const/16 v5, 0x65

    if-ne v4, v5, :cond_ac

    add-int/lit8 v4, v11, 0x2

    aget-byte v4, v8, v4

    const/16 v5, 0x78

    if-eq v4, v5, :cond_af

    .line 620
    :cond_ac
    const/4 v4, 0x0

    goto/16 :goto_f

    .line 622
    :cond_af
    add-int/lit8 v4, v11, 0x38

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v12

    .line 623
    add-int/lit8 v4, v11, 0x3c

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    add-int v13, v11, v4

    .line 625
    const-string v4, "\\|"

    move-object/from16 v0, p5

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 626
    const-string v4, "\\|"

    move-object/from16 v0, p6

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 627
    array-length v4, v5

    mul-int/lit8 v4, v4, 0x2

    add-int/lit8 v4, v4, 0x1

    new-array v14, v4, [Ljava/lang/String;

    .line 628
    const/4 v4, 0x0

    :goto_d5
    array-length v15, v5

    if-ge v4, v15, :cond_e9

    .line 629
    mul-int/lit8 v15, v4, 0x2

    aget-object v16, v5, v4

    aput-object v16, v14, v15

    .line 630
    mul-int/lit8 v15, v4, 0x2

    add-int/lit8 v15, v15, 0x1

    aget-object v16, v6, v4

    aput-object v16, v14, v15

    .line 628
    add-int/lit8 v4, v4, 0x1

    goto :goto_d5

    .line 632
    :cond_e9
    array-length v4, v5

    mul-int/lit8 v15, v4, 0x2

    .line 633
    const-string v4, "Z"

    aput-object v4, v14, v15

    .line 634
    array-length v4, v14

    new-array v0, v4, [J

    move-object/from16 v16, v0

    .line 635
    const/4 v4, 0x0

    move v6, v4

    :goto_f7
    if-ge v6, v12, :cond_140

    mul-int/lit8 v4, v6, 0x4

    add-int/2addr v4, v13

    add-int/lit8 v4, v4, 0x4

    if-gt v4, v7, :cond_140

    .line 636
    mul-int/lit8 v4, v6, 0x4

    add-int/2addr v4, v13

    invoke-virtual {v10, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v4

    add-int/2addr v4, v11

    .line 637
    if-le v4, v11, :cond_10e

    add-int/lit8 v5, v7, -0x40

    if-lt v4, v5, :cond_112

    .line 635
    :cond_10e
    add-int/lit8 v4, v6, 0x1

    move v6, v4

    goto :goto_f7

    .line 641
    :cond_112
    :goto_112
    add-int/lit8 v5, v4, 0x1

    aget-byte v4, v8, v4

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_11c

    move v4, v5

    goto :goto_112

    .line 643
    :cond_11c
    const/4 v4, 0x0

    :goto_11d
    array-length v0, v14

    move/from16 v17, v0

    move/from16 v0, v17

    if-ge v4, v0, :cond_10e

    .line 644
    aget-wide v18, v16, v4

    const-wide/16 v20, 0x0

    cmp-long v17, v18, v20

    if-nez v17, :cond_13d

    aget-object v17, v14, v4

    move-object/from16 v0, v17

    invoke-static {v8, v5, v0}, Lcom/gen5w/launcher/svc/KmMark;->is([BILjava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_13d

    .line 645
    int-to-long v0, v5

    move-wide/from16 v18, v0

    add-long v18, v18, p1

    aput-wide v18, v16, v4

    .line 643
    :cond_13d
    add-int/lit8 v4, v4, 0x1

    goto :goto_11d

    .line 649
    :cond_140
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 650
    const/4 v4, 0x0

    move v5, v4

    :goto_147
    if-ge v5, v15, :cond_1cb

    .line 651
    aget-wide v10, v16, v5

    const-wide/16 v18, 0x0

    cmp-long v4, v10, v18

    if-eqz v4, :cond_19c

    add-int/lit8 v4, v5, 0x1

    aget-wide v10, v16, v4

    const-wide/16 v18, 0x0

    cmp-long v4, v10, v18

    if-eqz v4, :cond_19c

    aget-wide v10, v16, v15

    const-wide/16 v18, 0x0

    cmp-long v4, v10, v18

    if-eqz v4, :cond_19c

    .line 652
    sget-object v4, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    const/16 v6, 0x20

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v6, v14, v5

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v6, v5, 0x1

    aget-object v6, v14, v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x3b

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 653
    move-wide/from16 v0, p1

    invoke-static {v8, v7, v0, v1}, Lcom/gen5w/launcher/svc/KmMark$Gate;->in([BIJ)Lcom/gen5w/launcher/svc/KmMark$Gate;

    move-result-object v4

    sput-object v4, Lcom/gen5w/launcher/svc/KmMark;->lately:Lcom/gen5w/launcher/svc/KmMark$Gate;

    .line 654
    const/4 v4, 0x3

    new-array v4, v4, [J

    const/4 v6, 0x0

    aget-wide v8, v16, v5

    aput-wide v8, v4, v6

    const/4 v6, 0x1

    add-int/lit8 v5, v5, 0x1

    aget-wide v8, v16, v5

    aput-wide v8, v4, v6

    const/4 v5, 0x2

    aget-wide v6, v16, v15

    aput-wide v6, v4, v5

    goto/16 :goto_f

    .line 656
    :cond_19c
    const-string v4, " class "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget-wide v18, v16, v5

    const-wide/16 v20, 0x0

    cmp-long v4, v18, v20

    if-eqz v4, :cond_1c7

    const/4 v4, 0x1

    :goto_1ab
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " field "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    add-int/lit8 v4, v5, 0x1

    aget-wide v18, v16, v4

    const-wide/16 v20, 0x0

    cmp-long v4, v18, v20

    if-eqz v4, :cond_1c9

    const/4 v4, 0x1

    :goto_1c0
    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 650
    add-int/lit8 v4, v5, 0x2

    move v5, v4

    goto :goto_147

    .line 656
    :cond_1c7
    const/4 v4, 0x0

    goto :goto_1ab

    :cond_1c9
    const/4 v4, 0x0

    goto :goto_1c0

    .line 658
    :cond_1cb
    sget-object v5, Lcom/gen5w/launcher/svc/KmMark;->why:Ljava/lang/StringBuilder;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%s kind %b of %d words, %d KB, %d pages lost%s;"

    const/4 v4, 0x6

    new-array v11, v4, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v6, v11, v4

    const/4 v6, 0x1

    aget-wide v14, v16, v15

    const-wide/16 v16, 0x0

    cmp-long v4, v14, v16

    if-eqz v4, :cond_20d

    const/4 v4, 0x1

    :goto_1e1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v11, v6

    const/4 v4, 0x2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v11, v4

    const/4 v4, 0x3

    shr-int/lit8 v6, v7, 0xa

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v11, v4

    const/4 v4, 0x4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v11, v4

    const/4 v4, 0x5

    sget-object v6, Lcom/gen5w/launcher/svc/KmMark;->trouble:Ljava/lang/String;

    aput-object v6, v11, v4

    invoke-static {v8, v10, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    const/4 v4, 0x0

    goto/16 :goto_f

    .line 658
    :cond_20d
    const/4 v4, 0x0

    goto :goto_1e1
.end method

.method static note(Ljava/lang/String;)V
    .registers 9

    .prologue
    .line 252
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "[names] %.1f s up: %s"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    long-to-float v5, v6

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    aput-object p0, v3, v4

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 253
    return-void
.end method

.method private static ours(I)Z
    .registers 4

    .prologue
    .line 92
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark;->name(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 93
    const-string v1, "com.gen5w.launcher"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string v1, "com.mq4.sidewidget"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    :cond_2c
    const/4 v0, 0x1

    :goto_2d
    return v0

    :cond_2e
    const/4 v0, 0x0

    goto :goto_2d
.end method

.method private static pages(Ljava/io/RandomAccessFile;J[BI)I
    .registers 16

    .prologue
    const/4 v4, 0x0

    .line 565
    .line 566
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmMark;->trouble:Ljava/lang/String;

    move v3, v4

    move v0, v4

    .line 567
    :goto_7
    if-ge v3, p4, :cond_5d

    .line 568
    const/high16 v1, 0x10000

    sub-int v2, p4, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 570
    int-to-long v6, v3

    add-long/2addr v6, p1

    :try_start_13
    invoke-virtual {p0, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 571
    invoke-virtual {p0, p3, v3, v5}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_19} :catch_1b

    .line 585
    :cond_19
    add-int/2addr v3, v5

    .line 586
    goto :goto_7

    .line 572
    :catch_1b
    move-exception v1

    move v2, v3

    .line 573
    :goto_1d
    add-int v1, v3, v5

    if-ge v2, v1, :cond_19

    .line 574
    const/16 v1, 0x1000

    add-int v6, v3, v5

    sub-int/2addr v6, v2

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 576
    int-to-long v8, v2

    add-long/2addr v8, p1

    :try_start_2c
    invoke-virtual {p0, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 577
    invoke-virtual {p0, p3, v2, v6}, Ljava/io/RandomAccessFile;->readFully([BII)V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_32} :catch_36

    .line 573
    :goto_32
    add-int/lit16 v1, v2, 0x1000

    move v2, v1

    goto :goto_1d

    .line 578
    :catch_36
    move-exception v1

    .line 579
    add-int/2addr v6, v2

    invoke-static {p3, v2, v6, v4}, Ljava/util/Arrays;->fill([BIIB)V

    .line 580
    add-int/lit8 v0, v0, 0x1

    .line 581
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, ")"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/svc/KmMark;->trouble:Ljava/lang/String;

    goto :goto_32

    .line 587
    :cond_5d
    return v0
.end method

.method private static pid()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 271
    const-string v0, "com.mnsoft.navi"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmProc;->of(Ljava/lang/String;)I

    move-result v0

    .line 272
    if-lez v0, :cond_9

    .line 273
    return v0

    .line 275
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "navigation is not there"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static send(Lcom/gen5w/launcher/svc/KmMark$Found;Landroid/net/LocalSocket;Ljava/lang/String;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 230
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmMark$Gate;->open(Lcom/gen5w/launcher/svc/KmMark$Found;)V

    .line 232
    :try_start_5
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 233
    const/16 v0, 0x5dc

    invoke-static {p1, v0}, Lcom/gen5w/launcher/svc/KmMark;->word(Landroid/net/LocalSocket;I)I
    :try_end_2a
    .catchall {:try_start_5 .. :try_end_2a} :catchall_31

    move-result v0

    .line 235
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    invoke-virtual {v1, p0}, Lcom/gen5w/launcher/svc/KmMark$Gate;->close(Lcom/gen5w/launcher/svc/KmMark$Found;)V

    .line 233
    return v0

    .line 235
    :catchall_31
    move-exception v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmMark$Found;->gate:Lcom/gen5w/launcher/svc/KmMark$Gate;

    invoke-virtual {v1, p0}, Lcom/gen5w/launcher/svc/KmMark$Gate;->close(Lcom/gen5w/launcher/svc/KmMark$Found;)V

    .line 236
    throw v0
.end method

.method static start()V
    .registers 2

    .prologue
    .line 55
    new-instance v0, Lcom/gen5w/launcher/svc/KmMark$1;

    const-string v1, "km-names-server"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmMark$1;-><init>(Ljava/lang/String;)V

    .line 87
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 88
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 89
    return-void
.end method

.method private static starts(Ljava/io/RandomAccessFile;J)Z
    .registers 6

    .prologue
    .line 602
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/svc/KmMark;->word(Ljava/io/RandomAccessFile;J)I

    move-result v0

    const v1, 0xa796564

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    :goto_a
    return v0

    :cond_b
    const/4 v0, 0x0

    goto :goto_a
.end method

.method private static word(Landroid/net/LocalSocket;I)I
    .registers 6

    .prologue
    .line 241
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 243
    :try_start_4
    invoke-virtual {p0, p1}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 244
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_e} :catch_10

    move-result v0

    .line 247
    :goto_f
    return v0

    .line 245
    :catch_10
    move-exception v2

    .line 247
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long v0, v2, v0

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    div-int/lit8 v2, p1, 0x2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_24

    const/4 v0, -0x1

    goto :goto_f

    :cond_24
    const/4 v0, -0x2

    goto :goto_f
.end method

.method private static word(Ljava/io/RandomAccessFile;J)I
    .registers 6

    .prologue
    .line 592
    const/4 v0, 0x4

    :try_start_1
    new-array v0, v0, [B

    .line 593
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 594
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 595
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_16} :catch_18

    move-result v0

    .line 597
    :goto_17
    return v0

    .line 596
    :catch_18
    move-exception v0

    .line 597
    const/4 v0, 0x0

    goto :goto_17
.end method
