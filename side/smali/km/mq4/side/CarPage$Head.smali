.class final Lkm/mq4/side/CarPage$Head;
.super Landroid/view/View;
.source "CarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/CarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Head"
.end annotation


# instance fields
.field private held:Z

.field private final m:Landroid/graphics/Matrix;

.field private final pic:Landroid/graphics/Paint;

.field private final pill:Landroid/graphics/RectF;

.field private final r:Landroid/graphics/RectF;

.field private final t:Landroid/graphics/Paint;

.field final synthetic this$0:Lkm/mq4/side/CarPage;


# direct methods
.method constructor <init>(Lkm/mq4/side/CarPage;Landroid/content/Context;)V
    .registers 8

    .prologue
    .line 137
    iput-object p1, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    .line 138
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 132
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Head;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    .line 133
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Head;->r:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, 0x42a00000    # 80.0f

    const/high16 v3, 0x43120000    # 146.0f

    const/high16 v4, 0x42de0000    # 111.0f

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    .line 134
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/CarPage$Head;->m:Landroid/graphics/Matrix;

    .line 139
    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_41

    const-string v0, "banner.png"

    invoke-static {p2, v0}, Lkm/mq4/side/DialPage;->picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    # setter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 140
    :cond_41
    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_59

    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->pic:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/BitmapShader;

    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 141
    :cond_59
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const/high16 v8, 0x41780000    # 15.5f

    const v7, -0x70504

    const/high16 v6, 0x41b80000    # 23.0f

    const/high16 v4, 0x41800000    # 16.0f

    const/high16 v5, 0x40000000    # 2.0f

    .line 168
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44200000    # 640.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44340000    # 720.0f

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 169
    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_25

    .line 206
    :goto_24
    return-void

    .line 170
    :cond_25
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 171
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44200000    # 640.0f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    div-float/2addr v1, v5

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x44340000    # 720.0f

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    div-float/2addr v2, v5

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 172
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    .line 173
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x441c0000    # 624.0f

    const/high16 v2, 0x42f40000    # 122.0f

    invoke-virtual {v0, v4, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 174
    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_178

    .line 175
    const/high16 v0, 0x44180000    # 608.0f

    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x42d40000    # 106.0f

    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 176
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->m:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 177
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->m:Landroid/graphics/Matrix;

    const/high16 v2, 0x42d40000    # 106.0f

    # getter for: Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;
    invoke-static {}, Lkm/mq4/side/CarPage;->access$200()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    sub-float v0, v2, v0

    div-float/2addr v0, v5

    add-float/2addr v0, v4

    invoke-virtual {v1, v4, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 178
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->pic:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->m:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 180
    :goto_92
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v2, 0x41a00000    # 20.0f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 181
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 182
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 183
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 184
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    const v1, -0x362e27

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 185
    const-string v0, "2022 SORENTO HEV"

    const/high16 v1, 0x42100000    # 36.0f

    const/high16 v2, 0x42280000    # 42.0f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 186
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {v0, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 187
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 188
    const-string v0, "\uc3d8\ub80c\ud1a0 \ud558\uc774\ube0c\ub9ac\ub4dc"

    const/high16 v1, 0x42100000    # 36.0f

    const/high16 v2, 0x428a0000    # 69.0f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 189
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lkm/mq4/side/CarPage$Head;->held:Z

    if-eqz v0, :cond_182

    const v0, 0x66ffffff

    :goto_e3
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 190
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 191
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # invokes: Lkm/mq4/side/CarPage;->winter()Z
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$300(Lkm/mq4/side/CarPage;)Z

    move-result v1

    .line 192
    if-eqz v1, :cond_187

    const-string v0, "seat"

    :goto_f7
    const/high16 v2, 0x42540000    # 53.0f

    const/high16 v3, 0x42bf0000    # 95.5f

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p1, v0, v2, v3, v4}, Lkm/mq4/side/KmIcons;->night(Landroid/graphics/Canvas;Ljava/lang/String;FFF)V

    .line 193
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 194
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 195
    if-eqz v1, :cond_18b

    const-string v0, "\uaca8\uc6b8 \ubc30\uce58"

    :goto_110
    const/high16 v1, 0x42880000    # 68.0f

    const/high16 v2, 0x42ca0000    # 101.0f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 196
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->noteUntil:J
    invoke-static {v2}, Lkm/mq4/side/CarPage;->access$500(Lkm/mq4/side/CarPage;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_173

    .line 197
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    const/high16 v1, 0x41980000    # 19.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 198
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->note:Ljava/lang/String;
    invoke-static {v1}, Lkm/mq4/side/CarPage;->access$600(Lkm/mq4/side/CarPage;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    div-float/2addr v0, v5

    const/high16 v1, 0x41c00000    # 24.0f

    add-float/2addr v0, v1

    .line 199
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x43a00000    # 320.0f

    sub-float/2addr v2, v0

    const v3, 0x44218000    # 646.0f

    const/high16 v4, 0x43a00000    # 320.0f

    add-float/2addr v4, v0

    const/high16 v5, 0x442d0000    # 692.0f

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 200
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    const v2, -0xfe1dad3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 201
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 202
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 203
    iget-object v1, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->note:Ljava/lang/String;
    invoke-static {v1}, Lkm/mq4/side/CarPage;->access$600(Lkm/mq4/side/CarPage;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x43ac0000    # 344.0f

    sub-float v0, v2, v0

    const/high16 v2, 0x44290000    # 676.0f

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->t:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 205
    :cond_173
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_24

    .line 179
    :cond_178
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->pic:Landroid/graphics/Paint;

    const v1, -0xeae7e4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    goto/16 :goto_92

    .line 189
    :cond_182
    const v0, 0x2effffff

    goto/16 :goto_e3

    .line 192
    :cond_187
    const-string v0, "ac"

    goto/16 :goto_f7

    .line 195
    :cond_18b
    const-string v0, "\uc5ec\ub984 \ubc30\uce58"

    goto :goto_110
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .prologue
    const/high16 v5, 0x44200000    # 640.0f

    const/high16 v8, 0x41600000    # 14.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 144
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v5

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x44340000    # 720.0f

    div-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v5, v0

    sub-float/2addr v4, v5

    div-float/2addr v4, v7

    sub-float/2addr v3, v4

    div-float/2addr v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x44340000    # 720.0f

    mul-float/2addr v6, v0

    sub-float/2addr v5, v6

    div-float/2addr v5, v7

    sub-float/2addr v4, v5

    div-float v0, v4, v0

    .line 145
    iget-object v4, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v8

    cmpl-float v4, v3, v4

    if-lez v4, :cond_6e

    iget-object v4, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    const/high16 v5, 0x41c00000    # 24.0f

    add-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gez v3, :cond_6e

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41b00000    # 22.0f

    sub-float/2addr v3, v4

    cmpl-float v3, v0, v3

    if-lez v3, :cond_6e

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->pill:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v3, v8

    cmpg-float v0, v0, v3

    if-gez v0, :cond_6e

    move v0, v1

    .line 146
    :goto_62
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    packed-switch v3, :pswitch_data_be

    .line 163
    :goto_69
    :pswitch_69
    invoke-virtual {p0}, Lkm/mq4/side/CarPage$Head;->invalidate()V

    move v2, v1

    .line 164
    :cond_6d
    return v2

    :cond_6e
    move v0, v2

    .line 145
    goto :goto_62

    .line 148
    :pswitch_70
    if-eqz v0, :cond_6d

    .line 149
    iput-boolean v1, p0, Lkm/mq4/side/CarPage$Head;->held:Z

    goto :goto_69

    .line 152
    :pswitch_75
    iget-boolean v3, p0, Lkm/mq4/side/CarPage$Head;->held:Z

    if-eqz v3, :cond_b8

    if-eqz v0, :cond_b8

    .line 153
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # invokes: Lkm/mq4/side/CarPage;->prefs()Landroid/content/SharedPreferences;
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$000(Lkm/mq4/side/CarPage;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "season"

    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # invokes: Lkm/mq4/side/CarPage;->winter()Z
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$300(Lkm/mq4/side/CarPage;)Z

    move-result v0

    if-eqz v0, :cond_b5

    const-string v0, "summer"

    :goto_91
    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 154
    iget-object v0, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;
    invoke-static {v0}, Lkm/mq4/side/CarPage;->access$400(Lkm/mq4/side/CarPage;)Lkm/mq4/side/Deck;

    move-result-object v0

    invoke-virtual {v0, v2, v1}, Lkm/mq4/side/Deck;->go(IZ)V

    move v0, v2

    .line 155
    :goto_a2
    const/4 v3, 0x2

    if-ge v0, v3, :cond_b8

    iget-object v3, p0, Lkm/mq4/side/CarPage$Head;->this$0:Lkm/mq4/side/CarPage;

    # getter for: Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;
    invoke-static {v3}, Lkm/mq4/side/CarPage;->access$400(Lkm/mq4/side/CarPage;)Lkm/mq4/side/Deck;

    move-result-object v3

    invoke-virtual {v3, v0}, Lkm/mq4/side/Deck;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a2

    .line 153
    :cond_b5
    const-string v0, "winter"

    goto :goto_91

    .line 157
    :cond_b8
    iput-boolean v2, p0, Lkm/mq4/side/CarPage$Head;->held:Z

    goto :goto_69

    .line 160
    :pswitch_bb
    iput-boolean v2, p0, Lkm/mq4/side/CarPage$Head;->held:Z

    goto :goto_69

    .line 146
    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_70
        :pswitch_75
        :pswitch_69
        :pswitch_bb
    .end packed-switch
.end method
