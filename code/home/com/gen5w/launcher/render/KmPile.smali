.class final Lcom/gen5w/launcher/render/KmPile;
.super Ljava/lang/Object;
.source "KmPile.java"


# static fields
.field private static final BEADS:[[F

.field private static final BOUNCE:[I

.field private static final CAR:Landroid/graphics/RectF;

.field private static final CARD:Landroid/graphics/RectF;

.field private static final EDGES:[[F

.field private static final GROW:F = 80.0f

.field private static final HANG:[[F

.field private static final HOPS:[[F

.field private static final LIFE:F = 0.3f

.field private static final P:Landroid/graphics/Paint;

.field private static final PTS:[[F

.field private static final R:Landroid/graphics/RectF;

.field private static final RND:Ljava/util/Random;

.field static final SLEET:I = 0x6

.field static final SNOW:I = 0x5

.field private static final STEP:F = 0.02f

.field private static baked:F

.field private static bead:Landroid/graphics/Bitmap;

.field private static beads:I

.field private static car:Landroid/graphics/Bitmap;

.field private static carNext:Z

.field private static card:Landroid/graphics/Bitmap;

.field private static clock:F

.field private static deep:F

.field private static dot:[Landroid/graphics/Bitmap;

.field private static drip:Landroid/graphics/Bitmap;

.field private static hanging:Z

.field private static hops:I

.field private static last:J

.field private static light:Ljava/lang/Boolean;

.field private static raining:Z

.field private static ring:[Landroid/graphics/Bitmap;

.field private static streak:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .prologue
    const/16 v8, 0x9

    const/4 v3, 0x6

    const/4 v7, 0x2

    const/16 v6, 0xf

    const/4 v5, 0x5

    .line 26
    const/16 v0, 0x8

    new-array v0, v0, [[F

    const/4 v1, 0x0

    new-array v2, v8, [F

    fill-array-data v2, :array_ca

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const/16 v2, 0x13

    new-array v2, v2, [F

    fill-array-data v2, :array_e0

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v1, v1, [F

    fill-array-data v1, :array_10a

    aput-object v1, v0, v7

    const/4 v1, 0x3

    const/16 v2, 0xb

    new-array v2, v2, [F

    fill-array-data v2, :array_124

    aput-object v2, v0, v1

    const/4 v1, 0x4

    new-array v2, v6, [F

    fill-array-data v2, :array_13e

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v1, v1, [F

    fill-array-data v1, :array_160

    aput-object v1, v0, v5

    new-array v1, v5, [F

    fill-array-data v1, :array_186

    aput-object v1, v0, v3

    const/4 v1, 0x7

    const/16 v2, 0xd

    new-array v2, v2, [F

    fill-array-data v2, :array_194

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    .line 36
    new-array v0, v3, [I

    fill-array-data v0, :array_1b2

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->BOUNCE:[I

    .line 37
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x428c0000    # 70.0f

    const/high16 v2, 0x43a10000    # 322.0f

    const v3, 0x443b8000    # 750.0f

    const/high16 v4, 0x43b60000    # 364.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    .line 38
    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x44958000    # 1196.0f

    const/high16 v2, 0x42880000    # 68.0f

    const/high16 v3, 0x44e80000    # 1856.0f

    const/high16 v4, 0x44050000    # 532.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    .line 39
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    .line 40
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->P:Landroid/graphics/Paint;

    .line 41
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->R:Landroid/graphics/RectF;

    .line 42
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    array-length v0, v0

    new-array v0, v0, [[F

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->PTS:[[F

    .line 45
    const/16 v0, 0x2c

    filled-new-array {v0, v6}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    .line 47
    const/16 v0, 0x18

    filled-new-array {v0, v8}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    .line 49
    filled-new-array {v6, v5}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->HANG:[[F

    .line 54
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    return-void

    .line 26
    :array_ca
    .array-data 4
        0x41980000    # 19.0f
        0x42b00000    # 88.0f
        0x43b10000    # 354.0f
        0x42c20000    # 97.0f
        0x43b00000    # 352.0f
        0x44344000    # 721.0f
        0x43b00000    # 352.0f
        0x44368000    # 730.0f
        0x43b10000    # 354.0f
    .end array-data

    :array_e0
    .array-data 4
        0x41700000    # 15.0f
        0x44a78000    # 1340.0f
        0x42e80000    # 116.0f
        0x44a90000    # 1352.0f
        0x42ce0000    # 103.0f
        0x44aa4000    # 1362.0f
        0x42be0000    # 95.0f
        0x44acc000    # 1382.0f
        0x42c40000    # 98.0f
        0x44bb8000    # 1500.0f
        0x42be0000    # 95.0f
        0x44d00000    # 1664.0f
        0x42c20000    # 97.0f
        0x44d20000    # 1680.0f
        0x42ba0000    # 93.0f
        0x44d38000    # 1692.0f
        0x42ca0000    # 101.0f
        0x44d4e000    # 1703.0f
        0x42e40000    # 114.0f
    .end array-data

    :array_10a
    .array-data 4
        0x41100000    # 9.0f
        0x44976000    # 1211.0f
        0x43510000    # 209.0f
        0x44988000    # 1220.0f
        0x43450000    # 197.0f
        0x449b0000    # 1240.0f
        0x43410000    # 193.0f
        0x449d2000    # 1257.0f
        0x43400000    # 192.0f
        0x449dc000    # 1262.0f
        0x434b0000    # 203.0f
    .end array-data

    :array_124
    .array-data 4
        0x41100000    # 9.0f
        0x44df8000    # 1788.0f
        0x434b0000    # 203.0f
        0x44e02000    # 1793.0f
        0x43410000    # 193.0f
        0x44e2e000    # 1815.0f
        0x43430000    # 195.0f
        0x44e56000    # 1835.0f
        0x43470000    # 199.0f
        0x44e64000    # 1842.0f
        0x43510000    # 209.0f
    .end array-data

    :array_13e
    .array-data 4
        0x41500000    # 13.0f
        0x449f8000    # 1276.0f
        0x43660000    # 230.0f
        0x44a28000    # 1300.0f
        0x43620000    # 226.0f
        0x44b18000    # 1420.0f
        0x435e0000    # 222.0f
        0x44be0000    # 1520.0f
        0x435d0000    # 221.0f
        0x44cd0000    # 1640.0f
        0x435e0000    # 222.0f
        0x44da2000    # 1745.0f
        0x43620000    # 226.0f
        0x44dd0000    # 1768.0f
        0x43660000    # 230.0f
    .end array-data

    :array_160
    .array-data 4
        0x40c00000    # 6.0f
        0x44998000    # 1228.0f
        0x43908000    # 289.0f
        0x449d8000    # 1260.0f
        0x43900000    # 288.0f
        0x44a64000    # 1330.0f
        0x43930000    # 294.0f
        0x44b5e000    # 1455.0f
        0x439a8000    # 309.0f
        0x44c62000    # 1585.0f
        0x439a8000    # 309.0f
        0x44d5c000    # 1710.0f
        0x43930000    # 294.0f
        0x44dfc000    # 1790.0f
        0x438f8000    # 287.0f
        0x44e2c000    # 1814.0f
        0x438f8000    # 287.0f
    .end array-data

    :array_186
    .array-data 4
        0x41200000    # 10.0f
        0x44b26000    # 1427.0f
        0x43d48000    # 425.0f
        0x44ca2000    # 1617.0f
        0x43d48000    # 425.0f
    .end array-data

    :array_194
    .array-data 4
        0x41100000    # 9.0f
        0x4497a000    # 1213.0f
        0x43ff0000    # 510.0f
        0x449b0000    # 1240.0f
        0x44004000    # 513.0f
        0x44a32000    # 1305.0f
        0x4401c000    # 519.0f
        0x44d98000    # 1740.0f
        0x4401c000    # 519.0f
        0x44e10000    # 1800.0f
        0x43ff8000    # 511.0f
        0x44e48000    # 1828.0f
        0x43fe0000    # 508.0f
    .end array-data

    .line 36
    :array_1b2
    .array-data 4
        0x1
        0x2
        0x3
        0x5
        0x6
        0x7
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    return-void
.end method

.method private static any(FF)F
    .registers 4

    .prologue
    .line 111
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    sub-float v1, p1, p0

    mul-float/2addr v0, v1

    add-float/2addr v0, p0

    return v0
.end method

.method private static argb(FI)I
    .registers 5

    .prologue
    .line 265
    const/4 v0, 0x0

    const/16 v1, 0xff

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, p1

    return v0
.end method

.method private static bake(Z)V
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    .line 274
    sget v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    sub-float v0, v8, v0

    float-to-double v4, v0

    const-wide v6, 0x3ff99999a0000000L    # 1.600000023841858

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v0, v4

    sub-float v4, v8, v0

    .line 275
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_24

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->car:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_24

    sget v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_7d

    :cond_24
    move v3, v1

    .line 276
    :goto_25
    if-nez v3, :cond_2b

    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    if-nez v0, :cond_48

    .line 277
    :cond_2b
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPile;->blank(Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 278
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 279
    sget-object v6, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    neg-float v6, v6

    sget-object v7, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    neg-float v7, v7

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 280
    invoke-static {v5, v2, v4, p0}, Lcom/gen5w/launcher/render/KmPile;->edge(Landroid/graphics/Canvas;IFZ)V

    .line 281
    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    .line 283
    :cond_48
    if-nez v3, :cond_4e

    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    if-eqz v0, :cond_81

    .line 284
    :cond_4e
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPile;->blank(Landroid/graphics/RectF;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 285
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 286
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    sget-object v7, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    neg-float v7, v7

    invoke-virtual {v6, v0, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 287
    const v0, 0x3f933333    # 1.15f

    mul-float/2addr v0, v4

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0, p0}, Lcom/gen5w/launcher/render/KmPile;->hood(Landroid/graphics/Canvas;FZ)V

    move v0, v1

    .line 288
    :goto_72
    sget-object v7, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    array-length v7, v7

    if-ge v0, v7, :cond_7f

    .line 289
    invoke-static {v6, v0, v4, p0}, Lcom/gen5w/launcher/render/KmPile;->edge(Landroid/graphics/Canvas;IFZ)V

    .line 288
    add-int/lit8 v0, v0, 0x1

    goto :goto_72

    :cond_7d
    move v3, v2

    .line 275
    goto :goto_25

    .line 291
    :cond_7f
    sput-object v5, Lcom/gen5w/launcher/render/KmPile;->car:Landroid/graphics/Bitmap;

    .line 293
    :cond_81
    if-nez v3, :cond_87

    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    if-eqz v0, :cond_8b

    .line 294
    :cond_87
    sget v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    sput v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    .line 296
    :cond_8b
    if-nez v3, :cond_94

    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    if-nez v0, :cond_94

    :goto_91
    sput-boolean v1, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    .line 297
    return-void

    :cond_94
    move v1, v2

    .line 296
    goto :goto_91
.end method

.method private static blank(Landroid/graphics/RectF;)Landroid/graphics/Bitmap;
    .registers 4

    .prologue
    .line 269
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v1

    float-to-int v1, v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static clear()V
    .registers 2

    .prologue
    const/4 v1, 0x0

    .line 80
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    .line 81
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    .line 82
    sput v1, Lcom/gen5w/launcher/render/KmPile;->beads:I

    sput v1, Lcom/gen5w/launcher/render/KmPile;->hops:I

    .line 83
    sput-boolean v1, Lcom/gen5w/launcher/render/KmPile;->raining:Z

    sput-boolean v1, Lcom/gen5w/launcher/render/KmPile;->hanging:Z

    .line 84
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/KmPile;->last:J

    .line 85
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->car:Landroid/graphics/Bitmap;

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    .line 86
    return-void
.end method

.method static deep()F
    .registers 1

    .prologue
    .line 72
    sget v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    return v0
.end method

.method static draw(Landroid/graphics/Canvas;Z)V
    .registers 14

    .prologue
    .line 417
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->light:Ljava/lang/Boolean;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->light:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eq v0, p1, :cond_19

    .line 418
    :cond_c
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->light:Ljava/lang/Boolean;

    .line 419
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    .line 420
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->streak:Landroid/graphics/Bitmap;

    .line 422
    :cond_19
    sget v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_7b

    .line 423
    sget v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_3b

    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    if-nez v0, :cond_3b

    sget v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    sget v1, Lcom/gen5w/launcher/render/KmPile;->baked:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ca3d70a    # 0.02f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_3e

    .line 424
    :cond_3b
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmPile;->bake(Z)V

    .line 426
    :cond_3e
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CARD:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 427
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->car:Landroid/graphics/Bitmap;

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->CAR:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 433
    :cond_76
    :goto_76
    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->raining:Z

    if-nez v0, :cond_8c

    .line 479
    :cond_7a
    return-void

    .line 428
    :cond_7b
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_76

    .line 429
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->car:Landroid/graphics/Bitmap;

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->card:Landroid/graphics/Bitmap;

    .line 430
    const/high16 v0, -0x40800000    # -1.0f

    sput v0, Lcom/gen5w/launcher/render/KmPile;->baked:F

    .line 431
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmPile;->carNext:Z

    goto :goto_76

    .line 436
    :cond_8c
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->streak:Landroid/graphics/Bitmap;

    if-nez v0, :cond_93

    .line 437
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmPile;->pictures(Z)V

    .line 439
    :cond_93
    const/4 v0, 0x0

    move v7, v0

    :goto_95
    sget v0, Lcom/gen5w/launcher/render/KmPile;->hops:I

    if-ge v7, v0, :cond_1a1

    .line 440
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    aget-object v10, v0, v7

    .line 441
    const/4 v0, 0x2

    aget v6, v10, v0

    .line 442
    const/4 v0, 0x3

    aget v0, v10, v0

    const/high16 v1, 0x40400000    # 3.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_f1

    const/4 v0, 0x0

    move v8, v0

    .line 443
    :goto_ab
    const/4 v0, 0x4

    aget v0, v10, v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_f4

    .line 444
    const/4 v0, 0x4

    aget v0, v10, v0

    neg-float v0, v0

    const v1, 0x44834000    # 1050.0f

    mul-float/2addr v0, v1

    .line 445
    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v2, v6

    add-float v5, v1, v2

    .line 446
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->streak:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    aget v2, v10, v2

    const v3, 0x3e051eb8    # 0.13f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const/high16 v3, 0x40200000    # 2.5f

    mul-float/2addr v3, v5

    const/high16 v4, 0x43000000    # 128.0f

    div-float/2addr v3, v4

    sub-float/2addr v2, v3

    const/4 v3, 0x1

    aget v3, v10, v3

    sub-float v0, v3, v0

    sub-float v3, v0, v5

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float/2addr v0, v5

    const/high16 v4, 0x43000000    # 128.0f

    div-float v4, v0, v4

    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v6

    const v6, 0x3e19999a    # 0.15f

    add-float/2addr v6, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 439
    :cond_ed
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_95

    .line 442
    :cond_f1
    const/4 v0, 0x1

    move v8, v0

    goto :goto_ab

    .line 449
    :cond_f4
    const/4 v0, 0x4

    aget v0, v10, v0

    const v1, 0x3e99999a    # 0.3f

    div-float v1, v0, v1

    .line 450
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v11, v0, v1

    .line 451
    const/high16 v2, 0x3fc00000    # 1.5f

    const/4 v0, 0x3

    aget v0, v10, v0

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-nez v0, :cond_195

    const/4 v0, 0x7

    :goto_10b
    int-to-float v0, v0

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v1, v4

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    mul-float v4, v0, v6

    .line 452
    const/4 v0, 0x3

    aget v0, v10, v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_199

    const v0, 0x3f4ccccd    # 0.8f

    :goto_121
    mul-float/2addr v0, v4

    .line 453
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->ring:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v8

    const/4 v2, 0x0

    aget v2, v10, v2

    sub-float/2addr v2, v4

    const/4 v3, 0x1

    aget v3, v10, v3

    sub-float/2addr v3, v0

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v0

    const/4 v0, 0x3

    aget v0, v10, v0

    const/4 v6, 0x0

    cmpl-float v0, v0, v6

    if-nez v0, :cond_19d

    const v0, 0x3ec28f5c    # 0.38f

    :goto_13f
    mul-float v6, v11, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 454
    const/4 v0, 0x0

    move v9, v0

    :goto_147
    int-to-float v0, v9

    const/4 v1, 0x5

    aget v1, v10, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_ed

    .line 455
    mul-int/lit8 v0, v9, 0x3

    add-int/lit8 v0, v0, 0x8

    aget v0, v10, v0

    .line 456
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    aget-object v1, v1, v8

    const/4 v2, 0x0

    aget v2, v10, v2

    mul-int/lit8 v3, v9, 0x3

    add-int/lit8 v3, v3, 0x6

    aget v3, v10, v3

    const/4 v4, 0x4

    aget v4, v10, v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    sub-float/2addr v2, v0

    const/4 v3, 0x1

    aget v3, v10, v3

    mul-int/lit8 v4, v9, 0x3

    add-int/lit8 v4, v4, 0x7

    aget v4, v10, v4

    const/4 v5, 0x4

    aget v5, v10, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x43a50000    # 330.0f

    const/4 v5, 0x4

    aget v5, v10, v5

    mul-float/2addr v4, v5

    const/4 v5, 0x4

    aget v5, v10, v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    sub-float/2addr v3, v0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v0

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v0

    const v0, 0x3f666666    # 0.9f

    mul-float v6, v11, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 454
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_147

    .line 451
    :cond_195
    const/16 v0, 0xb

    goto/16 :goto_10b

    .line 452
    :cond_199
    const v0, 0x3e99999a    # 0.3f

    goto :goto_121

    .line 453
    :cond_19d
    const v0, 0x3f19999a    # 0.6f

    goto :goto_13f

    .line 459
    :cond_1a1
    const/4 v0, 0x0

    move v7, v0

    :goto_1a3
    sget v0, Lcom/gen5w/launcher/render/KmPile;->beads:I

    if-ge v7, v0, :cond_231

    .line 460
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    aget-object v9, v0, v7

    .line 461
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x5

    aget v1, v9, v1

    const/4 v2, 0x4

    aget v2, v9, v2

    sub-float/2addr v1, v2

    const/high16 v2, 0x3fc00000    # 1.5f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v10

    .line 462
    const/4 v0, 0x2

    aget v8, v9, v0

    .line 463
    const/4 v0, 0x6

    aget v0, v9, v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1f5

    .line 464
    const/high16 v0, 0x41d00000    # 26.0f

    const/4 v1, 0x1

    aget v1, v9, v1

    const/16 v2, 0x8

    aget v2, v9, v2

    sub-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 465
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    const/4 v0, 0x0

    aget v0, v9, v0

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v8

    sub-float v2, v0, v2

    const/4 v0, 0x1

    aget v0, v9, v0

    sub-float v3, v0, v5

    const v0, 0x3f666666    # 0.9f

    mul-float v4, v8, v0

    const v0, 0x3e051eb8    # 0.13f

    mul-float v6, v10, v0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 467
    :cond_1f5
    const/4 v0, 0x3

    aget v0, v9, v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_227

    move v0, v8

    .line 468
    :goto_1ff
    const/4 v1, 0x3

    aget v1, v9, v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-nez v1, :cond_22b

    const v1, 0x3f99999a    # 1.2f

    mul-float/2addr v1, v8

    move v5, v1

    .line 469
    :goto_20d
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->bead:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    aget v2, v9, v2

    sub-float/2addr v2, v0

    const/4 v3, 0x1

    aget v3, v9, v3

    sub-float/2addr v3, v5

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v5, v0

    move-object v0, p0

    move v6, v10

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 459
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto/16 :goto_1a3

    .line 467
    :cond_227
    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr v0, v8

    goto :goto_1ff

    .line 468
    :cond_22b
    const v1, 0x3f333333    # 0.7f

    mul-float/2addr v1, v8

    move v5, v1

    goto :goto_20d

    .line 472
    :cond_231
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/high16 v2, 0x42b80000    # 92.0f

    const v0, 0x43af4ccd    # 350.6f

    const/high16 v3, 0x3f000000    # 0.5f

    sget v4, Lcom/gen5w/launcher/render/KmPile;->clock:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v3, v4

    add-float/2addr v3, v0

    const v4, 0x441e8000    # 634.0f

    const v5, 0x3fe66666    # 1.8f

    const/high16 v6, 0x3f000000    # 0.5f

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 473
    sget-object v8, Lcom/gen5w/launcher/render/KmPile;->HANG:[[F

    array-length v9, v8

    const/4 v0, 0x0

    move v7, v0

    :goto_25b
    if-ge v7, v9, :cond_7a

    aget-object v10, v8, v7

    .line 474
    const/4 v0, 0x1

    aget v4, v10, v0

    .line 475
    const/4 v0, 0x2

    aget v0, v10, v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2a0

    const/4 v0, 0x1

    move v6, v0

    .line 476
    :goto_26c
    if-eqz v6, :cond_2a3

    const v0, 0x40866666    # 4.2f

    :goto_271
    mul-float v5, v4, v0

    .line 477
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->drip:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    aget v0, v10, v0

    sub-float v2, v0, v4

    const v0, 0x44194000    # 613.0f

    const/4 v3, 0x3

    aget v3, v10, v3

    add-float/2addr v3, v0

    if-eqz v6, :cond_2a7

    const/4 v0, 0x0

    :goto_284
    sub-float/2addr v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr v4, v0

    if-eqz v6, :cond_2ab

    const/4 v0, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v11, 0x3

    aget v10, v10, v11

    const/high16 v11, 0x428c0000    # 70.0f

    div-float/2addr v10, v11

    sub-float/2addr v6, v10

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    :goto_298
    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/gen5w/launcher/render/KmPile;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 473
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_25b

    .line 475
    :cond_2a0
    const/4 v0, 0x0

    move v6, v0

    goto :goto_26c

    .line 476
    :cond_2a3
    const v0, 0x4019999a    # 2.4f

    goto :goto_271

    .line 477
    :cond_2a7
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, v4

    goto :goto_284

    :cond_2ab
    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_298
.end method

.method static drops()I
    .registers 2

    .prologue
    .line 76
    sget v0, Lcom/gen5w/launcher/render/KmPile;->hops:I

    sget v1, Lcom/gen5w/launcher/render/KmPile;->beads:I

    add-int/2addr v0, v1

    return v0
.end method

.method private static edge(Landroid/graphics/Canvas;IFZ)V
    .registers 17

    .prologue
    .line 323
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmPile;->points(I)[F

    move-result-object v5

    .line 324
    array-length v0, v5

    div-int/lit8 v6, v0, 0x2

    .line 325
    new-array v7, v6, [F

    .line 326
    const v3, 0x461c3c00    # 9999.0f

    .line 327
    const/4 v2, 0x0

    .line 328
    const/4 v0, 0x0

    move v1, v0

    move v4, v2

    :goto_10
    if-ge v1, v6, :cond_9d

    .line 329
    const/4 v0, 0x0

    add-int/lit8 v2, v1, -0x1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/lit8 v2, v0, 0x2

    .line 330
    add-int/lit8 v0, v6, -0x1

    add-int/lit8 v8, v1, 0x1

    invoke-static {v0, v8}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int/lit8 v8, v0, 0x2

    .line 331
    aget v0, v5, v8

    aget v9, v5, v2

    sub-float/2addr v0, v9

    .line 332
    add-int/lit8 v8, v8, 0x1

    aget v8, v5, v8

    add-int/lit8 v2, v2, 0x1

    aget v2, v5, v2

    sub-float v2, v8, v2

    const/4 v8, 0x0

    cmpl-float v8, v0, v8

    if-nez v8, :cond_3b

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_3b
    div-float v0, v2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 333
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    aget-object v2, v2, p1

    const/4 v8, 0x0

    aget v2, v2, v8

    mul-float/2addr v2, p2

    const v8, 0x3ee66666    # 0.45f

    const/high16 v9, 0x3f400000    # 0.75f

    mul-int/lit8 v10, v1, 0x2

    aget v10, v5, v10

    int-to-float v11, p1

    const v12, 0x3ff33333    # 1.9f

    mul-float/2addr v11, v12

    invoke-static {v10, v11}, Lcom/gen5w/launcher/render/KmPile;->wave(FF)F

    move-result v10

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    mul-float/2addr v2, v8

    const/high16 v8, 0x3f800000    # 1.0f

    add-int/lit8 v9, v6, -0x1

    sub-int/2addr v9, v1

    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    mul-int/lit8 v9, v9, 0x3

    int-to-float v9, v9

    const/high16 v10, 0x41800000    # 16.0f

    div-float/2addr v9, v10

    float-to-double v10, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    double-to-float v9, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    mul-float/2addr v2, v8

    const/high16 v8, 0x3f800000    # 1.0f

    const v9, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, v9

    add-float/2addr v0, v8

    div-float v0, v2, v0

    aput v0, v7, v1

    .line 334
    mul-int/lit8 v0, v1, 0x2

    add-int/lit8 v0, v0, 0x1

    aget v0, v5, v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 335
    mul-int/lit8 v0, v1, 0x2

    add-int/lit8 v0, v0, 0x1

    aget v0, v5, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 328
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move v4, v2

    goto/16 :goto_10

    .line 337
    :cond_9d
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 338
    new-instance v9, Landroid/graphics/Path;

    invoke-direct {v9}, Landroid/graphics/Path;-><init>()V

    .line 339
    const/4 v0, 0x0

    aget v0, v5, v0

    const/4 v1, 0x1

    aget v1, v5, v1

    const/4 v2, 0x0

    aget v2, v7, v2

    sub-float/2addr v1, v2

    invoke-virtual {v8, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 340
    const/4 v0, 0x0

    aget v0, v5, v0

    const/4 v1, 0x1

    aget v1, v5, v1

    const/4 v2, 0x0

    aget v2, v7, v2

    sub-float/2addr v1, v2

    const v2, 0x3f4ccccd    # 0.8f

    add-float/2addr v1, v2

    invoke-virtual {v9, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 341
    const/4 v0, 0x1

    :goto_c6
    if-ge v0, v6, :cond_ef

    .line 342
    mul-int/lit8 v1, v0, 0x2

    aget v1, v5, v1

    mul-int/lit8 v2, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, v5, v2

    aget v10, v7, v0

    sub-float/2addr v2, v10

    invoke-virtual {v8, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 343
    mul-int/lit8 v1, v0, 0x2

    aget v1, v5, v1

    mul-int/lit8 v2, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, v5, v2

    aget v10, v7, v0

    sub-float/2addr v2, v10

    const v10, 0x3f4ccccd    # 0.8f

    add-float/2addr v2, v10

    invoke-virtual {v9, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 341
    add-int/lit8 v0, v0, 0x1

    goto :goto_c6

    .line 345
    :cond_ef
    add-int/lit8 v0, v6, -0x1

    :goto_f1
    if-ltz v0, :cond_123

    .line 346
    mul-int/lit8 v1, v0, 0x2

    aget v1, v5, v1

    mul-int/lit8 v2, v0, 0x2

    add-int/lit8 v2, v2, 0x1

    aget v2, v5, v2

    const v6, 0x4059999a    # 3.4f

    aget v10, v7, v0

    const v11, 0x3ed70a3d    # 0.42f

    mul-float/2addr v10, v11

    invoke-static {v6, v10}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const v10, 0x3ecccccd    # 0.4f

    mul-int/lit8 v11, v0, 0x2

    aget v11, v5, v11

    const v12, 0x40133333    # 2.3f

    mul-float/2addr v11, v12

    int-to-float v12, p1

    invoke-static {v11, v12}, Lcom/gen5w/launcher/render/KmPile;->wave(FF)F

    move-result v11

    add-float/2addr v10, v11

    mul-float/2addr v6, v10

    add-float/2addr v2, v6

    invoke-virtual {v8, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 345
    add-int/lit8 v0, v0, -0x1

    goto :goto_f1

    .line 348
    :cond_123
    invoke-virtual {v8}, Landroid/graphics/Path;->close()V

    .line 349
    new-instance v10, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v10, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 350
    const/4 v0, -0x1

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    const/high16 v1, 0x40200000    # 2.5f

    const/4 v2, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    if-eqz p3, :cond_18e

    const v0, 0x664a668f

    :goto_13a
    invoke-virtual {v10, v1, v2, v5, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 352
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    aget-object v2, v2, p1

    const/4 v5, 0x0

    aget v2, v2, v5

    sub-float v2, v3, v2

    const/4 v3, 0x0

    const/high16 v5, 0x40400000    # 3.0f

    add-float/2addr v4, v5

    .line 353
    if-eqz p3, :cond_191

    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_198

    :goto_155
    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_1a2

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 352
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 354
    invoke-virtual {p0, v8, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 355
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 356
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 357
    const v1, 0x3fb33333    # 1.4f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 358
    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0xffffff

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/KmPile;->argb(FI)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    invoke-virtual {p0, v9, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 360
    return-void

    .line 351
    :cond_18e
    const/high16 v0, -0x80000000

    goto :goto_13a

    .line 353
    :cond_191
    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_1ac

    goto :goto_155

    :array_198
    .array-data 4
        -0x1
        -0xc0701
        -0x46341e
    .end array-data

    :array_1a2
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_1ac
    .array-data 4
        -0x90501
        -0x24190a
        -0x6c5637
    .end array-data
.end method

.method private static fall(IF)V
    .registers 13

    .prologue
    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v9, 0x3

    const/4 v8, 0x1

    const/4 v1, 0x0

    .line 190
    :goto_6
    cmpl-float v0, p1, v3

    if-lez v0, :cond_12d

    .line 191
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    cmpl-float v0, v0, p1

    if-gez v0, :cond_1b

    sget v0, Lcom/gen5w/launcher/render/KmPile;->hops:I

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    array-length v2, v2

    if-lt v0, v2, :cond_1d

    .line 190
    :cond_1b
    sub-float/2addr p1, v10

    goto :goto_6

    .line 194
    :cond_1d
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    sget v2, Lcom/gen5w/launcher/render/KmPile;->hops:I

    add-int/lit8 v4, v2, 0x1

    sput v4, Lcom/gen5w/launcher/render/KmPile;->hops:I

    aget-object v4, v0, v2

    .line 195
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    .line 196
    const v2, 0x3ca3d70a    # 0.02f

    const v5, 0x3f7ae148    # 0.98f

    invoke-static {v2, v5}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v2

    .line 197
    if-nez p0, :cond_a6

    .line 198
    const/high16 v5, 0x42ee0000    # 119.0f

    const/high16 v6, 0x435c0000    # 220.0f

    invoke-static {v5, v6, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v5

    aput v5, v4, v8

    .line 199
    const v5, 0x44a84000    # 1346.0f

    const v6, 0x44a14000    # 1290.0f

    invoke-static {v5, v6, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v5

    const v6, 0x44d48000    # 1700.0f

    const v7, 0x44dbc000    # 1758.0f

    invoke-static {v6, v7, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v0

    invoke-static {v5, v0, v2}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v0

    aput v0, v4, v1

    .line 210
    :goto_5d
    if-ne p0, v9, :cond_10d

    const v0, 0x3f4ccccd    # 0.8f

    const v2, 0x3f99999a    # 1.2f

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v0

    .line 211
    :goto_69
    const/4 v2, 0x2

    aput v0, v4, v2

    .line 212
    int-to-float v2, p0

    aput v2, v4, v9

    .line 213
    const/4 v2, 0x4

    const v5, -0x42333333    # -0.1f

    aput v5, v4, v2

    .line 214
    const/4 v5, 0x5

    if-nez p0, :cond_118

    move v2, v3

    :goto_79
    aput v2, v4, v5

    .line 215
    const/4 v2, 0x6

    :goto_7c
    const/16 v5, 0xf

    if-ge v2, v5, :cond_1b

    .line 216
    const/high16 v5, -0x3d880000    # -62.0f

    const/high16 v6, 0x42780000    # 62.0f

    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v5

    mul-float/2addr v5, v0

    aput v5, v4, v2

    .line 217
    add-int/lit8 v5, v2, 0x1

    const/high16 v6, -0x3cea0000    # -150.0f

    const/high16 v7, -0x3d740000    # -70.0f

    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v6

    mul-float/2addr v6, v0

    aput v6, v4, v5

    .line 218
    add-int/lit8 v5, v2, 0x2

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v10, v6}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v6

    mul-float/2addr v6, v0

    aput v6, v4, v5

    .line 215
    add-int/lit8 v2, v2, 0x3

    goto :goto_7c

    .line 200
    :cond_a6
    if-ne p0, v8, :cond_e1

    .line 201
    const v5, 0x44a14000    # 1290.0f

    const/high16 v6, 0x449d0000    # 1256.0f

    invoke-static {v5, v6, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v5

    const/high16 v6, 0x44dc0000    # 1760.0f

    const v7, 0x44dfc000    # 1790.0f

    invoke-static {v6, v7, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v6

    invoke-static {v5, v6, v2}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v2

    aput v2, v4, v1

    .line 202
    aget v2, v4, v1

    const v5, 0x44be4000    # 1522.0f

    sub-float/2addr v2, v5

    const/high16 v5, 0x43830000    # 262.0f

    div-float/2addr v2, v5

    .line 203
    const/high16 v5, 0x43660000    # 230.0f

    mul-float v6, v2, v2

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    const/high16 v6, 0x438e0000    # 284.0f

    mul-float/2addr v2, v2

    const/high16 v7, 0x41900000    # 18.0f

    mul-float/2addr v2, v7

    sub-float v2, v6, v2

    invoke-static {v5, v2, v0}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v0

    aput v0, v4, v8

    goto/16 :goto_5d

    .line 205
    :cond_e1
    if-ne p0, v9, :cond_ff

    move v0, v1

    :goto_e4
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPile;->points(I)[F

    move-result-object v0

    .line 206
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    array-length v5, v0

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v2, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    .line 207
    aget v5, v0, v2

    aput v5, v4, v1

    .line 208
    add-int/lit8 v2, v2, 0x1

    aget v0, v0, v2

    aput v0, v4, v8

    goto/16 :goto_5d

    .line 205
    :cond_ff
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->BOUNCE:[I

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    sget-object v5, Lcom/gen5w/launcher/render/KmPile;->BOUNCE:[I

    array-length v5, v5

    invoke-virtual {v2, v5}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget v0, v0, v2

    goto :goto_e4

    .line 210
    :cond_10d
    const/high16 v0, 0x3f000000    # 0.5f

    const v2, 0x3f733333    # 0.95f

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v0

    goto/16 :goto_69

    .line 214
    :cond_118
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    const v6, 0x3ecccccd    # 0.4f

    cmpg-float v2, v2, v6

    if-gez v2, :cond_129

    const/high16 v2, 0x40000000    # 2.0f

    goto/16 :goto_79

    :cond_129
    const/high16 v2, 0x40400000    # 3.0f

    goto/16 :goto_79

    .line 221
    :cond_12d
    return-void
.end method

.method private static hood(Landroid/graphics/Canvas;FZ)V
    .registers 17

    .prologue
    .line 300
    if-eqz p2, :cond_49

    const v0, 0xffffff

    move v8, v0

    .line 301
    :goto_6
    new-instance v10, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v10, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 302
    const/4 v0, 0x0

    move v9, v0

    :goto_e
    const/4 v0, 0x3

    if-ge v9, v0, :cond_f9

    .line 303
    const/high16 v0, 0x3f800000    # 1.0f

    int-to-float v1, v9

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, v2

    sub-float v4, v0, v1

    .line 304
    const/4 v0, 0x2

    if-ne v9, v0, :cond_4e

    const v0, 0x3ed70a3d    # 0.42f

    :goto_20
    mul-float v6, v0, p1

    .line 305
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 306
    const v0, 0x449e8000    # 1268.0f

    const/high16 v1, 0x43680000    # 232.0f

    invoke-virtual {v11, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 307
    const/16 v0, 0x4f4

    :goto_31
    const/16 v1, 0x6f0

    if-gt v0, v1, :cond_52

    .line 308
    add-int/lit16 v1, v0, -0x5f2

    int-to-float v1, v1

    const/high16 v2, 0x437e0000    # 254.0f

    div-float/2addr v1, v2

    .line 309
    int-to-float v2, v0

    const/high16 v3, 0x435e0000    # 222.0f

    mul-float/2addr v1, v1

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v1, v5

    add-float/2addr v1, v3

    invoke-virtual {v11, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 307
    add-int/lit8 v0, v0, 0x4

    goto :goto_31

    .line 300
    :cond_49
    const v0, 0xdee9f9

    move v8, v0

    goto :goto_6

    .line 304
    :cond_4e
    const v0, 0x3eae147b    # 0.34f

    goto :goto_20

    .line 311
    :cond_52
    const/16 v0, 0x6f0

    :goto_54
    const/16 v1, 0x4f4

    if-lt v0, v1, :cond_b4

    .line 312
    add-int/lit16 v1, v0, -0x5f2

    int-to-float v1, v1

    const/high16 v2, 0x437e0000    # 254.0f

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 313
    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x3e99999a    # 0.3f

    int-to-float v5, v0

    const/high16 v7, 0x42740000    # 61.0f

    div-float/2addr v5, v7

    const v7, 0x3f99999a    # 1.2f

    add-float/2addr v5, v7

    float-to-double v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v5, v12

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    const v3, 0x3e4ccccd    # 0.2f

    int-to-float v5, v0

    const/high16 v7, 0x41d80000    # 27.0f

    div-float/2addr v5, v7

    const/high16 v7, 0x40800000    # 4.0f

    add-float/2addr v5, v7

    float-to-double v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v5, v12

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    .line 314
    int-to-float v3, v0

    const/high16 v5, 0x43600000    # 224.0f

    mul-float v7, v1, v1

    const/high16 v12, 0x41000000    # 8.0f

    mul-float/2addr v7, v12

    add-float/2addr v5, v7

    const/high16 v7, 0x41a00000    # 20.0f

    const/high16 v12, 0x41d00000    # 26.0f

    mul-float/2addr v2, v12

    add-float/2addr v2, v7

    mul-float/2addr v2, p1

    mul-float/2addr v2, v4

    const/4 v7, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    mul-float v13, v1, v1

    mul-float/2addr v1, v13

    sub-float v1, v12, v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v12, v1

    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v1, v12

    mul-float/2addr v1, v2

    add-float/2addr v1, v5

    invoke-virtual {v11, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 311
    add-int/lit8 v0, v0, -0x4

    goto :goto_54

    .line 316
    :cond_b4
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 317
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/high16 v2, 0x435e0000    # 222.0f

    const/4 v3, 0x0

    const/high16 v5, 0x43620000    # 226.0f

    const/high16 v7, 0x42380000    # 46.0f

    const v12, 0x3d4ccccd    # 0.05f

    mul-float/2addr v4, p1

    invoke-static {v12, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v4, v7

    add-float/2addr v4, v5

    const/4 v5, 0x3

    new-array v5, v5, [I

    const/4 v7, 0x0

    const v12, 0x3fcccccd    # 1.6f

    mul-float/2addr v12, v6

    invoke-static {v12, v8}, Lcom/gen5w/launcher/render/KmPile;->argb(FI)I

    move-result v12

    aput v12, v5, v7

    const/4 v7, 0x1

    invoke-static {v6, v8}, Lcom/gen5w/launcher/render/KmPile;->argb(FI)I

    move-result v6

    aput v6, v5, v7

    const/4 v6, 0x2

    aput v8, v5, v6

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_fa

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 318
    invoke-virtual {p0, v11, v10}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 302
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto/16 :goto_e

    .line 320
    :cond_f9
    return-void

    .line 317
    :array_fa
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static mix(FFF)F
    .registers 4

    .prologue
    .line 115
    sub-float v0, p1, p0

    mul-float/2addr v0, p2

    add-float/2addr v0, p0

    return v0
.end method

.method private static pictures(Z)V
    .registers 13

    .prologue
    const/4 v10, 0x1

    const/high16 v11, 0x41200000    # 10.0f

    const/4 v1, 0x0

    const/4 v7, 0x2

    const/4 v2, 0x0

    .line 364
    new-array v8, v7, [I

    if-eqz p0, :cond_81

    const v0, 0x3e5c8a

    :goto_d
    aput v0, v8, v2

    if-eqz p0, :cond_85

    const v0, 0xebf4ff

    :goto_14
    aput v0, v8, v10

    .line 365
    new-array v0, v7, [Landroid/graphics/Bitmap;

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->ring:[Landroid/graphics/Bitmap;

    .line 366
    new-array v0, v7, [Landroid/graphics/Bitmap;

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    .line 367
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v10}, Landroid/graphics/Paint;-><init>(I)V

    move v0, v2

    .line 368
    :goto_24
    if-ge v0, v7, :cond_89

    .line 369
    const/high16 v3, -0x1000000

    aget v4, v8, v0

    or-int/2addr v3, v4

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 370
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 371
    const v3, 0x4059999a    # 3.4f

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 372
    sget-object v3, Lcom/gen5w/launcher/render/KmPile;->ring:[Landroid/graphics/Bitmap;

    const/16 v4, 0x30

    const/16 v5, 0x30

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v3, v0

    .line 373
    new-instance v3, Landroid/graphics/Canvas;

    sget-object v4, Lcom/gen5w/launcher/render/KmPile;->ring:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v0

    invoke-direct {v3, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v4, 0x41c00000    # 24.0f

    const/high16 v5, 0x41c00000    # 24.0f

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-virtual {v3, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 374
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    sget-object v3, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    const/16 v4, 0x10

    const/16 v5, 0x10

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    aput-object v4, v3, v0

    .line 376
    new-instance v3, Landroid/graphics/Canvas;

    sget-object v4, Lcom/gen5w/launcher/render/KmPile;->dot:[Landroid/graphics/Bitmap;

    aget-object v4, v4, v0

    invoke-direct {v3, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-virtual {v3, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 368
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 364
    :cond_81
    const v0, 0xd6e6ff

    goto :goto_d

    :cond_85
    const v0, 0xcddefa

    goto :goto_14

    .line 378
    :cond_89
    const/16 v0, 0x18

    const/16 v3, 0x80

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->streak:Landroid/graphics/Bitmap;

    .line 379
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 380
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 381
    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v4, 0x43000000    # 128.0f

    const/4 v3, 0x3

    new-array v5, v3, [I

    aget v3, v8, v2

    aput v3, v5, v2

    const/high16 v3, -0x41000000    # -0.5f

    aget v6, v8, v2

    or-int/2addr v3, v6

    aput v3, v5, v10

    const/high16 v3, -0x1000000

    aget v2, v8, v2

    or-int/2addr v2, v3

    aput v2, v5, v7

    const/4 v2, 0x3

    new-array v6, v2, [F

    fill-array-data v6, :array_17e

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 382
    new-instance v2, Landroid/graphics/Canvas;

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->streak:Landroid/graphics/Bitmap;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const v3, 0x4194cccd    # 18.6f

    const/high16 v4, 0x40000000    # 2.0f

    const/high16 v5, 0x40200000    # 2.5f

    const/high16 v6, 0x42fc0000    # 126.0f

    move-object v7, v9

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 383
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 384
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 385
    const/16 v0, 0x14

    const/16 v2, 0x14

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->bead:Landroid/graphics/Bitmap;

    .line 386
    new-instance v0, Landroid/graphics/Canvas;

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->bead:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 387
    const/high16 v2, 0x42000000    # 32.0f

    aget v3, v8, v10

    or-int/2addr v2, v3

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 388
    const/high16 v2, 0x41100000    # 9.0f

    invoke-virtual {v0, v11, v11, v2, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 389
    const v2, -0x7f000001

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 390
    const v2, 0x40e9999a    # 7.3f

    const v3, 0x40dccccd    # 6.9f

    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {v0, v2, v3, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 392
    const/16 v0, 0x14

    const/16 v2, 0x18

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmPile;->drip:Landroid/graphics/Bitmap;

    .line 393
    new-instance v10, Landroid/graphics/Canvas;

    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->drip:Landroid/graphics/Bitmap;

    invoke-direct {v10, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 394
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 395
    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v0, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 396
    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x41880000    # 17.0f

    const/high16 v5, 0x40800000    # 4.0f

    const/high16 v6, 0x41b40000    # 22.5f

    const/high16 v8, 0x41b40000    # 22.5f

    move v7, v11

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 397
    const/high16 v3, 0x41800000    # 16.0f

    const/high16 v4, 0x41b40000    # 22.5f

    const/high16 v5, 0x419c0000    # 19.5f

    const/high16 v6, 0x41880000    # 17.0f

    const/high16 v7, 0x419c0000    # 19.5f

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 398
    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v11, v1, v0, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 399
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 400
    if-eqz p0, :cond_179

    const v0, -0x4f906a38

    :goto_161
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 401
    invoke-virtual {v10, v2, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 402
    const v0, -0x1f000001

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 403
    const/high16 v0, 0x40e00000    # 7.0f

    const v1, 0x41466666    # 12.4f

    const v2, 0x40266666    # 2.6f

    invoke-virtual {v10, v0, v1, v2, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 404
    return-void

    .line 400
    :cond_179
    const v0, -0x59301d01

    goto :goto_161

    .line 381
    nop

    :array_17e
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static points(I)[F
    .registers 14

    .prologue
    const/4 v1, 0x3

    const/4 v4, 0x2

    const/high16 v12, 0x40400000    # 3.0f

    const/4 v3, 0x1

    .line 238
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->PTS:[[F

    aget-object v0, v0, p0

    if-nez v0, :cond_7a

    .line 239
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->EDGES:[[F

    aget-object v5, v0, p0

    move v0, v1

    move v2, v3

    .line 241
    :goto_11
    array-length v6, v5

    if-ge v0, v6, :cond_28

    .line 242
    aget v6, v5, v0

    add-int/lit8 v7, v0, -0x2

    aget v7, v5, v7

    sub-float/2addr v6, v7

    div-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/2addr v2, v6

    .line 241
    add-int/lit8 v0, v0, 0x2

    goto :goto_11

    .line 244
    :cond_28
    mul-int/lit8 v0, v2, 0x2

    new-array v6, v0, [F

    .line 245
    const/4 v0, 0x0

    aget v2, v5, v3

    aput v2, v6, v0

    .line 246
    aget v0, v5, v4

    aput v0, v6, v3

    move v0, v4

    .line 248
    :goto_36
    array-length v2, v5

    if-ge v1, v2, :cond_76

    .line 249
    aget v2, v5, v1

    add-int/lit8 v4, v1, -0x2

    aget v4, v5, v4

    sub-float/2addr v2, v4

    div-float/2addr v2, v12

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v2, v3

    .line 250
    :goto_4a
    if-gt v2, v4, :cond_73

    .line 251
    add-int/lit8 v7, v0, 0x1

    add-int/lit8 v8, v1, -0x2

    aget v8, v5, v8

    aget v9, v5, v1

    int-to-float v10, v2

    int-to-float v11, v4

    div-float/2addr v10, v11

    invoke-static {v8, v9, v10}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v8

    aput v8, v6, v0

    .line 252
    add-int/lit8 v0, v7, 0x1

    add-int/lit8 v8, v1, -0x1

    aget v8, v5, v8

    add-int/lit8 v9, v1, 0x1

    aget v9, v5, v9

    int-to-float v10, v2

    int-to-float v11, v4

    div-float/2addr v10, v11

    invoke-static {v8, v9, v10}, Lcom/gen5w/launcher/render/KmPile;->mix(FFF)F

    move-result v8

    aput v8, v6, v7

    .line 250
    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    .line 248
    :cond_73
    add-int/lit8 v1, v1, 0x2

    goto :goto_36

    .line 255
    :cond_76
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->PTS:[[F

    aput-object v6, v0, p0

    .line 257
    :cond_7a
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->PTS:[[F

    aget-object v0, v0, p0

    return-object v0
.end method

.method private static put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V
    .registers 10

    .prologue
    .line 407
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 408
    if-lez v0, :cond_27

    .line 409
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->P:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 410
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->R:Landroid/graphics/RectF;

    add-float v1, p2, p4

    add-float v2, p3, p5

    invoke-virtual {v0, p2, p3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 411
    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Rect;

    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->R:Landroid/graphics/RectF;

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->P:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 413
    :cond_27
    return-void
.end method

.method private static rain(FF)V
    .registers 14

    .prologue
    .line 119
    const/4 v0, 0x0

    const/high16 v1, 0x41880000    # 17.0f

    mul-float/2addr v1, p1

    mul-float/2addr v1, p0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPile;->fall(IF)V

    .line 120
    const/4 v0, 0x1

    const/high16 v1, 0x41700000    # 15.0f

    mul-float/2addr v1, p1

    mul-float/2addr v1, p0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPile;->fall(IF)V

    .line 121
    const/4 v0, 0x2

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, p1

    mul-float/2addr v1, p0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPile;->fall(IF)V

    .line 122
    const/4 v0, 0x3

    const/high16 v1, 0x41300000    # 11.0f

    mul-float/2addr v1, p1

    mul-float/2addr v1, p0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPile;->fall(IF)V

    .line 123
    const/4 v1, 0x0

    .line 124
    const/4 v0, 0x0

    :goto_22
    sget v2, Lcom/gen5w/launcher/render/KmPile;->hops:I

    if-ge v0, v2, :cond_88

    .line 125
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    aget-object v3, v2, v0

    .line 126
    const/4 v2, 0x4

    aget v2, v3, v2

    const/4 v4, 0x0

    cmpg-float v2, v2, v4

    if-gez v2, :cond_77

    const/4 v2, 0x1

    .line 127
    :goto_33
    const/4 v4, 0x4

    aget v5, v3, v4

    add-float/2addr v5, p0

    aput v5, v3, v4

    .line 128
    if-eqz v2, :cond_5b

    const/4 v2, 0x4

    aget v2, v3, v2

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-ltz v2, :cond_5b

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v4

    const/4 v2, 0x3

    aget v2, v3, v2

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-nez v2, :cond_79

    const v2, 0x3eae147b    # 0.34f

    :goto_54
    cmpg-float v2, v4, v2

    if-gez v2, :cond_5b

    .line 129
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmPile;->stay([F)V

    .line 131
    :cond_5b
    const/4 v2, 0x4

    aget v2, v3, v2

    const v4, 0x3e99999a    # 0.3f

    cmpg-float v2, v2, v4

    if-gez v2, :cond_74

    .line 132
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    sget-object v4, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    aget-object v4, v4, v1

    aput-object v4, v2, v0

    .line 133
    sget-object v4, Lcom/gen5w/launcher/render/KmPile;->HOPS:[[F

    add-int/lit8 v2, v1, 0x1

    aput-object v3, v4, v1

    move v1, v2

    .line 124
    :cond_74
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 126
    :cond_77
    const/4 v2, 0x0

    goto :goto_33

    .line 128
    :cond_79
    const/4 v2, 0x3

    aget v2, v3, v2

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v2, v2, v5

    if-nez v2, :cond_86

    const v2, 0x3e23d70a    # 0.16f

    goto :goto_54

    :cond_86
    const/4 v2, 0x0

    goto :goto_54

    .line 136
    :cond_88
    sput v1, Lcom/gen5w/launcher/render/KmPile;->hops:I

    .line 137
    const/4 v1, 0x0

    .line 138
    const/4 v0, 0x0

    :goto_8c
    sget v2, Lcom/gen5w/launcher/render/KmPile;->beads:I

    if-ge v0, v2, :cond_163

    .line 139
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    aget-object v4, v2, v0

    .line 140
    const/4 v2, 0x4

    aget v3, v4, v2

    add-float/2addr v3, p0

    aput v3, v4, v2

    .line 141
    const/4 v2, 0x4

    aget v2, v4, v2

    const/4 v3, 0x5

    aget v3, v4, v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_153

    const/4 v2, 0x1

    .line 142
    :goto_a5
    const/4 v3, 0x3

    aget v3, v4, v3

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v5

    if-nez v3, :cond_158

    .line 143
    const/4 v3, 0x6

    aget v3, v4, v3

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-nez v3, :cond_ef

    const/4 v3, 0x4

    aget v3, v4, v3

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v3, v3, v5

    if-lez v3, :cond_ef

    const/4 v3, 0x2

    aget v3, v4, v3

    const v5, 0x3fcccccd    # 1.6f

    cmpl-float v3, v3, v5

    if-lez v3, :cond_ef

    sget-object v3, Lcom/gen5w/launcher/render/KmPile;->RND:Ljava/util/Random;

    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v3

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, p0

    cmpg-float v3, v3, v5

    if-gez v3, :cond_ef

    .line 144
    const/4 v3, 0x6

    const/high16 v5, 0x41d00000    # 26.0f

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v5

    aput v5, v4, v3

    .line 145
    const/4 v3, 0x7

    const/4 v5, 0x0

    aget v5, v4, v5

    aput v5, v4, v3

    .line 146
    const/16 v3, 0x8

    const/4 v5, 0x1

    aget v5, v4, v5

    aput v5, v4, v3

    .line 148
    :cond_ef
    const/4 v3, 0x6

    aget v3, v4, v3

    const/4 v5, 0x0

    cmpl-float v3, v3, v5

    if-lez v3, :cond_13e

    .line 149
    const/4 v3, 0x1

    aget v5, v4, v3

    const/4 v6, 0x6

    aget v6, v4, v6

    mul-float/2addr v6, p0

    const v7, 0x3f0ccccd    # 0.55f

    const v8, 0x3ee66666    # 0.45f

    const/4 v9, 0x4

    aget v9, v4, v9

    const/high16 v10, 0x40a00000    # 5.0f

    mul-float/2addr v9, v10

    const/4 v10, 0x0

    aget v10, v4, v10

    add-float/2addr v9, v10

    float-to-double v10, v9

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v9, v10

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    aput v5, v4, v3

    .line 150
    const/4 v3, 0x0

    aget v5, v4, v3

    const/4 v6, 0x0

    aget v6, v4, v6

    const v7, 0x44be4000    # 1522.0f

    sub-float/2addr v6, v7

    const/high16 v7, 0x437a0000    # 250.0f

    div-float/2addr v6, v7

    const/4 v7, 0x6

    aget v7, v4, v7

    mul-float/2addr v6, v7

    const v7, 0x3e6147ae    # 0.22f

    mul-float/2addr v6, v7

    mul-float/2addr v6, p0

    add-float/2addr v5, v6

    aput v5, v4, v3

    .line 151
    const/4 v3, 0x1

    aget v3, v4, v3

    const/high16 v5, 0x435f0000    # 223.0f

    cmpg-float v3, v3, v5

    if-gtz v3, :cond_156

    const/4 v3, 0x1

    :goto_13d
    and-int/2addr v2, v3

    .line 156
    :cond_13e
    :goto_13e
    if-eqz v2, :cond_14f

    .line 157
    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    sget-object v3, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    aget-object v3, v3, v1

    aput-object v3, v2, v0

    .line 158
    sget-object v3, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    add-int/lit8 v2, v1, 0x1

    aput-object v4, v3, v1

    move v1, v2

    .line 138
    :cond_14f
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_8c

    .line 141
    :cond_153
    const/4 v2, 0x0

    goto/16 :goto_a5

    .line 151
    :cond_156
    const/4 v3, 0x0

    goto :goto_13d

    .line 154
    :cond_158
    const/4 v3, 0x1

    aget v5, v4, v3

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v6, p0

    add-float/2addr v5, v6

    aput v5, v4, v3

    goto :goto_13e

    .line 161
    :cond_163
    sput v1, Lcom/gen5w/launcher/render/KmPile;->beads:I

    .line 162
    const/4 v0, 0x0

    :goto_166
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->HANG:[[F

    array-length v1, v1

    if-ge v0, v1, :cond_219

    .line 163
    sget-object v1, Lcom/gen5w/launcher/render/KmPile;->HANG:[[F

    aget-object v1, v1, v0

    .line 164
    sget-boolean v2, Lcom/gen5w/launcher/render/KmPile;->hanging:Z

    if-nez v2, :cond_1a5

    .line 165
    const/4 v2, 0x0

    mul-int/lit8 v3, v0, 0x2a

    add-int/lit8 v3, v3, 0x6e

    int-to-float v3, v3

    const/high16 v4, -0x3ec00000    # -12.0f

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v4

    add-float/2addr v3, v4

    aput v3, v1, v2

    .line 166
    const/4 v2, 0x1

    const v3, 0x3f19999a    # 0.6f

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v3

    aput v3, v1, v2

    .line 167
    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    aput v4, v1, v3

    aput v4, v1, v2

    .line 168
    const/4 v2, 0x4

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v3

    aput v3, v1, v2

    .line 162
    :cond_1a2
    :goto_1a2
    add-int/lit8 v0, v0, 0x1

    goto :goto_166

    .line 169
    :cond_1a5
    const/4 v2, 0x2

    aget v2, v1, v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1fe

    .line 170
    const/4 v2, 0x2

    aget v3, v1, v2

    const v4, 0x44bb8000    # 1500.0f

    mul-float/2addr v4, p0

    add-float/2addr v3, v4

    aput v3, v1, v2

    .line 171
    const/4 v2, 0x3

    aget v3, v1, v2

    const/4 v4, 0x2

    aget v4, v1, v4

    mul-float/2addr v4, p0

    add-float/2addr v3, v4

    aput v3, v1, v2

    .line 172
    const/4 v2, 0x3

    aget v2, v1, v2

    const/high16 v3, 0x428c0000    # 70.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1a2

    .line 173
    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x0

    aput v4, v1, v3

    aput v4, v1, v2

    .line 174
    const/4 v2, 0x1

    const v3, 0x3ecccccd    # 0.4f

    aput v3, v1, v2

    .line 175
    const/4 v2, 0x0

    const/high16 v3, 0x42cc0000    # 102.0f

    const/high16 v4, 0x44330000    # 716.0f

    const/4 v5, 0x0

    aget v5, v1, v5

    const/high16 v6, -0x3e800000    # -16.0f

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v6

    add-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    aput v3, v1, v2

    .line 176
    const/4 v2, 0x4

    const/high16 v3, 0x3f000000    # 0.5f

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v3

    aput v3, v1, v2

    goto :goto_1a2

    .line 179
    :cond_1fe
    const/4 v2, 0x1

    aget v3, v1, v2

    const/4 v4, 0x4

    aget v4, v1, v4

    mul-float/2addr v4, p1

    mul-float/2addr v4, p0

    add-float/2addr v3, v4

    aput v3, v1, v2

    .line 180
    const/4 v2, 0x1

    aget v2, v1, v2

    const v3, 0x40933333    # 4.6f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1a2

    .line 181
    const/4 v2, 0x2

    const/high16 v3, 0x41f00000    # 30.0f

    aput v3, v1, v2

    goto :goto_1a2

    .line 185
    :cond_219
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/KmPile;->hanging:Z

    .line 186
    return-void
.end method

.method private static stay([F)V
    .registers 9

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x3

    const/4 v1, 0x0

    .line 224
    sget v0, Lcom/gen5w/launcher/render/KmPile;->beads:I

    sget-object v2, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    array-length v2, v2

    if-lt v0, v2, :cond_d

    .line 234
    :goto_c
    return-void

    .line 227
    :cond_d
    sget-object v0, Lcom/gen5w/launcher/render/KmPile;->BEADS:[[F

    sget v2, Lcom/gen5w/launcher/render/KmPile;->beads:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Lcom/gen5w/launcher/render/KmPile;->beads:I

    aget-object v2, v0, v2

    .line 228
    const/4 v0, 0x7

    aget v3, p0, v5

    aput v3, v2, v0

    aput v3, v2, v5

    .line 229
    const/16 v0, 0x8

    aget v3, p0, v6

    aput v3, v2, v0

    aput v3, v2, v6

    .line 230
    const v3, 0x3f4ccccd    # 0.8f

    aget v0, p0, v4

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5d

    const v0, 0x40066666    # 2.1f

    :goto_32
    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v0

    aget v3, p0, v7

    mul-float/2addr v0, v3

    const v3, 0x3eb33333    # 0.35f

    add-float/2addr v0, v3

    aput v0, v2, v7

    .line 231
    aget v0, p0, v4

    cmpl-float v0, v0, v1

    if-nez v0, :cond_60

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_47
    aput v0, v2, v4

    .line 232
    const/4 v0, 0x4

    const/4 v3, 0x6

    aput v1, v2, v3

    aput v1, v2, v0

    .line 233
    const/4 v0, 0x5

    const v1, 0x3fcccccd    # 1.6f

    const v3, 0x40666666    # 3.6f

    invoke-static {v1, v3}, Lcom/gen5w/launcher/render/KmPile;->any(FF)F

    move-result v1

    aput v1, v2, v0

    goto :goto_c

    .line 230
    :cond_5d
    const/high16 v0, 0x3fc00000    # 1.5f

    goto :goto_32

    :cond_60
    move v0, v1

    .line 231
    goto :goto_47
.end method

.method static step(FIFZ)V
    .registers 10

    .prologue
    .line 90
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 91
    sget-wide v0, Lcom/gen5w/launcher/render/KmPile;->last:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-eqz v0, :cond_16

    sget-wide v0, Lcom/gen5w/launcher/render/KmPile;->last:J

    sub-long v0, v2, v0

    const-wide/16 v4, 0x5dc

    cmp-long v0, v0, v4

    if-gez v0, :cond_59

    :cond_16
    const/4 v0, 0x0

    .line 92
    :goto_17
    sput-wide v2, Lcom/gen5w/launcher/render/KmPile;->last:J

    .line 93
    const/4 v1, 0x5

    if-eq p1, v1, :cond_1f

    const/4 v1, 0x6

    if-ne p1, v1, :cond_62

    :cond_1f
    const/4 v1, 0x1

    .line 94
    :goto_20
    const/4 v2, 0x6

    if-ne p1, v2, :cond_64

    const v2, 0x3ecccccd    # 0.4f

    .line 95
    :goto_26
    if-eqz v1, :cond_6a

    sget v3, Lcom/gen5w/launcher/render/KmPile;->deep:F

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_6a

    .line 96
    sget v3, Lcom/gen5w/launcher/render/KmPile;->deep:F

    if-eqz p3, :cond_67

    const/high16 v1, 0x41600000    # 14.0f

    :goto_34
    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    const/high16 v1, 0x42a00000    # 80.0f

    div-float/2addr v0, v1

    add-float/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    .line 100
    :goto_40
    const/4 v0, 0x4

    if-eq p1, v0, :cond_49

    const/4 v0, 0x7

    if-eq p1, v0, :cond_49

    const/4 v0, 0x6

    if-ne p1, v0, :cond_7e

    :cond_49
    const/4 v0, 0x1

    :goto_4a
    sput-boolean v0, Lcom/gen5w/launcher/render/KmPile;->raining:Z

    .line 101
    sget-boolean v0, Lcom/gen5w/launcher/render/KmPile;->raining:Z

    if-nez v0, :cond_80

    .line 102
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/render/KmPile;->beads:I

    sput v0, Lcom/gen5w/launcher/render/KmPile;->hops:I

    .line 103
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmPile;->hanging:Z

    .line 108
    :goto_58
    return-void

    .line 91
    :cond_59
    sget-wide v0, Lcom/gen5w/launcher/render/KmPile;->last:J

    sub-long v0, v2, v0

    long-to-float v0, v0

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    goto :goto_17

    .line 93
    :cond_62
    const/4 v1, 0x0

    goto :goto_20

    .line 94
    :cond_64
    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_26

    .line 96
    :cond_67
    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_34

    .line 98
    :cond_6a
    if-eqz v1, :cond_7c

    move v1, v2

    :goto_6d
    sget v2, Lcom/gen5w/launcher/render/KmPile;->deep:F

    add-float/2addr v0, p0

    const/high16 v3, 0x40e00000    # 7.0f

    div-float/2addr v0, v3

    sub-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmPile;->deep:F

    goto :goto_40

    :cond_7c
    const/4 v1, 0x0

    goto :goto_6d

    .line 100
    :cond_7e
    const/4 v0, 0x0

    goto :goto_4a

    .line 106
    :cond_80
    sget v0, Lcom/gen5w/launcher/render/KmPile;->clock:F

    add-float/2addr v0, p0

    sput v0, Lcom/gen5w/launcher/render/KmPile;->clock:F

    .line 107
    const/4 v0, 0x6

    if-ne p1, v0, :cond_90

    const v0, 0x3ecccccd    # 0.4f

    :goto_8b
    mul-float/2addr v0, p2

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmPile;->rain(FF)V

    goto :goto_58

    :cond_90
    const/4 v0, 0x7

    if-ne p1, v0, :cond_97

    const v0, 0x3fb33333    # 1.4f

    goto :goto_8b

    :cond_97
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_8b
.end method

.method private static wave(FF)F
    .registers 6

    .prologue
    .line 261
    const/high16 v0, 0x3f000000    # 0.5f

    const v1, 0x3e6147ae    # 0.22f

    const/high16 v2, 0x41980000    # 19.0f

    div-float v2, p0, v2

    add-float/2addr v2, p1

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const v1, 0x3e2e147b    # 0.17f

    const/high16 v2, 0x422c0000    # 43.0f

    div-float v2, p0, v2

    const v3, 0x40133333    # 2.3f

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const v1, 0x3de147ae    # 0.11f

    const v2, 0x40e9999a    # 7.3f

    div-float v2, p0, v2

    const v3, 0x3fd9999a    # 1.7f

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method
