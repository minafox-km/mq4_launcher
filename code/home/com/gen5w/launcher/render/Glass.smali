.class public final Lcom/gen5w/launcher/render/Glass;
.super Ljava/lang/Object;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/Glass$GlassDrawable;
    }
.end annotation


# static fields
.field private static final SCALE:I = 0x4

.field private static final SH:I = 0x28

.field private static final SHADOWS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final SH_DY:I = 0xc

.field private static final SS:I = 0x8

.field private static final UNCLIPPED:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static blurred:Landroid/graphics/Bitmap;

.field private static builtAt:J

.field private static dirtyAt:J

.field private static lastRoot:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static main:Landroid/os/Handler;

.field private static pending:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 328
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/Glass;->UNCLIPPED:Ljava/util/WeakHashMap;

    .line 329
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/Glass;->SHADOWS:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .prologue
    .line 40
    sput-boolean p0, Lcom/gen5w/launcher/render/Glass;->pending:Z

    return p0
.end method

.method static synthetic access$100(Landroid/view/View;)Z
    .registers 2

    .prologue
    .line 40
    invoke-static {p0}, Lcom/gen5w/launcher/render/Glass;->capture(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Landroid/view/View;)V
    .registers 1

    .prologue
    .line 40
    invoke-static {p0}, Lcom/gen5w/launcher/render/Glass;->invalidateAll(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$300()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(IIFZ)Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    .line 40
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/Glass;->shadowFor(IIFZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500()Ljava/util/WeakHashMap;
    .registers 1

    .prologue
    .line 40
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->UNCLIPPED:Ljava/util/WeakHashMap;

    return-object v0
.end method

.method static blurredFor(Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 9

    .prologue
    .line 77
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 78
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->lastRoot:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_10

    sget-object v0, Lcom/gen5w/launcher/render/Glass;->lastRoot:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, v2, :cond_2d

    :cond_10
    const/4 v0, 0x1

    .line 79
    :goto_11
    sget-object v1, Lcom/gen5w/launcher/render/Glass;->blurred:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1f

    if-nez v0, :cond_1f

    sget-wide v4, Lcom/gen5w/launcher/render/Glass;->dirtyAt:J

    sget-wide v6, Lcom/gen5w/launcher/render/Glass;->builtAt:J

    cmp-long v1, v4, v6

    if-lez v1, :cond_2a

    :cond_1f
    if-nez v0, :cond_25

    sget-object v0, Lcom/gen5w/launcher/render/Glass;->blurred:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2f

    :cond_25
    const-wide/16 v0, 0x0

    :goto_27
    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/render/Glass;->schedule(Landroid/view/View;J)V

    .line 80
    :cond_2a
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->blurred:Landroid/graphics/Bitmap;

    return-object v0

    .line 78
    :cond_2d
    const/4 v0, 0x0

    goto :goto_11

    .line 79
    :cond_2f
    const-wide/16 v0, 0x3c

    goto :goto_27
.end method

.method private static capture(Landroid/view/View;)Z
    .registers 9

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 111
    :try_start_2
    invoke-static {p0}, Lcom/gen5w/launcher/render/Glass;->findBackground(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 112
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 113
    if-eqz v2, :cond_14

    if-lez v3, :cond_14

    if-gtz v4, :cond_16

    :cond_14
    move v0, v1

    .line 129
    :goto_15
    return v0

    .line 114
    :cond_16
    const/4 v5, 0x1

    div-int/lit8 v3, v3, 0x4

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v5, 0x1

    div-int/lit8 v4, v4, 0x4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 115
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 116
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 117
    const/high16 v5, -0x1000000

    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 118
    const/4 v5, 0x2

    new-array v5, v5, [I

    .line 119
    invoke-virtual {v2, v5}, Landroid/view/View;->getLocationInWindow([I)V

    .line 120
    const/high16 v6, 0x3e800000    # 0.25f

    const/high16 v7, 0x3e800000    # 0.25f

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Canvas;->scale(FF)V

    .line 121
    const/4 v6, 0x0

    aget v6, v5, v6

    int-to-float v6, v6

    const/4 v7, 0x1

    aget v5, v5, v7

    int-to-float v5, v5

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 122
    invoke-virtual {v2, v4}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 123
    const/16 v2, 0x9

    invoke-static {v3, v2}, Lcom/gen5w/launcher/render/Glass;->stackBlur(Landroid/graphics/Bitmap;I)V

    .line 124
    sput-object v3, Lcom/gen5w/launcher/render/Glass;->blurred:Landroid/graphics/Bitmap;

    .line 125
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/Glass;->builtAt:J

    .line 126
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v2, Lcom/gen5w/launcher/render/Glass;->lastRoot:Ljava/lang/ref/WeakReference;
    :try_end_63
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_63} :catch_64

    goto :goto_15

    .line 128
    :catch_64
    move-exception v0

    move v0, v1

    .line 129
    goto :goto_15
.end method

.method private static findBackground(Landroid/view/View;)Landroid/view/View;
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 62
    if-nez p0, :cond_5

    move-object p0, v1

    .line 72
    :cond_4
    :goto_4
    return-object p0

    .line 63
    :cond_5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 64
    const-string v2, "BackgroundHostView"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 65
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_31

    .line 66
    check-cast p0, Landroid/view/ViewGroup;

    .line 67
    const/4 v0, 0x0

    :goto_1c
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_31

    .line 68
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/gen5w/launcher/render/Glass;->findBackground(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 69
    if-eqz v2, :cond_2e

    move-object p0, v2

    goto :goto_4

    .line 67
    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1c

    :cond_31
    move-object p0, v1

    .line 72
    goto :goto_4
.end method

.method private static invalidateAll(Landroid/view/View;)V
    .registers 3

    .prologue
    .line 102
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 103
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a

    .line 104
    check-cast p0, Landroid/view/ViewGroup;

    .line 105
    const/4 v0, 0x0

    :goto_a
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1a

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/Glass;->invalidateAll(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 107
    :cond_1a
    return-void
.end method

.method private static schedule(Landroid/view/View;J)V
    .registers 6

    .prologue
    .line 84
    sget-boolean v0, Lcom/gen5w/launcher/render/Glass;->pending:Z

    if-eqz v0, :cond_5

    .line 99
    :goto_4
    return-void

    .line 85
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/Glass;->pending:Z

    .line 86
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;

    if-nez v0, :cond_17

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;

    .line 87
    :cond_17
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->main:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/Glass$1;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/Glass$1;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4
.end method

.method private static shadowFor(IIFZ)Landroid/graphics/Bitmap;
    .registers 14

    .prologue
    .line 333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz p3, :cond_2a

    const-string v0, "d"

    :goto_17
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 334
    sget-object v0, Lcom/gen5w/launcher/render/Glass;->SHADOWS:Ljava/util/HashMap;

    invoke-virtual {v0, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 335
    if-eqz v0, :cond_2d

    .line 352
    :goto_29
    return-object v0

    .line 333
    :cond_2a
    const-string v0, "n"

    goto :goto_17

    .line 336
    :cond_2d
    const/4 v0, 0x4

    add-int/lit8 v1, p0, 0x50

    div-int/lit8 v1, v1, 0x8

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v0, 0x4

    add-int/lit8 v1, p1, 0x50

    div-int/lit8 v1, v1, 0x8

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 337
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 338
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 339
    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 340
    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 341
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 342
    const/high16 v4, 0x40a00000    # 5.0f

    .line 343
    new-instance v5, Landroid/graphics/RectF;

    int-to-float v6, v3

    sub-float/2addr v6, v4

    int-to-float v9, v7

    sub-float/2addr v9, v4

    invoke-direct {v5, v4, v4, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v4, 0x41000000    # 8.0f

    div-float v4, p2, v4

    const/high16 v6, 0x41000000    # 8.0f

    div-float v6, p2, v6

    invoke-virtual {v1, v5, v4, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 344
    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/Glass;->stackBlur(Landroid/graphics/Bitmap;I)V

    .line 345
    mul-int v1, v3, v7

    new-array v1, v1, [I

    .line 346
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 347
    if-eqz p3, :cond_9b

    const/16 v0, 0x24

    move v4, v0

    :goto_83
    if-eqz p3, :cond_9f

    const v0, 0xf2a33

    .line 348
    :goto_88
    const/4 v2, 0x0

    :goto_89
    array-length v5, v1

    if-ge v2, v5, :cond_a1

    aget v5, v1, v2

    and-int/lit16 v5, v5, 0xff

    mul-int/2addr v5, v4

    div-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v5, v0

    aput v5, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_89

    .line 347
    :cond_9b
    const/16 v0, 0x48

    move v4, v0

    goto :goto_83

    :cond_9f
    const/4 v0, 0x0

    goto :goto_88

    .line 349
    :cond_a1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v7, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 350
    sget-object v1, Lcom/gen5w/launcher/render/Glass;->SHADOWS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_b6

    sget-object v1, Lcom/gen5w/launcher/render/Glass;->SHADOWS:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 351
    :cond_b6
    sget-object v1, Lcom/gen5w/launcher/render/Glass;->SHADOWS:Ljava/util/HashMap;

    invoke-virtual {v1, v8, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_29
.end method

.method static stackBlur(Landroid/graphics/Bitmap;I)V
    .registers 35

    .prologue
    .line 135
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 136
    mul-int v2, v5, v9

    new-array v3, v2, [I

    .line 137
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 138
    add-int/lit8 v20, v5, -0x1

    add-int/lit8 v21, v9, -0x1

    mul-int v2, v5, v9

    add-int v4, p1, p1

    add-int/lit8 v22, v4, 0x1

    .line 139
    new-array v0, v2, [I

    move-object/from16 v23, v0

    new-array v0, v2, [I

    move-object/from16 v24, v0

    new-array v0, v2, [I

    move-object/from16 v25, v0

    .line 141
    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v2

    new-array v0, v2, [I

    move-object/from16 v26, v0

    .line 142
    add-int/lit8 v2, v22, 0x1

    shr-int/lit8 v2, v2, 0x1

    .line 143
    mul-int v4, v2, v2

    .line 144
    mul-int/lit16 v2, v4, 0x100

    new-array v0, v2, [I

    move-object/from16 v27, v0

    .line 145
    const/4 v2, 0x0

    :goto_40
    mul-int/lit16 v6, v4, 0x100

    if-ge v2, v6, :cond_4b

    div-int v6, v2, v4

    aput v6, v27, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    .line 146
    :cond_4b
    const/4 v4, 0x0

    .line 147
    const/4 v2, 0x3

    move/from16 v0, v22

    filled-new-array {v0, v2}, [I

    move-result-object v2

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    .line 148
    add-int/lit8 v28, p1, 0x1

    .line 151
    const/4 v6, 0x0

    move/from16 v18, v4

    move v13, v4

    move/from16 v19, v6

    :goto_63
    move/from16 v0, v19

    if-ge v0, v9, :cond_19b

    .line 152
    const/4 v12, 0x0

    .line 153
    move/from16 v0, p1

    neg-int v14, v0

    move v4, v12

    move v6, v12

    move v7, v12

    move v8, v12

    move v10, v12

    move v11, v12

    move v15, v12

    move/from16 v16, v12

    move/from16 v17, v12

    :goto_76
    move/from16 v0, p1

    if-gt v14, v0, :cond_e3

    .line 154
    const/4 v12, 0x0

    invoke-static {v14, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    move/from16 v0, v20

    invoke-static {v0, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    add-int/2addr v12, v13

    aget v12, v3, v12

    .line 155
    add-int v29, v14, p1

    aget-object v29, v2, v29

    .line 156
    const/16 v30, 0x0

    const/high16 v31, 0xff0000

    and-int v31, v31, v12

    shr-int/lit8 v31, v31, 0x10

    aput v31, v29, v30

    const/16 v30, 0x1

    const v31, 0xff00

    and-int v31, v31, v12

    shr-int/lit8 v31, v31, 0x8

    aput v31, v29, v30

    const/16 v30, 0x2

    and-int/lit16 v12, v12, 0xff

    aput v12, v29, v30

    .line 157
    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v12

    sub-int v12, v28, v12

    .line 158
    const/16 v30, 0x0

    aget v30, v29, v30

    mul-int v30, v30, v12

    add-int v17, v17, v30

    const/16 v30, 0x1

    aget v30, v29, v30

    mul-int v30, v30, v12

    add-int v16, v16, v30

    const/16 v30, 0x2

    aget v30, v29, v30

    mul-int v12, v12, v30

    add-int/2addr v15, v12

    .line 159
    if-lez v14, :cond_d6

    const/4 v12, 0x0

    aget v12, v29, v12

    add-int/2addr v7, v12

    const/4 v12, 0x1

    aget v12, v29, v12

    add-int/2addr v6, v12

    const/4 v12, 0x2

    aget v12, v29, v12

    add-int/2addr v4, v12

    .line 153
    :goto_d2
    add-int/lit8 v12, v14, 0x1

    move v14, v12

    goto :goto_76

    .line 160
    :cond_d6
    const/4 v12, 0x0

    aget v12, v29, v12

    add-int/2addr v11, v12

    const/4 v12, 0x1

    aget v12, v29, v12

    add-int/2addr v10, v12

    const/4 v12, 0x2

    aget v12, v29, v12

    add-int/2addr v8, v12

    goto :goto_d2

    .line 163
    :cond_e3
    const/4 v14, 0x0

    move/from16 v12, p1

    :goto_e6
    if-ge v14, v5, :cond_191

    .line 164
    aget v29, v27, v17

    aput v29, v23, v13

    aget v29, v27, v16

    aput v29, v24, v13

    aget v29, v27, v15

    aput v29, v25, v13

    .line 165
    sub-int v17, v17, v11

    sub-int v16, v16, v10

    sub-int/2addr v15, v8

    .line 166
    sub-int v29, v12, p1

    add-int v29, v29, v22

    .line 167
    rem-int v29, v29, v22

    aget-object v29, v2, v29

    .line 168
    const/16 v30, 0x0

    aget v30, v29, v30

    sub-int v11, v11, v30

    const/16 v30, 0x1

    aget v30, v29, v30

    sub-int v10, v10, v30

    const/16 v30, 0x2

    aget v30, v29, v30

    sub-int v8, v8, v30

    .line 169
    if-nez v19, :cond_123

    add-int v30, v14, p1

    add-int/lit8 v30, v30, 0x1

    move/from16 v0, v30

    move/from16 v1, v20

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v30

    aput v30, v26, v14

    .line 170
    :cond_123
    aget v30, v26, v14

    add-int v30, v30, v18

    aget v30, v3, v30

    .line 171
    const/16 v31, 0x0

    const/high16 v32, 0xff0000

    and-int v32, v32, v30

    shr-int/lit8 v32, v32, 0x10

    aput v32, v29, v31

    const/16 v31, 0x1

    const v32, 0xff00

    and-int v32, v32, v30

    shr-int/lit8 v32, v32, 0x8

    aput v32, v29, v31

    const/16 v31, 0x2

    move/from16 v0, v30

    and-int/lit16 v0, v0, 0xff

    move/from16 v30, v0

    aput v30, v29, v31

    .line 172
    const/16 v30, 0x0

    aget v30, v29, v30

    add-int v7, v7, v30

    const/16 v30, 0x1

    aget v30, v29, v30

    add-int v6, v6, v30

    const/16 v30, 0x2

    aget v29, v29, v30

    add-int v4, v4, v29

    .line 173
    add-int v17, v17, v7

    add-int v16, v16, v6

    add-int/2addr v15, v4

    .line 174
    add-int/lit8 v12, v12, 0x1

    rem-int v12, v12, v22

    .line 175
    rem-int v29, v12, v22

    aget-object v29, v2, v29

    .line 176
    const/16 v30, 0x0

    aget v30, v29, v30

    add-int v11, v11, v30

    const/16 v30, 0x1

    aget v30, v29, v30

    add-int v10, v10, v30

    const/16 v30, 0x2

    aget v30, v29, v30

    add-int v8, v8, v30

    .line 177
    const/16 v30, 0x0

    aget v30, v29, v30

    sub-int v7, v7, v30

    const/16 v30, 0x1

    aget v30, v29, v30

    sub-int v6, v6, v30

    const/16 v30, 0x2

    aget v29, v29, v30

    sub-int v4, v4, v29

    .line 178
    add-int/lit8 v13, v13, 0x1

    .line 163
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_e6

    .line 180
    :cond_191
    add-int v4, v18, v5

    .line 151
    add-int/lit8 v6, v19, 0x1

    move/from16 v18, v4

    move/from16 v19, v6

    goto/16 :goto_63

    .line 182
    :cond_19b
    const/4 v15, 0x0

    :goto_19c
    if-ge v15, v5, :cond_2af

    .line 183
    const/4 v13, 0x0

    .line 184
    move/from16 v0, p1

    neg-int v4, v0

    mul-int/2addr v4, v5

    .line 185
    move/from16 v0, p1

    neg-int v14, v0

    move v6, v13

    move v7, v13

    move v8, v13

    move v10, v13

    move v11, v13

    move v12, v13

    move/from16 v17, v13

    move/from16 v18, v13

    move/from16 v19, v13

    :goto_1b2
    move/from16 v0, p1

    if-gt v14, v0, :cond_20e

    .line 186
    const/4 v13, 0x0

    invoke-static {v13, v4}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int/2addr v13, v15

    .line 187
    add-int v16, v14, p1

    aget-object v16, v2, v16

    .line 188
    const/16 v20, 0x0

    aget v29, v23, v13

    aput v29, v16, v20

    const/16 v20, 0x1

    aget v29, v24, v13

    aput v29, v16, v20

    const/16 v20, 0x2

    aget v29, v25, v13

    aput v29, v16, v20

    .line 189
    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v20

    sub-int v20, v28, v20

    .line 190
    aget v29, v23, v13

    mul-int v29, v29, v20

    add-int v19, v19, v29

    aget v29, v24, v13

    mul-int v29, v29, v20

    add-int v18, v18, v29

    aget v13, v25, v13

    mul-int v13, v13, v20

    add-int v17, v17, v13

    .line 191
    if-lez v14, :cond_201

    const/4 v13, 0x0

    aget v13, v16, v13

    add-int/2addr v8, v13

    const/4 v13, 0x1

    aget v13, v16, v13

    add-int/2addr v7, v13

    const/4 v13, 0x2

    aget v13, v16, v13

    add-int/2addr v6, v13

    .line 193
    :goto_1f8
    move/from16 v0, v21

    if-ge v14, v0, :cond_1fd

    add-int/2addr v4, v5

    .line 185
    :cond_1fd
    add-int/lit8 v13, v14, 0x1

    move v14, v13

    goto :goto_1b2

    .line 192
    :cond_201
    const/4 v13, 0x0

    aget v13, v16, v13

    add-int/2addr v12, v13

    const/4 v13, 0x1

    aget v13, v16, v13

    add-int/2addr v11, v13

    const/4 v13, 0x2

    aget v13, v16, v13

    add-int/2addr v10, v13

    goto :goto_1f8

    .line 197
    :cond_20e
    const/16 v16, 0x0

    move v4, v6

    move/from16 v13, p1

    move v14, v15

    :goto_214
    move/from16 v0, v16

    if-ge v0, v9, :cond_2ab

    .line 198
    const/high16 v6, -0x1000000

    aget v20, v27, v19

    shl-int/lit8 v20, v20, 0x10

    or-int v6, v6, v20

    aget v20, v27, v18

    shl-int/lit8 v20, v20, 0x8

    or-int v6, v6, v20

    aget v20, v27, v17

    or-int v6, v6, v20

    aput v6, v3, v14

    .line 199
    sub-int v6, v19, v12

    sub-int v18, v18, v11

    sub-int v17, v17, v10

    .line 200
    sub-int v19, v13, p1

    add-int v19, v19, v22

    .line 201
    rem-int v19, v19, v22

    aget-object v19, v2, v19

    .line 202
    const/16 v20, 0x0

    aget v20, v19, v20

    sub-int v12, v12, v20

    const/16 v20, 0x1

    aget v20, v19, v20

    sub-int v11, v11, v20

    const/16 v20, 0x2

    aget v20, v19, v20

    sub-int v10, v10, v20

    .line 203
    if-nez v15, :cond_258

    add-int v20, v16, v28

    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->min(II)I

    move-result v20

    mul-int v20, v20, v5

    aput v20, v26, v16

    .line 204
    :cond_258
    aget v20, v26, v16

    add-int v20, v20, v15

    .line 205
    const/16 v29, 0x0

    aget v30, v23, v20

    aput v30, v19, v29

    const/16 v29, 0x1

    aget v30, v24, v20

    aput v30, v19, v29

    const/16 v29, 0x2

    aget v20, v25, v20

    aput v20, v19, v29

    .line 206
    const/16 v20, 0x0

    aget v20, v19, v20

    add-int v8, v8, v20

    const/16 v20, 0x1

    aget v20, v19, v20

    add-int v7, v7, v20

    const/16 v20, 0x2

    aget v19, v19, v20

    add-int v4, v4, v19

    .line 207
    add-int v19, v6, v8

    add-int v18, v18, v7

    add-int v17, v17, v4

    .line 208
    add-int/lit8 v6, v13, 0x1

    rem-int v13, v6, v22

    .line 209
    aget-object v20, v2, v13

    .line 210
    const/4 v6, 0x0

    aget v6, v20, v6

    add-int/2addr v12, v6

    const/4 v6, 0x1

    aget v6, v20, v6

    add-int/2addr v11, v6

    const/4 v6, 0x2

    aget v6, v20, v6

    add-int/2addr v10, v6

    .line 211
    const/4 v6, 0x0

    aget v6, v20, v6

    sub-int/2addr v8, v6

    const/4 v6, 0x1

    aget v6, v20, v6

    sub-int v6, v7, v6

    const/4 v7, 0x2

    aget v7, v20, v7

    sub-int/2addr v4, v7

    .line 212
    add-int/2addr v14, v5

    .line 197
    add-int/lit8 v16, v16, 0x1

    move v7, v6

    goto/16 :goto_214

    .line 182
    :cond_2ab
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_19c

    .line 215
    :cond_2af
    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v2, p0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 216
    return-void
.end method

.method public static wrap(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;
    .registers 7

    .prologue
    .line 53
    ushr-int/lit8 v1, p1, 0x18

    .line 54
    const/16 v0, 0xa1

    if-lt v1, v0, :cond_e

    const/16 v0, 0xa3

    if-gt v1, v0, :cond_e

    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-nez v0, :cond_f

    .line 56
    :cond_e
    :goto_e
    return-object p0

    .line 55
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/Glass;->dirtyAt:J

    .line 56
    new-instance v0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;

    invoke-direct {v0, p0, p2, v1}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;-><init>(Landroid/graphics/drawable/Drawable;FI)V

    move-object p0, v0

    goto :goto_e
.end method
