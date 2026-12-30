.class final Lcom/gen5w/launcher/render/KmText$Arrows;
.super Landroid/text/style/ReplacementSpan;
.source "KmText.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Arrows"
.end annotation


# instance fields
.field private final q:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/KmText;)V
    .registers 3

    .prologue
    .line 22
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    .line 20
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    .line 22
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .registers 16

    .prologue
    .line 29
    invoke-virtual {p9}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    int-to-float v1, p7

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    .line 30
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 31
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    const v3, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 33
    invoke-virtual {p9}, Landroid/graphics/Paint;->getColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 35
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v0

    sub-float v4, v1, v4

    invoke-virtual {v3, p5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 36
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v4, v0

    add-float/2addr v4, p5

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v5, v0

    sub-float v5, v1, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 37
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3f1eb852    # 0.62f

    mul-float/2addr v4, v0

    add-float/2addr v4, p5

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v5, v0

    sub-float v5, v1, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 38
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3f59999a    # 0.85f

    mul-float/2addr v4, v0

    add-float/2addr v4, p5

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v5, v0

    add-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 39
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v0

    add-float/2addr v4, v1

    invoke-virtual {v3, p5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 40
    iget-object v3, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    const v4, 0x3e6b851f    # 0.23f

    mul-float/2addr v4, v0

    add-float/2addr v4, p5

    const v5, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v5

    add-float/2addr v0, v1

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmText$Arrows;->q:Landroid/graphics/Path;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 42
    return-void
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .registers 8

    .prologue
    .line 25
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method
