.class public final Lcom/gen5w/launcher/render/InteractiveCardFrame;
.super Landroid/widget/FrameLayout;
.source "InteractiveCardFrame.java"


# instance fields
.field private animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

.field private animSpeed:F

.field private bgBitmap:Landroid/graphics/Bitmap;

.field private bgBitmapShader:Landroid/graphics/BitmapShader;

.field private final bgDstRect:Landroid/graphics/Rect;

.field private final bgMatrix:Landroid/graphics/Matrix;

.field private final bmpPaint:Landroid/graphics/Paint;

.field private final cardRect:Landroid/graphics/RectF;

.field private cornerRadiusPx:F

.field private dimAlpha:I

.field private externalPaused:Z

.field private fxAnimator:Landroid/animation/ValueAnimator;

.field private final fxPaint:Landroid/graphics/Paint;

.field private glowColor:I

.field private glowEnabled:Z

.field private final glowPaint:Landroid/graphics/Paint;

.field private phase:F

.field private shimmerEnabled:Z

.field private final shimmerMatrix:Landroid/graphics/Matrix;

.field private final shimmerShader:Landroid/graphics/LinearGradient;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 11

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgMatrix:Landroid/graphics/Matrix;

    .line 28
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgDstRect:Landroid/graphics/Rect;

    const/4 p1, 0x0

    .line 30
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerEnabled:Z

    .line 31
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowEnabled:Z

    .line 32
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    const/high16 p1, 0x3f800000    # 1.0f

    .line 33
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animSpeed:F

    const p1, -0xc74208

    .line 34
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowColor:I

    const/16 p1, 0x50

    .line 35
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    const/4 p1, 0x0

    .line 37
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->phase:F

    .line 39
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bmpPaint:Landroid/graphics/Paint;

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowPaint:Landroid/graphics/Paint;

    .line 42
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerMatrix:Landroid/graphics/Matrix;

    .line 43
    new-instance p1, Landroid/graphics/LinearGradient;

    new-array v6, v0, [I

    fill-array-data v6, :array_78

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v2, -0x3cf40000    # -140.0f

    const/4 v3, 0x0

    const/high16 v4, 0x430c0000    # 140.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerShader:Landroid/graphics/LinearGradient;

    .line 47
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    const/high16 p1, 0x41a00000    # 20.0f

    .line 48
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    .line 52
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 53
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void

    nop

    :array_78
    .array-data 4
        0xffffff
        0x22ffffff
        0xffffff
    .end array-data
.end method

.method static synthetic access$002(Lcom/gen5w/launcher/render/InteractiveCardFrame;F)F
    .registers 2

    .line 24
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->phase:F

    return p1
.end method

.method private ensureAnimLayer()V
    .registers 5

    .line 103
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    if-nez v0, :cond_1b

    .line 104
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    .line 105
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    const/4 v1, 0x0

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_1b
    return-void
.end method

.method private stopAnimator()V
    .registers 2

    .line 166
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_c

    .line 167
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    :cond_c
    return-void
.end method

.method private syncAnimator()V
    .registers 2

    .line 136
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    if-nez v0, :cond_18

    .line 137
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_18

    .line 138
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getVisibility()I

    move-result v0

    if-nez v0, :cond_18

    .line 139
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 136
    :goto_19
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator(Z)V

    return-void
.end method

.method private syncAnimator(Z)V
    .registers 5

    if-eqz p1, :cond_58

    .line 143
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    if-nez p1, :cond_58

    iget-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerEnabled:Z

    if-nez p1, :cond_f

    iget-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowEnabled:Z

    if-nez p1, :cond_f

    goto :goto_58

    .line 147
    :cond_f
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_14

    return-void

    :cond_14
    const/high16 p1, 0x44610000    # 900.0f

    const/high16 v0, 0x45480000    # 3200.0f

    const v1, 0x3e4ccccd    # 0.2f

    .line 150
    iget v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animSpeed:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    float-to-long v0, p1

    const/4 p1, 0x2

    .line 151
    new-array p1, p1, [F

    fill-array-data p1, :array_5c

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    .line 152
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 153
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 154
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 155
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/gen5w/launcher/render/InteractiveCardFrame$1;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame$1;-><init>(Lcom/gen5w/launcher/render/InteractiveCardFrame;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 162
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void

    .line 144
    :cond_58
    :goto_58
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->stopAnimator()V

    return-void

    :array_5c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public configureVisualEffects(Lcom/gen5w/launcher/model/WidgetStyle;Lcom/gen5w/launcher/model/AnimationSpec;Lcom/gen5w/launcher/render/AssetResolver;F)V
    .registers 14

    .line 57
    iput p4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    if-eqz p2, :cond_b

    .line 58
    iget-object v0, p2, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object v0, p2, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    goto :goto_d

    :cond_b
    const-string v0, "none"

    :goto_d
    const-string v1, "shimmer"

    .line 59
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerEnabled:Z

    const-string v1, "glow"

    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_31

    const-string v1, "border_glow"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "ev_reactive"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_31

    :cond_2f
    const/4 v0, 0x0

    goto :goto_32

    :cond_31
    :goto_31
    const/4 v0, 0x1

    :goto_32
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowEnabled:Z

    if-eqz p2, :cond_39

    .line 61
    iget p2, p2, Lcom/gen5w/launcher/model/AnimationSpec;->idleSpeed:F

    goto :goto_3b

    :cond_39
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_3b
    iput p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animSpeed:F

    if-eqz p1, :cond_42

    .line 62
    iget p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    goto :goto_45

    :cond_42
    const p2, -0xc74208

    :goto_45
    iput p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowColor:I

    if-eqz p1, :cond_4c

    .line 63
    iget p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgDimAlpha:I

    goto :goto_4e

    :cond_4c
    const/16 p2, 0x55

    :goto_4e
    iput p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    const/4 p2, 0x0

    .line 64
    iput-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    .line 65
    iput-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmapShader:Landroid/graphics/BitmapShader;

    if-eqz p1, :cond_a4

    if-eqz p3, :cond_a4

    .line 67
    iget-object p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a4

    .line 68
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->ensureAnimLayer()V

    .line 69
    iget-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p2, p4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setCornerRadiusPx(F)V

    .line 70
    iget-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-boolean p4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    invoke-virtual {p2, p4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setExternalPaused(Z)V

    .line 71
    iget-object p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-static {p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->isGifAsset(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_82

    .line 72
    iget-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    iget p4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    invoke-virtual {p2, p3, p1, p4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGif(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;I)V

    goto :goto_c9

    .line 73
    :cond_82
    iget-object p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-static {p2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->isVideoAsset(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_96

    .line 74
    iget-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object p4, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    iget v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    invoke-virtual {p2, p3, p4, p1, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVideo(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_c9

    .line 76
    :cond_96
    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v5, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    iget v6, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const/4 v7, 0x1

    iget v8, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    move-object v4, p3

    invoke-virtual/range {v3 .. v8}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V

    goto :goto_c9

    :cond_a4
    if-eqz p1, :cond_c9

    if-eqz p3, :cond_c9

    .line 78
    iget-object p2, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_c9

    .line 79
    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    invoke-virtual {p3, p1}, Lcom/gen5w/launcher/render/AssetResolver;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    .line 80
    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_c9

    .line 81
    new-instance p1, Landroid/graphics/BitmapShader;

    iget-object p2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    sget-object p3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object p4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, p2, p3, p4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmapShader:Landroid/graphics/BitmapShader;

    .line 85
    :cond_c9
    :goto_c9
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerEnabled:Z

    if-nez p1, :cond_d5

    iget-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowEnabled:Z

    if-nez p1, :cond_d5

    iget-object p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_d8

    .line 86
    :cond_d5
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->setWillNotDraw(Z)V

    .line 88
    :cond_d8
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator()V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 174
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getWidth()I

    move-result v0

    .line 175
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-lez v0, :cond_c7

    if-lez v1, :cond_c7

    .line 176
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_c7

    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_c7

    int-to-float v4, v0

    .line 177
    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float v5, v4, v5

    int-to-float v6, v1

    iget-object v7, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float v7, v6, v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 178
    iget-object v7, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v5

    .line 179
    iget-object v8, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float v8, v8, v5

    sub-float v9, v4, v7

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v9, v9, v10

    sub-float v11, v6, v8

    mul-float v11, v11, v10

    .line 182
    iget-object v12, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    invoke-virtual {v12, v3, v3, v4, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 183
    iget v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    cmpl-float v4, v4, v10

    if-lez v4, :cond_86

    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmapShader:Landroid/graphics/BitmapShader;

    if-eqz v4, :cond_86

    .line 184
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5, v5}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 185
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v9, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 186
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmapShader:Landroid/graphics/BitmapShader;

    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v5}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 187
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bmpPaint:Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmapShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 188
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    iget v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget v6, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget-object v7, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 189
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_a6

    .line 191
    :cond_86
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgDstRect:Landroid/graphics/Rect;

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-float/2addr v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-float/2addr v11, v8

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/Rect;->set(IIII)V

    .line 192
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bgDstRect:Landroid/graphics/Rect;

    iget-object v6, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v2, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 194
    :goto_a6
    iget v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    if-lez v4, :cond_c7

    .line 195
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 196
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->dimAlpha:I

    shl-int/lit8 v5, v5, 0x18

    const v6, 0x60b12

    or-int/2addr v5, v6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 197
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    iget v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget v6, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget-object v7, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 201
    :cond_c7
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    if-lez v0, :cond_171

    if-gtz v1, :cond_d0

    goto/16 :goto_171

    .line 206
    :cond_d0
    iget-boolean v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerEnabled:Z

    if-eqz v4, :cond_11f

    .line 207
    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    int-to-float v5, v0

    int-to-float v6, v1

    invoke-virtual {v4, v3, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    neg-int v4, v0

    int-to-float v4, v4

    const v7, 0x3ecccccd    # 0.4f

    mul-float v4, v4, v7

    const v7, 0x3fe66666    # 1.8f

    mul-float v5, v5, v7

    .line 208
    iget v7, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->phase:F

    mul-float v5, v5, v7

    add-float/2addr v4, v5

    .line 209
    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerMatrix:Landroid/graphics/Matrix;

    const v7, 0x3f333333    # 0.7f

    mul-float v6, v6, v7

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v5, v7, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 210
    iget-object v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v4, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 211
    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerShader:Landroid/graphics/LinearGradient;

    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3, v4}, Landroid/graphics/LinearGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 212
    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->shimmerShader:Landroid/graphics/LinearGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 213
    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget v5, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget-object v6, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 214
    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->fxPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 216
    :cond_11f
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowEnabled:Z

    if-eqz v2, :cond_170

    .line 217
    iget-object v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    int-to-float v0, v0

    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v0, v3

    int-to-float v1, v1

    sub-float/2addr v1, v3

    invoke-virtual {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    const v0, 0x3eb33333    # 0.35f

    const v1, 0x3f266666    # 0.65f

    .line 218
    iget v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->phase:F

    float-to-double v2, v2

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double v2, v2, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double v2, v2, v4

    add-double/2addr v2, v4

    double-to-float v2, v2

    mul-float v2, v2, v1

    add-float/2addr v2, v0

    const/high16 v0, 0x42f00000    # 120.0f

    mul-float v2, v2, v0

    .line 219
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 220
    iget-object v1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowColor:I

    const v3, 0xffffff

    and-int/2addr v2, v3

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 221
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cardRect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget v2, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->cornerRadiusPx:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_170
    return-void

    :cond_171
    :goto_171
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 1

    .line 125
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 126
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 131
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->stopAnimator()V

    .line 132
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 2

    .line 119
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    if-nez p1, :cond_13

    .line 120
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_13

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->getVisibility()I

    move-result p1

    if-nez p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator(Z)V

    return-void
.end method

.method public setDynamicGlowColor(I)V
    .registers 3

    .line 110
    iget v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowColor:I

    if-ne v0, p1, :cond_5

    return-void

    .line 113
    :cond_5
    iput p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->glowColor:I

    .line 114
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->invalidate()V

    return-void
.end method

.method public setExternalPaused(Z)V
    .registers 3

    .line 92
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 95
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->externalPaused:Z

    .line 96
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    if-eqz v0, :cond_10

    .line 97
    iget-object v0, p0, Lcom/gen5w/launcher/render/InteractiveCardFrame;->animLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setExternalPaused(Z)V

    .line 99
    :cond_10
    invoke-direct {p0}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->syncAnimator()V

    return-void
.end method
