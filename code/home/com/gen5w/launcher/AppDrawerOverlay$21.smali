.class Lcom/gen5w/launcher/AppDrawerOverlay$21;
.super Landroid/graphics/drawable/Drawable;
.source "AppDrawerOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;->makeMonogramFallback(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final bg:Landroid/graphics/Paint;

.field private final border:Landroid/graphics/Paint;

.field private final fg:Landroid/graphics/Paint;

.field final synthetic val$highlight:Z

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .registers 3

    .line 876
    iput-boolean p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->val$highlight:Z

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 877
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->bg:Landroid/graphics/Paint;

    .line 878
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->border:Landroid/graphics/Paint;

    .line 879
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    .line 882
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->bg:Landroid/graphics/Paint;

    iget-boolean p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->val$highlight:Z

    if-eqz p2, :cond_27

    const p2, -0xf18b70

    goto :goto_2a

    :cond_27
    const p2, -0xe2b128

    :goto_2a
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 883
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->border:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 884
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->border:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 885
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->border:Landroid/graphics/Paint;

    iget-boolean p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->val$highlight:Z

    if-eqz p2, :cond_45

    const p2, -0xc74208

    goto :goto_48

    :cond_45
    const p2, -0x9f5a06

    :goto_48
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 886
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 887
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 888
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 893
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay$21;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 894
    invoke-virtual {v0, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 895
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v1, v1, v2

    .line 896
    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->bg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 897
    iget-object v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->border:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 898
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    const v3, 0x3ed70a3d    # 0.42f

    mul-float v2, v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 899
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 900
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget v3, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v3, v3, v1

    sub-float/2addr v2, v3

    .line 901
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->val$text:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    .line 906
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->bg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 907
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 912
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;->fg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method
