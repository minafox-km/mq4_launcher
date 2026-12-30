.class final Lcom/gen5w/launcher/render/FrontPage$Music;
.super Lcom/gen5w/launcher/render/FrontPage$Part;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FrontPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Music"
.end annotation


# instance fields
.field private final m:Landroid/graphics/Matrix;

.field private final path:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/gen5w/launcher/render/FrontPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 388
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->CARD:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2300()[F

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/gen5w/launcher/render/FrontPage$Part;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;[F)V

    .line 385
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    .line 386
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->m:Landroid/graphics/Matrix;

    .line 388
    return-void
.end method

.method private art(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    const/4 v11, 0x0

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v9, 0x40000000    # 2.0f

    .line 409
    const/high16 v1, 0x42cc0000    # 102.0f

    const/high16 v2, 0x43bb0000    # 374.0f

    const/high16 v4, 0x43570000    # 215.0f

    .line 410
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 411
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_81

    .line 412
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    add-float v3, v1, v4

    add-float v5, v2, v4

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 413
    iget-object v8, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    add-float v3, v1, v4

    add-float/2addr v4, v2

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v5}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v5

    if-eqz v5, :cond_75

    const v5, -0x16110c

    :goto_35
    iget-object v6, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v6}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v6

    if-eqz v6, :cond_79

    const v6, -0x342a20

    :goto_40
    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 414
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 415
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 416
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const v3, 0x400ccccd    # 2.2f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_7d

    const v4, -0x837560

    :goto_6e
    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/gen5w/launcher/render/Playing;->note(Landroid/graphics/Canvas;FFFILandroid/graphics/Paint;)V

    .line 429
    :goto_74
    return-void

    .line 413
    :cond_75
    const v5, -0xd4ccc2

    goto :goto_35

    :cond_79
    const v6, -0xe8e3dc

    goto :goto_40

    .line 416
    :cond_7d
    const v4, -0x80735f

    goto :goto_6e

    .line 419
    :cond_81
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v4, v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v4, v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v5}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v0

    .line 420
    iget-object v6, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    sub-float v7, v4, v3

    div-float/2addr v7, v9

    add-float/2addr v7, v1

    sub-float v8, v4, v5

    div-float/2addr v8, v9

    add-float/2addr v8, v2

    add-float/2addr v3, v4

    div-float/2addr v3, v9

    add-float/2addr v1, v3

    add-float v3, v4, v5

    div-float/2addr v3, v9

    add-float/2addr v2, v3

    invoke-virtual {v6, v7, v8, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 421
    new-instance v1, Landroid/graphics/BitmapShader;

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->cover:Landroid/graphics/Bitmap;
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$200(Lcom/gen5w/launcher/render/FrontPage;)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 422
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->m:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 423
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->m:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 424
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->m:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 425
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 426
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 427
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 428
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto/16 :goto_74
.end method

.method private knob(Landroid/graphics/Canvas;I)V
    .registers 13

    .prologue
    const/high16 v4, 0x40e00000    # 7.0f

    const/high16 v9, 0x40400000    # 3.0f

    const/4 v1, 0x1

    const/high16 v8, 0x41400000    # 12.0f

    const/high16 v5, 0x41300000    # 11.0f

    .line 432
    # getter for: Lcom/gen5w/launcher/render/FrontPage;->KNOB:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$2500()[F

    move-result-object v0

    aget v6, v0, p2

    const v7, 0x440c8000    # 562.0f

    .line 433
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 434
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->held:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1700(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v0

    add-int/lit8 v2, p2, 0x1

    if-ne v0, v2, :cond_7e

    move v0, v1

    .line 435
    :goto_24
    if-eq p2, v1, :cond_28

    if-eqz v0, :cond_41

    .line 436
    :cond_28
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v3

    if-eqz v3, :cond_84

    if-eqz v0, :cond_80

    const v0, 0x33182130

    :goto_37
    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 437
    const/high16 v0, 0x420c0000    # 35.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v7, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 439
    :cond_41
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 440
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 441
    if-ne p2, v1, :cond_bc

    .line 442
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/Playing;->playing:Z

    if-eqz v0, :cond_8e

    .line 443
    const/high16 v0, 0x41180000    # 9.5f

    sub-float v1, v6, v0

    sub-float v2, v7, v8

    sub-float v3, v6, v9

    add-float v4, v7, v8

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 444
    add-float v1, v6, v9

    sub-float v2, v7, v8

    const/high16 v0, 0x41180000    # 9.5f

    add-float v3, v6, v0

    add-float v4, v7, v8

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 455
    :goto_7d
    return-void

    .line 434
    :cond_7e
    const/4 v0, 0x0

    goto :goto_24

    .line 436
    :cond_80
    const v0, 0x1f182130

    goto :goto_37

    :cond_84
    if-eqz v0, :cond_8a

    const v0, 0x4dffffff    # 5.3687088E8f

    goto :goto_37

    :cond_8a
    const v0, 0x29ffffff

    goto :goto_37

    .line 447
    :cond_8e
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40f00000    # 7.5f

    sub-float v1, v6, v1

    const/high16 v2, 0x41500000    # 13.0f

    sub-float v2, v7, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41480000    # 12.5f

    add-float/2addr v1, v6

    invoke-virtual {v0, v1, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v1, 0x40f00000    # 7.5f

    sub-float v1, v6, v1

    const/high16 v2, 0x41500000    # 13.0f

    add-float/2addr v2, v7

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 453
    :goto_af
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 454
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_7d

    .line 449
    :cond_bc
    if-nez p2, :cond_102

    const/high16 v0, -0x40800000    # -1.0f

    .line 450
    :goto_c0
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    sub-float v2, v6, v2

    sub-float v3, v7, v5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v0

    add-float/2addr v2, v6

    invoke-virtual {v1, v2, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->path:Landroid/graphics/Path;

    const/high16 v2, 0x41200000    # 10.0f

    mul-float/2addr v2, v0

    sub-float v2, v6, v2

    add-float v3, v7, v5

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 451
    mul-float v1, v4, v0

    add-float/2addr v1, v6

    const/high16 v2, 0x41280000    # 10.5f

    mul-float/2addr v2, v0

    add-float/2addr v2, v6

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v2, v7, v5

    mul-float v3, v4, v0

    add-float/2addr v3, v6

    const/high16 v4, 0x41280000    # 10.5f

    mul-float/2addr v0, v4

    add-float/2addr v0, v6

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v4, v7, v5

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_af

    .line 449
    :cond_102
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_c0
.end method


# virtual methods
.method paint(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    .line 391
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v2, 0x43b00000    # 352.0f

    const v3, 0x44388000    # 738.0f

    const v4, 0x44194000    # 613.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 392
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_c9

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->held:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1700(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_c4

    const v0, -0x4c000001

    :goto_25
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 393
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41980000    # 19.0f

    const/high16 v2, 0x41980000    # 19.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 394
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 395
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    const v1, 0x3fb33333    # 1.4f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 396
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_dc

    const v0, 0x24182130

    :goto_4f
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 397
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41980000    # 19.0f

    const/high16 v2, 0x41980000    # 19.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 398
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/FrontPage$Music;->art(Landroid/graphics/Canvas;)V

    .line 399
    const v3, 0x43aa8000    # 341.0f

    const/high16 v8, 0x43bc0000    # 376.0f

    .line 400
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Playing;->sourceName()Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x43c40000    # 392.0f

    const/high16 v5, 0x41a80000    # 21.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->accent:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$2400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Music;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 401
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-object v0, v0, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_e1

    const/4 v0, 0x1

    .line 402
    :goto_8e
    if-eqz v0, :cond_e3

    const-string v2, "\uc7ac\uc0dd \uc911\uc778 \uace1\uc774 \uc5c6\uc5b4\uc694"

    :goto_92
    const/high16 v4, 0x43d90000    # 434.0f

    const/high16 v5, 0x42080000    # 34.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Music;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 403
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-object v2, v0, Lcom/gen5w/launcher/render/Playing;->artist:Ljava/lang/String;

    const/high16 v4, 0x43ec0000    # 472.0f

    const/high16 v5, 0x41c00000    # 24.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->soft()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Music;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 404
    const/4 v0, 0x0

    :goto_bb
    const/4 v1, 0x3

    if-ge v0, v1, :cond_ec

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/FrontPage$Music;->knob(Landroid/graphics/Canvas;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_bb

    .line 392
    :cond_c4
    const v0, -0x7f000001

    goto/16 :goto_25

    :cond_c9
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->held:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1700(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_d7

    const v0, 0x24ffffff

    goto/16 :goto_25

    :cond_d7
    const v0, 0x14ffffff

    goto/16 :goto_25

    .line 396
    :cond_dc
    const v0, 0x21ffffff

    goto/16 :goto_4f

    .line 401
    :cond_e1
    const/4 v0, 0x0

    goto :goto_8e

    .line 402
    :cond_e3
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Music;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->now:Lcom/gen5w/launcher/render/Playing;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$100(Lcom/gen5w/launcher/render/FrontPage;)Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    iget-object v2, v0, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    goto :goto_92

    .line 405
    :cond_ec
    return-void
.end method
