.class final Lcom/gen5w/launcher/render/FrontPage$Face;
.super Lcom/gen5w/launcher/render/FrontPage$Part;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/FrontPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Face"
.end annotation


# instance fields
.field private icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

.field private final path:Landroid/graphics/Path;

.field final synthetic this$0:Lcom/gen5w/launcher/render/FrontPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 344
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->FACE:[F
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$800()[F

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/gen5w/launcher/render/FrontPage$Part;-><init>(Lcom/gen5w/launcher/render/FrontPage;Landroid/content/Context;[F)V

    .line 341
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->path:Landroid/graphics/Path;

    .line 344
    return-void
.end method


# virtual methods
.method paint(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    .line 347
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$900()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 348
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x43570000    # 215.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 349
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 350
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1100(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x42a00000    # 80.0f

    const/high16 v2, 0x438d0000    # 282.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 351
    const/high16 v0, 0x42a00000    # 80.0f

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->time:Ljava/lang/String;
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$1100(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v0, v1

    .line 352
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->half:Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$1200(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    const/high16 v1, 0x41880000    # 17.0f

    add-float v3, v0, v1

    const v4, 0x438c8000    # 281.0f

    const/high16 v5, 0x41e80000    # 29.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 353
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->hello:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1300(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x442a0000    # 680.0f

    const/high16 v4, 0x431c0000    # 156.0f

    const/high16 v5, 0x42140000    # 37.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->soft()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 354
    const-string v2, "\uc548\uc804\uc6b4\uc804 \ud558\uc138\uc694"

    const/high16 v3, 0x442a0000    # 680.0f

    const/high16 v4, 0x43570000    # 215.0f

    const/high16 v5, 0x42340000    # 45.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 355
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->date:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1500(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x442a0000    # 680.0f

    const v4, 0x43888000    # 273.0f

    const/high16 v5, 0x42040000    # 33.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->soft()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 356
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 357
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-eqz v0, :cond_f9

    const v0, 0x182130

    move v6, v0

    .line 358
    :goto_af
    iget-object v8, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v1, 0x42a80000    # 84.0f

    const/4 v2, 0x0

    const v3, 0x4492a000    # 1173.0f

    const/4 v4, 0x0

    const/4 v5, 0x3

    new-array v5, v5, [I

    const/4 v7, 0x0

    const/high16 v9, 0x57000000

    or-int/2addr v9, v6

    aput v9, v5, v7

    const/4 v7, 0x1

    const/high16 v9, 0x38000000

    or-int/2addr v9, v6

    aput v9, v5, v7

    const/4 v7, 0x2

    aput v6, v5, v7

    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_1dc

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 359
    const/high16 v1, 0x42a80000    # 84.0f

    const v2, 0x43a08000    # 321.0f

    const v3, 0x4492a000    # 1173.0f

    const/high16 v4, 0x43a10000    # 322.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 360
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 362
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->sky()Z
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1600(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v0

    if-nez v0, :cond_fe

    .line 381
    :goto_f8
    return-void

    .line 357
    :cond_f9
    const v0, 0xffffff

    move v6, v0

    goto :goto_af

    .line 363
    :cond_fe
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->held:I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1700(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_114

    const/high16 v2, 0x44430000    # 780.0f

    const/high16 v3, 0x43bb0000    # 374.0f

    const/high16 v4, 0x44910000    # 1160.0f

    const/high16 v5, 0x44140000    # 592.0f

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/gen5w/launcher/render/FrontPage$Face;->plate(Landroid/graphics/Canvas;FFFF)V

    .line 364
    :cond_114
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 365
    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 366
    const/4 v1, 0x6

    if-lt v0, v1, :cond_125

    const/16 v1, 0x13

    if-lt v0, v1, :cond_1d9

    :cond_125
    const/4 v0, 0x1

    .line 367
    :goto_126
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->kind:I
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$1800(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v1

    if-eqz v1, :cond_169

    .line 368
    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    if-eqz v1, :cond_144

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    iget v1, v1, Lcom/gen5w/launcher/render/KmWeather$Icon;->kind:I

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->kind:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$1800(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v2

    if-ne v1, v2, :cond_144

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    iget-boolean v1, v1, Lcom/gen5w/launcher/render/KmWeather$Icon;->night:Z

    if-eq v1, v0, :cond_164

    .line 369
    :cond_144
    new-instance v1, Lcom/gen5w/launcher/render/KmWeather$Icon;

    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->kind:I
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$1800(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->day:Z
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$700(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v3

    invoke-direct {v1, v2, v0, v3}, Lcom/gen5w/launcher/render/KmWeather$Icon;-><init>(IZZ)V

    iput-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    .line 370
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    const/16 v1, 0x318

    const/16 v2, 0x1b4

    const/16 v3, 0x374

    const/16 v4, 0x210

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/KmWeather$Icon;->setBounds(IIII)V

    .line 372
    :cond_164
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->icon:Lcom/gen5w/launcher/render/KmWeather$Icon;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/KmWeather$Icon;->draw(Landroid/graphics/Canvas;)V

    .line 374
    :cond_169
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 375
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->digits:Landroid/graphics/Typeface;
    invoke-static {}, Lcom/gen5w/launcher/render/FrontPage;->access$900()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 376
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x42ac0000    # 86.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 377
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->ink()I
    invoke-static {v1}, Lcom/gen5w/launcher/render/FrontPage;->access$1000(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 378
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->temp:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1900(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2d

    const/16 v2, 0x2212

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const v1, 0x44644000    # 913.0f

    const v2, 0x43eb8000    # 471.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 379
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->sky1:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$2000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x44650000    # 916.0f

    const v4, 0x4402c000    # 523.0f

    const/high16 v5, 0x42040000    # 33.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->soft()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$1400(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    .line 380
    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->sky2:Ljava/lang/String;
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$2100(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x44650000    # 916.0f

    const/high16 v4, 0x440d0000    # 564.0f

    const/high16 v5, 0x41d00000    # 26.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$Face;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # invokes: Lcom/gen5w/launcher/render/FrontPage;->dim()I
    invoke-static {v0}, Lcom/gen5w/launcher/render/FrontPage;->access$2200(Lcom/gen5w/launcher/render/FrontPage;)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v8}, Lcom/gen5w/launcher/render/FrontPage$Face;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZF)F

    goto/16 :goto_f8

    .line 366
    :cond_1d9
    const/4 v0, 0x0

    goto/16 :goto_126

    .line 358
    :array_1dc
    .array-data 4
        0x0
        0x3f1eb852    # 0.62f
        0x3f800000    # 1.0f
    .end array-data
.end method
