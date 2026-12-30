.class public final Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImageFileBinding"
.end annotation


# instance fields
.field current:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final radiusFrac:F

.field final view:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/ImageView;F)V
    .registers 5

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 132
    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->current:Ljava/lang/String;

    .line 135
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->key:Ljava/lang/String;

    .line 136
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    .line 137
    iput p3, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->radiusFrac:F

    return-void
.end method

.method private static rounded(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 9

    .line 167
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 169
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 170
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 171
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, p0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 172
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v3, p1, p1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    :try_end_38
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_38} :catch_39

    return-object v0

    :catch_39
    return-object p0
.end method


# virtual methods
.method apply(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 6

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->key:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->key:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->art(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->key:Ljava/lang/String;

    invoke-static {p1, v1, v0}, Lcom/gen5w/launcher/ipc/CarPlayFix;->show(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x0

    const/4 v1, 0x0

    if-nez p1, :cond_3b

    .line 145
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->current:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_27

    const-string p1, ""

    .line 146
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->current:Ljava/lang/String;

    .line 147
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 149
    :cond_27
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_35

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_35
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-static {v1}, Lcom/gen5w/launcher/render/ArtFit;->behind(Landroid/widget/ImageView;)V

    return-void

    .line 152
    :cond_3b
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->current:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_62

    .line 155
    :try_start_43
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_43 .. :try_end_47} :catch_48

    goto :goto_49

    :catch_48
    move-object p1, v1

    :goto_49
    if-nez p1, :cond_4c

    return-void

    .line 159
    :cond_4c
    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->current:Ljava/lang/String;

    .line 160
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    iget v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->radiusFrac:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_5f

    iget v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->radiusFrac:F

    iget-object v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-static {p1, v1, v3}, Lcom/gen5w/launcher/render/ArtFit;->round(Landroid/graphics/Bitmap;FLandroid/widget/ImageView;)Landroid/graphics/Bitmap;

    move-result-object p1

    :cond_5f
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 162
    :cond_62
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_6f

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_6f
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->view:Landroid/widget/ImageView;

    invoke-static {v1}, Lcom/gen5w/launcher/render/ArtFit;->behind(Landroid/widget/ImageView;)V

    return-void
.end method
