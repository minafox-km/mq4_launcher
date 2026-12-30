.class final Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;
.super Landroid/graphics/drawable/Drawable$ConstantState;
.source "MiniSvgDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/MiniSvgDrawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SvgConstantState"
.end annotation


# instance fields
.field final shapes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;",
            ">;"
        }
    .end annotation
.end field

.field final vbH:F

.field final vbW:F

.field final vbX:F

.field final vbY:F


# direct methods
.method constructor <init>(FFFFLjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFF",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/MiniSvgDrawable$ShapeCmd;",
            ">;)V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    .line 54
    iput p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbX:F

    .line 55
    iput p2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbY:F

    const/high16 p1, 0x3f800000    # 1.0f

    .line 56
    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbW:F

    .line 57
    invoke-static {p1, p4}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->vbH:F

    .line 58
    iput-object p5, p0, Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;->shapes:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getChangingConfigurations()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 63
    new-instance v0, Lcom/gen5w/launcher/render/MiniSvgDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/MiniSvgDrawable;-><init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;Lcom/gen5w/launcher/render/MiniSvgDrawable$1;)V

    return-object v0
.end method

.method public newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 68
    new-instance p1, Lcom/gen5w/launcher/render/MiniSvgDrawable;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/gen5w/launcher/render/MiniSvgDrawable;-><init>(Lcom/gen5w/launcher/render/MiniSvgDrawable$SvgConstantState;Lcom/gen5w/launcher/render/MiniSvgDrawable$1;)V

    return-object p1
.end method
