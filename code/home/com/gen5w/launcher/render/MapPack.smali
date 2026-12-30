.class final Lcom/gen5w/launcher/render/MapPack;
.super Ljava/lang/Object;
.source "MapPack.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/MapPack$Tile;,
        Lcom/gen5w/launcher/render/MapPack$Shape;,
        Lcom/gen5w/launcher/render/MapPack$Place;
    }
.end annotation


# static fields
.field static final FOREST:I = 0x3

.field static final PARK:I = 0x2

.field static final RAIL:I = 0x8

.field private static final STEP:I = 0x40

.field static final STREAM:I = 0x9

.field private static final UTF8:Ljava/nio/charset/Charset;

.field static final WATER:I = 0x1

.field static final WORLD:D = 2.147483648E9


# instance fields
.field private final count:I

.field private final in:Ljava/io/RandomAccessFile;

.field private final index:J

.field private final marks:[J

.field private final zip:Ljava/util/zip/Inflater;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 19
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/MapPack;->UTF8:Ljava/nio/charset/Charset;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v1, Ljava/util/zip/Inflater;

    invoke-direct {v1}, Ljava/util/zip/Inflater;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    .line 70
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    .line 72
    const/16 v1, 0x10

    :try_start_16
    new-array v1, v1, [B

    .line 73
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 74
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 75
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v3, 0x4b384d32    # 1.2078386E7f

    if-eq v2, v3, :cond_3c

    new-instance v0, Ljava/io/IOException;

    const-string v1, "not a map"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_35} :catch_35

    .line 89
    :catch_35
    move-exception v0

    .line 90
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 91
    throw v0

    .line 76
    :cond_3c
    :try_start_3c
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    .line 77
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    iput v5, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    .line 78
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const v5, 0xffff

    and-int/2addr v1, v5

    .line 79
    const/4 v5, 0x1

    if-lt v2, v5, :cond_6f

    const/4 v5, 0x3

    if-gt v2, v5, :cond_6f

    const/16 v2, 0xf

    if-ne v3, v2, :cond_6f

    const/16 v2, 0x1f

    if-ne v4, v2, :cond_6f

    iget v2, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    if-lez v2, :cond_6f

    iget v2, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    const v3, 0x1e8480

    if-le v2, v3, :cond_77

    :cond_6f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "another kind of map"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_77
    const-wide/16 v2, 0xe

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/gen5w/launcher/render/MapPack;->index:J

    .line 81
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/gen5w/launcher/render/MapPack;->index:J

    iget v1, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    int-to-long v6, v1

    const-wide/16 v8, 0x14

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    cmp-long v1, v2, v4

    if-gez v1, :cond_98

    new-instance v0, Ljava/io/IOException;

    const-string v1, "cut off"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_98
    iget v1, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    add-int/lit8 v1, v1, 0x40

    add-int/lit8 v1, v1, -0x1

    div-int/lit8 v1, v1, 0x40

    new-array v1, v1, [J

    iput-object v1, p0, Lcom/gen5w/launcher/render/MapPack;->marks:[J

    .line 83
    const/16 v1, 0x500

    new-array v1, v1, [B

    .line 84
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    iget-wide v4, p0, Lcom/gen5w/launcher/render/MapPack;->index:J

    invoke-virtual {v2, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 85
    :goto_af
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->marks:[J

    array-length v2, v2

    if-ge v0, v2, :cond_d7

    .line 86
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    const/4 v3, 0x0

    const/16 v4, 0x40

    iget v5, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    mul-int/lit8 v6, v0, 0x40

    sub-int/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    mul-int/lit8 v4, v4, 0x14

    invoke-virtual {v2, v1, v3, v4}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 87
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->marks:[J

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/MapPack;->key(Ljava/nio/ByteBuffer;I)J

    move-result-wide v4

    aput-wide v4, v2, v0
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_d4} :catch_35

    .line 85
    add-int/lit8 v0, v0, 0x1

    goto :goto_af

    .line 93
    :cond_d7
    return-void
.end method

.method private static delta(Ljava/nio/ByteBuffer;)I
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 147
    move v0, v1

    move v2, v1

    .line 149
    :goto_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v3

    .line 150
    and-int/lit8 v1, v3, 0x7f

    shl-int/2addr v1, v0

    or-int/2addr v1, v2

    .line 151
    if-ltz v3, :cond_14

    ushr-int/lit8 v0, v1, 0x1

    and-int/lit8 v1, v1, 0x1

    neg-int v1, v1

    xor-int/2addr v0, v1

    return v0

    .line 148
    :cond_14
    add-int/lit8 v0, v0, 0x7

    move v2, v1

    goto :goto_3
.end method

.method static found()Ljava/io/File;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 61
    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/String;

    const-string v1, "/data/local/tmp/km-map/mq4map2d.pack"

    aput-object v1, v2, v0

    const/4 v1, 0x1

    const-string v3, "/sdcard/MQ4Home/map2d/mq4map2d.pack"

    aput-object v3, v2, v1

    const/4 v1, 0x2

    const-string v3, "/sdcard/MQ4Home/map2d/k8map2d.pack"

    aput-object v3, v2, v1

    const/4 v1, 0x3

    const-string v3, "/sdcard/K8Home/map2d/k8map2d.pack"

    aput-object v3, v2, v1

    array-length v3, v2

    move v1, v0

    :goto_19
    if-ge v1, v3, :cond_38

    aget-object v4, v2, v1

    .line 63
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    cmp-long v4, v4, v6

    if-lez v4, :cond_34

    .line 66
    :goto_33
    return-object v0

    .line 61
    :cond_34
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_19

    .line 66
    :cond_38
    const/4 v0, 0x0

    goto :goto_33
.end method

.method private static key(Ljava/nio/ByteBuffer;I)J
    .registers 6

    .prologue
    .line 95
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x4

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v2

    int-to-long v2, v2

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private static line(Ljava/nio/ByteBuffer;JJZ)[I
    .registers 13

    .prologue
    .line 156
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const v1, 0xffff

    and-int v4, v0, v1

    long-to-int v3, p1

    long-to-int v2, p3

    .line 157
    if-eqz p5, :cond_2d

    mul-int/lit8 v0, v4, 0x2

    new-array v0, v0, [I

    .line 158
    :goto_11
    const/4 v1, 0x0

    :goto_12
    if-ge v1, v4, :cond_2f

    .line 159
    invoke-static {p0}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    move-result v5

    add-int/2addr v3, v5

    .line 160
    invoke-static {p0}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    move-result v5

    add-int/2addr v2, v5

    .line 161
    if-eqz p5, :cond_2a

    .line 162
    mul-int/lit8 v5, v1, 0x2

    aput v3, v0, v5

    .line 163
    mul-int/lit8 v5, v1, 0x2

    add-int/lit8 v5, v5, 0x1

    aput v2, v0, v5

    .line 158
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 157
    :cond_2d
    const/4 v0, 0x0

    goto :goto_11

    .line 166
    :cond_2f
    return-object v0
.end method

.method static metre(D)D
    .registers 10

    .prologue
    const-wide/high16 v6, 0x41e0000000000000L    # 2.147483648E9

    .line 223
    const-wide v0, 0x400921fb54442d18L    # Math.PI

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double/2addr v4, p0

    div-double/2addr v4, v6

    sub-double/2addr v2, v4

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sinh(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->atan(D)D

    move-result-wide v0

    .line 224
    const-wide v2, 0x41831bf84570a3d7L    # 4.007501668E7

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double/2addr v0, v2

    div-double/2addr v0, v6

    return-wide v0
.end method

.method static read([BJJIZ)Lcom/gen5w/launcher/render/MapPack$Tile;
    .registers 22

    .prologue
    .line 170
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 171
    new-instance v10, Lcom/gen5w/launcher/render/MapPack$Tile;

    invoke-direct {v10}, Lcom/gen5w/launcher/render/MapPack$Tile;-><init>()V

    .line 172
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v11

    .line 173
    const/4 v2, 0x2

    if-lt v11, v2, :cond_13

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    .line 174
    :cond_13
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v4, 0xffff

    and-int/2addr v2, v4

    new-array v12, v2, [Ljava/lang/String;

    .line 175
    const/4 v2, 0x0

    :goto_1e
    array-length v4, v12

    if-ge v2, v4, :cond_3c

    .line 176
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    const v5, 0xffff

    and-int/2addr v4, v5

    .line 177
    new-instance v5, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->position()I

    move-result v6

    sget-object v7, Lcom/gen5w/launcher/render/MapPack;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p0, v6, v4, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    aput-object v5, v12, v2

    .line 178
    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/MapPack;->skip(Ljava/nio/Buffer;I)V

    .line 175
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 180
    :cond_3c
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    move v9, v2

    :goto_41
    if-lez v9, :cond_72

    .line 181
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v13

    .line 182
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    new-array v14, v2, [[I

    .line 183
    const/4 v2, 0x0

    :goto_50
    array-length v4, v14

    if-ge v2, v4, :cond_61

    const/4 v8, 0x1

    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    invoke-static/range {v3 .. v8}, Lcom/gen5w/launcher/render/MapPack;->line(Ljava/nio/ByteBuffer;JJZ)[I

    move-result-object v4

    aput-object v4, v14, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    .line 184
    :cond_61
    iget-object v2, v10, Lcom/gen5w/launcher/render/MapPack$Tile;->areas:Ljava/util/List;

    new-instance v4, Lcom/gen5w/launcher/render/MapPack$Shape;

    const/4 v5, 0x0

    const-string v6, ""

    invoke-direct {v4, v13, v5, v6, v14}, Lcom/gen5w/launcher/render/MapPack$Shape;-><init>(IILjava/lang/String;[[I)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    add-int/lit8 v2, v9, -0x1

    move v9, v2

    goto :goto_41

    .line 186
    :cond_72
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    move v9, v2

    :goto_77
    if-lez v9, :cond_c1

    .line 187
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    .line 188
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v13

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v14

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v4, 0xffff

    and-int/2addr v2, v4

    .line 189
    move/from16 v0, p5

    if-le v13, v0, :cond_98

    const/16 v4, 0x8

    if-eq v13, v4, :cond_98

    const/16 v4, 0x9

    if-ne v13, v4, :cond_bc

    :cond_98
    const/4 v8, 0x1

    :goto_99
    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    .line 190
    invoke-static/range {v3 .. v8}, Lcom/gen5w/launcher/render/MapPack;->line(Ljava/nio/ByteBuffer;JJZ)[I

    move-result-object v4

    .line 191
    if-eqz v8, :cond_b8

    iget-object v5, v10, Lcom/gen5w/launcher/render/MapPack$Tile;->roads:Ljava/util/List;

    new-instance v6, Lcom/gen5w/launcher/render/MapPack$Shape;

    array-length v7, v12

    if-ge v2, v7, :cond_be

    aget-object v2, v12, v2

    :goto_ac
    const/4 v7, 0x1

    new-array v7, v7, [[I

    const/4 v8, 0x0

    aput-object v4, v7, v8

    invoke-direct {v6, v13, v14, v2, v7}, Lcom/gen5w/launcher/render/MapPack$Shape;-><init>(IILjava/lang/String;[[I)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_b8
    add-int/lit8 v2, v9, -0x1

    move v9, v2

    goto :goto_77

    .line 189
    :cond_bc
    const/4 v8, 0x0

    goto :goto_99

    .line 191
    :cond_be
    const-string v2, ""

    goto :goto_ac

    .line 193
    :cond_c1
    const/4 v2, 0x3

    if-lt v11, v2, :cond_dc

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v4, 0xffff

    and-int/2addr v2, v4

    :goto_cc
    if-lez v2, :cond_dc

    .line 194
    const/16 v4, 0x9

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/MapPack;->skip(Ljava/nio/Buffer;I)V

    .line 195
    invoke-static {v3}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    .line 196
    invoke-static {v3}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    .line 193
    add-int/lit8 v2, v2, -0x1

    goto :goto_cc

    .line 198
    :cond_dc
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    :goto_e0
    if-lez v2, :cond_108

    .line 199
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-wide/from16 v4, p1

    move-wide/from16 v6, p3

    move/from16 v8, p6

    .line 200
    invoke-static/range {v3 .. v8}, Lcom/gen5w/launcher/render/MapPack;->line(Ljava/nio/ByteBuffer;JJZ)[I

    move-result-object v4

    .line 201
    if-eqz p6, :cond_105

    iget-object v5, v10, Lcom/gen5w/launcher/render/MapPack$Tile;->houses:Ljava/util/List;

    new-instance v6, Lcom/gen5w/launcher/render/MapPack$Shape;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, ""

    const/4 v11, 0x1

    new-array v11, v11, [[I

    const/4 v13, 0x0

    aput-object v4, v11, v13

    invoke-direct {v6, v7, v8, v9, v11}, Lcom/gen5w/launcher/render/MapPack$Shape;-><init>(IILjava/lang/String;[[I)V

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_105
    add-int/lit8 v2, v2, -0x1

    goto :goto_e0

    .line 203
    :cond_108
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    :goto_10c
    if-lez v2, :cond_143

    .line 204
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->get()B

    move-result v6

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v4

    const v7, 0xffff

    and-int/2addr v7, v4

    .line 205
    iget-object v11, v10, Lcom/gen5w/launcher/render/MapPack$Tile;->places:Ljava/util/List;

    new-instance v4, Lcom/gen5w/launcher/render/MapPack$Place;

    array-length v8, v12

    if-ge v7, v8, :cond_140

    aget-object v7, v12, v7

    :goto_127
    move-wide/from16 v0, p1

    long-to-int v8, v0

    invoke-static {v3}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    move-result v9

    add-int/2addr v8, v9

    move-wide/from16 v0, p3

    long-to-int v9, v0

    invoke-static {v3}, Lcom/gen5w/launcher/render/MapPack;->delta(Ljava/nio/ByteBuffer;)I

    move-result v13

    add-int/2addr v9, v13

    invoke-direct/range {v4 .. v9}, Lcom/gen5w/launcher/render/MapPack$Place;-><init>(IILjava/lang/String;II)V

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    add-int/lit8 v2, v2, -0x1

    goto :goto_10c

    .line 205
    :cond_140
    const-string v7, ""

    goto :goto_127

    .line 207
    :cond_143
    return-object v10
.end method

.method private static skip(Ljava/nio/Buffer;I)V
    .registers 3

    .prologue
    .line 144
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v0

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method private unpack([B)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 127
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->reset()V

    .line 128
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 129
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p1

    mul-int/lit8 v1, v1, 0x4

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 130
    const/16 v1, 0x4000

    new-array v1, v1, [B

    .line 132
    :goto_16
    :try_start_16
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    invoke-virtual {v2}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_3c

    .line 133
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    invoke-virtual {v2, v1}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    .line 134
    if-nez v2, :cond_37

    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad tile"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2e
    .catch Ljava/util/zip/DataFormatException; {:try_start_16 .. :try_end_2e} :catch_2e

    .line 137
    :catch_2e
    move-exception v0

    .line 138
    new-instance v0, Ljava/io/IOException;

    const-string v1, "bad tile"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_37
    const/4 v3, 0x0

    :try_start_38
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3b
    .catch Ljava/util/zip/DataFormatException; {:try_start_38 .. :try_end_3b} :catch_2e

    goto :goto_16

    .line 140
    :cond_3c
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method static x(D)D
    .registers 6

    .prologue
    .line 214
    const-wide v0, 0x4066800000000000L    # 180.0

    add-double/2addr v0, p0

    const-wide v2, 0x4076800000000000L    # 360.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x41e0000000000000L    # 2.147483648E9

    mul-double/2addr v0, v2

    return-wide v0
.end method

.method static y(D)D
    .registers 8

    .prologue
    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    .line 217
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 218
    invoke-static {v0, v1}, Ljava/lang/Math;->tan(D)D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    div-double v0, v4, v0

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    div-double/2addr v0, v2

    sub-double v0, v4, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x41e0000000000000L    # 2.147483648E9

    mul-double/2addr v0, v2

    return-wide v0
.end method


# virtual methods
.method declared-synchronized close()V
    .registers 2

    .prologue
    .line 98
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_10
    .catchall {:try_start_1 .. :try_end_6} :catchall_d

    .line 99
    :goto_6
    :try_start_6
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->zip:Ljava/util/zip/Inflater;

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_d

    .line 100
    monitor-exit p0

    return-void

    .line 98
    :catchall_d
    move-exception v0

    monitor-exit p0

    throw v0

    :catch_10
    move-exception v0

    goto :goto_6
.end method

.method declared-synchronized tile(IIIZ)Lcom/gen5w/launcher/render/MapPack$Tile;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 106
    monitor-enter p0

    int-to-long v0, p1

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p2

    or-long v4, v0, v2

    .line 107
    const/4 v2, 0x0

    :try_start_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->marks:[J

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 108
    :goto_e
    if-ge v2, v0, :cond_24

    .line 109
    add-int v1, v2, v0

    add-int/lit8 v1, v1, 0x1

    ushr-int/lit8 v1, v1, 0x1

    .line 110
    iget-object v3, p0, Lcom/gen5w/launcher/render/MapPack;->marks:[J

    aget-wide v6, v3, v1

    cmp-long v3, v6, v4

    if-gtz v3, :cond_20

    :goto_1e
    move v2, v1

    .line 111
    goto :goto_e

    .line 110
    :cond_20
    add-int/lit8 v0, v1, -0x1

    move v1, v2

    goto :goto_1e

    .line 112
    :cond_24
    const/16 v0, 0x40

    iget v1, p0, Lcom/gen5w/launcher/render/MapPack;->count:I

    mul-int/lit8 v3, v2, 0x40

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int/lit8 v0, v0, 0x14

    new-array v1, v0, [B

    .line 113
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    iget-wide v6, p0, Lcom/gen5w/launcher/render/MapPack;->index:J

    mul-int/lit8 v2, v2, 0x40

    int-to-long v2, v2

    const-wide/16 v8, 0x14

    mul-long/2addr v2, v8

    add-long/2addr v2, v6

    invoke-virtual {v0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 114
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 115
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 116
    const/4 v0, 0x0

    :goto_4b
    array-length v3, v1

    if-ge v0, v3, :cond_85

    .line 117
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/MapPack;->key(Ljava/nio/ByteBuffer;I)J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-eqz v3, :cond_59

    .line 116
    add-int/lit8 v0, v0, 0x14

    goto :goto_4b

    .line 118
    :cond_59
    add-int/lit8 v1, v0, 0x10

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    new-array v1, v1, [B

    .line 119
    iget-object v3, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    add-int/lit8 v0, v0, 0x8

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 120
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapPack;->in:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 121
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/MapPack;->unpack([B)[B

    move-result-object v1

    int-to-long v2, p1

    const/16 v0, 0x10

    shl-long/2addr v2, v0

    int-to-long v4, p2

    const/16 v0, 0x10

    shl-long/2addr v4, v0

    move v6, p3

    move v7, p4

    invoke-static/range {v1 .. v7}, Lcom/gen5w/launcher/render/MapPack;->read([BJJIZ)Lcom/gen5w/launcher/render/MapPack$Tile;
    :try_end_82
    .catchall {:try_start_9 .. :try_end_82} :catchall_87

    move-result-object v0

    .line 123
    :goto_83
    monitor-exit p0

    return-object v0

    :cond_85
    const/4 v0, 0x0

    goto :goto_83

    .line 106
    :catchall_87
    move-exception v0

    monitor-exit p0

    throw v0
.end method
