.class final Lcom/gen5w/launcher/render/Glass$GlassDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "Glass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/Glass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GlassDrawable"
.end annotation


# static fields
.field private static final BAR:I = 0xa3

.field private static final CARD:I = 0xa1

.field private static final TILE:I = 0xa2


# instance fields
.field private final day:Z

.field private final edge:Landroid/graphics/Paint;

.field private final film:Landroid/graphics/Paint;

.field private final glass:Landroid/graphics/Paint;

.field private final kind:I

.field private lit:Z

.field private final loc:[I

.field private final m:Landroid/graphics/Matrix;

.field private final original:Landroid/graphics/drawable/Drawable;

.field private rad:F

.field private final radius:F

.field private final rf:Landroid/graphics/RectF;

.field private final sh:Landroid/graphics/Rect;

.field private final shade:Landroid/graphics/Paint;

.field private shaderFor:Landroid/graphics/Bitmap;

.field private shadow:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;FI)V
    .registers 9

    .prologue
    const v1, 0x12ffffff

    const/4 v4, 0x2

    const/4 v3, 0x1

    .line 238
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 225
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    .line 226
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->glass:Landroid/graphics/Paint;

    .line 227
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->film:Landroid/graphics/Paint;

    .line 228
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    .line 229
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shade:Landroid/graphics/Paint;

    .line 230
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->m:Landroid/graphics/Matrix;

    .line 231
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    .line 232
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->sh:Landroid/graphics/Rect;

    .line 233
    new-array v0, v4, [I

    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->loc:[I

    .line 239
    iput-object p1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->original:Landroid/graphics/drawable/Drawable;

    .line 240
    iput p2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->radius:F

    .line 241
    iput p3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->kind:I

    .line 242
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 243
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 244
    const/16 v0, 0xa2

    if-ne p3, v0, :cond_7b

    .line 245
    iget-object v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->film:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v0, :cond_75

    const v0, 0xe0f172a

    :goto_65
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    iget-object v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v0, :cond_79

    const v0, 0xf0f172a

    :goto_71
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 254
    :goto_74
    return-void

    .line 245
    :cond_75
    const v0, 0x13ffffff

    goto :goto_65

    :cond_79
    move v0, v1

    .line 246
    goto :goto_71

    .line 247
    :cond_7b
    const/16 v0, 0xa3

    if-ne p3, v0, :cond_9c

    .line 248
    iget-object v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->film:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v0, :cond_98

    const v0, -0x26000001

    :goto_88
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 249
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    iget-boolean v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v2, :cond_94

    const v1, 0x140f172a

    :cond_94
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_74

    .line 248
    :cond_98
    const v0, -0x57faf9f7

    goto :goto_88

    .line 251
    :cond_9c
    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->film:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v0, :cond_b5

    const v0, -0x27000001

    :goto_a5
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 252
    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    if-eqz v0, :cond_b9

    const v0, -0x4c000001

    :goto_b1
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_74

    .line 251
    :cond_b5
    const v0, 0x14ffffff

    goto :goto_a5

    .line 252
    :cond_b9
    const v0, 0x1cffffff

    goto :goto_b1
.end method

.method private static clipOff(Ljava/lang/Object;)Z
    .registers 4

    .prologue
    .line 316
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1a

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    # getter for: Lcom/gen5w/launcher/render/Glass;->UNCLIPPED:Ljava/util/WeakHashMap;
    invoke-static {}, Lcom/gen5w/launcher/render/Glass;->access$500()Ljava/util/WeakHashMap;

    move-result-object v1

    check-cast p0, Landroid/view/View;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p0, v2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    :goto_19
    return v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method private edgeFill()Landroid/graphics/Paint;
    .registers 3

    .prologue
    .line 311
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 312
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    return-object v0
.end method

.method private host()Landroid/view/View;
    .registers 3

    .prologue
    .line 257
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    .line 258
    :goto_4
    instance-of v1, v0, Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_f

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object v0

    goto :goto_4

    .line 259
    :cond_f
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_16

    check-cast v0, Landroid/view/View;

    :goto_15
    return-object v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    const/4 v1, 0x0

    const/4 v10, 0x0

    const/high16 v9, 0x40800000    # 4.0f

    const/high16 v8, 0x3f400000    # 0.75f

    .line 269
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 270
    invoke-virtual {v4}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 301
    :goto_10
    return-void

    .line 271
    :cond_11
    iget v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->kind:I

    const/16 v2, 0xa2

    if-eq v0, v2, :cond_af

    .line 272
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->host()Landroid/view/View;

    move-result-object v2

    .line 273
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shadow:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_56

    if-eqz v2, :cond_56

    .line 274
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 275
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_34

    invoke-static {v0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->clipOff(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 276
    :cond_34
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->sh:Landroid/graphics/Rect;

    iget v3, v4, Landroid/graphics/Rect;->left:I

    add-int/lit8 v3, v3, -0x28

    iget v5, v4, Landroid/graphics/Rect;->top:I

    add-int/lit8 v5, v5, -0x28

    add-int/lit8 v5, v5, 0xc

    iget v6, v4, Landroid/graphics/Rect;->right:I

    add-int/lit8 v6, v6, 0x28

    iget v7, v4, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v7, v7, 0x28

    add-int/lit8 v7, v7, 0xc

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    .line 277
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shadow:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->sh:Landroid/graphics/Rect;

    iget-object v5, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shade:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 279
    :cond_56
    if-eqz v2, :cond_e2

    invoke-static {v2}, Lcom/gen5w/launcher/render/Glass;->blurredFor(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 280
    :goto_5c
    if-eqz v0, :cond_af

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_af

    .line 281
    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shaderFor:Landroid/graphics/Bitmap;

    if-eq v1, v0, :cond_78

    .line 282
    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->glass:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v5, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 283
    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shaderFor:Landroid/graphics/Bitmap;

    .line 285
    :cond_78
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->loc:[I

    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v9, v9}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 287
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->m:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->loc:[I

    aget v1, v1, v10

    neg-int v1, v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->loc:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    neg-int v2, v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 288
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->glass:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 289
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    invoke-virtual {v0, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 290
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    iget v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->glass:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 293
    :cond_af
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    invoke-virtual {v0, v4}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 294
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->lit:Z

    if-nez v0, :cond_c3

    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    iget v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->film:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 295
    :cond_c3
    iget v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->kind:I

    const/16 v1, 0xa3

    if-ne v0, v1, :cond_e5

    .line 296
    iget v0, v4, Landroid/graphics/Rect;->left:I

    int-to-float v1, v0

    iget v0, v4, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    iget v0, v4, Landroid/graphics/Rect;->right:I

    int-to-float v3, v0

    iget v0, v4, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/high16 v4, 0x3fc00000    # 1.5f

    add-float/2addr v4, v0

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edgeFill()Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_10

    :cond_e2
    move-object v0, v1

    .line 279
    goto/16 :goto_5c

    .line 299
    :cond_e5
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    invoke-virtual {v0, v8, v8}, Landroid/graphics/RectF;->inset(FF)V

    .line 300
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    sub-float/2addr v1, v8

    iget v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    sub-float/2addr v2, v8

    iget-object v3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto/16 :goto_10
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 321
    const/4 v0, -0x3

    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
    .registers 3

    .prologue
    .line 322
    iget-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->original:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z

    move-result v0

    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
    .registers 6

    .prologue
    .line 263
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 266
    :goto_6
    return-void

    .line 264
    :cond_7
    iget v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->radius:F

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    .line 265
    iget v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->kind:I

    const/16 v1, 0xa1

    if-ne v0, v1, :cond_38

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->rad:F

    iget-boolean v3, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->day:Z

    # invokes: Lcom/gen5w/launcher/render/Glass;->shadowFor(IIFZ)Landroid/graphics/Bitmap;
    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/Glass;->access$400(IIFZ)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_35
    iput-object v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->shadow:Landroid/graphics/Bitmap;

    goto :goto_6

    :cond_38
    const/4 v0, 0x0

    goto :goto_35
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 319
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 320
    return-void
.end method

.method setLit(Z)V
    .registers 3

    .prologue
    .line 305
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->lit:Z

    if-ne v0, p1, :cond_5

    .line 308
    :goto_4
    return-void

    .line 306
    :cond_5
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->lit:Z

    .line 307
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->invalidateSelf()V

    goto :goto_4
.end method
