.class final Lcom/gen5w/launcher/render/BatteryBar;
.super Landroid/view/View;
.source "BatteryBar.java"


# static fields
.field private static final ALL:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/BatteryBar;",
            ">;"
        }
    .end annotation
.end field

.field static final CELLS:I = 0x8

.field private static final GAP:F = 6.0f

.field private static volatile level:I


# instance fields
.field private final accent:I

.field private final p:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 13
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/BatteryBar;->ALL:Lcom/gen5w/launcher/render/Live;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .prologue
    .line 21
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->p:Landroid/graphics/Paint;

    .line 17
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->r:Landroid/graphics/RectF;

    .line 22
    const/high16 v0, -0x1000000

    or-int/2addr v0, p2

    iput v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->accent:I

    .line 23
    sget-object v0, Lcom/gen5w/launcher/render/BatteryBar;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 24
    return-void
.end method

.method static parse(Ljava/lang/String;)I
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 28
    const/4 v1, 0x0

    const/16 v2, 0x8

    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_17} :catch_19

    move-result v0

    .line 30
    :goto_18
    return v0

    .line 29
    :catch_19
    move-exception v1

    goto :goto_18
.end method

.method static update(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 36
    invoke-static {p0}, Lcom/gen5w/launcher/render/BatteryBar;->parse(Ljava/lang/String;)I

    move-result v0

    .line 37
    sget v1, Lcom/gen5w/launcher/render/BatteryBar;->level:I

    if-ne v0, v1, :cond_9

    .line 40
    :cond_8
    return-void

    .line 38
    :cond_9
    sput v0, Lcom/gen5w/launcher/render/BatteryBar;->level:I

    .line 39
    sget-object v0, Lcom/gen5w/launcher/render/BatteryBar;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/BatteryBar;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/BatteryBar;->postInvalidate()V

    goto :goto_15
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    const/high16 v8, 0x40000000    # 2.0f

    .line 43
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BatteryBar;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/BatteryBar;->getHeight()I

    move-result v2

    .line 44
    if-lez v0, :cond_e

    if-gtz v2, :cond_f

    .line 52
    :cond_e
    return-void

    .line 45
    :cond_f
    int-to-float v0, v0

    const/high16 v1, 0x42280000    # 42.0f

    sub-float/2addr v0, v1

    const/high16 v1, 0x41000000    # 8.0f

    div-float v3, v0, v1

    .line 46
    const/4 v0, 0x0

    move v1, v0

    :goto_19
    const/16 v0, 0x8

    if-ge v1, v0, :cond_e

    .line 47
    int-to-float v0, v1

    const/high16 v4, 0x40c00000    # 6.0f

    add-float/2addr v4, v3

    mul-float/2addr v4, v0

    .line 48
    iget-object v5, p0, Lcom/gen5w/launcher/render/BatteryBar;->p:Landroid/graphics/Paint;

    sget v0, Lcom/gen5w/launcher/render/BatteryBar;->level:I

    if-ge v1, v0, :cond_45

    iget v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->accent:I

    :goto_2a
    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 49
    iget-object v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->r:Landroid/graphics/RectF;

    const/4 v5, 0x0

    add-float v6, v4, v3

    int-to-float v7, v2

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 50
    iget-object v0, p0, Lcom/gen5w/launcher/render/BatteryBar;->r:Landroid/graphics/RectF;

    int-to-float v4, v2

    div-float/2addr v4, v8

    int-to-float v5, v2

    div-float/2addr v5, v8

    iget-object v6, p0, Lcom/gen5w/launcher/render/BatteryBar;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 46
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_19

    .line 48
    :cond_45
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_4f

    const v0, 0x241e252d

    goto :goto_2a

    :cond_4f
    const v0, 0x24ffffff

    goto :goto_2a
.end method
