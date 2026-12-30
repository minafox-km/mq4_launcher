.class final Lkm/mq4/side/CarPage$Tiles;
.super Landroid/view/View;
.source "CarPage.java"

# interfaces
.implements Lkm/mq4/side/CarFeed$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/CarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Tiles"
.end annotation


# instance fields
.field private held:I

.field private final p:Landroid/graphics/Paint;

.field private final page:I

.field private final r:Landroid/graphics/RectF;

.field private final t:Landroid/graphics/Paint;

.field final synthetic this$0:Lkm/mq4/side/CarPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage;Landroid/content/Context;I)V
    .registers 6

    .prologue
    const/4 v1, 0x1

    .line 217
    iput-object p1, p0, Lkm/mq4/side/CarPage$Tiles;->this$0:Lkm/mq4/side/CarPage;

    .line 218
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 213
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    .line 214
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    .line 215
    const/4 v0, -0x1

    iput v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    .line 219
    iput p3, p0, Lkm/mq4/side/CarPage$Tiles;->page:I

    .line 220
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 221
    return-void
.end method

.method private at(Landroid/view/MotionEvent;)I
    .registers 8

    .prologue
    const/high16 v4, 0x44340000    # 720.0f

    const/high16 v3, 0x44200000    # 640.0f

    const/high16 v5, 0x40000000    # 2.0f

    .line 254
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v5

    sub-float/2addr v1, v2

    div-float/2addr v1, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    div-float/2addr v3, v5

    sub-float/2addr v2, v3

    div-float/2addr v2, v0

    .line 255
    const/4 v0, 0x0

    :goto_33
    const/16 v3, 0x8

    if-ge v0, v3, :cond_46

    .line 256
    invoke-direct {p0, v0}, Lkm/mq4/side/CarPage$Tiles;->rect(I)V

    .line 257
    iget-object v3, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v3, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_43

    .line 259
    :goto_42
    return v0

    .line 255
    :cond_43
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 259
    :cond_46
    const/4 v0, -0x1

    goto :goto_42
.end method

.method private rect(I)V
    .registers 7

    .prologue
    .line 249
    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_1b

    const/high16 v0, 0x41800000    # 16.0f

    :goto_6
    const/high16 v1, 0x43060000    # 134.0f

    div-int/lit8 v2, p1, 0x2

    int-to-float v2, v2

    const/high16 v3, 0x430c0000    # 140.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 250
    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x43950000    # 298.0f

    add-float/2addr v3, v0

    const/high16 v4, 0x43000000    # 128.0f

    add-float/2addr v4, v1

    invoke-virtual {v2, v0, v1, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 251
    return-void

    .line 249
    :cond_1b
    const/high16 v0, 0x43a30000    # 326.0f

    goto :goto_6
.end method

.method private tap(Lkm/mq4/side/CarPage$Tile;)V
    .registers 10

    .prologue
    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 282
    iget v4, p1, Lkm/mq4/side/CarPage$Tile;->level:I

    .line 283
    iget v0, p1, Lkm/mq4/side/CarPage$Tile;->kind:I

    if-ne v0, v2, :cond_44

    if-gtz v4, :cond_41

    iget-object v0, p1, Lkm/mq4/side/CarPage$Tile;->key:Ljava/lang/String;

    const-string v3, "rear"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3f

    move v0, v1

    :goto_15
    iput v0, p1, Lkm/mq4/side/CarPage$Tile;->level:I

    .line 284
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget v0, p1, Lkm/mq4/side/CarPage$Tile;->kind:I

    if-ne v0, v2, :cond_50

    const-wide/16 v2, 0x2bc

    :goto_21
    add-long/2addr v2, v6

    iput-wide v2, p1, Lkm/mq4/side/CarPage$Tile;->keepUntil:J

    .line 285
    iget v0, p1, Lkm/mq4/side/CarPage$Tile;->kind:I

    if-ne v0, v1, :cond_32

    new-instance v0, Lkm/mq4/side/CarPage$Tiles$1;

    invoke-direct {v0, p0, p1}, Lkm/mq4/side/CarPage$Tiles$1;-><init>(Lkm/mq4/side/CarPage$Tiles;Lkm/mq4/side/CarPage$Tile;)V

    const-wide/16 v2, 0x384

    invoke-virtual {p0, v0, v2, v3}, Lkm/mq4/side/CarPage$Tiles;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 288
    :cond_32
    # getter for: Lkm/mq4/side/CarPage;->SEND:Ljava/util/concurrent/ExecutorService;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$900()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lkm/mq4/side/CarPage$Tiles$2;

    invoke-direct {v1, p0, p1, v4}, Lkm/mq4/side/CarPage$Tiles$2;-><init>(Lkm/mq4/side/CarPage$Tiles;Lkm/mq4/side/CarPage$Tile;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 303
    return-void

    .line 283
    :cond_3f
    const/4 v0, 0x3

    goto :goto_15

    :cond_41
    add-int/lit8 v0, v4, -0x1

    goto :goto_15

    :cond_44
    iget v0, p1, Lkm/mq4/side/CarPage$Tile;->kind:I

    if-nez v0, :cond_4e

    if-lez v4, :cond_4c

    const/4 v0, 0x0

    goto :goto_15

    :cond_4c
    move v0, v2

    goto :goto_15

    :cond_4e
    move v0, v2

    goto :goto_15

    .line 284
    :cond_50
    const-wide/16 v2, 0x708

    goto :goto_21
.end method

.method private tile(I)Lkm/mq4/side/CarPage$Tile;
    .registers 5

    .prologue
    .line 224
    # getter for: Lkm/mq4/side/CarPage;->ALL:Ljava/util/Map;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$700()Ljava/util/Map;

    move-result-object v1

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->this$0:Lkm/mq4/side/CarPage;

    # invokes: Lkm/mq4/side/CarPage;->winter()Z
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$300(Lkm/mq4/side/CarPage;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "climate,ac,seat_heat_driver,seat_heat_passenger,seat_heat_rl,seat_heat_rr,wheel_heat,rear_defrost,door_lock,trunk,window_open,window_close,window_vent,recirc,seat_vent_driver,seat_vent_passenger"

    :goto_e
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lkm/mq4/side/CarPage$Tiles;->page:I

    mul-int/lit8 v2, v2, 0x8

    add-int/2addr v2, p1

    aget-object v0, v0, v2

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/CarPage$Tile;

    return-object v0

    :cond_22
    const-string v0, "climate,ac,seat_vent_driver,seat_vent_passenger,window_open,window_close,window_vent,recirc,door_lock,trunk,rear_defrost,wheel_heat,seat_heat_driver,seat_heat_passenger,seat_heat_rl,seat_heat_rr"

    goto :goto_e
.end method


# virtual methods
.method public changed()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 238
    move v2, v1

    move v3, v1

    .line 239
    :goto_3
    const/16 v0, 0x8

    if-ge v2, v0, :cond_1c

    .line 240
    invoke-direct {p0, v2}, Lkm/mq4/side/CarPage$Tiles;->tile(I)Lkm/mq4/side/CarPage$Tile;

    move-result-object v0

    .line 241
    iget v4, v0, Lkm/mq4/side/CarPage$Tile;->level:I

    .line 242
    invoke-static {v0}, Lkm/mq4/side/CarPage;->read(Lkm/mq4/side/CarPage$Tile;)V

    .line 243
    iget v0, v0, Lkm/mq4/side/CarPage$Tile;->level:I

    if-eq v4, v0, :cond_1a

    const/4 v0, 0x1

    :goto_15
    or-int/2addr v3, v0

    .line 239
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_3

    :cond_1a
    move v0, v1

    .line 243
    goto :goto_15

    .line 245
    :cond_1c
    if-eqz v3, :cond_21

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->invalidate()V

    .line 246
    :cond_21
    return-void
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 228
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 229
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lkm/mq4/side/CarFeed;->listen(Lkm/mq4/side/CarFeed$Listener;Z)V

    .line 230
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 233
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lkm/mq4/side/CarFeed;->listen(Lkm/mq4/side/CarFeed$Listener;Z)V

    .line 234
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 235
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    .line 306
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44200000    # 640.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44340000    # 720.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 307
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_1a

    .line 347
    :goto_19
    return-void

    .line 308
    :cond_1a
    invoke-static {}, Lkm/mq4/side/Theme;->isDay()Z

    move-result v9

    .line 309
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 310
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44200000    # 640.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44340000    # 720.0f

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 311
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 312
    const/4 v0, 0x0

    move v8, v0

    :goto_41
    const/16 v0, 0x8

    if-ge v8, v0, :cond_223

    .line 313
    invoke-direct {p0, v8}, Lkm/mq4/side/CarPage$Tiles;->tile(I)Lkm/mq4/side/CarPage$Tile;

    move-result-object v10

    .line 314
    iget v0, v10, Lkm/mq4/side/CarPage$Tile;->level:I

    if-lez v0, :cond_169

    const/4 v0, 0x1

    move v6, v0

    .line 315
    :goto_4f
    iget v0, v10, Lkm/mq4/side/CarPage$Tile;->tint:I

    const v1, -0x1d1710

    if-ne v0, v1, :cond_16d

    if-eqz v9, :cond_16d

    const v0, -0xe1dad3

    move v7, v0

    :goto_5c
    const v0, 0xffffff

    and-int v1, v7, v0

    .line 316
    invoke-direct {p0, v8}, Lkm/mq4/side/CarPage$Tiles;->rect(I)V

    .line 317
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 318
    iget v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    if-ne v0, v8, :cond_80

    const v0, 0x3f75c28f    # 0.96f

    const v2, 0x3f75c28f    # 0.96f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 319
    :cond_80
    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    if-eqz v6, :cond_172

    const/high16 v0, 0x33000000

    or-int/2addr v0, v1

    :goto_87
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x41a80000    # 21.0f

    const/high16 v3, 0x41a80000    # 21.0f

    iget-object v4, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 321
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 322
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 323
    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    if-eqz v6, :cond_17e

    const/high16 v0, -0x80000000

    or-int/2addr v0, v1

    :goto_aa
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 324
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x3f400000    # 0.75f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 325
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    const v1, 0x41a26666    # 20.3f

    const v2, 0x41a26666    # 20.3f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 326
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    const/high16 v1, -0x40c00000    # -0.75f

    const/high16 v2, -0x40c00000    # -0.75f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 327
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 328
    iget-object v1, v10, Lkm/mq4/side/CarPage$Tile;->icon:Ljava/lang/String;

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x422c0000    # 43.0f

    add-float/2addr v2, v0

    iget-object v0, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/high16 v4, 0x42280000    # 42.0f

    iget-boolean v5, v10, Lkm/mq4/side/CarPage$Tile;->mirror:Z

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkm/mq4/side/KmIcons;->draw(Landroid/graphics/Canvas;Ljava/lang/String;FFFZ)V

    .line 329
    iget v0, v10, Lkm/mq4/side/CarPage$Tile;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18a

    const/4 v0, 0x1

    .line 330
    :goto_f0
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 331
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 332
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    const/high16 v2, 0x41b80000    # 23.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 333
    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    if-eqz v9, :cond_18d

    const v1, -0xe1dad3

    :goto_10c
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 334
    iget-object v2, v10, Lkm/mq4/side/CarPage$Tile;->title:Ljava/lang/String;

    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x429e0000    # 79.0f

    add-float/2addr v3, v1

    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    if-eqz v0, :cond_192

    const/high16 v1, -0x40000000    # -2.0f

    :goto_122
    add-float/2addr v1, v4

    iget-object v4, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 335
    if-eqz v0, :cond_19f

    const/4 v1, 0x0

    move v2, v1

    :goto_12c
    const/4 v1, 0x3

    if-ge v2, v1, :cond_19f

    .line 336
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x429e0000    # 79.0f

    add-float/2addr v1, v3

    int-to-float v3, v2

    const/high16 v4, 0x41b80000    # 23.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v4, 0x41700000    # 15.0f

    add-float/2addr v4, v1

    .line 337
    iget-object v5, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    iget v1, v10, Lkm/mq4/side/CarPage$Tile;->level:I

    if-le v1, v2, :cond_195

    iget v1, v10, Lkm/mq4/side/CarPage$Tile;->tint:I

    :goto_14c
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v5, 0x41880000    # 17.0f

    add-float/2addr v5, v3

    const/high16 v11, 0x40b00000    # 5.5f

    add-float/2addr v11, v4

    invoke-direct {v1, v3, v4, v5, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    const v3, 0x402ccccd    # 2.7f

    const v4, 0x402ccccd    # 2.7f

    iget-object v5, p0, Lkm/mq4/side/CarPage$Tiles;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 335
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_12c

    .line 314
    :cond_169
    const/4 v0, 0x0

    move v6, v0

    goto/16 :goto_4f

    .line 315
    :cond_16d
    iget v0, v10, Lkm/mq4/side/CarPage$Tile;->tint:I

    move v7, v0

    goto/16 :goto_5c

    .line 319
    :cond_172
    if-eqz v9, :cond_179

    const v0, 0xe0f172a

    goto/16 :goto_87

    :cond_179
    const v0, 0x13ffffff

    goto/16 :goto_87

    .line 323
    :cond_17e
    if-eqz v9, :cond_185

    const v0, 0xf0f172a

    goto/16 :goto_aa

    :cond_185
    const v0, 0x12ffffff

    goto/16 :goto_aa

    .line 329
    :cond_18a
    const/4 v0, 0x0

    goto/16 :goto_f0

    .line 333
    :cond_18d
    const v1, -0x70504

    goto/16 :goto_10c

    .line 334
    :cond_192
    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_122

    .line 337
    :cond_195
    if-eqz v9, :cond_19b

    const v1, 0x241e252d

    goto :goto_14c

    :cond_19b
    const v1, 0x24ffffff

    goto :goto_14c

    .line 340
    :cond_19f
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 341
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 342
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    if-nez v6, :cond_1e5

    if-eqz v9, :cond_1e1

    const v7, -0x94897d

    :cond_1b6
    :goto_1b6
    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 343
    iget v1, v10, Lkm/mq4/side/CarPage$Tile;->level:I

    if-gez v1, :cond_201

    iget v1, v10, Lkm/mq4/side/CarPage$Tile;->kind:I

    const/4 v2, 0x2

    if-eq v1, v2, :cond_201

    const-string v0, "--"

    :goto_1c4
    iget-object v1, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41a00000    # 20.0f

    sub-float/2addr v1, v2

    iget-object v2, p0, Lkm/mq4/side/CarPage$Tiles;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/high16 v3, 0x40c00000    # 6.0f

    add-float/2addr v2, v3

    iget-object v3, p0, Lkm/mq4/side/CarPage$Tiles;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 344
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 312
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto/16 :goto_41

    .line 342
    :cond_1e1
    const v7, -0x63584d

    goto :goto_1b6

    :cond_1e5
    if-eqz v9, :cond_1b6

    iget v2, v10, Lkm/mq4/side/CarPage$Tile;->tint:I

    const v3, -0x46dc4

    if-ne v2, v3, :cond_1f2

    const v7, -0x6eabde

    goto :goto_1b6

    :cond_1f2
    iget v2, v10, Lkm/mq4/side/CarPage$Tile;->tint:I

    const v3, -0xc74208

    if-ne v2, v3, :cond_1fd

    const v7, -0xdf9271

    goto :goto_1b6

    :cond_1fd
    const v7, -0xe1dad3

    goto :goto_1b6

    .line 343
    :cond_201
    if-eqz v6, :cond_21b

    if-eqz v0, :cond_21b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, v10, Lkm/mq4/side/CarPage$Tile;->level:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\ub2e8"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1c4

    :cond_21b
    if-eqz v6, :cond_220

    iget-object v0, v10, Lkm/mq4/side/CarPage$Tile;->on:Ljava/lang/String;

    goto :goto_1c4

    :cond_220
    iget-object v0, v10, Lkm/mq4/side/CarPage$Tile;->off:Ljava/lang/String;

    goto :goto_1c4

    .line 346
    :cond_223
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_19
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .prologue
    const/4 v3, 0x1

    const/4 v2, -0x1

    .line 263
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_30

    .line 278
    :goto_9
    :pswitch_9
    return v3

    .line 265
    :pswitch_a
    invoke-direct {p0, p1}, Lkm/mq4/side/CarPage$Tiles;->at(Landroid/view/MotionEvent;)I

    move-result v0

    iput v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    .line 277
    :goto_10
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Tiles;->invalidate()V

    goto :goto_9

    .line 268
    :pswitch_14
    iget v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    if-ltz v0, :cond_29

    iget v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    invoke-direct {p0, p1}, Lkm/mq4/side/CarPage$Tiles;->at(Landroid/view/MotionEvent;)I

    move-result v1

    if-ne v0, v1, :cond_29

    iget v0, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    invoke-direct {p0, v0}, Lkm/mq4/side/CarPage$Tiles;->tile(I)Lkm/mq4/side/CarPage$Tile;

    move-result-object v0

    invoke-direct {p0, v0}, Lkm/mq4/side/CarPage$Tiles;->tap(Lkm/mq4/side/CarPage$Tile;)V

    .line 269
    :cond_29
    iput v2, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    goto :goto_10

    .line 272
    :pswitch_2c
    iput v2, p0, Lkm/mq4/side/CarPage$Tiles;->held:I

    goto :goto_10

    .line 263
    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_a
        :pswitch_14
        :pswitch_9
        :pswitch_2c
    .end packed-switch
.end method
