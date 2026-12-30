.class final Lkm/mq4/side/Pill;
.super Ljava/lang/Object;
.source "Pill.java"


# static fields
.field private static final ARC:Landroid/graphics/RectF;

.field private static final FM:Landroid/graphics/Paint$FontMetrics;

.field private static gPill:Landroid/graphics/Paint;

.field private static gPillText:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 10
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lkm/mq4/side/Pill;->ARC:Landroid/graphics/RectF;

    .line 11
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    sput-object v0, Lkm/mq4/side/Pill;->FM:Landroid/graphics/Paint$FontMetrics;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static pill(Landroid/graphics/Canvas;Ljava/lang/String;FFFIIZF)V
    .registers 18

    .prologue
    .line 32
    invoke-static {p4}, Lkm/mq4/side/Pill;->pillPaint(F)V

    .line 33
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 34
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 35
    if-eqz p7, :cond_8d

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr v0, p4

    .line 36
    :goto_14
    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p4

    const/high16 v3, 0x3fe00000    # 1.75f

    mul-float/2addr v3, p4

    .line 37
    add-float/2addr v1, v0

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v2

    add-float/2addr v1, v4

    .line 38
    sget-object v4, Lkm/mq4/side/Pill;->ARC:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v1, v5

    sub-float v5, p2, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float v6, v3, v6

    sub-float v6, p3, v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float v7, v1, v7

    add-float/2addr v7, p2

    const/high16 v8, 0x40000000    # 2.0f

    div-float v8, v3, v8

    add-float/2addr v8, p3

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 39
    sget-object v4, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    invoke-virtual {v4, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 40
    sget-object v4, Lkm/mq4/side/Pill;->ARC:Landroid/graphics/RectF;

    const/high16 v5, 0x40000000    # 2.0f

    div-float v5, v3, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    sget-object v6, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    invoke-virtual {p0, v4, v5, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 41
    sget-object v3, Lkm/mq4/side/Pill;->FM:Landroid/graphics/Paint$FontMetrics;

    sget-object v4, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 42
    iget v4, v3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, p3, v3

    .line 43
    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float v1, p2, v1

    add-float/2addr v1, v2

    .line 44
    if-eqz p7, :cond_8f

    .line 45
    sget-object v2, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    invoke-virtual {v2, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v2, p4

    add-float/2addr v2, v1

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v4, p4

    sget-object v5, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, p3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 47
    add-float/2addr v0, v1

    .line 49
    :goto_79
    sget-object v1, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 50
    sget-object v1, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 51
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 52
    return-void

    .line 35
    :cond_8d
    const/4 v0, 0x0

    goto :goto_14

    :cond_8f
    move v0, v1

    goto :goto_79
.end method

.method private static pillPaint(F)V
    .registers 3

    .prologue
    const/4 v1, 0x1

    .line 17
    sget-object v0, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    if-nez v0, :cond_1a

    .line 18
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/Pill;->gPill:Landroid/graphics/Paint;

    .line 19
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    .line 20
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 22
    :cond_1a
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 23
    return-void
.end method

.method static pillWidth(Ljava/lang/String;F)F
    .registers 4

    .prologue
    .line 27
    invoke-static {p1}, Lkm/mq4/side/Pill;->pillPaint(F)V

    .line 28
    sget-object v0, Lkm/mq4/side/Pill;->gPillText:Landroid/graphics/Paint;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x40200000    # 2.5f

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    return v0
.end method
