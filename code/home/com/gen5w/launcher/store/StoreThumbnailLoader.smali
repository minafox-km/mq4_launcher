.class public final Lcom/gen5w/launcher/store/StoreThumbnailLoader;
.super Ljava/lang/Object;
.source "StoreThumbnailLoader.java"


# static fields
.field private static final MAX_DISK_CACHE_BYTES:J = 0x1000000L

.field private static final MEM_CACHE_KB:I = 0x1800


# instance fields
.field private final client:Lcom/gen5w/launcher/store/ThemeStoreClient;

.field private final diskCacheDir:Ljava/io/File;

.field private final mainHandler:Landroid/os/Handler;

.field private final memCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final pool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/store/ThemeStoreClient;)V
    .registers 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x2

    .line 35
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->pool:Ljava/util/concurrent/ExecutorService;

    .line 39
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "store_thumbs"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    .line 40
    iget-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_2f

    .line 41
    iget-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 43
    :cond_2f
    iput-object p2, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->client:Lcom/gen5w/launcher/store/ThemeStoreClient;

    .line 44
    new-instance p1, Lcom/gen5w/launcher/store/StoreThumbnailLoader$1;

    const/16 p2, 0x1800

    invoke-direct {p1, p0, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$1;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;I)V

    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/lang/String;)Ljava/io/File;
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->getDiskFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ljava/io/File;II)Landroid/graphics/Bitmap;
    .registers 3

    .line 28
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledFile(Ljava/io/File;II)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Lcom/gen5w/launcher/store/ThemeStoreClient;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->client:Lcom/gen5w/launcher/store/ThemeStoreClient;

    return-object p0
.end method

.method static synthetic access$300([BII)Landroid/graphics/Bitmap;
    .registers 3

    .line 28
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->decodeSampledBytes([BII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/io/File;[B)V
    .registers 3

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->writeDiskSafe(Ljava/io/File;[B)V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/util/LruCache;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;

    return-object p0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)Landroid/os/Handler;
    .registers 1

    .line 28
    iget-object p0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private static computeInSampleSize(IIII)I
    .registers 7

    const/4 v0, 0x1

    if-lez p2, :cond_19

    if-lez p3, :cond_19

    if-gt p1, p3, :cond_9

    if-le p0, p2, :cond_19

    .line 267
    :cond_9
    div-int/lit8 p1, p1, 0x2

    .line 268
    div-int/lit8 p0, p0, 0x2

    const/4 v1, 0x1

    .line 269
    :goto_e
    div-int v2, p1, v1

    if-lt v2, p3, :cond_1a

    div-int v2, p0, v1

    if-lt v2, p2, :cond_1a

    mul-int/lit8 v1, v1, 0x2

    goto :goto_e

    :cond_19
    const/4 v1, 0x1

    .line 273
    :cond_1a
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static decodeSampledBytes([BII)Landroid/graphics/Bitmap;
    .registers 7

    .line 253
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 254
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 255
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 256
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_2f

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v1, :cond_16

    goto :goto_2f

    .line 258
    :cond_16
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 259
    iget v3, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->computeInSampleSize(IIII)I

    move-result p1

    iput p1, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 260
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p1, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 261
    array-length p1, p0

    invoke-static {p0, v2, p1, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_2f
    :goto_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static decodeSampledFile(Ljava/io/File;II)Landroid/graphics/Bitmap;
    .registers 6

    .line 241
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 242
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 244
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v1, :cond_34

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v1, :cond_18

    goto :goto_34

    .line 246
    :cond_18
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 247
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v2, v0, p1, p2}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->computeInSampleSize(IIII)I

    move-result p1

    iput p1, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 248
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object p1, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 249
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_34
    :goto_34
    const/4 p0, 0x0

    return-object p0
.end method

.method private getDiskFile(Ljava/lang/String;)Ljava/io/File;
    .registers 7

    :try_start_0
    const-string v0, "SHA-256"

    .line 187
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    const-string v1, "UTF-8"

    .line 188
    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v0

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_16
    const/16 v3, 0x10

    if-ge v2, v3, :cond_32

    .line 190
    array-length v3, v0

    if-ge v2, v3, :cond_32

    .line 191
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    or-int/lit16 v3, v3, 0x100

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 193
    :cond_32
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_36} :catch_37

    goto :goto_3f

    .line 195
    :catch_37
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    .line 197
    :goto_3f
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".img"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1
.end method

.method private trimDiskCacheIfNeeded()V
    .registers 12

    .line 218
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4e

    .line 219
    array-length v1, v0

    if-nez v1, :cond_c

    goto :goto_4e

    :cond_c
    const-wide/16 v1, 0x0

    .line 221
    array-length v3, v0

    const/4 v4, 0x0

    move-wide v5, v1

    const/4 v1, 0x0

    :goto_12
    if-ge v1, v3, :cond_20

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    add-long v9, v5, v7

    add-int/lit8 v1, v1, 0x1

    move-wide v5, v9

    goto :goto_12

    :cond_20
    const-wide/32 v1, 0x1000000

    cmp-long v3, v5, v1

    if-gtz v3, :cond_28

    return-void

    .line 223
    :cond_28
    new-instance v1, Lcom/gen5w/launcher/store/StoreThumbnailLoader$4;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$4;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;)V

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 229
    array-length v1, v0

    :goto_31
    if-ge v4, v1, :cond_4d

    aget-object v2, v0, v4

    .line 230
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    .line 231
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_42

    sub-long v2, v5, v7

    move-wide v5, v2

    :cond_42
    const-wide/32 v2, 0xc00000

    cmp-long v7, v5, v2

    if-gtz v7, :cond_4a

    goto :goto_4d

    :cond_4a
    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    :cond_4d
    :goto_4d
    return-void

    :cond_4e
    :goto_4e
    return-void
.end method

.method private writeDiskSafe(Ljava/io/File;[B)V
    .registers 7

    .line 202
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->diskCacheDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_21} :catch_39

    .line 205
    :try_start_21
    invoke-virtual {v1, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_34

    .line 207
    :try_start_24
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 209
    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_30

    .line 210
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 212
    :cond_30
    invoke-direct {p0}, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->trimDiskCacheIfNeeded()V

    goto :goto_39

    :catchall_34
    move-exception p1

    .line 207
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 208
    throw p1
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_39} :catch_39

    :catch_39
    :goto_39
    return-void
.end method


# virtual methods
.method public loadLocalThumbnail(Landroid/widget/ImageView;Ljava/io/File;Ljava/io/File;[BII)V
    .registers 23

    move-object/from16 v12, p0

    move-object/from16 v0, p1

    move-object/from16 v9, p4

    move/from16 v4, p5

    move/from16 v5, p6

    if-nez v0, :cond_d

    return-void

    :cond_d
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_19

    .line 122
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_19

    const/4 v6, 0x1

    goto :goto_1a

    :cond_19
    const/4 v6, 0x0

    :goto_1a
    if-nez v6, :cond_26

    if-eqz p3, :cond_26

    .line 123
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_26

    const/4 v8, 0x1

    goto :goto_27

    :cond_26
    const/4 v8, 0x0

    :goto_27
    if-nez v6, :cond_32

    if-nez v8, :cond_32

    if-eqz v9, :cond_32

    .line 124
    array-length v10, v9

    if-lez v10, :cond_32

    const/4 v10, 0x1

    goto :goto_33

    :cond_32
    const/4 v10, 0x0

    :goto_33
    const/4 v1, 0x0

    if-nez v6, :cond_41

    if-nez v8, :cond_41

    if-nez v10, :cond_41

    .line 126
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 127
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    :cond_41
    if-eqz v6, :cond_76

    .line 131
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "local:"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "@"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "x"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_74
    move-object v11, v2

    goto :goto_d0

    :cond_76
    if-eqz v8, :cond_aa

    .line 133
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "zip:"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "@"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "x"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_74

    .line 134
    :cond_aa
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "bytes:"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->hashCode([B)I

    move-result v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "x"

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_74

    .line 135
    :goto_d0
    invoke-virtual {v0, v11}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 137
    iget-object v2, v12, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;

    invoke-virtual {v2, v11}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_e7

    .line 138
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v13

    if-nez v13, :cond_e7

    .line 139
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 142
    :cond_e7
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 144
    new-instance v13, Ljava/lang/ref/WeakReference;

    invoke-direct {v13, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 145
    iget-object v14, v12, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v15, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;

    move-object v0, v15

    move-object v1, v12

    move v2, v6

    move-object/from16 v3, p2

    move v6, v8

    move-object/from16 v7, p3

    move v8, v10

    move-object v10, v11

    move-object v11, v13

    invoke-direct/range {v0 .. v11}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$3;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;ZLjava/io/File;IIZLjava/io/File;Z[BLjava/lang/String;Ljava/lang/ref/WeakReference;)V

    invoke-interface {v14, v15}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public loadRemoteThumbnail(Landroid/widget/ImageView;Ljava/lang/String;II)V
    .registers 15

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x0

    if-eqz p2, :cond_5c

    .line 58
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_5c

    .line 63
    :cond_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 64
    invoke-virtual {p1, v8}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 66
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;

    invoke-virtual {v1, v8}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_44

    .line 67
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_44

    .line 68
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 71
    :cond_44
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 73
    new-instance v9, Ljava/lang/ref/WeakReference;

    invoke-direct {v9, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 74
    iget-object p1, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;

    move-object v3, v0

    move-object v4, p0

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v3 .. v9}, Lcom/gen5w/launcher/store/StoreThumbnailLoader$2;-><init>(Lcom/gen5w/launcher/store/StoreThumbnailLoader;Ljava/lang/String;IILjava/lang/String;Ljava/lang/ref/WeakReference;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void

    .line 59
    :cond_5c
    :goto_5c
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 60
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public shutdown()V
    .registers 2

    .line 180
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 181
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreThumbnailLoader;->memCache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method
