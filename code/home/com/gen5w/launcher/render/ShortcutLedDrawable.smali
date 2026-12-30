.class final Lcom/gen5w/launcher/render/ShortcutLedDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ShortcutLedDrawable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;
    }
.end annotation


# instance fields
.field private badge:Landroid/widget/TextView;

.field private bars:Landroid/view/View;

.field private final borderPx:F

.field private final color:I

.field private final fill:Landroid/graphics/Paint;

.field private frame:Landroid/view/View;

.field final key:Ljava/lang/String;

.field private level:I

.field private final leveled:Z

.field private final radius:F

.field private final stroke:Landroid/graphics/Paint;

.field private final tmp:Landroid/graphics/RectF;

.field private final under:Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;

.field private final unit:F


# direct methods
.method constructor <init>(Ljava/lang/String;FFI)V
    .registers 9

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 37
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 30
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->fill:Landroid/graphics/Paint;

    .line 31
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->stroke:Landroid/graphics/Paint;

    .line 32
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->tmp:Landroid/graphics/RectF;

    .line 33
    new-instance v2, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;-><init>(Lcom/gen5w/launcher/render/ShortcutLedDrawable;Lcom/gen5w/launcher/render/ShortcutLedDrawable$1;)V

    iput-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->under:Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;

    .line 34
    iput v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    .line 38
    iput-object p1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->key:Ljava/lang/String;

    .line 39
    const-string v2, "seat_heat."

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_36

    const-string v2, "seat_vent."

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_37

    :cond_36
    move v0, v1

    :cond_37
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->leveled:Z

    .line 40
    iput p2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F

    .line 41
    iput p3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    .line 42
    const/high16 v0, -0x1000000

    or-int/2addr v0, p4

    iput v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->color:I

    .line 43
    const/high16 v0, 0x3f800000    # 1.0f

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->borderPx:F

    .line 44
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->stroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 45
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->stroke:Landroid/graphics/Paint;

    iget v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->borderPx:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 46
    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)V
    .registers 1

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->lightCard()V

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)I
    .registers 2

    .prologue
    .line 25
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    return v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)I
    .registers 2

    .prologue
    .line 25
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->color:I

    return v0
.end method

.method static synthetic access$400(IZ)I
    .registers 3

    .prologue
    .line 25
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bright(IZ)I

    move-result v0

    return v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/ShortcutLedDrawable;)F
    .registers 2

    .prologue
    .line 25
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F

    return v0
.end method

.method static attach(Landroid/widget/FrameLayout;Landroid/graphics/drawable/Drawable;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    const/4 v4, 0x0

    .line 50
    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 51
    instance-of v0, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    if-nez v0, :cond_a

    .line 67
    :cond_9
    :goto_9
    return-void

    .line 52
    :cond_a
    check-cast p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    .line 53
    iput-object p0, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->frame:Landroid/view/View;

    .line 54
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_45

    invoke-virtual {p0, v4}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 55
    :goto_18
    invoke-static {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->findBadge(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    .line 56
    iget-object v2, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    if-eqz v2, :cond_34

    .line 57
    iget-object v2, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 58
    iget-object v1, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    const/high16 v2, 0x41700000    # 15.0f

    iget v3, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v2, v3

    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 59
    invoke-direct {p1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->colourBadge()V

    .line 61
    :cond_34
    if-eqz v0, :cond_9

    .line 64
    iget-object v1, p1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->under:Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 65
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_9

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-direct {p1, v0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->oneRow(Landroid/widget/LinearLayout;)V

    goto :goto_9

    :cond_45
    move-object v0, v1

    .line 54
    goto :goto_18
.end method

.method private static bright(IZ)I
    .registers 6

    .prologue
    const/16 v3, 0xff

    .line 157
    if-nez p1, :cond_5

    .line 161
    :goto_4
    return p0

    .line 158
    :cond_5
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x11

    div-int/lit8 v0, v0, 0xa

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 159
    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v1, v1, 0x11

    div-int/lit8 v1, v1, 0xa

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 160
    and-int/lit16 v2, p0, 0xff

    mul-int/lit8 v2, v2, 0x11

    div-int/lit8 v2, v2, 0xa

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 161
    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    or-int p0, v0, v2

    goto :goto_4
.end method

.method private colourBadge()V
    .registers 3

    .prologue
    .line 135
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    if-lez v0, :cond_10

    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->color:I

    :goto_c
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    :cond_f
    return-void

    .line 135
    :cond_10
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_1a

    const v0, -0x94897d

    goto :goto_c

    :cond_1a
    const v0, -0x63584d

    goto :goto_c
.end method

.method private static findBadge(Landroid/view/View;)Landroid/widget/TextView;
    .registers 4

    .prologue
    const/4 v0, 0x0

    .line 123
    instance-of v1, p0, Landroid/widget/TextView;

    if-eqz v1, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_e

    check-cast p0, Landroid/widget/TextView;

    .line 131
    :goto_d
    return-object p0

    :cond_e
    move-object p0, v0

    .line 123
    goto :goto_d

    .line 124
    :cond_10
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_2c

    .line 125
    check-cast p0, Landroid/view/ViewGroup;

    .line 126
    const/4 v1, 0x0

    :goto_17
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 127
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->findBadge(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v2

    .line 128
    if-eqz v2, :cond_29

    move-object p0, v2

    goto :goto_d

    .line 126
    :cond_29
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_2c
    move-object p0, v0

    .line 131
    goto :goto_d
.end method

.method private lightCard()V
    .registers 3

    .prologue
    const/4 v0, 0x0

    .line 116
    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->frame:Landroid/view/View;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->frame:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 117
    :goto_b
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 118
    :cond_11
    instance-of v1, v0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;

    if-eqz v1, :cond_1f

    check-cast v0, Lcom/gen5w/launcher/render/Glass$GlassDrawable;

    iget v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    if-lez v1, :cond_22

    const/4 v1, 0x1

    :goto_1c
    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/Glass$GlassDrawable;->setLit(Z)V

    .line 119
    :cond_1f
    return-void

    :cond_20
    move-object v1, v0

    .line 116
    goto :goto_b

    .line 118
    :cond_22
    const/4 v1, 0x0

    goto :goto_1c
.end method

.method private oneRow(Landroid/widget/LinearLayout;)V
    .registers 10

    .prologue
    const/4 v7, 0x1

    const/4 v6, -0x2

    const/4 v3, 0x0

    .line 75
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v0

    if-ne v0, v7, :cond_10

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_11

    .line 110
    :cond_10
    :goto_10
    return-void

    .line 76
    :cond_11
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 77
    instance-of v2, v0, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_10

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_10

    .line 78
    check-cast v0, Landroid/widget/LinearLayout;

    .line 79
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_e7

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v4, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    if-eq v2, v4, :cond_e7

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    .line 80
    :goto_36
    if-eqz v4, :cond_eb

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_eb

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 81
    :goto_44
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 82
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 83
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    const/16 v0, 0x13

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 85
    if-eqz v4, :cond_67

    .line 86
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 87
    const/high16 v2, 0x41800000    # 16.0f

    iget v5, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 88
    invoke-virtual {p1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    :cond_67
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v0, v1

    .line 92
    check-cast v0, Landroid/widget/TextView;

    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->leveled:Z

    if-eqz v0, :cond_b8

    .line 96
    new-instance v0, Landroid/view/View;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bars:Landroid/view/View;

    .line 97
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42680000    # 58.0f

    iget v4, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v4, 0x40a00000    # 5.0f

    iget v5, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 98
    const/high16 v1, 0x40800000    # 4.0f

    iget v4, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 99
    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bars:Landroid/view/View;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    :cond_b8
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v3, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    if-eqz v0, :cond_10

    .line 103
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 105
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 107
    const/high16 v1, 0x41000000    # 8.0f

    iget v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 108
    iget-object v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->badge:Landroid/widget/TextView;

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_10

    .line 79
    :cond_e7
    const/4 v2, 0x0

    move-object v4, v2

    goto/16 :goto_36

    :cond_eb
    move v2, v3

    .line 80
    goto/16 :goto_44
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/4 v1, 0x0

    const/high16 v10, 0x40a00000    # 5.0f

    const/high16 v13, 0x40000000    # 2.0f

    .line 166
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 167
    invoke-virtual {v2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 192
    :cond_f
    return-void

    .line 168
    :cond_10
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v5

    .line 169
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->color:I

    const v3, 0xffffff

    and-int v6, v0, v3

    .line 170
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    if-lez v0, :cond_51

    .line 171
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->borderPx:F

    div-float/2addr v0, v13

    .line 172
    iget-object v3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->tmp:Landroid/graphics/RectF;

    iget v4, v2, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v4, v0

    iget v7, v2, Landroid/graphics/Rect;->top:I

    int-to-float v7, v7

    add-float/2addr v7, v0

    iget v8, v2, Landroid/graphics/Rect;->right:I

    int-to-float v8, v8

    sub-float/2addr v8, v0

    iget v9, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v9, v9

    sub-float v0, v9, v0

    invoke-virtual {v3, v4, v7, v8, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 173
    iget-object v3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->stroke:Landroid/graphics/Paint;

    if-eqz v5, :cond_88

    const/high16 v0, -0x74000000

    :goto_3e
    invoke-static {v6, v5}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bright(IZ)I

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 174
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->tmp:Landroid/graphics/RectF;

    iget v3, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F

    iget v4, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->radius:F

    iget-object v7, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->stroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 176
    :cond_51
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bars:Landroid/view/View;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bars:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_f

    .line 177
    iget v0, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v0

    iget v0, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v0

    .line 178
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bars:Landroid/view/View;

    move v4, v2

    :goto_66
    if-eqz v0, :cond_8d

    iget-object v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->frame:Landroid/view/View;

    if-eq v0, v2, :cond_8d

    .line 179
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v3, v2

    .line 180
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v4

    .line 178
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_8b

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :goto_86
    move v4, v2

    goto :goto_66

    .line 173
    :cond_88
    const/high16 v0, -0x80000000

    goto :goto_3e

    .line 178
    :cond_8b
    const/4 v0, 0x0

    goto :goto_86

    .line 182
    :cond_8d
    const/high16 v0, 0x41800000    # 16.0f

    iget v2, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float v7, v0, v2

    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float v8, v10, v0

    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->unit:F

    mul-float v9, v10, v0

    move v2, v1

    .line 184
    :goto_9c
    const/4 v0, 0x3

    if-ge v2, v0, :cond_f

    .line 185
    iget v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    add-int/lit8 v10, v2, 0x1

    if-lt v0, v10, :cond_cf

    const/4 v0, 0x1

    .line 186
    :goto_a6
    iget-object v10, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->fill:Landroid/graphics/Paint;

    if-eqz v0, :cond_d1

    const/high16 v0, -0x1000000

    invoke-static {v6, v5}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->bright(IZ)I

    move-result v11

    or-int/2addr v0, v11

    :goto_b1
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 187
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->tmp:Landroid/graphics/RectF;

    add-float v10, v3, v7

    add-float v11, v4, v8

    invoke-virtual {v0, v3, v4, v10, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 188
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->tmp:Landroid/graphics/RectF;

    div-float v10, v8, v13

    div-float v11, v8, v13

    iget-object v12, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->fill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 189
    add-float v0, v7, v9

    add-float/2addr v3, v0

    .line 184
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_9c

    :cond_cf
    move v0, v1

    .line 185
    goto :goto_a6

    .line 186
    :cond_d1
    if-eqz v5, :cond_d7

    const v0, 0x261e252d

    goto :goto_b1

    :cond_d7
    const v0, 0x2bffffff

    goto :goto_b1
.end method

.method public getOpacity()I
    .registers 2

    .prologue
    .line 196
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .prologue
    .line 194
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .prologue
    .line 195
    return-void
.end method

.method setValue(Ljava/lang/String;)V
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 140
    .line 142
    :try_start_1
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8} :catch_27

    move-result v0

    .line 145
    :goto_9
    const/4 v2, 0x3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 146
    iget v1, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    if-eq v0, v1, :cond_26

    .line 147
    iput v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->level:I

    .line 148
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->invalidateSelf()V

    .line 149
    iget-object v0, p0, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->under:Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable$Under;->invalidateSelf()V

    .line 150
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->colourBadge()V

    .line 151
    invoke-direct {p0}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->lightCard()V

    .line 153
    :cond_26
    return-void

    .line 143
    :catch_27
    move-exception v0

    move v0, v1

    goto :goto_9
.end method
