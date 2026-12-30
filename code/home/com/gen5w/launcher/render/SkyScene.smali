.class final Lcom/gen5w/launcher/render/SkyScene;
.super Landroid/view/View;
.source "SkyScene.java"


# static fields
.field private static final CALM:J = 0xc8L

.field private static final CARH:I = 0x21c

.field private static final CARW:I = 0x294

.field private static final CARX:I = 0x4a8

.field private static final CARY:I = 0x54

.field private static final CLOUDS:I = 0x8

.field private static final DROPS:I = 0x104

.field private static final EACH:J = 0x1770L

.field private static final EACH_TELL:J = 0x7530L

.field private static final EVERY:J = 0x28L

.field private static final FLAKES:I = 0x12c

.field private static final KEY:Ljava/lang/String; = "front_sky"

.field private static final MAIN:Landroid/os/Handler;

.field static final OFF:I = 0x2

.field static final ON:I = 0x0

.field private static final RINGS:I = 0x28

.field private static final SHOW:[I

.field private static final SHOWN:[Ljava/lang/String;

.field private static final SLANT:F = 0.13f

.field static final STANDING:I = 0x1

.field private static final STARS:I = 0x5a

.field private static final TAG:Ljava/lang/String; = "KmSky"

.field private static able:F

.field private static again:J

.field static quiet:J

.field private static showAt:J


# instance fields
.field private amount:F

.field private asked:J

.field private attached:Z

.field private bolt:F

.field private car:Landroid/graphics/Bitmap;

.field private chosen:I

.field private clean:Z

.field private clock:F

.field private final clouds:[[F

.field private final day:Z

.field private drop:Landroid/graphics/Bitmap;

.field private final drops:[[F

.field private flake:Landroid/graphics/Bitmap;

.field private final flakes:[[F

.field private glow:Landroid/graphics/Bitmap;

.field private going:Z

.field private goodAt:J

.field private grey:Landroid/graphics/Bitmap;

.field private ground:Landroid/graphics/Bitmap;

.field private host:Ljava/lang/Object;

.field private kind:I

.field private last:J

.field private late:F

.field private mover:Ljava/lang/reflect/Method;

.field private moving:Z

.field private nClouds:I

.field private nDrops:I

.field private nFlakes:I

.field private nStars:I

.field private named:I

.field private next:F

.field private final p:Landroid/graphics/Paint;

.field private pictures:I

.field private puff:Landroid/graphics/Bitmap;

.field private final r:Landroid/graphics/RectF;

.field private real:I

.field private ring:Landroid/graphics/Bitmap;

.field private ringAt:I

.field private final rings:[[F

.field private final rnd:Ljava/util/Random;

.field private seen:Z

.field private slowAt:J

.field private star:Landroid/graphics/Bitmap;

.field private final stars:[[F

.field private final tick:Ljava/lang/Runnable;

.field private toldAt:J

.field private toldCpu:J

.field private veil:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    const/4 v2, 0x7

    .line 40
    const-wide/32 v0, 0x3a980

    sput-wide v0, Lcom/gen5w/launcher/render/SkyScene;->quiet:J

    .line 101
    new-array v0, v2, [I

    fill-array-data v0, :array_48

    sput-object v0, Lcom/gen5w/launcher/render/SkyScene;->SHOW:[I

    .line 102
    new-array v0, v2, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\ub208"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\ube44"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\uc9c4\ub208\uae68\ube44"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "\ucc9c\ub465 \ubc88\uac1c"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "\uc548\uac1c"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "\ud750\ub9bc"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "\ub9d1\uc74c"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/SkyScene;->SHOWN:[Ljava/lang/String;

    .line 103
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;

    .line 104
    const/high16 v0, 0x3f800000    # 1.0f

    sput v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    .line 105
    const-wide/16 v0, 0x3a98

    sput-wide v0, Lcom/gen5w/launcher/render/SkyScene;->again:J

    return-void

    .line 101
    :array_48
    .array-data 4
        0x5
        0x4
        0x6
        0x7
        0x8
        0x3
        0x1
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Z)V
    .registers 6

    .prologue
    const/4 v2, 0x2

    .line 124
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 125
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->rnd:Ljava/util/Random;

    .line 126
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->p:Landroid/graphics/Paint;

    .line 127
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    .line 128
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clean:Z

    .line 129
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->named:I

    .line 130
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    .line 131
    const/high16 v0, -0x3ef00000    # -9.0f

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->bolt:F

    .line 132
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-array v1, v2, [I

    fill-array-data v1, :array_7c

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->flakes:[[F

    .line 133
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-array v1, v2, [I

    fill-array-data v1, :array_84

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->drops:[[F

    .line 134
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-array v1, v2, [I

    fill-array-data v1, :array_8c

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->rings:[[F

    .line 135
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-array v1, v2, [I

    fill-array-data v1, :array_94

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->stars:[[F

    .line 136
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    new-array v1, v2, [I

    fill-array-data v1, :array_9c

    invoke-static {v0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clouds:[[F

    .line 137
    new-instance v0, Lcom/gen5w/launcher/render/SkyScene$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/SkyScene$1;-><init>(Lcom/gen5w/launcher/render/SkyScene;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->tick:Ljava/lang/Runnable;

    .line 161
    iput-boolean p2, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    .line 162
    return-void

    .line 132
    :array_7c
    .array-data 4
        0x12c
        0x8
    .end array-data

    .line 133
    :array_84
    .array-data 4
        0x104
        0x8
    .end array-data

    .line 134
    :array_8c
    .array-data 4
        0x28
        0x4
    .end array-data

    .line 135
    :array_94
    .array-data 4
        0x5a
        0x5
    .end array-data

    .line 136
    :array_9c
    .array-data 4
        0x8
        0x6
    .end array-data
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/SkyScene;)Z
    .registers 2

    .prologue
    .line 30
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->going:Z

    return v0
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/SkyScene;Z)Z
    .registers 2

    .prologue
    .line 30
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/SkyScene;->going:Z

    return p1
.end method

.method static synthetic access$108(Lcom/gen5w/launcher/render/SkyScene;)I
    .registers 3

    .prologue
    .line 30
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->pictures:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/render/SkyScene;->pictures:I

    return v0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/SkyScene;)Z
    .registers 2

    .prologue
    .line 30
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->early()Z

    move-result v0

    return v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/SkyScene;)Z
    .registers 2

    .prologue
    .line 30
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->calm()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/SkyScene;J)V
    .registers 4

    .prologue
    .line 30
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/SkyScene;->tell(J)V

    return-void
.end method

.method static synthetic access$500()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method private any(FF)F
    .registers 5

    .prologue
    .line 393
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    sub-float v1, p2, p1

    mul-float/2addr v0, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private begin()V
    .registers 14

    .prologue
    const/4 v11, 0x6

    const/4 v2, 0x4

    const/4 v12, 0x2

    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 425
    iget v7, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    .line 426
    if-eq v7, v2, :cond_c

    const/4 v0, 0x7

    if-ne v7, v0, :cond_3d

    :cond_c
    move v6, v5

    .line 427
    :goto_d
    if-nez v6, :cond_17

    const/4 v0, 0x5

    if-eq v7, v0, :cond_17

    if-eq v7, v11, :cond_17

    const/4 v0, 0x3

    if-ne v7, v0, :cond_3f

    :cond_17
    move v3, v5

    .line 428
    :goto_18
    const/4 v0, 0x5

    if-ne v7, v0, :cond_41

    .line 429
    const/16 v0, 0x12c

    .line 433
    :goto_1d
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    .line 434
    const/4 v0, 0x7

    if-ne v7, v0, :cond_48

    .line 435
    const/16 v0, 0x104

    .line 439
    :goto_24
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    move v0, v1

    .line 440
    :goto_27
    iget v4, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    if-ge v0, v4, :cond_54

    .line 441
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene;->flakes:[[F

    aget-object v4, v4, v0

    const/high16 v8, -0x3d900000    # -60.0f

    const/high16 v9, 0x44340000    # 720.0f

    invoke-direct {p0, v8, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v8

    invoke-direct {p0, v4, v8}, Lcom/gen5w/launcher/render/SkyScene;->newFlake([FF)V

    .line 440
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_3d
    move v6, v1

    .line 426
    goto :goto_d

    :cond_3f
    move v3, v1

    .line 427
    goto :goto_18

    .line 431
    :cond_41
    if-ne v7, v11, :cond_46

    const/16 v0, 0x78

    goto :goto_1d

    :cond_46
    move v0, v1

    goto :goto_1d

    .line 437
    :cond_48
    if-ne v7, v2, :cond_4d

    const/16 v0, 0xbe

    goto :goto_24

    :cond_4d
    if-ne v7, v11, :cond_52

    const/16 v0, 0x50

    goto :goto_24

    :cond_52
    move v0, v1

    goto :goto_24

    :cond_54
    move v0, v1

    .line 443
    :goto_55
    iget v4, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    if-ge v0, v4, :cond_6b

    .line 444
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene;->drops:[[F

    aget-object v4, v4, v0

    const/high16 v8, -0x3d900000    # -60.0f

    const/high16 v9, 0x44340000    # 720.0f

    invoke-direct {p0, v8, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v8

    invoke-direct {p0, v4, v8}, Lcom/gen5w/launcher/render/SkyScene;->newDrop([FF)V

    .line 443
    add-int/lit8 v0, v0, 0x1

    goto :goto_55

    .line 446
    :cond_6b
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene;->rings:[[F

    array-length v8, v4

    move v0, v1

    :goto_6f
    if-ge v0, v8, :cond_7a

    aget-object v9, v4, v0

    .line 447
    const/high16 v10, 0x41100000    # 9.0f

    aput v10, v9, v12

    .line 446
    add-int/lit8 v0, v0, 0x1

    goto :goto_6f

    .line 449
    :cond_7a
    if-eqz v3, :cond_da

    .line 450
    const/4 v0, 0x7

    .line 454
    :goto_7d
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    move v3, v1

    .line 455
    :goto_80
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    if-ge v3, v0, :cond_132

    .line 456
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clouds:[[F

    aget-object v8, v0, v3

    .line 457
    const/16 v0, 0x8

    if-ne v7, v0, :cond_e7

    move v4, v5

    .line 458
    :goto_8d
    if-eqz v4, :cond_e9

    int-to-float v0, v3

    const/high16 v9, 0x43960000    # 300.0f

    mul-float/2addr v0, v9

    const/high16 v9, 0x43960000    # 300.0f

    sub-float/2addr v0, v9

    :goto_96
    aput v0, v8, v1

    .line 459
    if-eqz v4, :cond_108

    .line 460
    rem-int/lit8 v0, v3, 0x2

    if-ne v0, v5, :cond_ff

    const/high16 v0, 0x43d20000    # 420.0f

    const/high16 v9, 0x44020000    # 520.0f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    .line 464
    :goto_a6
    aput v0, v8, v5

    .line 465
    if-eqz v4, :cond_111

    const/high16 v0, 0x3fc00000    # 1.5f

    const v9, 0x400ccccd    # 2.2f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    :goto_b3
    aput v0, v8, v12

    .line 466
    if-eqz v4, :cond_11f

    .line 467
    rem-int/lit8 v0, v3, 0x2

    if-ne v0, v5, :cond_11c

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_bd
    const/high16 v9, 0x41100000    # 9.0f

    const/high16 v10, 0x41a00000    # 20.0f

    invoke-direct {p0, v9, v10}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v9

    mul-float/2addr v0, v9

    .line 471
    :goto_c6
    const/4 v9, 0x3

    aput v0, v8, v9

    .line 472
    if-eqz v4, :cond_128

    const v0, 0x3ee66666    # 0.45f

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-direct {p0, v0, v4}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    :goto_d4
    aput v0, v8, v2

    .line 455
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_80

    .line 452
    :cond_da
    const/16 v0, 0x8

    if-ne v7, v0, :cond_e1

    const/16 v0, 0x8

    goto :goto_7d

    :cond_e1
    if-ne v7, v12, :cond_e5

    move v0, v2

    goto :goto_7d

    :cond_e5
    move v0, v1

    goto :goto_7d

    :cond_e7
    move v4, v1

    .line 457
    goto :goto_8d

    .line 458
    :cond_e9
    if-ne v7, v12, :cond_fc

    const/high16 v0, 0x440c0000    # 560.0f

    :goto_ed
    int-to-float v9, v3

    mul-float/2addr v0, v9

    const/high16 v9, 0x43820000    # 260.0f

    sub-float/2addr v0, v9

    const/high16 v9, -0x3db80000    # -50.0f

    const/high16 v10, 0x42480000    # 50.0f

    invoke-direct {p0, v9, v10}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v9

    add-float/2addr v0, v9

    goto :goto_96

    :cond_fc
    const/high16 v0, 0x43aa0000    # 340.0f

    goto :goto_ed

    .line 460
    :cond_ff
    const/high16 v0, 0x437a0000    # 250.0f

    const/high16 v9, 0x43b90000    # 370.0f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    goto :goto_a6

    .line 462
    :cond_108
    const/high16 v0, -0x3d100000    # -120.0f

    const/high16 v9, -0x3db80000    # -50.0f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    goto :goto_a6

    .line 465
    :cond_111
    const v0, 0x3f866666    # 1.05f

    const v9, 0x3fcccccd    # 1.6f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    goto :goto_b3

    .line 467
    :cond_11c
    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_bd

    .line 469
    :cond_11f
    const/high16 v0, 0x40a00000    # 5.0f

    const/high16 v9, 0x41300000    # 11.0f

    invoke-direct {p0, v0, v9}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    goto :goto_c6

    .line 472
    :cond_128
    const/high16 v0, 0x3f000000    # 0.5f

    const v4, 0x3f59999a    # 0.85f

    invoke-direct {p0, v0, v4}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    goto :goto_d4

    .line 474
    :cond_132
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v3, 0xb

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 475
    if-eq v7, v5, :cond_140

    if-ne v7, v12, :cond_19f

    :cond_140
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-nez v3, :cond_19f

    if-lt v0, v11, :cond_152

    const/16 v3, 0x13

    if-ge v0, v3, :cond_152

    sget-wide v8, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-lez v0, :cond_19f

    :cond_152
    const/16 v0, 0x5a

    :goto_154
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nStars:I

    move v0, v1

    .line 476
    :goto_157
    iget v3, p0, Lcom/gen5w/launcher/render/SkyScene;->nStars:I

    if-ge v0, v3, :cond_1a1

    .line 477
    iget-object v3, p0, Lcom/gen5w/launcher/render/SkyScene;->stars:[[F

    aget-object v3, v3, v0

    .line 478
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene;->rnd:Ljava/util/Random;

    invoke-virtual {v4}, Ljava/util/Random;->nextFloat()F

    move-result v4

    .line 479
    const/4 v7, 0x0

    const v8, 0x44ed8000    # 1900.0f

    invoke-direct {p0, v7, v8}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v7

    aput v7, v3, v1

    .line 480
    float-to-double v8, v4

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v7, v8

    mul-float/2addr v4, v7

    const/high16 v7, 0x43a50000    # 330.0f

    mul-float/2addr v4, v7

    aput v4, v3, v5

    .line 481
    const/high16 v4, 0x40400000    # 3.0f

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {p0, v4, v7}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v4

    aput v4, v3, v12

    .line 482
    const/4 v4, 0x3

    const/4 v7, 0x0

    const v8, 0x40c9999a    # 6.3f

    invoke-direct {p0, v7, v8}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v7

    aput v7, v3, v4

    .line 483
    const v4, 0x3f19999a    # 0.6f

    const v7, 0x3fcccccd    # 1.6f

    invoke-direct {p0, v4, v7}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v4

    aput v4, v3, v2

    .line 476
    add-int/lit8 v0, v0, 0x1

    goto :goto_157

    :cond_19f
    move v0, v1

    .line 475
    goto :goto_154

    .line 485
    :cond_1a1
    const/high16 v0, -0x3ef00000    # -9.0f

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->bolt:F

    .line 486
    const/high16 v0, 0x40000000    # 2.0f

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->next:F

    .line 487
    invoke-direct {p0, v6}, Lcom/gen5w/launcher/render/SkyScene;->pictures(Z)V

    .line 488
    return-void
.end method

.method private calm()Z
    .registers 3

    .prologue
    .line 303
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    if-nez v0, :cond_f

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    if-nez v0, :cond_f

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_f

    const/4 v0, 0x1

    :goto_e
    return v0

    :cond_f
    const/4 v0, 0x0

    goto :goto_e
.end method

.method private static cloud(I)Landroid/graphics/Bitmap;
    .registers 14

    .prologue
    .line 555
    const/16 v0, 0x104

    const/16 v1, 0x6e

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 556
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 557
    new-instance v10, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v10, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 558
    const/4 v0, 0x5

    new-array v11, v0, [[F

    const/4 v0, 0x0

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_74

    aput-object v1, v11, v0

    const/4 v0, 0x1

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_7e

    aput-object v1, v11, v0

    const/4 v0, 0x2

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_88

    aput-object v1, v11, v0

    const/4 v0, 0x3

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_92

    aput-object v1, v11, v0

    const/4 v0, 0x4

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_9c

    aput-object v1, v11, v0

    array-length v12, v11

    const/4 v0, 0x0

    move v7, v0

    :goto_48
    if-ge v7, v12, :cond_72

    aget-object v3, v11, v7

    .line 559
    new-instance v0, Landroid/graphics/RadialGradient;

    const/4 v1, 0x0

    aget v1, v3, v1

    const/4 v2, 0x1

    aget v2, v3, v2

    const/4 v4, 0x2

    aget v3, v3, v4

    const/high16 v4, -0x80000000

    or-int/2addr v4, p0

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v5, p0

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 560
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x43820000    # 260.0f

    const/high16 v4, 0x42dc0000    # 110.0f

    move-object v0, v9

    move-object v5, v10

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 558
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_48

    .line 562
    :cond_72
    return-object v8

    .line 558
    nop

    :array_74
    .array-data 4
        0x42960000    # 75.0f
        0x42820000    # 65.0f
        0x425c0000    # 55.0f
    .end array-data

    :array_7e
    .array-data 4
        0x43020000    # 130.0f
        0x42400000    # 48.0f
        0x42700000    # 60.0f
    .end array-data

    :array_88
    .array-data 4
        0x43390000    # 185.0f
        0x42800000    # 64.0f
        0x42580000    # 54.0f
    .end array-data

    :array_92
    .array-data 4
        0x42d60000    # 107.0f
        0x428c0000    # 70.0f
        0x42340000    # 45.0f
    .end array-data

    :array_9c
    .array-data 4
        0x431b0000    # 155.0f
        0x42900000    # 72.0f
        0x42380000    # 46.0f
    .end array-data
.end method

.method private static varargs down(I[F[I)Landroid/graphics/Bitmap;
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 566
    const/4 v0, 0x4

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, p0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 567
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9}, Landroid/graphics/Paint;-><init>()V

    .line 568
    new-instance v0, Landroid/graphics/LinearGradient;

    int-to-float v4, p0

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v2, v1

    move v3, v1

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 569
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v3, 0x40800000    # 4.0f

    int-to-float v4, p0

    move v2, v1

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 570
    return-object v8
.end method

.method private early()Z
    .registers 5

    .prologue
    .line 283
    sget-wide v0, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_14

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget-wide v2, Lcom/gen5w/launcher/render/SkyScene;->quiet:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_14

    const/4 v0, 0x1

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private falling(Landroid/graphics/Canvas;Z)V
    .registers 16

    .prologue
    .line 730
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    int-to-float v0, v0

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 731
    const/4 v0, 0x0

    move v8, v0

    :goto_c
    if-ge v8, v9, :cond_74

    .line 732
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->flakes:[[F

    aget-object v1, v0, v8

    .line 733
    const/4 v0, 0x7

    aget v0, v1, v0

    const v2, 0x3f3851ec    # 0.72f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_68

    const/4 v0, 0x1

    :goto_1d
    if-ne v0, p2, :cond_64

    .line 734
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->flake:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    aget v0, v1, v0

    const/4 v3, 0x2

    aget v3, v1, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, v0, v3

    const/4 v0, 0x1

    aget v0, v1, v0

    const/4 v4, 0x2

    aget v4, v1, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v4, v0, v4

    const/4 v0, 0x2

    aget v5, v1, v0

    const/4 v0, 0x2

    aget v6, v1, v0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_6a

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_43
    const/4 v7, 0x6

    aget v7, v1, v7

    mul-float/2addr v0, v7

    const/4 v7, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const v11, 0x4437c000    # 735.0f

    const/4 v12, 0x1

    aget v1, v1, v12

    sub-float v1, v11, v1

    const/high16 v11, 0x42700000    # 60.0f

    div-float/2addr v1, v11

    invoke-static {v10, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v7, v0, v1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 731
    :cond_64
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_c

    .line 733
    :cond_68
    const/4 v0, 0x0

    goto :goto_1d

    .line 734
    :cond_6a
    if-eqz p2, :cond_70

    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_43

    :cond_70
    const v0, 0x3f666666    # 0.9f

    goto :goto_43

    .line 737
    :cond_74
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    int-to-float v0, v0

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 738
    const/4 v0, 0x0

    move v8, v0

    :goto_80
    if-ge v8, v9, :cond_ca

    .line 739
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->drops:[[F

    aget-object v1, v0, v8

    .line 740
    const/4 v0, 0x7

    aget v0, v1, v0

    const v2, 0x3f333333    # 0.7f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_c4

    const/4 v0, 0x1

    :goto_91
    if-ne v0, p2, :cond_c0

    .line 741
    const/4 v0, 0x2

    aget v0, v1, v0

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr v0, v2

    .line 742
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->drop:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    aget v3, v1, v3

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    const/4 v4, 0x1

    aget v4, v1, v4

    const/4 v5, 0x2

    aget v5, v1, v5

    sub-float/2addr v4, v5

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float/2addr v5, v0

    const/4 v0, 0x2

    aget v6, v1, v0

    const/4 v0, 0x6

    aget v1, v1, v0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_c6

    const v0, 0x3f19999a    # 0.6f

    :goto_b9
    mul-float v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 738
    :cond_c0
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_80

    .line 740
    :cond_c4
    const/4 v0, 0x0

    goto :goto_91

    .line 742
    :cond_c6
    const v0, 0x3f59999a    # 0.85f

    goto :goto_b9

    .line 745
    :cond_ca
    return-void
.end method

.method static mode(Landroid/content/Context;)I
    .registers 4

    .prologue
    .line 108
    invoke-static {p0}, Lcom/gen5w/launcher/render/SkyScene;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "front_sky"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static mode(Landroid/content/Context;I)V
    .registers 4

    .prologue
    .line 112
    invoke-static {p0}, Lcom/gen5w/launcher/render/SkyScene;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "front_sky"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 113
    return-void
.end method

.method private move(F)V
    .registers 15

    .prologue
    const/4 v12, 0x7

    const/4 v11, 0x3

    const/4 v10, 0x2

    const/4 v9, 0x1

    const/4 v1, 0x0

    .line 491
    move v0, v1

    :goto_6
    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    if-ge v0, v2, :cond_55

    .line 492
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->flakes:[[F

    aget-object v2, v2, v0

    .line 493
    aget v3, v2, v9

    aget v4, v2, v11

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    aput v3, v2, v9

    .line 494
    aget v3, v2, v1

    const/high16 v4, 0x41600000    # 14.0f

    iget v5, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    const/4 v6, 0x5

    aget v6, v2, v6

    mul-float/2addr v5, v6

    const/4 v6, 0x4

    aget v6, v2, v6

    add-float/2addr v5, v6

    float-to-double v6, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v5, v6

    const/high16 v6, 0x41400000    # 12.0f

    aget v7, v2, v12

    const/high16 v8, 0x41b00000    # 22.0f

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float/2addr v4, p1

    add-float/2addr v3, v4

    aput v3, v2, v1

    .line 495
    aget v3, v2, v9

    const/high16 v4, 0x44390000    # 740.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_45

    .line 496
    const/high16 v3, -0x3e100000    # -30.0f

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->newFlake([FF)V

    .line 498
    :cond_45
    aget v3, v2, v1

    const v4, 0x44f8c000    # 1990.0f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_52

    .line 499
    const/high16 v3, -0x3de00000    # -40.0f

    aput v3, v2, v1

    .line 491
    :cond_52
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 502
    :cond_55
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    int-to-float v0, v0

    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v2

    move v0, v1

    .line 503
    :goto_60
    iget v3, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    if-ge v0, v3, :cond_ba

    .line 504
    iget-object v3, p0, Lcom/gen5w/launcher/render/SkyScene;->drops:[[F

    aget-object v3, v3, v0

    .line 505
    aget v4, v3, v9

    aget v5, v3, v11

    mul-float/2addr v5, p1

    add-float/2addr v4, v5

    aput v4, v3, v9

    .line 506
    aget v4, v3, v1

    aget v5, v3, v11

    const v6, 0x3e051eb8    # 0.13f

    mul-float/2addr v5, v6

    mul-float/2addr v5, p1

    sub-float/2addr v4, v5

    aput v4, v3, v1

    .line 507
    aget v4, v3, v9

    const/4 v5, 0x4

    aget v5, v3, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_b7

    .line 508
    if-ge v0, v2, :cond_ac

    aget v4, v3, v12

    const v5, 0x3eb33333    # 0.35f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_ac

    .line 509
    iget-object v4, p0, Lcom/gen5w/launcher/render/SkyScene;->rings:[[F

    .line 510
    iget v5, p0, Lcom/gen5w/launcher/render/SkyScene;->ringAt:I

    add-int/lit8 v5, v5, 0x1

    rem-int/lit8 v5, v5, 0x28

    .line 511
    iput v5, p0, Lcom/gen5w/launcher/render/SkyScene;->ringAt:I

    .line 512
    aget-object v4, v4, v5

    .line 513
    aget v5, v3, v1

    aput v5, v4, v1

    .line 514
    const/4 v5, 0x4

    aget v5, v3, v5

    aput v5, v4, v9

    .line 515
    const/4 v5, 0x0

    aput v5, v4, v10

    .line 516
    aget v5, v3, v12

    aput v5, v4, v11

    .line 518
    :cond_ac
    const/high16 v4, -0x3ca40000    # -220.0f

    const/high16 v5, -0x3d100000    # -120.0f

    invoke-direct {p0, v4, v5}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/gen5w/launcher/render/SkyScene;->newDrop([FF)V

    .line 503
    :cond_b7
    add-int/lit8 v0, v0, 0x1

    goto :goto_60

    .line 521
    :cond_ba
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->rings:[[F

    array-length v3, v2

    move v0, v1

    :goto_be
    if-ge v0, v3, :cond_d2

    aget-object v4, v2, v0

    .line 522
    aget v5, v4, v10

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v6

    if-gez v5, :cond_cf

    .line 523
    aget v5, v4, v10

    add-float/2addr v5, p1

    aput v5, v4, v10

    .line 521
    :cond_cf
    add-int/lit8 v0, v0, 0x1

    goto :goto_be

    :cond_d2
    move v0, v1

    .line 526
    :goto_d3
    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    if-ge v0, v2, :cond_106

    .line 527
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->clouds:[[F

    aget-object v2, v2, v0

    .line 528
    const/high16 v3, 0x44020000    # 520.0f

    aget v4, v2, v10

    mul-float/2addr v3, v4

    .line 529
    aget v4, v2, v1

    aget v5, v2, v11

    mul-float/2addr v5, p1

    add-float/2addr v4, v5

    aput v4, v2, v1

    .line 530
    aget v4, v2, v1

    const v5, 0x44f78000    # 1980.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_f7

    .line 531
    neg-float v3, v3

    aput v3, v2, v1

    .line 526
    :cond_f4
    :goto_f4
    add-int/lit8 v0, v0, 0x1

    goto :goto_d3

    .line 532
    :cond_f7
    aget v4, v2, v1

    neg-float v3, v3

    const/high16 v5, 0x42700000    # 60.0f

    sub-float/2addr v3, v5

    cmpg-float v3, v4, v3

    if-gez v3, :cond_f4

    .line 533
    const/high16 v3, 0x44f50000    # 1960.0f

    aput v3, v2, v1

    goto :goto_f4

    .line 536
    :cond_106
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    if-ne v0, v12, :cond_122

    .line 537
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->next:F

    sub-float/2addr v0, p1

    .line 538
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->next:F

    .line 539
    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_122

    .line 540
    const/high16 v0, 0x41100000    # 9.0f

    const/high16 v1, 0x41880000    # 17.0f

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->next:F

    .line 541
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->bolt:F

    .line 544
    :cond_122
    return-void
.end method

.method private moves()Z
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 266
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->mover:Ljava/lang/reflect/Method;

    if-nez v0, :cond_2d

    .line 267
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 268
    :goto_9
    instance-of v2, v0, Landroid/app/Activity;

    if-nez v2, :cond_18

    instance-of v2, v0, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_18

    .line 269
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_9

    .line 271
    :cond_18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isMoving"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 272
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 273
    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->host:Ljava/lang/Object;

    .line 274
    iput-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->mover:Ljava/lang/reflect/Method;

    .line 276
    :cond_2d
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->mover:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->host:Ljava/lang/Object;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_3d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_3d} :catch_3f

    move-result v0

    .line 278
    :goto_3e
    return v0

    .line 277
    :catch_3f
    move-exception v0

    move v0, v1

    .line 278
    goto :goto_3e
.end method

.method private newDrop([FF)V
    .registers 7

    .prologue
    .line 409
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    .line 410
    const/4 v1, 0x0

    const/high16 v2, -0x3e600000    # -20.0f

    const/high16 v3, 0x45020000    # 2080.0f

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v2

    aput v2, p1, v1

    .line 411
    const/4 v1, 0x1

    aput p2, p1, v1

    .line 412
    const/4 v1, 0x2

    const/high16 v2, 0x42380000    # 46.0f

    const/high16 v3, 0x42ac0000    # 86.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 413
    const/4 v1, 0x3

    const/high16 v2, 0x44200000    # 640.0f

    const v3, 0x44138000    # 590.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 414
    const/4 v1, 0x4

    const/high16 v2, 0x44160000    # 600.0f

    const/high16 v3, 0x42e00000    # 112.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 415
    const/4 v1, 0x6

    const v2, 0x3e99999a    # 0.3f

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 416
    const/4 v1, 0x7

    aput v0, p1, v1

    .line 417
    return-void
.end method

.method private newFlake([FF)V
    .registers 8

    .prologue
    .line 397
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->rnd:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    .line 398
    const/4 v1, 0x0

    const/high16 v2, -0x3d900000    # -60.0f

    const v3, 0x44f78000    # 1980.0f

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v2

    aput v2, p1, v1

    .line 399
    const/4 v1, 0x1

    aput p2, p1, v1

    .line 400
    const/4 v1, 0x2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float v3, v0, v0

    const/high16 v4, 0x41a80000    # 21.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 401
    const/4 v1, 0x3

    const/high16 v2, 0x42080000    # 34.0f

    const/high16 v3, 0x42b80000    # 92.0f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 402
    const/4 v1, 0x4

    const/4 v2, 0x0

    const v3, 0x40c9999a    # 6.3f

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v2

    aput v2, p1, v1

    .line 403
    const/4 v1, 0x5

    const/high16 v2, 0x3f000000    # 0.5f

    const v3, 0x3f99999a    # 1.2f

    invoke-direct {p0, v2, v3}, Lcom/gen5w/launcher/render/SkyScene;->any(FF)F

    move-result v2

    aput v2, p1, v1

    .line 404
    const/4 v1, 0x6

    const v2, 0x3eb33333    # 0.35f

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    aput v2, p1, v1

    .line 405
    const/4 v1, 0x7

    aput v0, p1, v1

    .line 406
    return-void
.end method

.method private static of(IF)I
    .registers 3

    .prologue
    .line 641
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, p0

    return v0
.end method

.method private pace(JF)V
    .registers 13

    .prologue
    const/high16 v8, 0x42c80000    # 100.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const v4, 0x3f333333    # 0.7f

    const-wide/16 v6, 0x0

    .line 364
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    sub-float v1, p3, v1

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    .line 365
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    const v1, 0x3d99999a    # 0.075f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_77

    .line 366
    iput-wide v6, p0, Lcom/gen5w/launcher/render/SkyScene;->slowAt:J

    .line 367
    sget v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    cmpl-float v0, v0, v5

    if-gez v0, :cond_30

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    const v1, 0x3d6147ae    # 0.055f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_33

    .line 368
    :cond_30
    iput-wide v6, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    .line 390
    :cond_32
    :goto_32
    return-void

    .line 369
    :cond_33
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_3c

    .line 370
    iput-wide p1, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    goto :goto_32

    .line 371
    :cond_3c
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    sub-long v0, p1, v0

    sget-wide v2, Lcom/gen5w/launcher/render/SkyScene;->again:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_32

    .line 372
    sget v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    div-float/2addr v0, v4

    invoke-static {v5, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    .line 373
    iput-wide v6, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    .line 374
    const-string v0, "KmSky"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fast again: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/gen5w/launcher/render/SkyScene;->able:F

    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " %"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_32

    .line 378
    :cond_77
    iput-wide v6, p0, Lcom/gen5w/launcher/render/SkyScene;->goodAt:J

    .line 379
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->slowAt:J

    cmp-long v0, v0, v6

    if-nez v0, :cond_82

    .line 380
    iput-wide p1, p0, Lcom/gen5w/launcher/render/SkyScene;->slowAt:J

    goto :goto_32

    .line 383
    :cond_82
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->slowAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-lez v0, :cond_32

    sget v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    const v1, 0x3eae147b    # 0.34f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_32

    .line 384
    const v0, 0x3ea8f5c3    # 0.33f

    sget v1, Lcom/gen5w/launcher/render/SkyScene;->able:F

    mul-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    .line 385
    const-wide/32 v0, 0x927c0

    sget-wide v2, Lcom/gen5w/launcher/render/SkyScene;->again:J

    const-wide/16 v4, 0x2

    mul-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/SkyScene;->again:J

    .line 386
    iput-wide v6, p0, Lcom/gen5w/launcher/render/SkyScene;->slowAt:J

    .line 387
    const v0, 0x3d23d70a    # 0.04f

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->late:F

    .line 388
    const-string v0, "KmSky"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "slow here: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/gen5w/launcher/render/SkyScene;->able:F

    mul-float/2addr v2, v8

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " %, more again after "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-wide v2, Lcom/gen5w/launcher/render/SkyScene;->again:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " s"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_32
.end method

.method private pictures(Z)V
    .registers 13

    .prologue
    .line 576
    iget v8, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    .line 577
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nFlakes:I

    if-lez v0, :cond_22

    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->flake:Landroid/graphics/Bitmap;

    if-nez v0, :cond_22

    .line 578
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_18c

    const/16 v0, 0x40

    const/4 v1, 0x5

    new-array v1, v1, [F

    fill-array-data v1, :array_21e

    const/4 v2, 0x5

    new-array v2, v2, [I

    fill-array-data v2, :array_22c

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->round(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_20
    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->flake:Landroid/graphics/Bitmap;

    .line 580
    :cond_22
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nDrops:I

    if-lez v0, :cond_c7

    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->drop:Landroid/graphics/Bitmap;

    if-nez v0, :cond_c7

    .line 581
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1a0

    const v0, 0x42608c

    move v6, v0

    .line 582
    :goto_32
    const/16 v0, 0x18

    const/16 v1, 0x80

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->drop:Landroid/graphics/Bitmap;

    .line 583
    new-instance v9, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v9, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 584
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 585
    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 586
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 587
    new-instance v0, Landroid/graphics/LinearGradient;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x43000000    # 128.0f

    const/4 v5, 0x3

    new-array v5, v5, [I

    const/4 v7, 0x0

    aput v6, v5, v7

    const/4 v7, 0x1

    const/high16 v10, -0x41000000    # -0.5f

    or-int/2addr v10, v6

    aput v10, v5, v7

    const/4 v7, 0x2

    const/high16 v10, -0x1000000

    or-int/2addr v6, v10

    aput v6, v5, v7

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_23a

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 588
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->drop:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const v1, 0x4194f5c2    # 18.619999f

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x40200000    # 2.5f

    const/high16 v4, 0x42fc0000    # 126.0f

    move-object v5, v9

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 589
    const/16 v0, 0x60

    const/16 v1, 0x20

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->ring:Landroid/graphics/Bitmap;

    .line 590
    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 591
    const v0, 0x4019999a    # 2.4f

    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 592
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1a6

    const v0, -0xb59970

    :goto_ab
    invoke-virtual {v9, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 593
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x42bc0000    # 94.0f

    const/high16 v4, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 594
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->ring:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v9}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 596
    :cond_c7
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    if-lez v0, :cond_e1

    .line 597
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1ab

    if-nez p1, :cond_d4

    const/4 v0, 0x3

    if-ne v8, v0, :cond_1ab

    .line 598
    :cond_d4
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->grey:Landroid/graphics/Bitmap;

    if-nez v0, :cond_e1

    .line 599
    const v0, 0x7a8ca6

    invoke-static {v0}, Lcom/gen5w/launcher/render/SkyScene;->cloud(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->grey:Landroid/graphics/Bitmap;

    .line 605
    :cond_e1
    :goto_e1
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nStars:I

    if-lez v0, :cond_fd

    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->star:Landroid/graphics/Bitmap;

    if-nez v0, :cond_fd

    .line 606
    const/16 v0, 0x10

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_244

    const/4 v2, 0x3

    new-array v2, v2, [I

    fill-array-data v2, :array_24e

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->round(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->star:Landroid/graphics/Bitmap;

    .line 608
    :cond_fd
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    .line 609
    const/4 v0, 0x7

    if-ne v8, v0, :cond_1c2

    .line 610
    const/16 v0, 0x80

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_258

    const/4 v2, 0x2

    new-array v2, v2, [I

    fill-array-data v2, :array_260

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->round(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    .line 614
    :cond_117
    :goto_117
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->veil:Landroid/graphics/Bitmap;

    .line 615
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->ground:Landroid/graphics/Bitmap;

    .line 616
    const/4 v0, 0x1

    if-eq v8, v0, :cond_163

    const/4 v0, 0x2

    if-eq v8, v0, :cond_163

    .line 617
    const/4 v0, 0x5

    if-eq v8, v0, :cond_129

    const/4 v0, 0x6

    if-ne v8, v0, :cond_1e2

    .line 618
    :cond_129
    const v0, 0x768cac

    .line 622
    :goto_12c
    iget-boolean v1, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-nez v1, :cond_1fd

    .line 623
    const/16 v1, 0x8

    if-ne v8, v1, :cond_1f8

    const v1, 0x3df5c28f    # 0.12f

    .line 629
    :goto_137
    const/16 v2, 0x78

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_268

    const/4 v4, 0x3

    new-array v4, v4, [I

    const/4 v5, 0x0

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v6, v1

    invoke-static {v0, v6}, Lcom/gen5w/launcher/render/SkyScene;->of(IF)I

    move-result v6

    aput v6, v4, v5

    const/4 v5, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->of(IF)I

    move-result v6

    aput v6, v4, v5

    const/4 v5, 0x2

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v1, v6

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->of(IF)I

    move-result v0

    aput v0, v4, v5

    invoke-static {v2, v3, v4}, Lcom/gen5w/launcher/render/SkyScene;->down(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->veil:Landroid/graphics/Bitmap;

    .line 631
    :cond_163
    const/4 v0, 0x5

    if-ne v8, v0, :cond_18b

    .line 632
    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_272

    .line 633
    const/4 v0, 0x2

    new-array v2, v0, [I

    .line 634
    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_213

    const v0, 0xffffff

    :goto_177
    aput v0, v2, v3

    .line 635
    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_218

    const v0, -0x33000001    # -1.3421772E8f

    :goto_181
    aput v0, v2, v3

    .line 636
    const/16 v0, 0x28

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->down(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->ground:Landroid/graphics/Bitmap;

    .line 638
    :cond_18b
    return-void

    .line 578
    :cond_18c
    const/16 v0, 0x40

    const/4 v1, 0x4

    new-array v1, v1, [F

    fill-array-data v1, :array_27a

    const/4 v2, 0x4

    new-array v2, v2, [I

    fill-array-data v2, :array_286

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->round(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    goto/16 :goto_20

    .line 581
    :cond_1a0
    const v0, 0xc4dcff

    move v6, v0

    goto/16 :goto_32

    .line 592
    :cond_1a6
    const v0, -0x3b2301

    goto/16 :goto_ab

    .line 601
    :cond_1ab
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->puff:Landroid/graphics/Bitmap;

    if-nez v0, :cond_e1

    .line 602
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1be

    const v0, 0xffffff

    :goto_1b6
    invoke-static {v0}, Lcom/gen5w/launcher/render/SkyScene;->cloud(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->puff:Landroid/graphics/Bitmap;

    goto/16 :goto_e1

    :cond_1be
    const v0, 0x96aacd

    goto :goto_1b6

    .line 611
    :cond_1c2
    const/4 v0, 0x1

    if-eq v8, v0, :cond_1c8

    const/4 v0, 0x2

    if-ne v8, v0, :cond_117

    :cond_1c8
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nStars:I

    if-nez v0, :cond_117

    .line 612
    const/16 v0, 0x80

    const/4 v1, 0x3

    new-array v1, v1, [F

    fill-array-data v1, :array_292

    const/4 v2, 0x3

    new-array v2, v2, [I

    fill-array-data v2, :array_29c

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/SkyScene;->round(I[F[I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    goto/16 :goto_117

    .line 620
    :cond_1e2
    const/16 v0, 0x8

    if-ne v8, v0, :cond_1eb

    const v0, 0x96a2b2

    goto/16 :goto_12c

    :cond_1eb
    const/4 v0, 0x3

    if-ne v8, v0, :cond_1f3

    const v0, 0x8090a8

    goto/16 :goto_12c

    :cond_1f3
    const v0, 0x4a5c78

    goto/16 :goto_12c

    .line 623
    :cond_1f8
    const v1, 0x3d8f5c29    # 0.07f

    goto/16 :goto_137

    .line 624
    :cond_1fd
    const/4 v1, 0x3

    if-ne v8, v1, :cond_205

    .line 625
    const v1, 0x3e4ccccd    # 0.2f

    goto/16 :goto_137

    .line 627
    :cond_205
    const/16 v1, 0x8

    if-ne v8, v1, :cond_20e

    const v1, 0x3e3851ec    # 0.18f

    goto/16 :goto_137

    :cond_20e
    const v1, 0x3e8a3d71    # 0.27f

    goto/16 :goto_137

    .line 634
    :cond_213
    const v0, 0xdfeaff

    goto/16 :goto_177

    .line 635
    :cond_218
    const v0, 0x2edfeaff

    goto/16 :goto_181

    .line 578
    nop

    :array_21e
    .array-data 4
        0x0
        0x3ee147ae    # 0.44f
        0x3f19999a    # 0.6f
        0x3f3851ec    # 0.72f
        0x3f800000    # 1.0f
    .end array-data

    :array_22c
    .array-data 4
        -0x1
        -0x1
        -0x33000001    # -1.3421772E8f
        0x558ea6c4
        0x8ea6c4
    .end array-data

    .line 587
    :array_23a
    .array-data 4
        0x0
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
    .end array-data

    .line 606
    :array_244
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data

    :array_24e
    .array-data 4
        -0xd0901
        -0x37191001
        0xe6efff
    .end array-data

    .line 610
    :array_258
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_260
    .array-data 4
        -0x1b1301
        0xe4ecff
    .end array-data

    .line 629
    :array_268
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    .line 632
    :array_272
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    .line 578
    :array_27a
    .array-data 4
        0x0
        0x3ea3d70a    # 0.32f
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data

    :array_286
    .array-data 4
        -0x1
        -0x110b0601
        0x66dfeaff
        0xdfeaff
    .end array-data

    .line 612
    :array_292
    .array-data 4
        0x0
        0x3e800000    # 0.25f
        0x3f800000    # 1.0f
    .end array-data

    :array_29c
    .array-data 4
        -0x4000216a
        0x61ffe6b0
        0xffecc8
    .end array-data
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 116
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V
    .registers 11

    .prologue
    .line 645
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p7

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 646
    if-eqz p2, :cond_29

    if-lez v0, :cond_29

    .line 647
    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->p:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 648
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    add-float v1, p3, p5

    add-float v2, p4, p6

    invoke-virtual {v0, p3, p4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 649
    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 651
    :cond_29
    return-void
.end method

.method private static varargs round(I[F[I)Landroid/graphics/Bitmap;
    .registers 13

    .prologue
    const/4 v9, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    .line 547
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 548
    new-instance v8, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {v8, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 549
    new-instance v0, Landroid/graphics/RadialGradient;

    int-to-float v1, p0

    div-float/2addr v1, v4

    int-to-float v2, p0

    div-float/2addr v2, v4

    int-to-float v3, p0

    div-float/2addr v3, v4

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v4, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 550
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v7}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v3, p0

    int-to-float v4, p0

    move v1, v9

    move v2, v9

    move-object v5, v8

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 551
    return-object v7
.end method

.method static show()V
    .registers 2

    .prologue
    .line 120
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    .line 121
    return-void
.end method

.method private tell(J)V
    .registers 12

    .prologue
    const-wide/16 v4, 0x0

    .line 288
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    cmp-long v0, v0, v4

    if-eqz v0, :cond_13

    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x7530

    cmp-long v0, v0, v2

    if-gez v0, :cond_13

    .line 299
    :goto_12
    return-void

    .line 291
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    .line 292
    iget-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_68

    .line 293
    const-string v2, "KmMap"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "front page, scene "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/gen5w/launcher/render/SkyScene;->pictures:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " pictures in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " s, main thread "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, p0, Lcom/gen5w/launcher/render/SkyScene;->toldCpu:J

    sub-long v4, v0, v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ms"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    :cond_68
    iput-wide p1, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    .line 297
    iput-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->toldCpu:J

    .line 298
    const/4 v0, 0x0

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->pictures:I

    goto :goto_12
.end method

.method private wake()V
    .registers 5

    .prologue
    const-wide/16 v2, 0x0

    .line 255
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->going:Z

    if-nez v0, :cond_23

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->wanted()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 256
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->going:Z

    .line 257
    iput-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    .line 258
    iput-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->toldAt:J

    .line 259
    sget-object v0, Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 260
    sget-object v0, Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->tick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 262
    :cond_23
    return-void
.end method


# virtual methods
.method kind(I)V
    .registers 2

    .prologue
    .line 217
    iput p1, p0, Lcom/gen5w/launcher/render/SkyScene;->real:I

    .line 218
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->wake()V

    .line 219
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 237
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 238
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->attached:Z

    .line 239
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->wake()V

    .line 240
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 244
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 245
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->attached:Z

    .line 246
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->going:Z

    .line 247
    sget-object v0, Lcom/gen5w/launcher/render/SkyScene;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/SkyScene;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 248
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    .line 656
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    if-eqz v0, :cond_20b

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clean:Z

    if-nez v0, :cond_20b

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getWidth()I

    move-result v0

    if-lez v0, :cond_20b

    .line 657
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 658
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44340000    # 720.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 659
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->veil:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/high16 v5, 0x44f00000    # 1920.0f

    const/high16 v6, 0x44340000    # 720.0f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 660
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6c

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x7

    if-eq v0, v1, :cond_6c

    .line 661
    const/high16 v0, 0x441b0000    # 620.0f

    const/high16 v1, 0x41400000    # 12.0f

    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    const v3, 0x40266666    # 2.6f

    div-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 662
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    const v1, 0x448d4000    # 1130.0f

    sub-float v3, v1, v0

    const/high16 v1, -0x3de00000    # -40.0f

    sub-float v4, v1, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v5, v1, v0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v6, v1, v0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_13f

    const/high16 v7, 0x3f800000    # 1.0f

    :goto_67
    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 664
    :cond_6c
    const/4 v0, 0x0

    move v8, v0

    .line 667
    :goto_6e
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nStars:I

    if-lt v8, v0, :cond_144

    .line 674
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_195

    const/4 v0, 0x1

    move v8, v0

    .line 675
    :goto_7a
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_84

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_199

    :cond_84
    const/4 v0, 0x1

    move v9, v0

    .line 676
    :goto_86
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_19d

    if-nez v9, :cond_91

    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_19d

    :cond_91
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->grey:Landroid/graphics/Bitmap;

    .line 677
    :goto_93
    const/4 v0, 0x0

    move v10, v0

    .line 680
    :goto_95
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    if-lt v10, v0, :cond_1a1

    .line 697
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->bolt:F

    sub-float/2addr v0, v1

    .line 698
    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v2, 0x7

    if-ne v1, v2, :cond_d4

    const v1, 0x3f8ccccd    # 1.1f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_d4

    .line 699
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->glow:Landroid/graphics/Bitmap;

    const/high16 v3, 0x43480000    # 200.0f

    const/high16 v4, -0x3ba40000    # -880.0f

    const/high16 v5, 0x44cd0000    # 1640.0f

    const/high16 v6, 0x44cd0000    # 1640.0f

    float-to-double v0, v0

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v10

    const-wide v10, 0x3ff19999a0000000L    # 1.100000023841858

    div-double/2addr v0, v10

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v1, v0

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1dd

    const v0, 0x3ecccccd    # 0.4f

    :goto_cd
    mul-float v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 701
    :cond_d4
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->ground:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    const/high16 v4, 0x44200000    # 640.0f

    const/high16 v5, 0x44f00000    # 1920.0f

    const/high16 v6, 0x42a00000    # 80.0f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 702
    iget-object v10, p0, Lcom/gen5w/launcher/render/SkyScene;->rings:[[F

    array-length v11, v10

    const/4 v0, 0x0

    move v9, v0

    :goto_e9
    if-ge v9, v11, :cond_1e2

    aget-object v0, v10, v9

    .line 703
    const/4 v1, 0x2

    aget v1, v0, v1

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_13b

    .line 704
    const/high16 v1, 0x40400000    # 3.0f

    const/4 v2, 0x2

    aget v2, v0, v2

    const/high16 v3, 0x41e00000    # 28.0f

    const/4 v4, 0x3

    aget v4, v0, v4

    const/high16 v5, 0x41d00000    # 26.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 705
    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x2

    aget v3, v0, v3

    const/high16 v4, 0x40e00000    # 7.0f

    const/4 v5, 0x3

    aget v5, v0, v5

    const/high16 v6, 0x40e00000    # 7.0f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    mul-float/2addr v3, v4

    add-float v6, v2, v3

    .line 706
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->ring:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    aget v3, v0, v3

    sub-float/2addr v3, v1

    const/4 v4, 0x1

    aget v4, v0, v4

    sub-float/2addr v4, v6

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v6, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v7, 0x2

    aget v0, v0, v7

    const/high16 v7, 0x3f000000    # 0.5f

    div-float/2addr v0, v7

    sub-float v0, v1, v0

    const v1, 0x3ed70a3d    # 0.42f

    mul-float v7, v0, v1

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 702
    :cond_13b
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_e9

    .line 662
    :cond_13f
    const v7, 0x3e99999a    # 0.3f

    goto/16 :goto_67

    .line 670
    :cond_144
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->stars:[[F

    aget-object v0, v0, v8

    .line 671
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->star:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v3, 0x2

    aget v3, v0, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, v1, v3

    const/4 v1, 0x1

    aget v1, v0, v1

    const/4 v4, 0x2

    aget v4, v0, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    sub-float v4, v1, v4

    const/4 v1, 0x2

    aget v5, v0, v1

    const/4 v1, 0x2

    aget v6, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v7, 0x3e800000    # 0.25f

    const/high16 v9, 0x3f800000    # 1.0f

    iget v10, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    const/4 v11, 0x4

    aget v11, v0, v11

    mul-float/2addr v10, v11

    const/4 v11, 0x3

    aget v11, v0, v11

    add-float/2addr v10, v11

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    add-float/2addr v9, v10

    mul-float/2addr v7, v9

    add-float/2addr v1, v7

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    aget v0, v0, v9

    const/high16 v9, 0x43d20000    # 420.0f

    div-float/2addr v0, v9

    sub-float v0, v7, v0

    mul-float v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 672
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    .line 673
    goto/16 :goto_6e

    .line 674
    :cond_195
    const/4 v0, 0x0

    move v8, v0

    goto/16 :goto_7a

    .line 675
    :cond_199
    const/4 v0, 0x0

    move v9, v0

    goto/16 :goto_86

    .line 676
    :cond_19d
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->puff:Landroid/graphics/Bitmap;

    goto/16 :goto_93

    .line 683
    :cond_1a1
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clouds:[[F

    aget-object v0, v0, v10

    .line 684
    const/4 v1, 0x0

    aget v3, v0, v1

    .line 685
    const/4 v1, 0x1

    aget v4, v0, v1

    .line 686
    const/4 v1, 0x2

    aget v1, v0, v1

    const/high16 v5, 0x44020000    # 520.0f

    mul-float/2addr v5, v1

    .line 687
    const/4 v1, 0x2

    aget v1, v0, v1

    const/high16 v6, 0x435c0000    # 220.0f

    mul-float/2addr v6, v1

    .line 688
    const/4 v1, 0x4

    aget v1, v0, v1

    .line 689
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_1d3

    .line 690
    if-eqz v9, :cond_1cf

    const v0, 0x3f1eb852    # 0.62f

    .line 694
    :goto_1c3
    mul-float v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 695
    add-int/lit8 v0, v10, 0x1

    move v10, v0

    .line 696
    goto/16 :goto_95

    .line 690
    :cond_1cf
    const v0, 0x3f4ccccd    # 0.8f

    goto :goto_1c3

    .line 692
    :cond_1d3
    if-eqz v8, :cond_1d9

    const v0, 0x3eb851ec    # 0.36f

    goto :goto_1c3

    :cond_1d9
    const v0, 0x3e99999a    # 0.3f

    goto :goto_1c3

    .line 699
    :cond_1dd
    const v0, 0x3e4ccccd    # 0.2f

    goto/16 :goto_cd

    .line 709
    :cond_1e2
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/SkyScene;->falling(Landroid/graphics/Canvas;Z)V

    .line 710
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->car:Landroid/graphics/Bitmap;

    const/high16 v3, 0x44950000    # 1192.0f

    const/high16 v4, 0x42a80000    # 84.0f

    const/high16 v5, 0x44250000    # 660.0f

    const/high16 v6, 0x44070000    # 540.0f

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 711
    if-eqz v8, :cond_1ff

    .line 712
    const/4 v0, 0x1

    move v8, v0

    .line 715
    :goto_1fb
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->nClouds:I

    if-lt v8, v0, :cond_20c

    .line 723
    :cond_1ff
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/KmPile;->draw(Landroid/graphics/Canvas;Z)V

    .line 724
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/SkyScene;->falling(Landroid/graphics/Canvas;Z)V

    .line 725
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 727
    :cond_20b
    return-void

    .line 718
    :cond_20c
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clouds:[[F

    aget-object v0, v0, v8

    .line 719
    iget-object v2, p0, Lcom/gen5w/launcher/render/SkyScene;->puff:Landroid/graphics/Bitmap;

    const/high16 v1, 0x43700000    # 240.0f

    const/4 v3, 0x0

    aget v3, v0, v3

    add-float/2addr v3, v1

    const/high16 v1, 0x428c0000    # 70.0f

    const/4 v4, 0x1

    aget v4, v0, v4

    add-float/2addr v4, v1

    const/4 v1, 0x2

    aget v1, v0, v1

    const/high16 v5, 0x44020000    # 520.0f

    mul-float/2addr v5, v1

    const/4 v1, 0x2

    aget v1, v0, v1

    const/high16 v6, 0x433e0000    # 190.0f

    mul-float/2addr v6, v1

    const/4 v1, 0x4

    aget v1, v0, v1

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->day:Z

    if-eqz v0, :cond_23e

    const/high16 v0, 0x3f000000    # 0.5f

    :goto_233
    mul-float v7, v1, v0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/gen5w/launcher/render/SkyScene;->put(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFF)V

    .line 720
    add-int/lit8 v0, v8, 0x2

    move v8, v0

    .line 721
    goto :goto_1fb

    .line 719
    :cond_23e
    const v0, 0x3e4ccccd    # 0.2f

    goto :goto_233
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .prologue
    .line 231
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 232
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->wake()V

    .line 233
    return-void
.end method

.method picture(Landroid/graphics/Bitmap;)V
    .registers 13

    .prologue
    const/4 v1, 0x0

    .line 166
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmCar;->have(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 167
    if-eqz v0, :cond_a

    .line 168
    iput-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->car:Landroid/graphics/Bitmap;

    .line 214
    :cond_9
    :goto_9
    return-void

    .line 172
    :cond_a
    if-eqz p1, :cond_9

    .line 175
    :try_start_c
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "km/front_car.png"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 176
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 177
    const/16 v0, 0x294

    const/16 v3, 0x21c

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 178
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 179
    new-instance v5, Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-direct {v5, v0}, Landroid/graphics/Paint;-><init>(I)V

    .line 180
    iget-object v0, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/high16 v8, 0x44250000    # 660.0f

    const/high16 v9, 0x44070000    # 540.0f

    invoke-virtual {v0, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 181
    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, v0, v6, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 182
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 183
    const/high16 v0, 0x44f00000    # 1920.0f

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v0, v6

    .line 184
    iget-object v6, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    const/high16 v7, -0x3b6b0000    # -1192.0f

    const/high16 v8, -0x3d580000    # -84.0f

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v0

    const/high16 v10, 0x44950000    # 1192.0f

    sub-float/2addr v9, v10

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v0, v10

    const/high16 v10, 0x42a80000    # 84.0f

    sub-float/2addr v0, v10

    invoke-virtual {v6, v7, v8, v9, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 185
    const/4 v0, 0x0

    check-cast v0, Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/gen5w/launcher/render/SkyScene;->r:Landroid/graphics/RectF;

    invoke-virtual {v4, p1, v0, v6, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 186
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 187
    iput-object v3, p0, Lcom/gen5w/launcher/render/SkyScene;->car:Landroid/graphics/Bitmap;

    .line 188
    invoke-static {p1, v3}, Lcom/gen5w/launcher/render/KmCar;->keep(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    :try_end_83
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_83} :catch_8c

    .line 189
    if-eqz v1, :cond_9

    .line 191
    :try_start_85
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_88} :catch_89

    goto :goto_9

    .line 192
    :catch_89
    move-exception v0

    goto/16 :goto_9

    .line 195
    :catch_8c
    move-exception v0

    .line 196
    :try_start_8d
    const-string v2, "KmSky"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "car: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_8d .. :try_end_a5} :catch_af

    .line 197
    if-eqz v1, :cond_9

    .line 199
    :try_start_a7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_aa
    .catch Ljava/lang/Throwable; {:try_start_a7 .. :try_end_aa} :catch_ac

    goto/16 :goto_9

    .line 200
    :catch_ac
    move-exception v0

    goto/16 :goto_9

    .line 204
    :catch_af
    move-exception v0

    .line 205
    if-eqz v1, :cond_b5

    .line 207
    :try_start_b2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catch Ljava/lang/Throwable; {:try_start_b2 .. :try_end_b5} :catch_b6

    .line 211
    :cond_b5
    :goto_b5
    throw v0

    .line 208
    :catch_b6
    move-exception v1

    goto :goto_b5
.end method

.method seen(Z)V
    .registers 4

    .prologue
    .line 222
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/SkyScene;->seen:Z

    .line 223
    if-nez p1, :cond_8

    .line 224
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    .line 226
    :cond_8
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->wake()V

    .line 227
    return-void
.end method

.method step(J)Z
    .registers 12

    .prologue
    .line 307
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :goto_e
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1b

    sget-boolean v0, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    if-eqz v0, :cond_23

    .line 308
    :cond_1b
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    .line 309
    const/4 v0, 0x0

    .line 360
    :goto_20
    return v0

    :cond_21
    move-object v0, p0

    .line 307
    goto :goto_e

    .line 311
    :cond_23
    iget-wide v0, p0, Lcom/gen5w/launcher/render/SkyScene;->asked:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-lez v0, :cond_3f

    .line 312
    iput-wide p1, p0, Lcom/gen5w/launcher/render/SkyScene;->asked:J

    .line 313
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->moves()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->moving:Z

    .line 314
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/SkyScene;->mode(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->chosen:I

    .line 316
    :cond_3f
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->real:I

    .line 317
    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->chosen:I

    .line 318
    sget-wide v4, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_85

    const/4 v1, 0x1

    .line 319
    :goto_4c
    if-eqz v1, :cond_63

    .line 320
    sget-wide v4, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x1770

    div-long/2addr v4, v6

    long-to-int v3, v4

    .line 321
    sget-object v4, Lcom/gen5w/launcher/render/SkyScene;->SHOW:[I

    array-length v4, v4

    if-lt v3, v4, :cond_87

    .line 322
    const-wide/16 v4, 0x0

    sput-wide v4, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    .line 323
    const/4 v1, -0x1

    iput v1, p0, Lcom/gen5w/launcher/render/SkyScene;->named:I

    .line 324
    const/4 v1, 0x0

    .line 333
    :cond_63
    :goto_63
    if-nez v1, :cond_70

    const/4 v3, 0x2

    if-eq v2, v3, :cond_6f

    const/4 v3, 0x1

    if-ne v2, v3, :cond_70

    iget-boolean v2, p0, Lcom/gen5w/launcher/render/SkyScene;->moving:Z

    if-eqz v2, :cond_70

    .line 334
    :cond_6f
    const/4 v0, 0x0

    .line 336
    :cond_70
    iget v2, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    if-eq v0, v2, :cond_7d

    .line 337
    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    .line 338
    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->begin()V

    .line 339
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    .line 341
    :cond_7d
    if-nez v0, :cond_be

    .line 342
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clean:Z

    if-eqz v0, :cond_b5

    .line 343
    const/4 v0, 0x0

    goto :goto_20

    .line 318
    :cond_85
    const/4 v1, 0x0

    goto :goto_4c

    .line 326
    :cond_87
    sget-object v0, Lcom/gen5w/launcher/render/SkyScene;->SHOW:[I

    aget v0, v0, v3

    .line 327
    iget v4, p0, Lcom/gen5w/launcher/render/SkyScene;->named:I

    if-eq v3, v4, :cond_b2

    .line 328
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\ub0a0\uc528 \uc7a5\uba74: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/gen5w/launcher/render/SkyScene;->SHOWN:[Ljava/lang/String;

    aget-object v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 330
    :cond_b2
    iput v3, p0, Lcom/gen5w/launcher/render/SkyScene;->named:I

    goto :goto_63

    .line 345
    :cond_b5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clean:Z

    .line 346
    invoke-static {}, Lcom/gen5w/launcher/render/KmPile;->clear()V

    .line 347
    const/4 v0, 0x1

    goto/16 :goto_20

    .line 349
    :cond_be
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clean:Z

    .line 350
    iget-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_136

    const v0, 0x3c83126f    # 0.016f

    .line 351
    :goto_cc
    iget-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_e3

    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->calm()Z

    move-result v2

    if-nez v2, :cond_e3

    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->early()Z

    move-result v2

    if-nez v2, :cond_e3

    .line 352
    invoke-direct {p0, p1, p2, v0}, Lcom/gen5w/launcher/render/SkyScene;->pace(JF)V

    .line 354
    :cond_e3
    iput-wide p1, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    .line 355
    const v2, 0x3da3d70a    # 0.08f

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 356
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    add-float/2addr v0, v2

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->clock:F

    .line 357
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->moving:Z

    if-eqz v0, :cond_f7

    if-eqz v1, :cond_13f

    :cond_f7
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_f9
    sget v1, Lcom/gen5w/launcher/render/SkyScene;->able:F

    mul-float/2addr v1, v0

    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->early()Z

    move-result v0

    if-eqz v0, :cond_14b

    const/high16 v0, 0x3f000000    # 0.5f

    :goto_104
    mul-float/2addr v0, v1

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v3, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/gen5w/launcher/render/SkyScene;->amount:F

    .line 358
    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/SkyScene;->move(F)V

    .line 359
    iget v3, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    invoke-direct {p0}, Lcom/gen5w/launcher/render/SkyScene;->early()Z

    move-result v0

    if-eqz v0, :cond_14e

    sget v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    :goto_127
    sget-wide v4, Lcom/gen5w/launcher/render/SkyScene;->showAt:J

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-lez v1, :cond_151

    const/4 v1, 0x1

    :goto_130
    invoke-static {v2, v3, v0, v1}, Lcom/gen5w/launcher/render/KmPile;->step(FIFZ)V

    .line 360
    const/4 v0, 0x1

    goto/16 :goto_20

    .line 350
    :cond_136
    iget-wide v2, p0, Lcom/gen5w/launcher/render/SkyScene;->last:J

    sub-long v2, p1, v2

    long-to-float v0, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    goto :goto_cc

    .line 357
    :cond_13f
    iget v0, p0, Lcom/gen5w/launcher/render/SkyScene;->kind:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_147

    const/high16 v0, 0x3f000000    # 0.5f

    goto :goto_f9

    :cond_147
    const v0, 0x3ecccccd    # 0.4f

    goto :goto_f9

    :cond_14b
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_104

    .line 359
    :cond_14e
    sget v0, Lcom/gen5w/launcher/render/SkyScene;->able:F

    goto :goto_127

    :cond_151
    const/4 v1, 0x0

    goto :goto_130
.end method

.method public wanted()Z
    .registers 2

    .prologue
    .line 251
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->seen:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/SkyScene;->attached:Z

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/SkyScene;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method
