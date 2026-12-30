.class public final Lcom/gen5w/launcher/render/TransformTransition;
.super Ljava/lang/Object;
.source "TransformTransition.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/TransformTransition$Overlay;
    }
.end annotation


# static fields
.field private static pendingColor:I

.field private static pendingFull:Z

.field private static pendingLabel:Ljava/lang/String;

.field private static pendingOld:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static capture(Landroid/view/View;Ljava/lang/String;IZ)V
    .registers 4

    .line 38
    invoke-static {}, Lcom/gen5w/launcher/render/TransformTransition;->release()V

    .line 39
    invoke-static {p0}, Lcom/gen5w/launcher/render/TransformTransition;->snapshot(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_a

    return-void

    .line 41
    :cond_a
    sput-object p0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    .line 42
    sput-object p1, Lcom/gen5w/launcher/render/TransformTransition;->pendingLabel:Ljava/lang/String;

    .line 43
    sput p2, Lcom/gen5w/launcher/render/TransformTransition;->pendingColor:I

    .line 44
    sput-boolean p3, Lcom/gen5w/launcher/render/TransformTransition;->pendingFull:Z

    return-void
.end method

.method private static collectPieces(Landroid/view/View;Ljava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    .line 88
    :goto_4
    instance-of v2, v1, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_18

    move-object v5, v1

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ne v6, v4, :cond_18

    .line 89
    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_4

    :cond_18
    if-nez v2, :cond_1b

    return-void

    .line 92
    :cond_1b
    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x2

    .line 93
    new-array v5, v2, [I

    move-object/from16 v6, p0

    .line 94
    invoke-virtual {v6, v5}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v6, 0x0

    .line 95
    :goto_26
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_cd

    .line 96
    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 97
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_c8

    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v8

    const/16 v9, 0x8

    if-lt v8, v9, :cond_c8

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v8

    if-ge v8, v9, :cond_46

    goto/16 :goto_c8

    .line 98
    :cond_46
    instance-of v8, v7, Landroid/view/ViewGroup;

    if-eqz v8, :cond_55

    move-object v8, v7

    check-cast v8, Landroid/view/ViewGroup;

    invoke-static {v8, v5, v0}, Lcom/gen5w/launcher/render/TransformTransition;->splitByChildren(Landroid/view/ViewGroup;[ILjava/util/List;)Z

    move-result v8

    if-eqz v8, :cond_55

    goto/16 :goto_c8

    .line 99
    :cond_55
    invoke-static {v7, v5}, Lcom/gen5w/launcher/render/TransformTransition;->rectOf(Landroid/view/View;[I)Landroid/graphics/Rect;

    move-result-object v7

    .line 100
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3fc00000    # 1.5f

    mul-float v9, v9, v10

    cmpl-float v8, v8, v9

    if-lez v8, :cond_6d

    const/4 v8, 0x2

    goto :goto_6e

    :cond_6d
    const/4 v8, 0x1

    .line 101
    :goto_6e
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v10

    int-to-float v10, v10

    const v11, 0x3f19999a    # 0.6f

    mul-float v10, v10, v11

    cmpl-float v9, v9, v10

    if-lez v9, :cond_83

    const/4 v9, 0x3

    goto :goto_84

    :cond_83
    const/4 v9, 0x1

    :goto_84
    const/4 v10, 0x0

    :goto_85
    if-ge v10, v9, :cond_c8

    const/4 v11, 0x0

    :goto_88
    if-ge v11, v8, :cond_c4

    .line 104
    new-instance v12, Landroid/graphics/Rect;

    iget v13, v7, Landroid/graphics/Rect;->left:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v14

    mul-int v14, v14, v11

    div-int/2addr v14, v8

    add-int/2addr v13, v14

    iget v14, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v15

    mul-int v15, v15, v10

    div-int/2addr v15, v9

    add-int/2addr v14, v15

    iget v15, v7, Landroid/graphics/Rect;->left:I

    .line 105
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v16

    add-int/lit8 v11, v11, 0x1

    mul-int v16, v16, v11

    div-int v16, v16, v8

    add-int v15, v15, v16

    iget v2, v7, Landroid/graphics/Rect;->top:I

    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v16

    add-int/lit8 v17, v10, 0x1

    mul-int v16, v16, v17

    div-int v16, v16, v9

    add-int v2, v2, v16

    invoke-direct {v12, v13, v14, v15, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 104
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x2

    goto :goto_88

    :cond_c4
    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x2

    goto :goto_85

    :cond_c8
    :goto_c8
    add-int/lit8 v6, v6, 0x1

    const/4 v2, 0x2

    goto/16 :goto_26

    :cond_cd
    return-void
.end method

.method public static hasPending()Z
    .registers 1

    .line 48
    sget-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public static playIfPending(Landroid/view/ViewGroup;Landroid/view/View;)V
    .registers 11

    .line 53
    sget-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    if-nez v0, :cond_5

    return-void

    .line 54
    :cond_5
    invoke-static {p1}, Lcom/gen5w/launcher/render/TransformTransition;->snapshot(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-nez v4, :cond_f

    .line 56
    invoke-static {}, Lcom/gen5w/launcher/render/TransformTransition;->release()V

    return-void

    .line 59
    :cond_f
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 60
    invoke-static {p1, v5}, Lcom/gen5w/launcher/render/TransformTransition;->collectPieces(Landroid/view/View;Ljava/util/List;)V

    .line 61
    new-instance p1, Lcom/gen5w/launcher/render/TransformTransition$Overlay;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    sget-object v6, Lcom/gen5w/launcher/render/TransformTransition;->pendingLabel:Ljava/lang/String;

    sget v7, Lcom/gen5w/launcher/render/TransformTransition;->pendingColor:I

    sget-boolean v8, Lcom/gen5w/launcher/render/TransformTransition;->pendingFull:Z

    move-object v1, p1

    invoke-direct/range {v1 .. v8}, Lcom/gen5w/launcher/render/TransformTransition$Overlay;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/lang/String;IZ)V

    const/4 v0, 0x0

    .line 62
    sput-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    .line 63
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static rectOf(Landroid/view/View;[I)Landroid/graphics/Rect;
    .registers 5

    const/4 v0, 0x2

    .line 128
    new-array v0, v0, [I

    .line 129
    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 v1, 0x0

    .line 130
    aget v2, v0, v1

    aget v1, p1, v1

    sub-int/2addr v2, v1

    const/4 v1, 0x1

    aget v0, v0, v1

    aget p1, p1, v1

    sub-int/2addr v0, p1

    .line 131
    new-instance p1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    add-int/2addr p0, v0

    invoke-direct {p1, v2, v0, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1
.end method

.method private static release()V
    .registers 1

    .line 67
    sget-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_9
    const/4 v0, 0x0

    .line 68
    sput-object v0, Lcom/gen5w/launcher/render/TransformTransition;->pendingOld:Landroid/graphics/Bitmap;

    return-void
.end method

.method private static snapshot(Landroid/view/View;)Landroid/graphics/Bitmap;
    .registers 7

    .line 72
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    if-lez v0, :cond_29

    if-gtz v1, :cond_e

    goto :goto_29

    .line 75
    :cond_e
    :try_start_e
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 76
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x4

    const/4 v4, 0x6

    const/16 v5, 0xa

    .line 77
    invoke-static {v3, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 78
    invoke-virtual {p0, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_27
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_27} :catch_28

    return-object v0

    :catch_28
    return-object v2

    :cond_29
    :goto_29
    return-object v2
.end method

.method private static splitByChildren(Landroid/view/ViewGroup;[ILjava/util/List;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "[I",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)Z"
        }
    .end annotation

    .line 112
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-lt v0, v1, :cond_57

    const/16 v3, 0x8

    if-le v0, v3, :cond_d

    goto :goto_57

    .line 114
    :cond_d
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v5

    int-to-long v5, v5

    mul-long v3, v3, v5

    .line 115
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    :goto_1f
    if-ge v6, v0, :cond_4b

    .line 117
    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 118
    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_2c

    goto :goto_48

    .line 119
    :cond_2c
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-long v8, v8

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v10

    int-to-long v10, v10

    mul-long v8, v8, v10

    const-wide/16 v10, 0x19

    mul-long v8, v8, v10

    cmp-long v10, v8, v3

    if-gez v10, :cond_41

    return v2

    .line 120
    :cond_41
    invoke-static {v7, p1}, Lcom/gen5w/launcher/render/TransformTransition;->rectOf(Landroid/view/View;[I)Landroid/graphics/Rect;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_48
    add-int/lit8 v6, v6, 0x1

    goto :goto_1f

    .line 122
    :cond_4b
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result p0

    if-ge p0, v1, :cond_52

    return v2

    .line 123
    :cond_52
    invoke-interface {p2, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    const/4 p0, 0x1

    return p0

    :cond_57
    :goto_57
    return v2
.end method
