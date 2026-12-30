.class public final Lcom/gen5w/launcher/render/BackgroundHostView;
.super Landroid/widget/FrameLayout;
.source "BackgroundHostView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;
    }
.end annotation


# instance fields
.field private bitmap:Landroid/graphics/Bitmap;

.field private final mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

.field private final proceduralView:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

.field private final scrimOverlay:Landroid/view/View;

.field private spec:Lcom/gen5w/launcher/model/BackgroundSpec;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 32
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/BackgroundSpec;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    .line 33
    new-instance v0, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->proceduralView:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    .line 34
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    .line 35
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    .line 37
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->proceduralView:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/gen5w/launcher/render/BackgroundHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/gen5w/launcher/render/BackgroundHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/gen5w/launcher/render/BackgroundHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVisibility(I)V

    .line 42
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public setPaused(Z)V
    .registers 3

    .line 78
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->proceduralView:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->setPaused(Z)V

    .line 79
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setExternalPaused(Z)V

    return-void
.end method

.method public setSpec(Lcom/gen5w/launcher/model/BackgroundSpec;Lcom/gen5w/launcher/render/AssetResolver;)V
    .registers 11

    if-nez p1, :cond_7

    .line 46
    new-instance p1, Lcom/gen5w/launcher/model/BackgroundSpec;

    invoke-direct {p1}, Lcom/gen5w/launcher/model/BackgroundSpec;-><init>()V

    :cond_7
    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    if-eqz p2, :cond_24

    .line 47
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_24

    .line 48
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/gen5w/launcher/render/AssetResolver;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    .line 49
    :goto_25
    iput-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->bitmap:Landroid/graphics/Bitmap;

    .line 51
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->proceduralView:Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1}, Lcom/gen5w/launcher/render/BackgroundHostView$ProceduralBackdropView;->configure(Lcom/gen5w/launcher/model/BackgroundSpec;Landroid/graphics/Bitmap;)V

    const-string p1, "animated_frames"

    .line 53
    iget-object v0, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v0, v0, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_6d

    .line 54
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVisibility(I)V

    .line 55
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v4, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget v5, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->fps:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object v3, p2

    invoke-virtual/range {v2 .. v7}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V

    .line 56
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 57
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    ushr-int/lit8 p2, p2, 0x18

    if-lez p2, :cond_68

    const/4 v0, 0x0

    :cond_68
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_102

    :cond_6d
    const-string p1, "animated_gif"

    .line 58
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v2, v2, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 59
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVisibility(I)V

    .line 60
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->gifAsset:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8d

    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->gifAsset:Ljava/lang/String;

    goto :goto_91

    :cond_8d
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    .line 61
    :goto_91
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {v2, p2, p1, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGif(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;I)V

    .line 62
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 63
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    ushr-int/lit8 p2, p2, 0x18

    if-lez p2, :cond_aa

    const/4 v0, 0x0

    :cond_aa
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_102

    :cond_ae
    const-string p1, "video"

    .line 64
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v2, v2, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f3

    .line 65
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVisibility(I)V

    .line 66
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->videoAsset:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ce

    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->videoAsset:Ljava/lang/String;

    goto :goto_d2

    :cond_ce
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->framesDir:Ljava/lang/String;

    .line 67
    :goto_d2
    iget-object v2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v3, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/BackgroundSpec;->bitmapAsset:Ljava/lang/String;

    invoke-virtual {v2, p2, p1, v3, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVideo(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;Ljava/lang/String;I)V

    .line 68
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 69
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->spec:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget p2, p2, Lcom/gen5w/launcher/model/BackgroundSpec;->dimColor:I

    ushr-int/lit8 p2, p2, 0x18

    if-lez p2, :cond_ef

    const/4 v0, 0x0

    :cond_ef
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_102

    .line 71
    :cond_f3
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->clear()V

    .line 72
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->mediaLayer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setVisibility(I)V

    .line 73
    iget-object p1, p0, Lcom/gen5w/launcher/render/BackgroundHostView;->scrimOverlay:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_102
    return-void
.end method
