.class final Lkm/mq4/side/DialPage$Clock$Hand;
.super Ljava/lang/Object;
.source "DialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/DialPage$Clock;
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
    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 232
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->left:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->right:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    .line 236
    iput p2, p0, Lkm/mq4/side/DialPage$Clock$Hand;->light:I

    .line 237
    iput p3, p0, Lkm/mq4/side/DialPage$Clock$Hand;->dark:I

    .line 238
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->left:Landroid/graphics/Path;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v0, p1, v1}, Lkm/mq4/side/DialPage$Clock$Hand;->half(Landroid/graphics/Path;[FF)V

    .line 239
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->right:Landroid/graphics/Path;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, p1, v1}, Lkm/mq4/side/DialPage$Clock$Hand;->half(Landroid/graphics/Path;[FF)V

    .line 240
    array-length v1, p1

    .line 241
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    const/4 v2, 0x0

    aget v2, p1, v2

    neg-float v2, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    neg-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 242
    const/4 v0, 0x2

    :goto_39
    if-ge v0, v1, :cond_4b

    iget-object v2, p0, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    aget v3, p1, v0

    neg-float v3, v3

    add-int/lit8 v4, v0, 0x1

    aget v4, p1, v4

    neg-float v4, v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_39

    .line 243
    :cond_4b
    add-int/lit8 v0, v1, -0x2

    :goto_4d
    if-ltz v0, :cond_5e

    iget-object v1, p0, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    aget v2, p1, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    neg-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, -0x2

    goto :goto_4d

    .line 244
    :cond_5e
    iget-object v0, p0, Lkm/mq4/side/DialPage$Clock$Hand;->all:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 245
    return-void
.end method

.method private static half(Landroid/graphics/Path;[FF)V
    .registers 7

    .prologue
    const/4 v3, 0x0

    .line 248
    const/4 v0, 0x1

    aget v0, p1, v0

    neg-float v0, v0

    invoke-virtual {p0, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    .line 249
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

    .line 250
    :cond_1a
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    aget v0, p1, v0

    neg-float v0, v0

    invoke-virtual {p0, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 251
    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    .line 252
    return-void
.end method
