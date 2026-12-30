.class final Lcom/gen5w/launcher/render/PageLoop;
.super Ljava/lang/Object;
.source "PageLoop.java"


# static fields
.field private static final RINGS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap",
            "<",
            "Lcom/gen5w/launcher/render/HorizontalPagerView;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 14
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/PageLoop;->RINGS:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static flick(Lcom/gen5w/launcher/render/HorizontalPagerView;F)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 36
    invoke-static {p0}, Lcom/gen5w/launcher/render/PageLoop;->is(Lcom/gen5w/launcher/render/HorizontalPagerView;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 42
    :goto_8
    return v2

    .line 37
    :cond_9
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v0

    mul-int v4, v3, v5

    sub-int v6, v0, v4

    .line 38
    if-lez v6, :cond_3d

    move v0, v1

    .line 39
    :goto_1c
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v7, 0x43c80000    # 400.0f

    cmpl-float v4, v4, v7

    if-lez v4, :cond_43

    move v4, v1

    .line 40
    :goto_27
    if-eqz v4, :cond_49

    const/4 v4, 0x0

    cmpg-float v4, p1, v4

    if-gez v4, :cond_45

    move v5, v1

    :goto_2f
    if-lez v0, :cond_47

    move v4, v1

    :goto_32
    if-ne v5, v4, :cond_35

    move v2, v1

    .line 41
    :cond_35
    :goto_35
    if-eqz v2, :cond_59

    add-int/2addr v0, v3

    :goto_38
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/PageLoop;->settle(Lcom/gen5w/launcher/render/HorizontalPagerView;I)V

    move v2, v1

    .line 42
    goto :goto_8

    .line 38
    :cond_3d
    if-gez v6, :cond_41

    const/4 v0, -0x1

    goto :goto_1c

    :cond_41
    move v0, v2

    goto :goto_1c

    :cond_43
    move v4, v2

    .line 39
    goto :goto_27

    :cond_45
    move v5, v2

    .line 40
    goto :goto_2f

    :cond_47
    move v4, v2

    goto :goto_32

    :cond_49
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-float v4, v4

    int-to-float v5, v5

    const v6, 0x3e19999a    # 0.15f

    mul-float/2addr v5, v6

    cmpl-float v4, v4, v5

    if-lez v4, :cond_35

    move v2, v1

    goto :goto_35

    :cond_59
    move v0, v3

    .line 41
    goto :goto_38
.end method

.method private static is(Lcom/gen5w/launcher/render/HorizontalPagerView;)Z
    .registers 3

    .prologue
    .line 24
    sget-object v0, Lcom/gen5w/launcher/render/PageLoop;->RINGS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v0

    if-lez v0, :cond_17

    const/4 v0, 0x1

    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method static limit(Lcom/gen5w/launcher/render/HorizontalPagerView;II)I
    .registers 6

    .prologue
    .line 29
    invoke-static {p0}, Lcom/gen5w/launcher/render/PageLoop;->is(Lcom/gen5w/launcher/render/HorizontalPagerView;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 31
    :goto_f
    return v0

    .line 30
    :cond_10
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v1

    mul-int/2addr v1, v0

    .line 31
    sub-int v2, v1, v0

    add-int/2addr v0, v1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_f
.end method

.method static on(Lcom/gen5w/launcher/render/HorizontalPagerView;)V
    .registers 3

    .prologue
    .line 20
    sget-object v0, Lcom/gen5w/launcher/render/PageLoop;->RINGS:Ljava/util/WeakHashMap;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    return-void
.end method

.method static place(Lcom/gen5w/launcher/render/HorizontalPagerView;)V
    .registers 7

    .prologue
    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/render/PageLoop;->is(Lcom/gen5w/launcher/render/HorizontalPagerView;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 65
    :cond_6
    return-void

    .line 58
    :cond_7
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v0

    int-to-double v0, v0

    int-to-double v4, v3

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v1, v0

    .line 59
    const/4 v0, 0x0

    move v2, v0

    :goto_19
    const/4 v0, 0x2

    if-ge v2, v0, :cond_6

    .line 60
    and-int/lit8 v0, v1, 0x1

    if-ne v0, v2, :cond_38

    move v0, v1

    .line 61
    :goto_21
    sub-int/2addr v0, v2

    int-to-float v0, v0

    int-to-float v4, v3

    mul-float/2addr v0, v4

    .line 62
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 63
    invoke-virtual {v4}, Landroid/view/View;->getTranslationX()F

    move-result v5

    cmpl-float v5, v5, v0

    if-eqz v5, :cond_34

    invoke-virtual {v4, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 59
    :cond_34
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_19

    .line 60
    :cond_38
    add-int/lit8 v0, v1, 0x1

    goto :goto_21
.end method

.method static second(Lcom/gen5w/launcher/render/HorizontalPagerView;)F
    .registers 4

    .prologue
    .line 69
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v0

    .line 70
    if-lez v0, :cond_d

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildCount()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_18

    :cond_d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v0

    if-lez v0, :cond_15

    const/4 v0, 0x0

    .line 71
    :goto_14
    return v0

    .line 70
    :cond_15
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_14

    .line 71
    :cond_18
    int-to-float v1, v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTranslationX()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    int-to-float v0, v0

    div-float v0, v1, v0

    goto :goto_14
.end method

.method static settle(Lcom/gen5w/launcher/render/HorizontalPagerView;I)V
    .registers 6

    .prologue
    .line 47
    invoke-static {p0}, Lcom/gen5w/launcher/render/PageLoop;->is(Lcom/gen5w/launcher/render/HorizontalPagerView;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 48
    and-int/lit8 v0, p1, 0x1

    .line 49
    if-eq v0, p1, :cond_1a

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getScrollX()I

    move-result v1

    sub-int v2, v0, p1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getWidth()I

    move-result v3

    mul-int/2addr v2, v3

    add-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->scrollTo(II)V

    :cond_1a
    move p1, v0

    .line 52
    :cond_1b
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    .line 53
    return-void
.end method
