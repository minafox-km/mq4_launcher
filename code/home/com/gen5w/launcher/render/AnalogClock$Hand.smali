.class final Lcom/gen5w/launcher/render/AnalogClock$Hand;
.super Ljava/lang/Object;
.source "AnalogClock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/AnalogClock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Hand"
.end annotation


# instance fields
.field final all:Landroid/graphics/Path;

.field final dark:I

.field final left:Landroid/graphics/Path;

.field final light:I

.field final right:Landroid/graphics/Path;


# direct methods
.method constructor <init>([FII)V
    .registers 9

    .prologue
    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 175
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->left:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->right:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    .line 180
    iput p2, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->light:I

    .line 181
    iput p3, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->dark:I

    .line 182
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->left:Landroid/graphics/Path;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v0, p1, v1}, Lcom/gen5w/launcher/render/AnalogClock$Hand;->half(Landroid/graphics/Path;[FF)V

    .line 183
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->right:Landroid/graphics/Path;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, p1, v1}, Lcom/gen5w/launcher/render/AnalogClock$Hand;->half(Landroid/graphics/Path;[FF)V

    .line 184
    array-length v1, p1

    .line 185
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    const/4 v2, 0x0

    aget v2, p1, v2

    neg-float v2, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    neg-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 186
    const/4 v0, 0x2

    :goto_39
    if-ge v0, v1, :cond_4b

    iget-object v2, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    aget v3, p1, v0

    neg-float v3, v3

    add-int/lit8 v4, v0, 0x1

    aget v4, p1, v4

    neg-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_39

    .line 187
    :cond_4b
    add-int/lit8 v0, v1, -0x2

    :goto_4d
    if-ltz v0, :cond_5e

    iget-object v1, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    aget v2, p1, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    neg-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, -0x2

    goto :goto_4d

    .line 188
    :cond_5e
    iget-object v0, p0, Lcom/gen5w/launcher/render/AnalogClock$Hand;->all:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 189
    return-void
.end method

.method private static half(Landroid/graphics/Path;[FF)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 192
    const/4 v0, 0x1

    aget v0, p1, v0

    neg-float v0, v0

    invoke-virtual {p0, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 193
    const/4 v0, 0x0

    :goto_9
    array-length v1, p1

    if-ge v0, v1, :cond_1a

    aget v1, p1, v0

    mul-float/2addr v1, p2

    add-int/lit8 v2, v0, 0x1

    aget v2, p1, v2

    neg-float v2, v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_9

    .line 194
    :cond_1a
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget v0, p1, v0

    neg-float v0, v0

    invoke-virtual {p0, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 195
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 196
    return-void
.end method
