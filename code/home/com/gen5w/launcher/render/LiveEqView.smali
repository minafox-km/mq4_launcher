.class public final Lcom/gen5w/launcher/render/LiveEqView;
.super Landroid/view/View;
.source "LiveEqView.java"

# interfaces
.implements Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;


# static fields
.field private static final FLOOR:F = 0.06f


# instance fields
.field private final fallback:Landroid/view/View;

.field private final glow:Landroid/graphics/Paint;

.field private final glowRect:Landroid/graphics/RectF;

.field private final highColor:I

.field private final levels:[F

.field private final lowColor:I

.field private final paint:Landroid/graphics/Paint;

.field private final rect:Landroid/graphics/RectF;

.field private state:I


# direct methods
.method public constructor <init>(Landroid/content/Context;IILandroid/view/View;)V
    .registers 6

    .line 29
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->paint:Landroid/graphics/Paint;

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->glow:Landroid/graphics/Paint;

    .line 22
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    .line 23
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->glowRect:Landroid/graphics/RectF;

    const/16 p1, 0x1e

    .line 24
    new-array p1, p1, [F

    iput-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    const/4 p1, -0x1

    .line 25
    iput p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->state:I

    .line 30
    iput p2, p0, Lcom/gen5w/launcher/render/LiveEqView;->lowColor:I

    .line 31
    iput p3, p0, Lcom/gen5w/launcher/render/LiveEqView;->highColor:I

    .line 32
    iput-object p4, p0, Lcom/gen5w/launcher/render/LiveEqView;->fallback:Landroid/view/View;

    const/4 p1, 0x4

    .line 33
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/LiveEqView;->setVisibility(I)V

    .line 34
    iget-object p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    const p2, 0x3d75c28f    # 0.06f

    invoke-static {p1, p2}, Ljava/util/Arrays;->fill([FF)V

    return-void
.end method

.method private static mix(IIF)I
    .registers 8

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v4, v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    mul-float v0, v0, p2

    add-float/2addr v4, v0

    float-to-int v0, v4

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    int-to-float v2, v1

    sub-int/2addr v3, v1

    int-to-float v1, v3

    mul-float v1, v1, p2

    add-float/2addr v2, v1

    float-to-int v1, v2

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v1, p0

    float-to-int p0, v1

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .line 56
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->addListener(Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;)V

    .line 58
    invoke-static {}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->state()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/LiveEqView;->onState(I)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 63
    invoke-static {p0}, Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer;->removeListener(Lcom/gen5w/launcher/ipc/LiveAudioAnalyzer$Listener;)V

    .line 64
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 69
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    array-length v2, v2

    .line 70
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingRight()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    .line 71
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getHeight()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingTop()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    const/4 v5, 0x0

    cmpg-float v6, v3, v5

    if-lez v6, :cond_11f

    cmpg-float v6, v4, v5

    if-gtz v6, :cond_30

    goto/16 :goto_11f

    :cond_30
    const/high16 v6, 0x40e00000    # 7.0f

    mul-float v6, v6, v3

    const/high16 v7, 0x44000000    # 512.0f

    div-float/2addr v6, v7

    add-int/lit8 v7, v2, -0x1

    int-to-float v7, v7

    mul-float v7, v7, v6

    sub-float/2addr v3, v7

    int-to-float v7, v2

    div-float/2addr v3, v7

    const/high16 v7, 0x40400000    # 3.0f

    div-float v7, v3, v7

    .line 76
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingLeft()I

    move-result v8

    int-to-float v8, v8

    .line 77
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->getPaddingTop()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v4

    .line 78
    iget v10, v0, Lcom/gen5w/launcher/render/LiveEqView;->state:I

    const/4 v11, 0x2

    const/4 v13, 0x1

    if-ne v10, v11, :cond_56

    const/4 v10, 0x1

    goto :goto_57

    :cond_56
    const/4 v10, 0x0

    :goto_57
    const v11, 0x3d75c28f    # 0.06f

    if-eqz v10, :cond_82

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_5e
    if-ge v14, v2, :cond_83

    .line 82
    iget-object v12, v0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    aget v12, v12, v14

    cmpl-float v12, v12, v11

    if-lez v12, :cond_7f

    .line 83
    iget-object v12, v0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    iget-object v15, v0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    aget v15, v15, v14

    const v17, 0x3f5c28f6    # 0.86f

    mul-float v15, v15, v17

    const v17, 0x3b83126f    # 0.004f

    sub-float v15, v15, v17

    invoke-static {v11, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    aput v15, v12, v14

    const/4 v15, 0x1

    :cond_7f
    add-int/lit8 v14, v14, 0x1

    goto :goto_5e

    :cond_82
    const/4 v15, 0x0

    :cond_83
    const/4 v12, 0x0

    :goto_84
    if-ge v12, v2, :cond_119

    .line 89
    iget-object v13, v0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    aget v13, v13, v12

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    const v16, 0x3f0ccccd    # 0.55f

    sub-float v16, v13, v16

    const v17, 0x3ee66666    # 0.45f

    div-float v11, v16, v17

    .line 90
    invoke-static {v14, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    invoke-static {v5, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 91
    iget v14, v0, Lcom/gen5w/launcher/render/LiveEqView;->lowColor:I

    iget v5, v0, Lcom/gen5w/launcher/render/LiveEqView;->highColor:I

    invoke-static {v14, v5, v11}, Lcom/gen5w/launcher/render/LiveEqView;->mix(IIF)I

    move-result v5

    int-to-float v11, v12

    add-float v14, v3, v6

    mul-float v11, v11, v14

    add-float/2addr v11, v8

    .line 93
    iget-object v14, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    mul-float v13, v13, v4

    sub-float v13, v9, v13

    move/from16 v18, v2

    add-float v2, v11, v3

    invoke-virtual {v14, v11, v13, v2, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 94
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->glow:Landroid/graphics/Paint;

    const v11, 0xffffff

    and-int/2addr v5, v11

    if-eqz v10, :cond_cc

    const/high16 v11, 0x14000000

    goto :goto_ce

    :cond_cc
    const/high16 v11, 0x46000000    # 8192.0f

    :goto_ce
    or-int/2addr v11, v5

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->glowRect:Landroid/graphics/RectF;

    iget-object v11, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->left:F

    const/high16 v13, 0x40000000    # 2.0f

    sub-float/2addr v11, v13

    iget-object v14, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    iget v14, v14, Landroid/graphics/RectF;->top:F

    sub-float/2addr v14, v13

    move/from16 v19, v3

    iget-object v3, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v13

    iget-object v13, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v2, v11, v14, v3, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 96
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->glowRect:Landroid/graphics/RectF;

    const/high16 v3, 0x40000000    # 2.0f

    add-float v13, v7, v3

    iget-object v3, v0, Lcom/gen5w/launcher/render/LiveEqView;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v13, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 97
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->paint:Landroid/graphics/Paint;

    if-eqz v10, :cond_100

    const/high16 v3, 0x73000000

    goto :goto_102

    :cond_100
    const/high16 v3, -0x15000000

    :goto_102
    or-int/2addr v3, v5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget-object v2, v0, Lcom/gen5w/launcher/render/LiveEqView;->rect:Landroid/graphics/RectF;

    iget-object v3, v0, Lcom/gen5w/launcher/render/LiveEqView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v7, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    move/from16 v2, v18

    move/from16 v3, v19

    const/4 v5, 0x0

    const v11, 0x3d75c28f    # 0.06f

    goto/16 :goto_84

    :cond_119
    if-eqz v15, :cond_11e

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/LiveEqView;->postInvalidateOnAnimation()V

    :cond_11e
    return-void

    :cond_11f
    :goto_11f
    return-void
.end method

.method public onLevels([FZ)V
    .registers 5

    .line 39
    iget p2, p0, Lcom/gen5w/launcher/render/LiveEqView;->state:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_6

    return-void

    .line 40
    :cond_6
    iget-object p2, p0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    array-length v0, p1

    iget-object v1, p0, Lcom/gen5w/launcher/render/LiveEqView;->levels:[F

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 41
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LiveEqView;->invalidate()V

    return-void
.end method

.method public onState(I)V
    .registers 5

    .line 46
    iget v0, p0, Lcom/gen5w/launcher/render/LiveEqView;->state:I

    if-ne p1, v0, :cond_5

    return-void

    .line 47
    :cond_5
    iput p1, p0, Lcom/gen5w/launcher/render/LiveEqView;->state:I

    const/4 v0, 0x0

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    const/4 v1, 0x4

    if-eqz p1, :cond_12

    const/4 v2, 0x0

    goto :goto_13

    :cond_12
    const/4 v2, 0x4

    .line 49
    :goto_13
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/LiveEqView;->setVisibility(I)V

    .line 50
    iget-object v2, p0, Lcom/gen5w/launcher/render/LiveEqView;->fallback:Landroid/view/View;

    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/gen5w/launcher/render/LiveEqView;->fallback:Landroid/view/View;

    if-eqz p1, :cond_1f

    const/4 v0, 0x4

    :cond_1f
    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 51
    :cond_22
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LiveEqView;->invalidate()V

    return-void
.end method
