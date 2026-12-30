.class public final Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;
.super Landroid/widget/LinearLayout;
.source "HorizontalPagerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/HorizontalPagerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PageDotsBar"
.end annotation


# instance fields
.field private final accentColor:I

.field private final cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

.field private final chips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final dotsMode:Z

.field private final pager:Lcom/gen5w/launcher/render/HorizontalPagerView;

.field private final scaleMin:F

.field private final scaleX:F

.field private final scaleY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;IZ)V
    .registers 14

    .line 351
    invoke-static {p4}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->legacyStyle(Z)Lcom/gen5w/launcher/model/IndicatorStyle;

    move-result-object v3

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/model/IndicatorStyle;ILcom/gen5w/launcher/render/AssetResolver;FFF)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/model/IndicatorStyle;ILcom/gen5w/launcher/render/AssetResolver;FFF)V
    .registers 14

    .line 363
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 342
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->chips:Ljava/util/List;

    .line 364
    iput-object p2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->pager:Lcom/gen5w/launcher/render/HorizontalPagerView;

    if-eqz p3, :cond_f

    goto :goto_14

    .line 365
    :cond_f
    new-instance p3, Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-direct {p3}, Lcom/gen5w/launcher/model/IndicatorStyle;-><init>()V

    :goto_14
    iput-object p3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    .line 366
    iput p4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->accentColor:I

    const/4 p3, 0x0

    cmpl-float p4, p6, p3

    const/high16 v0, 0x3f800000    # 1.0f

    if-lez p4, :cond_20

    goto :goto_22

    :cond_20
    const/high16 p6, 0x3f800000    # 1.0f

    .line 367
    :goto_22
    iput p6, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleX:F

    cmpl-float p4, p7, p3

    if-lez p4, :cond_29

    goto :goto_2b

    :cond_29
    const/high16 p7, 0x3f800000    # 1.0f

    .line 368
    :goto_2b
    iput p7, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleY:F

    cmpl-float p3, p8, p3

    if-lez p3, :cond_32

    goto :goto_34

    :cond_32
    const/high16 p8, 0x3f800000    # 1.0f

    .line 369
    :goto_34
    iput p8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleMin:F

    const-string p3, "dots"

    .line 370
    iget-object p4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-object p4, p4, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    iput-boolean p3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->dotsMode:Z

    const-string p3, "numbers"

    .line 371
    iget-object p4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-object p4, p4, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    invoke-virtual {p3, p4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    const/4 p4, 0x0

    .line 372
    invoke-virtual {p0, p4}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->setOrientation(I)V

    const/16 p6, 0x10

    .line 373
    invoke-virtual {p0, p6}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->setGravity(I)V

    .line 375
    invoke-virtual {p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getPageCount()I

    move-result p6

    const-string p7, "normal"

    .line 376
    iget-object p8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-object p8, p8, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {p7, p8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p7

    const/4 p8, 0x1

    xor-int/2addr p7, p8

    const/4 v0, 0x2

    if-eqz p5, :cond_75

    .line 378
    iget-object p8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-object p8, p8, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    invoke-virtual {p5, p8, p7, v1}, Lcom/gen5w/launcher/render/AssetResolver;->loadTypeface(Ljava/lang/String;ZZ)Landroid/graphics/Typeface;

    move-result-object p5

    goto :goto_89

    .line 379
    :cond_75
    sget-object p5, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    if-eqz p7, :cond_7a

    goto :goto_7b

    :cond_7a
    const/4 p8, 0x0

    :goto_7b
    iget-object p7, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget-boolean p7, p7, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    if-eqz p7, :cond_83

    const/4 p7, 0x2

    goto :goto_84

    :cond_83
    const/4 p7, 0x0

    :goto_84
    or-int/2addr p7, p8

    invoke-static {p5, p7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p5

    :goto_89
    const/4 p7, 0x0

    :goto_8a
    if-ge p7, p6, :cond_14d

    .line 383
    invoke-virtual {p2, p7}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getPageTitle(I)Ljava/lang/String;

    move-result-object p8

    .line 384
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x11

    .line 385
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 387
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->dotsMode:Z

    if-nez v2, :cond_106

    if-eqz p3, :cond_a7

    add-int/lit8 p8, p7, 0x1

    .line 389
    invoke-static {p8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p8

    goto :goto_c1

    .line 390
    :cond_a7
    invoke-virtual {p8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_ae

    goto :goto_c1

    :cond_ae
    new-instance p8, Ljava/lang/StringBuilder;

    invoke-direct {p8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Page "

    invoke-virtual {p8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, p7, 0x1

    invoke-virtual {p8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p8

    .line 391
    :goto_c1
    invoke-virtual {v1, p8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p8, 0x40c00000    # 6.0f

    .line 392
    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    iget v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleMin:F

    mul-float v2, v2, v3

    invoke-static {p8, v2}, Ljava/lang/Math;->max(FF)F

    move-result p8

    invoke-virtual {v1, p4, p8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 393
    invoke-virtual {v1, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 394
    iget-object p8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget p8, p8, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    int-to-float p8, p8

    .line 395
    invoke-direct {p0, p8}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sx(F)I

    move-result p8

    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    int-to-float v2, v2

    .line 396
    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sy(F)I

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v3, v3, Lcom/gen5w/launcher/model/IndicatorStyle;->padXPx:I

    int-to-float v3, v3

    .line 397
    invoke-direct {p0, v3}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sx(F)I

    move-result v3

    iget-object v4, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/IndicatorStyle;->padYPx:I

    int-to-float v4, v4

    .line 398
    invoke-direct {p0, v4}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sy(F)I

    move-result v4

    .line 394
    invoke-virtual {v1, p8, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 399
    new-instance p8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p8, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_12a

    :cond_106
    const-string p8, ""

    .line 401
    invoke-virtual {v1, p8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    new-instance p8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sx(F)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v3, v3, Lcom/gen5w/launcher/model/IndicatorStyle;->dotHeightPx:I

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sy(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {p8, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 404
    :goto_12a
    new-instance v2, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;

    invoke-direct {v2, p0, p2, p7}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$1;-><init>(Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;Lcom/gen5w/launcher/render/HorizontalPagerView;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v2, p6, -0x1

    if-ge p7, v2, :cond_141

    .line 411
    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->gapPx:I

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sx(F)I

    move-result v2

    iput v2, p8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 413
    :cond_141
    invoke-virtual {p0, v1, p8}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    iget-object p8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->chips:Ljava/util/List;

    invoke-interface {p8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p7, p7, 0x1

    goto/16 :goto_8a

    .line 416
    :cond_14d
    invoke-virtual {p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->updateActive(I)V

    .line 417
    new-instance p1, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$2;

    invoke-direct {p1, p0}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar$2;-><init>(Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;)V

    invoke-virtual {p2, p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->addOnPageChangeListener(Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;)V

    return-void
.end method

.method private static legacyStyle(Z)Lcom/gen5w/launcher/model/IndicatorStyle;
    .registers 2

    .line 345
    new-instance v0, Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;-><init>()V

    if-eqz p0, :cond_a

    const-string p0, "pills"

    goto :goto_c

    :cond_a
    const-string p0, "dots"

    .line 346
    :goto_c
    iput-object p0, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->mode:Ljava/lang/String;

    return-object v0
.end method

.method private sx(F)I
    .registers 3

    .line 426
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleX:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private sy(F)I
    .registers 3

    .line 430
    iget v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleY:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method public updateActive(I)V
    .registers 14

    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/render/PageFade;->changed(Landroid/view/View;)V

    .line 434
    iget-object v0, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->accentColor:I

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/model/IndicatorStyle;->resolveActiveFillColor(I)I

    move-result v0

    .line 435
    iget-object v1, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->accentColor:I

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/model/IndicatorStyle;->resolveActiveBorderColor(I)I

    move-result v1

    .line 436
    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lez v2, :cond_2d

    iget-object v2, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/IndicatorStyle;->borderWidthPx:I

    int-to-float v2, v2

    iget v5, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleMin:F

    mul-float v2, v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    const/4 v5, 0x0

    .line 437
    iget-object v6, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v6, v6, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    int-to-float v6, v6

    iget v7, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->scaleMin:F

    mul-float v6, v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v6, 0x0

    .line 439
    :goto_3d
    iget-object v7, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->chips:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_b6

    if-ne v6, p1, :cond_49

    const/4 v7, 0x1

    goto :goto_4a

    :cond_49
    const/4 v7, 0x0

    .line 441
    :goto_4a
    iget-object v8, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->chips:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 442
    iget-boolean v9, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->dotsMode:Z

    if-nez v9, :cond_65

    if-eqz v7, :cond_5d

    .line 443
    iget-object v9, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v9, v9, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    goto :goto_61

    :cond_5d
    iget-object v9, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v9, v9, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    :goto_61
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_90

    .line 444
    :cond_65
    iget-object v9, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v9, v9, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    if-lez v9, :cond_90

    .line 445
    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v10, 0x2

    if-eqz v7, :cond_78

    .line 446
    iget-object v11, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v11, v11, Lcom/gen5w/launcher/model/IndicatorStyle;->activeDotWidthPx:I

    :goto_76
    int-to-float v11, v11

    goto :goto_7d

    :cond_78
    iget-object v11, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v11, v11, Lcom/gen5w/launcher/model/IndicatorStyle;->dotWidthPx:I

    goto :goto_76

    :goto_7d
    invoke-direct {p0, v11}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->sx(F)I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    if-eqz v9, :cond_90

    .line 447
    iget v11, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v11, v10, :cond_90

    .line 448
    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 449
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    :cond_90
    :goto_90
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 453
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz v7, :cond_9c

    move v10, v0

    goto :goto_a0

    .line 454
    :cond_9c
    iget-object v10, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v10, v10, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveFillColor:I

    :goto_a0
    invoke-virtual {v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-lez v2, :cond_b0

    if-eqz v7, :cond_a9

    move v7, v1

    goto :goto_ad

    .line 456
    :cond_a9
    iget-object v7, p0, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;->cfg:Lcom/gen5w/launcher/model/IndicatorStyle;

    iget v7, v7, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveBorderColor:I

    :goto_ad
    invoke-virtual {v9, v2, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 458
    :cond_b0
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3d

    :cond_b6
    return-void
.end method
