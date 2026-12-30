.class public final Lcom/gen5w/launcher/render/LayoutEngine;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;,
        Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;,
        Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;,
        Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$Bindings;,
        Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;,
        Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;,
        Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    }
.end annotation


# instance fields
.field private final assets:Lcom/gen5w/launcher/render/AssetResolver;

.field private final bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

.field private final context:Landroid/content/Context;

.field private currentBuildPageIndex:I

.field private final handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

.field private final pack:Lcom/gen5w/launcher/model/ThemePack;

.field private final scaleMin:F

.field private final scaleX:F

.field private final scaleY:F


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/model/ThemePack;Lcom/gen5w/launcher/render/AssetResolver;IILcom/gen5w/launcher/render/LayoutEngine$ActionHandler;)V
    .registers 8

    .line 1046
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1042
    new-instance v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    const/4 v0, -0x1

    .line 1043
    iput v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    .line 1047
    iput-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    .line 1048
    iput-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    .line 1049
    iput-object p3, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    int-to-float p1, p4

    .line 1050
    iget p3, p2, Lcom/gen5w/launcher/model/ThemePack;->referenceWidth:I

    int-to-float p3, p3

    div-float/2addr p1, p3

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleX:F

    int-to-float p1, p5

    .line 1051
    iget p3, p2, Lcom/gen5w/launcher/model/ThemePack;->referenceHeight:I

    int-to-float p3, p3

    div-float/2addr p1, p3

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleY:F

    .line 1052
    iget p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleX:F

    iget p3, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleY:F

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleMin:F

    .line 1053
    iput-object p6, p0, Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    .line 1054
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p3, p2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    const/4 p4, 0x0

    const/4 p5, 0x1

    if-eqz p3, :cond_43

    const-string p3, "mph"

    iget-object p6, p2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget-object p6, p6, Lcom/gen5w/launcher/model/ThemeTokens;->speedUnit:Ljava/lang/String;

    invoke-virtual {p3, p6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_43

    const/4 p3, 0x1

    goto :goto_44

    :cond_43
    const/4 p3, 0x0

    :goto_44
    iput-boolean p3, p1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferMph:Z

    .line 1055
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p3, p2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz p3, :cond_59

    const-string p3, "c"

    iget-object p2, p2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget-object p2, p2, Lcom/gen5w/launcher/model/ThemeTokens;->tempUnit:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_59

    const/4 p4, 0x1

    :cond_59
    iput-boolean p4, p1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;
    .registers 4

    .line 48
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->makeStateDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    return-object p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/LayoutEngine;)Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->handler:Lcom/gen5w/launcher/render/LayoutEngine$ActionHandler;

    return-object p0
.end method

.method private static angleToOrientation(I)Landroid/graphics/drawable/GradientDrawable$Orientation;
    .registers 2

    .line 2111
    rem-int/lit16 p0, p0, 0x168

    add-int/lit16 p0, p0, 0x168

    rem-int/lit16 p0, p0, 0x168

    const/16 v0, 0x17

    if-lt p0, v0, :cond_3c

    const/16 v0, 0x152

    if-lt p0, v0, :cond_f

    goto :goto_3c

    :cond_f
    const/16 v0, 0x44

    if-ge p0, v0, :cond_16

    .line 2113
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BL_TR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    :cond_16
    const/16 v0, 0x71

    if-ge p0, v0, :cond_1d

    .line 2114
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    :cond_1d
    const/16 v0, 0x9e

    if-ge p0, v0, :cond_24

    .line 2115
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->BR_TL:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    :cond_24
    const/16 v0, 0xcb

    if-ge p0, v0, :cond_2b

    .line 2116
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    :cond_2b
    const/16 v0, 0xf8

    if-ge p0, v0, :cond_32

    .line 2117
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TR_BL:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    :cond_32
    const/16 v0, 0x125

    if-ge p0, v0, :cond_39

    .line 2118
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    .line 2119
    :cond_39
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0

    .line 2112
    :cond_3c
    :goto_3c
    sget-object p0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    return-object p0
.end method

.method private applyContainerStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V
    .registers 7

    if-eqz p2, :cond_33

    .line 2055
    iget-boolean v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v0, :cond_7

    goto :goto_33

    .line 2058
    :cond_7
    iget v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    iget v1, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    .line 2062
    iget v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    if-lez v2, :cond_1c

    const/4 v2, 0x1

    iget v3, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    .line 2063
    :goto_1d
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v3

    int-to-float v3, v3

    .line 2058
    invoke-static {p2, v0, v1, v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->buildFillDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-static {p2, v0, v3}, Lcom/gen5w/launcher/render/Glass;->wrap(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_33
    :goto_33
    return-void
.end method

.method private applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V
    .registers 7

    if-eqz p2, :cond_38

    .line 1963
    iget-object v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    if-eqz v0, :cond_38

    iget-object v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    array-length v0, v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_38

    .line 1964
    iget-object p3, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    const/4 p4, 0x0

    aget p3, p3, p4

    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result p3

    iget-object p4, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    const/4 v0, 0x1

    aget p4, p4, v0

    int-to-float p4, p4

    invoke-direct {p0, p4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result p4

    iget-object v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v0

    iget-object p2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->paddingPx:[I

    const/4 v1, 0x3

    aget p2, p2, v1

    int-to-float p2, p2

    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result p2

    invoke-virtual {p1, p3, p4, v0, p2}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_4d

    :cond_38
    int-to-float p2, p3

    .line 1966
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result p3

    int-to-float p4, p4

    invoke-direct {p0, p4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result p2

    invoke-direct {p0, p4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result p4

    invoke-virtual {p1, p3, v0, p2, p4}, Landroid/view/View;->setPadding(IIII)V

    :goto_4d
    return-void
.end method

.method private applyInteractiveStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V
    .registers 6

    if-eqz p2, :cond_2d

    .line 2067
    iget-boolean v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v0, :cond_7

    goto :goto_2d

    .line 2070
    :cond_7
    iget v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    .line 2073
    iget v1, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    if-lez v1, :cond_1a

    const/4 v1, 0x1

    iget v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 2074
    :goto_1b
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v2, v2

    .line 2070
    invoke-static {p2, v0, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->makeStateDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_2d
    :goto_2d
    return-void
.end method

.method private applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V
    .registers 5

    if-eqz p1, :cond_1d

    if-eqz p2, :cond_1d

    .line 1979
    iget v0, p2, Lcom/gen5w/launcher/model/WidgetStyle;->opacity:F

    const v1, 0x3f7fbe77    # 0.999f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1d

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1980
    iget p2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->opacity:F

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    :cond_1d
    return-void
.end method

.method private applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V
    .registers 10

    const/4 v0, 0x0

    if-nez p4, :cond_1b

    const-string v1, "bold"

    .line 1971
    iget-object v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_19

    const-string v1, "normal"

    iget-object v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1b

    if-eqz p5, :cond_1b

    :cond_19
    const/4 p5, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p5, 0x0

    .line 1972
    :goto_1c
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v2, p2, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    iget-boolean v3, p2, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    invoke-virtual {v1, v2, p5, v3}, Lcom/gen5w/launcher/render/AssetResolver;->loadTypeface(Ljava/lang/String;ZZ)Landroid/graphics/Typeface;

    move-result-object p5

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p5, 0x0

    if-eqz p4, :cond_35

    .line 1973
    iget p4, p2, Lcom/gen5w/launcher/model/WidgetStyle;->subtitleSizePx:F

    cmpl-float p4, p4, p5

    if-lez p4, :cond_3d

    iget p3, p2, Lcom/gen5w/launcher/model/WidgetStyle;->subtitleSizePx:F

    goto :goto_3d

    .line 1974
    :cond_35
    iget p4, p2, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    cmpl-float p4, p4, p5

    if-lez p4, :cond_3d

    iget p3, p2, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    .line 1975
    :cond_3d
    :goto_3d
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method private bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V
    .registers 6

    const/4 v0, 0x1

    .line 2025
    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 2026
    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusable(Z)V

    const/4 v1, 0x0

    .line 2029
    invoke-virtual {p1, v1}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 2030
    iget-object v1, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    invoke-static {p1, v1, v0}, Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->registerIdleAnim(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)V

    .line 2031
    new-instance v0, Lcom/gen5w/launcher/render/LayoutEngine$2;

    invoke-direct {v0, p0, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$2;-><init>(Lcom/gen5w/launcher/render/LayoutEngine;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2039
    iget-object p3, p2, Lcom/gen5w/launcher/model/LayoutNode;->slot:Ljava/lang/String;

    if-eqz p3, :cond_30

    iget-object p3, p2, Lcom/gen5w/launcher/model/LayoutNode;->slot:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_30

    .line 2040
    new-instance p3, Lcom/gen5w/launcher/render/LayoutEngine$3;

    invoke-direct {p3, p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine$3;-><init>(Lcom/gen5w/launcher/render/LayoutEngine;Lcom/gen5w/launcher/model/LayoutNode;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_30
    return-void
.end method

.method public static build(Landroid/content/Context;Lcom/gen5w/launcher/model/ThemePack;Lcom/gen5w/launcher/render/AssetResolver;IILcom/gen5w/launcher/render/LayoutEngine$ActionHandler;[Lcom/gen5w/launcher/render/LayoutEngine$Bindings;)Landroid/view/View;
    .registers 15

    .line 1092
    new-instance v7, Lcom/gen5w/launcher/render/LayoutEngine;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/LayoutEngine;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/model/ThemePack;Lcom/gen5w/launcher/render/AssetResolver;IILcom/gen5w/launcher/render/LayoutEngine$ActionHandler;)V

    .line 1093
    iget-object p0, p1, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    const/4 p1, 0x0

    invoke-direct {v7, p0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->buildNode(Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object p0

    .line 1094
    invoke-direct {v7}, Lcom/gen5w/launcher/render/LayoutEngine;->populateStandalonePageIndicators()V

    .line 1095
    iget-object p2, v7, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    invoke-virtual {p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->syncScopedAnimations()V

    .line 1096
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p6, :cond_2d

    .line 1099
    array-length p2, p6

    if-lez p2, :cond_2d

    .line 1100
    iget-object p2, v7, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    aput-object p2, p6, p1

    :cond_2d
    return-object p0
.end method

.method private buildActionPillWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 27

    move-object/from16 v6, p0

    move-object/from16 v14, p1

    .line 1750
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    .line 1751
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 1752
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1753
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/16 v1, 0xe

    const/4 v2, 0x6

    invoke-direct {v6, v15, v0, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1755
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    if-lez v0, :cond_28

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    int-to-float v0, v0

    goto :goto_2a

    :cond_28
    const/high16 v0, 0x42000000    # 32.0f

    :goto_2a
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v0

    .line 1756
    invoke-direct {v6, v14, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->createIconOrAnimView(Lcom/gen5w/launcher/model/WidgetSpec;I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_44

    .line 1758
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 1759
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1760
    invoke-virtual {v15, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1763
    :cond_44
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 1764
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1765
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v0

    or-int/lit8 v0, v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1767
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7d

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    if-eqz v0, :cond_71

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    :cond_71
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7a

    goto :goto_7d

    :cond_7a
    const/16 v16, 0x0

    goto :goto_7f

    :cond_7d
    :goto_7d
    const/16 v16, 0x1

    .line 1768
    :goto_7f
    new-instance v7, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v16, :cond_a1

    .line 1770
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v21, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const/16 v22, 0x1

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v17 .. v22}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_a3

    .line 1771
    :cond_a1
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    .line 1769
    :goto_a3
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1772
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1773
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41980000    # 19.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1774
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1775
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1778
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    if-nez v0, :cond_c5

    const-string v0, ""

    goto :goto_c7

    :cond_c5
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    .line 1779
    :goto_c7
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f2

    if-nez v16, :cond_f2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f2

    const-string v1, "toggle_bar"

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    .line 1780
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f2

    const-string v1, "cycle_sound"

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f2

    const/16 v23, 0x1

    goto :goto_f4

    :cond_f2
    const/16 v23, 0x0

    .line 1781
    :goto_f4
    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_ff

    if-eqz v23, :cond_fd

    goto :goto_ff

    :cond_fd
    const/4 v8, 0x0

    goto :goto_100

    :cond_ff
    :goto_ff
    const/4 v8, 0x1

    .line 1782
    :goto_100
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v9, 0x0

    if-eqz v1, :cond_10c

    if-eqz v8, :cond_10a

    goto :goto_10c

    :cond_10a
    move-object v10, v9

    goto :goto_167

    .line 1783
    :cond_10c
    :goto_10c
    new-instance v10, Landroid/widget/TextView;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v8, :cond_12b

    .line 1785
    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v21, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-object/from16 v17, v1

    move-object/from16 v18, v0

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move/from16 v22, v23

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v17 .. v22}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    .line 1784
    :cond_12b
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1787
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1788
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1789
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1790
    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "toggle_bar"

    .line 1791
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_157

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iput-object v10, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->barToggleSub:Landroid/widget/TextView;

    goto :goto_167

    :cond_157
    const-string v0, "cycle_sound"

    .line 1792
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_167

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iput-object v10, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->soundToggleSub:Landroid/widget/TextView;

    :cond_167
    :goto_167
    if-nez v16, :cond_170

    if-eqz v8, :cond_16c

    goto :goto_170

    :cond_16c
    move-object v3, v12

    const/4 v2, 0x1

    const/4 v4, 0x0

    goto :goto_191

    .line 1795
    :cond_170
    :goto_170
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->dynamicTexts:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;

    if-eqz v16, :cond_17a

    move-object v2, v7

    goto :goto_17b

    :cond_17a
    move-object v2, v9

    :goto_17b
    if-eqz v8, :cond_17e

    goto :goto_17f

    :cond_17e
    move-object v10, v9

    :goto_17f
    const/4 v3, 0x0

    move-object v7, v1

    move-object v8, v14

    move-object v9, v2

    const/4 v2, 0x1

    move-object v11, v3

    move-object v3, v12

    move/from16 v12, v16

    const/4 v4, 0x0

    move/from16 v13, v23

    invoke-direct/range {v7 .. v13}, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1799
    :goto_191
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez p2, :cond_19f

    .line 1800
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_19f

    goto :goto_1a0

    :cond_19f
    const/4 v2, 0x0

    .line 1801
    :goto_1a0
    invoke-direct {v6, v15, v14, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v0

    .line 1802
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1803
    invoke-direct {v6, v0, v14, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v0
.end method

.method private buildClockWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 15

    .line 1589
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1590
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1591
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v3, 0x10

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v2

    iget-object v3, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const/4 v4, 0x3

    .line 1592
    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v3

    or-int/2addr v2, v3

    .line 1591
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1593
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v3, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_2d

    const/4 v3, 0x0

    goto :goto_2f

    :cond_2d
    const/16 v3, 0xc

    :goto_2f
    iget-object v5, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v5, v5, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v5, :cond_37

    const/4 v5, 0x0

    goto :goto_38

    :cond_37
    const/4 v5, 0x6

    :goto_38
    invoke-direct {p0, v0, v2, v3, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1595
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1596
    iget-object v3, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1597
    iget-object v8, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v9, 0x41e00000    # 28.0f

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object v6, p0

    move-object v7, v2

    invoke-direct/range {v6 .. v11}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    const-string v3, "--:--"

    .line 1598
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1600
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1601
    iget-object v5, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v5, v5, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1602
    iget-object v7, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v8, 0x41600000    # 14.0f

    const/4 v9, 0x1

    move-object v5, p0

    move-object v6, v3

    invoke-direct/range {v5 .. v10}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    const-string v5, "---"

    .line 1603
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1605
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1606
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1607
    iget-object v5, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v5, v5, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimes:Ljava/util/List;

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1608
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockDates:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_95

    .line 1610
    iget-object p2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {p2}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result p2

    if-eqz p2, :cond_95

    goto :goto_96

    :cond_95
    const/4 v1, 0x0

    :goto_96
    xor-int/lit8 p2, v1, 0x1

    .line 1611
    invoke-direct {p0, v0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object p2

    .line 1612
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1613
    invoke-direct {p0, p2, p1, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object p2
.end method

.method private buildEvHeroWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1645
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1646
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 1647
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1648
    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/16 v2, 0x1c

    const/16 v3, 0x18

    invoke-direct {v6, v8, v1, v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1650
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 1651
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1652
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1654
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    if-lez v0, :cond_37

    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    int-to-float v0, v0

    goto :goto_39

    :cond_37
    const/high16 v0, 0x42300000    # 44.0f

    :goto_39
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v0

    .line 1655
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->createIconOrAnimView(Lcom/gen5w/launcher/model/WidgetSpec;I)Landroid/view/View;

    move-result-object v1

    const/high16 v12, 0x41600000    # 14.0f

    if-eqz v1, :cond_53

    .line 1657
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1658
    invoke-direct {v6, v12}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1659
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1662
    :cond_53
    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1663
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1664
    new-instance v14, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1665
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1666
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1667
    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41b00000    # 22.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, v14

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1668
    new-instance v15, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "HMG-API VEHICLE BUS"

    .line 1669
    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1670
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1671
    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41700000    # 15.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, v15

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1672
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1673
    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1674
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1675
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1677
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "--%"

    .line 1678
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    .line 1679
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1680
    iget-object v2, v6, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v3, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    iget-object v4, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    invoke-virtual {v2, v3, v9, v4}, Lcom/gen5w/launcher/render/AssetResolver;->loadTypeface(Ljava/lang/String;ZZ)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x42ac0000    # 86.0f

    .line 1681
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v11, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1682
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 1684
    invoke-direct {v6, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v4, 0x41200000    # 10.0f

    .line 1685
    invoke-direct {v6, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1686
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1688
    new-instance v2, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;

    iget-object v4, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget-object v5, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v5, v5, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-direct {v2, v4, v5}, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;-><init>(Landroid/content/Context;I)V

    .line 1689
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    .line 1690
    invoke-direct {v6, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v5

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 1691
    invoke-direct {v6, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1692
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1694
    new-instance v1, Landroid/widget/TextView;

    iget-object v4, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "12V AUX --%   \u2022   EXT --\u00b0F   \u2022   ODO -- km"

    .line 1695
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1696
    iget-object v4, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    .line 1697
    invoke-direct {v6, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1698
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1700
    new-instance v4, Landroid/widget/TextView;

    iget-object v5, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "Tap card for OEM EV & Charging Screen"

    .line 1701
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v5, -0x55822c04

    .line 1702
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1703
    invoke-direct {v6, v12}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v11, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1704
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 1706
    invoke-direct {v6, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1707
    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1709
    iget-object v3, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v3, v3, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evHeroes:Ljava/util/List;

    new-instance v4, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;

    invoke-direct {v4, v0, v15, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;-><init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_16b

    .line 1710
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_16b

    goto :goto_16c

    :cond_16b
    const/4 v9, 0x0

    .line 1711
    :goto_16c
    invoke-direct {v6, v8, v7, v11}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v0

    .line 1712
    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1713
    invoke-direct {v6, v0, v7, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v0
.end method

.method private static buildFillDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIIF)Landroid/graphics/drawable/GradientDrawable;
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_16

    .line 2092
    iget-object v2, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_16

    :cond_14
    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    if-eqz v2, :cond_22

    .line 2095
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2096
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_46

    :cond_22
    if-eqz p0, :cond_3e

    .line 2097
    iget v2, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    if-eqz v2, :cond_3e

    .line 2098
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    iget v3, p0, Lcom/gen5w/launcher/model/WidgetStyle;->gradientAngle:I

    invoke-static {v3}, Lcom/gen5w/launcher/render/LayoutEngine;->angleToOrientation(I)Landroid/graphics/drawable/GradientDrawable$Orientation;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [I

    aput p1, v4, v1

    iget p0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    aput p0, v4, v0

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    move-object p0, v2

    goto :goto_46

    .line 2100
    :cond_3e
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2101
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2103
    :goto_46
    invoke-virtual {p0, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_4e

    .line 2105
    invoke-virtual {p0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_4e
    return-object p0
.end method

.method private buildImageWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1485
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    goto :goto_29

    :cond_f
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bitmapAsset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1a

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bitmapAsset:Ljava/lang/String;

    goto :goto_29

    :cond_1a
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->icon:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->icon:Ljava/lang/String;

    goto :goto_29

    :cond_25
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    .line 1487
    :goto_29
    iget v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->width:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-lez v3, :cond_34

    iget v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->height:I

    if-gtz v3, :cond_41

    :cond_34
    iget v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->flexWeight:F

    cmpl-float v3, v3, v4

    if-gtz v3, :cond_41

    iget-object v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bounds:[F

    if-eqz v3, :cond_3f

    goto :goto_41

    :cond_3f
    const/4 v3, 0x0

    goto :goto_42

    :cond_41
    :goto_41
    const/4 v3, 0x1

    .line 1488
    :goto_42
    iget-object v7, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v7, v7, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    if-lez v7, :cond_4e

    iget-object v7, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v7, v7, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    int-to-float v7, v7

    goto :goto_50

    :cond_4e
    const/high16 v7, 0x42800000    # 64.0f

    :goto_50
    invoke-direct {v0, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v7

    .line 1490
    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_103

    .line 1491
    new-instance v2, Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v4, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v2, v4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;-><init>(Landroid/content/Context;)V

    .line 1492
    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v4

    int-to-float v4, v4

    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setCornerRadiusPx(F)V

    .line 1493
    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-static {v4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->isGifAsset(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_82

    .line 1494
    iget-object v4, v0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v2, v4, v8, v6}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGif(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;I)V

    goto :goto_97

    .line 1496
    :cond_82
    iget-object v10, v0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v11, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v12, v4, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const-string v4, "cover"

    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    const/4 v14, 0x0

    move-object v9, v2

    invoke-virtual/range {v9 .. v14}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V

    .line 1498
    :goto_97
    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->registerMediaLayerAnim(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    .line 1499
    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchKey:Ljava/lang/String;

    if-eqz v4, :cond_dc

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchKey:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_dc

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-static {v4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->isGifAsset(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_dc

    .line 1500
    iget-object v4, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v4, v4, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animSwitches:Ljava/util/List;

    new-instance v8, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;

    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchKey:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchCases:Ljava/util/Map;

    iget-object v12, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animSwitchDefault:Ljava/lang/String;

    iget-object v14, v0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v15, v9, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const-string v9, "cover"

    iget-object v13, v1, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    .line 1502
    invoke-virtual {v9, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v16

    iget-object v13, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    move-object v9, v8

    move-object/from16 v17, v13

    move-object v13, v2

    invoke-direct/range {v9 .. v17}, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Lcom/gen5w/launcher/render/AnimatedMediaLayer;Lcom/gen5w/launcher/render/AssetResolver;IZLjava/lang/String;)V

    .line 1500
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1504
    :cond_dc
    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animPlayKey:Ljava/lang/String;

    if-eqz v4, :cond_18a

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animPlayKey:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_18a

    .line 1505
    invoke-virtual {v2, v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGatePaused(Z)V

    .line 1506
    iget-object v4, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v4, v4, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animGates:Ljava/util/List;

    new-instance v8, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;

    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animPlayKey:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9, v2}, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;-><init>(Ljava/lang/String;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_18a

    .line 1510
    :cond_103
    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v8, v8, Lcom/gen5w/launcher/model/WidgetStyle;->iconTint:I

    invoke-direct {v0, v2, v7, v8}, Lcom/gen5w/launcher/render/LayoutEngine;->createIconView(Ljava/lang/String;II)Landroid/widget/ImageView;

    move-result-object v8

    if-nez v8, :cond_114

    .line 1512
    new-instance v8, Landroid/widget/ImageView;

    iget-object v9, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    :cond_114
    const-string v9, "cover"

    .line 1514
    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->scaleType:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_121

    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    goto :goto_123

    :cond_121
    sget-object v9, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    :goto_123
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const-string v9, "image"

    .line 1515
    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_189

    if-eqz v2, :cond_138

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_189

    :cond_138
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    if-eqz v2, :cond_189

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    .line 1516
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_189

    const/4 v2, 0x4

    .line 1517
    invoke-virtual {v8, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1518
    iget v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->width:I

    if-lez v2, :cond_154

    iget v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->width:I

    int-to-float v2, v2

    goto :goto_165

    :cond_154
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bounds:[F

    if-eqz v2, :cond_163

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bounds:[F

    array-length v2, v2

    const/4 v9, 0x2

    if-le v2, v9, :cond_163

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->bounds:[F

    aget v2, v2, v9

    goto :goto_165

    :cond_163
    const/high16 v2, 0x42f00000    # 120.0f

    :goto_165
    cmpl-float v9, v2, v4

    if-lez v9, :cond_177

    const/high16 v4, 0x3f000000    # 0.5f

    .line 1519
    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v2

    invoke-static {v4, v9}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 1520
    :cond_177
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->imageFiles:Ljava/util/List;

    new-instance v9, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;

    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10, v8, v4}, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;-><init>(Ljava/lang/String;Landroid/widget/ImageView;F)V

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_189
    move-object v2, v8

    .line 1525
    :cond_18a
    :goto_18a
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v8, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v4, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1526
    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v9, v9, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/16 v10, 0x8

    if-eqz v9, :cond_19d

    const/4 v9, 0x0

    goto :goto_19f

    :cond_19d
    const/16 v9, 0x8

    :goto_19f
    iget-object v11, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v11, v11, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v11, :cond_1a6

    const/4 v10, 0x0

    :cond_1a6
    invoke-direct {v0, v4, v8, v9, v10}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    if-eqz v3, :cond_1b2

    .line 1528
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    goto :goto_1d1

    .line 1529
    :cond_1b2
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v8, v1, Lcom/gen5w/launcher/model/WidgetSpec;->horizontalAlign:Ljava/lang/String;

    iget-object v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->verticalAlign:Ljava/lang/String;

    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v10, v10, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    .line 1531
    invoke-static {v10, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v10

    iget-object v11, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v11, v11, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v12, 0x10

    .line 1532
    invoke-static {v11, v12}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v11

    .line 1530
    invoke-static {v8, v9, v10, v11}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveCombinedGravity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v8

    invoke-direct {v3, v7, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1533
    :goto_1d1
    invoke-virtual {v4, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1534
    iget-boolean v7, v1, Lcom/gen5w/launcher/model/WidgetSpec;->liveEq:Z

    if-eqz v7, :cond_1eb

    .line 1535
    new-instance v7, Lcom/gen5w/launcher/render/LiveEqView;

    iget-object v8, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget v9, v1, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqLowColor:I

    iget v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->liveEqHighColor:I

    invoke-direct {v7, v8, v9, v10, v2}, Lcom/gen5w/launcher/render/LiveEqView;-><init>(Landroid/content/Context;IILandroid/view/View;)V

    .line 1536
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {v4, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1eb
    if-nez p2, :cond_1f6

    .line 1539
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v2}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v2

    if-eqz v2, :cond_1f6

    goto :goto_1f7

    :cond_1f6
    const/4 v5, 0x0

    :goto_1f7
    xor-int/lit8 v2, v5, 0x1

    .line 1540
    invoke-direct {v0, v4, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v2

    .line 1541
    iget-object v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1542
    invoke-direct {v0, v2, v1, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v2
.end method

.method private buildNode(Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;
    .registers 4

    .line 1166
    instance-of v0, p1, Lcom/gen5w/launcher/model/PanelSpec;

    if-eqz v0, :cond_b

    .line 1167
    check-cast p1, Lcom/gen5w/launcher/model/PanelSpec;

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildPanel(Lcom/gen5w/launcher/model/PanelSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 1169
    :cond_b
    check-cast p1, Lcom/gen5w/launcher/model/WidgetSpec;

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private buildPagerPanel(Lcom/gen5w/launcher/model/PanelSpec;Z)Landroid/view/View;
    .registers 16

    .line 1227
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1228
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1229
    iget-object v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    int-to-float v2, v2

    .line 1230
    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v2

    iget-object v4, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    aget v4, v4, v1

    int-to-float v4, v4

    .line 1231
    invoke-direct {p0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v4

    iget-object v5, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v6, 0x2

    aget v5, v5, v6

    int-to-float v5, v5

    .line 1232
    invoke-direct {p0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v5

    iget-object v6, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v7, 0x3

    aget v6, v6, v7

    int-to-float v6, v6

    .line 1233
    invoke-direct {p0, v6}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v6

    .line 1229
    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1234
    iget-object v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyContainerStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1235
    iget-object v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1237
    new-instance v6, Lcom/gen5w/launcher/render/HorizontalPagerView;

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/HorizontalPagerView;-><init>(Landroid/content/Context;)V

    .line 1238
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 1239
    iget v4, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    const/4 v5, 0x0

    .line 1240
    :goto_51
    iget-object v7, p1, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_b2

    if-eqz v2, :cond_5d

    .line 1242
    iput v5, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    .line 1244
    :cond_5d
    iget-object v7, p1, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gen5w/launcher/model/LayoutNode;

    .line 1245
    invoke-direct {p0, v7, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildNode(Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v8

    .line 1246
    iget-object v9, v7, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_76

    .line 1247
    iget-object v9, v7, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1249
    :cond_76
    instance-of v9, v7, Lcom/gen5w/launcher/model/PanelSpec;

    if-eqz v9, :cond_88

    move-object v9, v7

    check-cast v9, Lcom/gen5w/launcher/model/PanelSpec;

    iget-object v10, v9, Lcom/gen5w/launcher/model/PanelSpec;->pageTitle:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_88

    .line 1250
    iget-object v7, v9, Lcom/gen5w/launcher/model/PanelSpec;->pageTitle:Ljava/lang/String;

    goto :goto_ac

    .line 1251
    :cond_88
    instance-of v9, v7, Lcom/gen5w/launcher/model/WidgetSpec;

    if-eqz v9, :cond_99

    check-cast v7, Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v9, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_99

    .line 1252
    iget-object v7, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    goto :goto_ac

    .line 1253
    :cond_99
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Page "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1254
    :goto_ac
    invoke-virtual {v6, v8, v7}, Lcom/gen5w/launcher/render/HorizontalPagerView;->addPage(Landroid/view/View;Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_51

    .line 1256
    :cond_b2
    iput v4, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    .line 1257
    iget-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p2, p2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v2, :cond_c5

    .line 1259
    new-instance p2, Lcom/gen5w/launcher/render/LayoutEngine$1;

    invoke-direct {p2, p0}, Lcom/gen5w/launcher/render/LayoutEngine$1;-><init>(Lcom/gen5w/launcher/render/LayoutEngine;)V

    invoke-virtual {v6, p2}, Lcom/gen5w/launcher/render/HorizontalPagerView;->addOnPageChangeListener(Lcom/gen5w/launcher/render/HorizontalPagerView$OnPageChangeListener;)V

    .line 1266
    :cond_c5
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p2, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1269
    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveEffectiveIndicator(Lcom/gen5w/launcher/model/LayoutNode;)Lcom/gen5w/launcher/model/IndicatorStyle;

    move-result-object p2

    .line 1270
    iget-boolean v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->showDots:Z

    if-eqz v2, :cond_114

    invoke-virtual {p2}, Lcom/gen5w/launcher/model/IndicatorStyle;->isDisabled()Z

    move-result v2

    if-nez v2, :cond_114

    invoke-virtual {v6}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getPageCount()I

    move-result v2

    if-le v2, v1, :cond_114

    .line 1271
    new-instance v2, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    iget-object v5, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget-object p1, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    .line 1272
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveAccentColor(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v8

    iget-object v9, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget v10, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleX:F

    iget v11, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleY:F

    iget v12, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleMin:F

    move-object v4, v2

    move-object v7, p2

    invoke-direct/range {v4 .. v12}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/model/IndicatorStyle;ILcom/gen5w/launcher/render/AssetResolver;FFF)V

    .line 1273
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {p1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1275
    iget-object p2, p2, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    invoke-static {p2, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 p2, 0x41000000    # 8.0f

    .line 1276
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1277
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_114
    return-object v0
.end method

.method private buildPanel(Lcom/gen5w/launcher/model/PanelSpec;Z)Landroid/view/View;
    .registers 13

    const-string v0, "pager"

    .line 1173
    iget-object v1, p1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1174
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildPagerPanel(Lcom/gen5w/launcher/model/PanelSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_f
    const-string v0, "flex_row"

    .line 1178
    iget-object v1, p1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "flex_col"

    .line 1179
    iget-object v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "grid"

    .line 1180
    iget-object v3, p1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1181
    iget v3, p1, Lcom/gen5w/launcher/model/PanelSpec;->gapPx:I

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-eqz v2, :cond_3e

    .line 1184
    new-instance v0, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->columns:I

    iget v6, p1, Lcom/gen5w/launcher/model/PanelSpec;->rows:I

    invoke-direct {v0, v1, v2, v6, v3}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView;-><init>(Landroid/content/Context;III)V

    goto :goto_74

    :cond_3e
    if-nez v0, :cond_4b

    if-eqz v1, :cond_43

    goto :goto_4b

    .line 1193
    :cond_43
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    goto :goto_74

    .line 1186
    :cond_4b
    :goto_4b
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    xor-int/2addr v0, v5

    .line 1187
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1188
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->horizontalAlign:Ljava/lang/String;

    iget-object v2, p1, Lcom/gen5w/launcher/model/PanelSpec;->verticalAlign:Ljava/lang/String;

    iget-object v6, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v6, v6, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    .line 1189
    invoke-static {v6, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v6

    iget-object v7, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v7, v7, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v8, 0x30

    .line 1190
    invoke-static {v7, v8}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v7

    .line 1188
    invoke-static {v0, v2, v6, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveCombinedGravity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    move-object v0, v1

    .line 1196
    :goto_74
    iget-object v1, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    .line 1197
    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v1

    iget-object v6, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    aget v6, v6, v5

    int-to-float v6, v6

    .line 1198
    invoke-direct {p0, v6}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v6

    iget-object v7, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    const/4 v8, 0x2

    aget v7, v7, v8

    int-to-float v7, v7

    .line 1199
    invoke-direct {p0, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v7

    iget-object v8, p1, Lcom/gen5w/launcher/model/PanelSpec;->paddingPx:[I

    aget v4, v8, v4

    int-to-float v4, v4

    .line 1200
    invoke-direct {p0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v4

    .line 1196
    invoke-virtual {v0, v1, v6, v7, v4}, Landroid/view/ViewGroup;->setPadding(IIII)V

    if-nez p2, :cond_a9

    .line 1202
    iget-object v1, p1, Lcom/gen5w/launcher/model/PanelSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v1}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v1

    if-eqz v1, :cond_a9

    const/4 v1, 0x1

    goto :goto_aa

    :cond_a9
    const/4 v1, 0x0

    :goto_aa
    if-nez p2, :cond_bb

    if-eqz v1, :cond_b9

    iget-object v4, p1, Lcom/gen5w/launcher/model/LayoutNode;->id:Ljava/lang/String;

    const-string v6, "media_card"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b9

    goto :goto_bb

    :cond_b9
    const/4 p2, 0x0

    goto :goto_bc

    :cond_bb
    :goto_bb
    const/4 p2, 0x1

    .line 1205
    :goto_bc
    iget-object v4, p1, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_c3
    if-ge v6, v4, :cond_e2

    .line 1207
    iget-object v7, p1, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/gen5w/launcher/model/LayoutNode;

    .line 1208
    invoke-direct {p0, v7, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildNode(Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v8

    add-int/lit8 v9, v4, -0x1

    if-ge v6, v9, :cond_d7

    const/4 v9, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v9, 0x0

    .line 1210
    :goto_d8
    invoke-direct {p0, p1, v7, v3, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->createChildLayoutParams(Lcom/gen5w/launcher/model/PanelSpec;Lcom/gen5w/launcher/model/LayoutNode;IZ)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    .line 1211
    invoke-virtual {v0, v8, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_c3

    :cond_e2
    xor-int/lit8 p2, v1, 0x1

    .line 1214
    invoke-direct {p0, v0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object p2

    .line 1215
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    if-eqz v1, :cond_fa

    .line 1217
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInteractiveStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1218
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {p0, p2, p1, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    goto :goto_108

    .line 1220
    :cond_fa
    iget-object v0, p1, Lcom/gen5w/launcher/model/PanelSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyContainerStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1221
    iget-object p1, p1, Lcom/gen5w/launcher/model/PanelSpec;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    invoke-static {p2, p1, v2}, Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->registerIdleAnim(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)V

    :goto_108
    return-object p2
.end method

.method private buildProgressBarWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "vertical"

    .line 1457
    iget-object v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->orientation:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    .line 1458
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v2, :cond_19

    const v2, 0x55293b52

    const v7, 0x55293b52

    goto :goto_1e

    :cond_19
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    move v7, v2

    .line 1459
    :goto_1e
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v8, v2, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    .line 1460
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v9, v2, Lcom/gen5w/launcher/model/WidgetStyle;->bgEndColor:I

    .line 1461
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    if-ltz v2, :cond_38

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    int-to-float v2, v2

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    :goto_35
    int-to-float v2, v2

    move v12, v2

    goto :goto_3f

    :cond_38
    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v2

    goto :goto_35

    .line 1462
    :goto_3f
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    const/4 v15, 0x1

    if-lez v2, :cond_55

    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    int-to-float v2, v2

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    invoke-static {v15, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v11, v2

    goto :goto_56

    :cond_55
    const/4 v11, 0x0

    .line 1463
    :goto_56
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    const-string v5, "normal"

    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v10, v10, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    .line 1464
    invoke-virtual {v5, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    xor-int/2addr v5, v15

    iget-object v10, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v10, v10, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    .line 1463
    invoke-virtual {v2, v4, v5, v10}, Lcom/gen5w/launcher/render/AssetResolver;->loadTypeface(Ljava/lang/String;ZZ)Landroid/graphics/Typeface;

    move-result-object v2

    .line 1465
    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7d

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    goto :goto_7f

    :cond_7d
    const/high16 v4, 0x41600000    # 14.0f

    :goto_7f
    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v4

    int-to-float v14, v4

    .line 1467
    new-instance v13, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;

    iget-object v5, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget-object v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v10, v4, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    iget-boolean v4, v1, Lcom/gen5w/launcher/model/WidgetSpec;->showText:Z

    iget-object v15, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v15, v15, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    move/from16 v16, v4

    move-object v4, v13

    move-object v3, v13

    move/from16 v13, v16

    move/from16 v16, v14

    move v14, v15

    move-object v15, v2

    invoke-direct/range {v4 .. v16}, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;-><init>(Landroid/content/Context;ZIIIIIFZILandroid/graphics/Typeface;F)V

    .line 1471
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->progressBars:Ljava/util/List;

    new-instance v4, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;

    invoke-direct {v4, v1, v3}, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_b9

    .line 1473
    iget-object v2, v1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v2}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v2

    if-eqz v2, :cond_b9

    const/4 v2, 0x1

    const/16 v17, 0x1

    goto :goto_bc

    :cond_b9
    const/4 v2, 0x1

    const/16 v17, 0x0

    .line 1474
    :goto_bc
    invoke-direct {v0, v3, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v2

    .line 1475
    iget-object v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v0, v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    if-eqz v17, :cond_cd

    .line 1477
    iget-object v3, v1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {v0, v2, v1, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    goto :goto_d7

    .line 1479
    :cond_cd
    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetSpec;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    const/4 v3, 0x0

    invoke-static {v2, v1, v3}, Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->registerIdleAnim(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)V

    :goto_d7
    return-object v2
.end method

.method private buildSocRingWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 14

    .line 1547
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1548
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 1549
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1550
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/4 v2, 0x4

    if-eqz v1, :cond_1b

    const/4 v1, 0x4

    goto :goto_1d

    :cond_1b
    const/16 v1, 0xe

    :goto_1d
    iget-object v3, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v3, :cond_24

    goto :goto_26

    :cond_24
    const/16 v2, 0xc

    :goto_26
    invoke-direct {p0, v6, v0, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1552
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    if-lez v0, :cond_35

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    int-to-float v0, v0

    goto :goto_37

    :cond_35
    const/high16 v0, 0x42b00000    # 88.0f

    :goto_37
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v0

    .line 1553
    new-instance v8, Lcom/gen5w/launcher/render/CircularRingGaugeView;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-direct {v8, v1, v2}, Lcom/gen5w/launcher/render/CircularRingGaugeView;-><init>(Landroid/content/Context;I)V

    .line 1554
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    const-string v3, "normal"

    iget-object v4, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    xor-int/2addr v3, v7

    iget-object v4, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    invoke-virtual {v1, v2, v3, v4}, Lcom/gen5w/launcher/render/AssetResolver;->loadTypeface(Ljava/lang/String;ZZ)Landroid/graphics/Typeface;

    move-result-object v1

    .line 1555
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    const/4 v3, 0x0

    iget-object v4, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/4 v9, 0x0

    if-eqz v4, :cond_6d

    const/4 v4, 0x0

    goto :goto_7b

    :cond_6d
    iget-object v4, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    if-eqz v4, :cond_78

    iget-object v4, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, v4, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    goto :goto_7b

    :cond_78
    const v4, 0x44334155

    :goto_7b
    invoke-virtual {v8, v1, v2, v3, v4}, Lcom/gen5w/launcher/render/CircularRingGaugeView;->setStyleOptions(Landroid/graphics/Typeface;IFI)V

    .line 1556
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1557
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    if-eqz v0, :cond_8f

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9b

    :cond_8f
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    if-eqz v0, :cond_a3

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a3

    :cond_9b
    const/high16 v0, 0x41000000    # 8.0f

    .line 1558
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1560
    :cond_a3
    invoke-virtual {v6, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1562
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    if-eqz v0, :cond_d6

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d6

    .line 1563
    new-instance v10, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1564
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1565
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1566
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41880000    # 17.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1567
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1568
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1571
    :cond_d6
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    if-eqz v0, :cond_106

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_106

    .line 1572
    new-instance v10, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1573
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1574
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1575
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1576
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1577
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1580
    :cond_106
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->ringGauges:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;

    invoke-direct {v1, p1, v8}, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Lcom/gen5w/launcher/render/CircularRingGaugeView;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_11d

    .line 1581
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_11d

    const/4 v9, 0x1

    :cond_11d
    xor-int/lit8 v0, v9, 0x1

    .line 1582
    invoke-direct {p0, v6, p1, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v0

    .line 1583
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1584
    invoke-direct {p0, v0, p1, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v0
.end method

.method private buildSwitcherStatusWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 19

    move-object/from16 v6, p0

    move-object/from16 v14, p1

    .line 1718
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1719
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 1720
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 1721
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v3

    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v0

    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v2

    invoke-virtual {v15, v1, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1722
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v15, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1723
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v15, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInteractiveStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1725
    new-instance v10, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1726
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, -0x1

    .line 1727
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1728
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41900000    # 18.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1729
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1731
    new-instance v11, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "Checking home-switcher..."

    .line 1732
    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1733
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1734
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, v11

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1735
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1737
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1738
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1739
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->switcherPills:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->borderWidthPx:I

    int-to-float v2, v2

    .line 1741
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    .line 1742
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v13, v2

    move-object v7, v1

    move-object v8, v15

    move-object v9, v14

    invoke-direct/range {v7 .. v13}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;-><init>(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;IF)V

    .line 1739
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_b2

    .line 1743
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_b2

    .line 1744
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {v6, v15, v14, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    :cond_b2
    return-object v15
.end method

.method private buildTelemetryBadge(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 13

    .line 1618
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1619
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 1620
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 1621
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v2

    invoke-virtual {v6, v1, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1623
    new-instance v8, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1624
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1625
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1626
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v8

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1627
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1629
    new-instance v9, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v9, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v0, "--"

    .line 1630
    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1631
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1632
    iget-object v2, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41a80000    # 21.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, v9

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1633
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1635
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1636
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1637
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->telemetryBadges:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;

    invoke-direct {v1, p1, v9}, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p2, :cond_86

    .line 1638
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_86

    goto :goto_87

    :cond_86
    const/4 v7, 0x0

    .line 1639
    :goto_87
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1640
    invoke-direct {p0, v6, p1, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v6
.end method

.method private buildTextWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 29

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 1395
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v8

    .line 1396
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v1, 0x10

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v0

    .line 1398
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1399
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    or-int/2addr v0, v8

    .line 1400
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1401
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/4 v11, 0x2

    if-eqz v1, :cond_31

    const/4 v1, 0x2

    goto :goto_33

    :cond_31
    const/16 v1, 0xc

    :goto_33
    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v2, :cond_3b

    const/4 v2, 0x2

    goto :goto_3c

    :cond_3b
    const/4 v2, 0x6

    :goto_3c
    invoke-direct {v6, v9, v0, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1403
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v12, 0x0

    if-eqz v0, :cond_53

    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_51

    goto :goto_53

    :cond_51
    const/4 v13, 0x0

    goto :goto_54

    :cond_53
    :goto_53
    const/4 v13, 0x1

    :goto_54
    const-string v0, "text"

    .line 1404
    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    const-string v0, "sensor"

    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    goto :goto_6b

    :cond_69
    const/4 v15, 0x0

    goto :goto_6c

    :cond_6b
    :goto_6b
    const/4 v15, 0x1

    .line 1406
    :goto_6c
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-static {v0, v7}, Lcom/gen5w/launcher/render/KmText;->make(Landroid/content/Context;Ljava/lang/Object;)Landroid/widget/TextView;

    move-result-object v14

    .line 1407
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1408
    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41b00000    # 22.0f

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v1, v14

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1409
    invoke-virtual {v14, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1410
    iget-boolean v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->marquee:Z

    if-eqz v0, :cond_9e

    .line 1412
    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1413
    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    .line 1414
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v0, -0x1

    .line 1415
    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setMarqueeRepeatLimit(I)V

    .line 1416
    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setSelected(Z)V

    goto :goto_bc

    .line 1417
    :cond_9e
    iget-boolean v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->wrapText:Z

    if-nez v0, :cond_b0

    iget v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->maxLines:I

    if-le v0, v10, :cond_a7

    goto :goto_b0

    .line 1421
    :cond_a7
    invoke-virtual {v14, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1422
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    goto :goto_bc

    .line 1418
    :cond_b0
    :goto_b0
    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1419
    iget v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->maxLines:I

    invoke-static {v11, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    :goto_bc
    if-eqz v13, :cond_da

    .line 1425
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v7, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v18, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-object v11, v14

    move-object v14, v0

    move v5, v15

    move-object v15, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move/from16 v19, v5

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v14 .. v19}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e1

    :cond_da
    move-object v11, v14

    move v5, v15

    .line 1427
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1429
    :goto_e1
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1432
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v14

    .line 1433
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    if-eqz v0, :cond_144

    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_144

    .line 1434
    new-instance v4, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1435
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1436
    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41700000    # 15.0f

    const/16 v16, 0x1

    const/16 v17, 0x0

    move-object v0, v6

    move-object v1, v4

    move-object v12, v4

    move/from16 v4, v16

    move v15, v5

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1437
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1438
    iget-boolean v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->wrapText:Z

    xor-int/2addr v0, v10

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    if-eqz v14, :cond_13b

    .line 1440
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    iget-object v2, v7, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v7, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v24, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const/16 v25, 0x0

    move-object/from16 v20, v0

    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move-object/from16 v23, v3

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v20 .. v25}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_13d

    .line 1441
    :cond_13b
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    .line 1439
    :goto_13d
    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1442
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_146

    :cond_144
    move v15, v5

    const/4 v12, 0x0

    :goto_146
    if-nez v13, :cond_14a

    if-eqz v14, :cond_15e

    .line 1446
    :cond_14a
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->dynamicTexts:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;

    if-eqz v13, :cond_153

    goto :goto_154

    :cond_153
    const/4 v11, 0x0

    :goto_154
    if-eqz v14, :cond_157

    goto :goto_158

    :cond_157
    const/4 v12, 0x0

    :goto_158
    invoke-direct {v1, v7, v11, v12, v15}, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Z)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15e
    if-nez p2, :cond_169

    .line 1449
    iget-object v0, v7, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_169

    goto :goto_16a

    :cond_169
    const/4 v10, 0x0

    :goto_16a
    xor-int/lit8 v0, v10, 0x1

    .line 1450
    invoke-direct {v6, v9, v7, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v0

    .line 1451
    iget-object v1, v7, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1452
    invoke-direct {v6, v0, v7, v10}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v0
.end method

.method private buildTileWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 32

    move-object/from16 v6, p0

    move-object/from16 v14, p1

    .line 1808
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v7

    .line 1809
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x1

    .line 1810
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1811
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v0

    or-int/2addr v0, v7

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1812
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/16 v2, 0x18

    const/16 v3, 0x12

    invoke-direct {v6, v15, v0, v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1814
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    if-lez v0, :cond_3b

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->iconSizePx:I

    int-to-float v0, v0

    goto :goto_3d

    :cond_3b
    const/high16 v0, 0x42580000    # 54.0f

    :goto_3d
    invoke-direct {v6, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v0

    .line 1815
    invoke-direct {v6, v14, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->createIconOrAnimView(Lcom/gen5w/launcher/model/WidgetSpec;I)Landroid/view/View;

    move-result-object v2

    const/4 v8, -0x2

    const/high16 v9, 0x40800000    # 4.0f

    const/4 v12, -0x1

    const/4 v11, 0x0

    if-nez v2, :cond_5c

    .line 1818
    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    if-eqz v3, :cond_59

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_59

    goto :goto_5c

    :cond_59
    const/4 v10, 0x0

    goto/16 :goto_12b

    .line 1819
    :cond_5c
    :goto_5c
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1820
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    or-int/lit8 v4, v7, 0x10

    .line 1821
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v2, :cond_75

    .line 1823
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1824
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1826
    :cond_75
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    if-eqz v0, :cond_119

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_119

    if-eqz v2, :cond_96

    if-ne v7, v1, :cond_96

    .line 1828
    new-instance v0, Landroid/view/View;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v11, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1830
    :cond_96
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1831
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_be

    .line 1833
    iget-object v2, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v4, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    iget-object v5, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v10, v14, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v20, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const/16 v21, 0x0

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v10

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v16 .. v21}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v2

    goto :goto_c0

    .line 1834
    :cond_be
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    .line 1832
    :goto_c0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1835
    invoke-static {v12}, Lcom/gen5w/launcher/render/DayTheme;->c(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1836
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1837
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v11, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1838
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v4

    invoke-direct {v6, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v5

    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v10

    invoke-direct {v6, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v11

    invoke-virtual {v0, v4, v5, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1839
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1840
    iget-object v5, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v5, v5, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    const v10, 0xffffff

    and-int/2addr v5, v10

    const/high16 v10, 0x44000000    # 512.0f

    or-int/2addr v5, v10

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1841
    invoke-direct {v6, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1842
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    invoke-virtual {v4, v13, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1843
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1844
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v10, v0

    move v11, v1

    goto :goto_11b

    :cond_119
    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 1846
    :goto_11b
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 1848
    invoke-direct {v6, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1849
    invoke-virtual {v15, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1852
    :goto_12b
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14b

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    if-eqz v0, :cond_13f

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_148

    :cond_13f
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_148

    goto :goto_14b

    :cond_148
    const/16 v16, 0x0

    goto :goto_14d

    :cond_14b
    :goto_14b
    const/16 v16, 0x1

    .line 1853
    :goto_14d
    new-instance v5, Landroid/widget/TextView;

    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v16, :cond_16f

    .line 1855
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v26, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    const/16 v27, 0x1

    move-object/from16 v22, v0

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v22 .. v27}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_171

    .line 1856
    :cond_16f
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    .line 1854
    :goto_171
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1857
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1858
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41d00000    # 26.0f

    const/4 v4, 0x0

    const/16 v17, 0x1

    move-object v0, v6

    move-object v1, v5

    move-object v12, v5

    move/from16 v5, v17

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1859
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1860
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1861
    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1862
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1865
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    if-nez v0, :cond_19f

    const-string v0, ""

    goto :goto_1a1

    :cond_19f
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    .line 1866
    :goto_1a1
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b4

    if-nez v16, :cond_1b4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b4

    const/16 v17, 0x1

    goto :goto_1b6

    :cond_1b4
    const/16 v17, 0x0

    .line 1867
    :goto_1b6
    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->containsToken(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1c2

    if-eqz v17, :cond_1bf

    goto :goto_1c2

    :cond_1bf
    const/16 v18, 0x0

    goto :goto_1c4

    :cond_1c2
    :goto_1c2
    const/16 v18, 0x1

    .line 1868
    :goto_1c4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1cf

    if-eqz v18, :cond_1cd

    goto :goto_1cf

    :cond_1cd
    const/4 v9, 0x0

    goto :goto_222

    .line 1869
    :cond_1cf
    :goto_1cf
    new-instance v5, Landroid/widget/TextView;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v18, :cond_1ee

    .line 1871
    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    sget-object v26, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->EMPTY:Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;

    move-object/from16 v22, v1

    move-object/from16 v23, v0

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move/from16 v27, v17

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    invoke-static/range {v22 .. v27}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    .line 1870
    :cond_1ee
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1873
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1874
    iget-object v2, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    const/high16 v3, 0x41800000    # 16.0f

    const/4 v4, 0x1

    const/16 v19, 0x0

    move-object v0, v6

    move-object v1, v5

    move-object v9, v5

    move/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine;->applyTextTypography(Landroid/widget/TextView;Lcom/gen5w/launcher/model/WidgetStyle;FZZ)V

    .line 1875
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1876
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1877
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1878
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 1880
    invoke-direct {v6, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1881
    invoke-virtual {v15, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_222
    if-nez v16, :cond_22d

    if-nez v18, :cond_22d

    if-eqz v11, :cond_229

    goto :goto_22d

    :cond_229
    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x1

    goto :goto_252

    .line 1885
    :cond_22d
    :goto_22d
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->dynamicTexts:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;

    if-eqz v16, :cond_236

    goto :goto_237

    :cond_236
    const/4 v12, 0x0

    :goto_237
    if-eqz v18, :cond_23b

    move-object v2, v9

    goto :goto_23c

    :cond_23b
    const/4 v2, 0x0

    :goto_23c
    if-eqz v11, :cond_240

    move-object v11, v10

    goto :goto_241

    :cond_240
    const/4 v11, 0x0

    :goto_241
    move-object v7, v1

    move-object v8, v14

    move-object v9, v12

    move-object v10, v2

    const/4 v2, 0x0

    const/4 v3, -0x1

    move/from16 v12, v16

    const/4 v4, 0x1

    move/from16 v13, v17

    .line 1888
    invoke-direct/range {v7 .. v13}, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;-><init>(Lcom/gen5w/launcher/model/WidgetSpec;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;ZZ)V

    .line 1885
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_252
    if-nez p2, :cond_25d

    .line 1892
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-static {v0}, Lcom/gen5w/launcher/render/LayoutEngine;->hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z

    move-result v0

    if-eqz v0, :cond_25d

    goto :goto_25e

    :cond_25d
    const/4 v4, 0x0

    .line 1895
    :goto_25e
    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->slot:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b5

    iget-object v0, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2b5

    .line 1896
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, v6, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1897
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v15, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1899
    new-instance v1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    iget-object v3, v14, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    .line 1900
    invoke-direct {v6, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v6, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v7, 0x42c80000    # 100.0f

    invoke-direct {v6, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v7

    iget-object v7, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v7}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveAccentColor(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v7

    invoke-direct {v1, v3, v5, v8, v7}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;-><init>(Ljava/lang/String;FFI)V

    .line 1901
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->attach(Landroid/widget/FrameLayout;Landroid/graphics/drawable/Drawable;)V

    .line 1902
    iget-object v3, v6, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v3, v3, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shortcutLeds:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v15, v0

    .line 1905
    :cond_2b5
    invoke-direct {v6, v15, v14, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;

    move-result-object v0

    .line 1906
    iget-object v1, v14, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {v6, v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1907
    invoke-direct {v6, v0, v14, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V

    return-object v0
.end method

.method private buildWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;
    .registers 7

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/AnalogClock;->make(Ljava/lang/Object;Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v0

    :cond_9
    const-string v0, "spacer"

    .line 1346
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1347
    new-instance p1, Landroid/view/View;

    iget-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_1b
    const-string v0, "divider"

    .line 1349
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 1350
    new-instance p2, Landroid/view/View;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1351
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    if-eqz v0, :cond_37

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v0, v0, Lcom/gen5w/launcher/model/WidgetStyle;->borderColor:I

    goto :goto_3a

    :cond_37
    const v0, 0x3364748b

    :goto_3a
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1352
    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    return-object p2

    :cond_43
    const-string v0, "text"

    .line 1355
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13f

    const-string v0, "sensor"

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13f

    const-string v0, "label"

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    goto/16 :goto_13f

    :cond_63
    const-string v0, "progress_bar"

    .line 1358
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 1359
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildProgressBarWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_72
    const-string v0, "icon"

    .line 1361
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13a

    const-string v0, "image"

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    goto/16 :goto_13a

    :cond_88
    const-string v0, "page_indicator"

    .line 1364
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 1365
    new-instance p2, Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1366
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_a4

    const/4 v1, 0x0

    goto :goto_a6

    :cond_a4
    const/16 v1, 0x8

    :goto_a6
    iget-object v3, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz v3, :cond_ad

    goto :goto_ae

    :cond_ad
    const/4 v2, 0x4

    :goto_ae
    invoke-direct {p0, p2, v0, v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInsetsOrDefault(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;II)V

    .line 1367
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyContainerStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1368
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p2, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->applyOpacity(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1369
    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->setTag(Ljava/lang/Object;)V

    .line 1370
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p1, p1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pageIndicatorSlots:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    :cond_c6
    const-string v0, "clock"

    .line 1373
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 1374
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildClockWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_d5
    const-string v0, "telemetry_badge"

    .line 1376
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e4

    .line 1377
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildTelemetryBadge(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_e4
    const-string v0, "soc_ring"

    .line 1379
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_135

    const-string v0, "ring_gauge"

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_135

    const-string v0, "telemetry_gauge"

    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    goto :goto_135

    :cond_103
    const-string v0, "ev_hero"

    .line 1382
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_112

    .line 1383
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildEvHeroWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_112
    const-string v0, "switcher_status"

    .line 1385
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 1386
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildSwitcherStatusWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_121
    const-string v0, "action_pill"

    .line 1388
    iget-object v1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_130

    .line 1389
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildActionPillWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 1391
    :cond_130
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildTileWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 1380
    :cond_135
    :goto_135
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildSocRingWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 1362
    :cond_13a
    :goto_13a
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildImageWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 1356
    :cond_13f
    :goto_13f
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->buildTextWidget(Lcom/gen5w/launcher/model/WidgetSpec;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private static collectKeysRecursive(Lcom/gen5w/launcher/model/LayoutNode;Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/model/LayoutNode;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 62
    instance-of v0, p0, Lcom/gen5w/launcher/model/PanelSpec;

    if-eqz v0, :cond_1c

    .line 63
    check-cast p0, Lcom/gen5w/launcher/model/PanelSpec;

    .line 64
    iget-object p0, p0, Lcom/gen5w/launcher/model/PanelSpec;->children:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/model/LayoutNode;

    .line 65
    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->collectKeysRecursive(Lcom/gen5w/launcher/model/LayoutNode;Ljava/util/Set;)V

    goto :goto_c

    .line 67
    :cond_1c
    instance-of v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;

    if-eqz v0, :cond_4a

    .line 68
    check-cast p0, Lcom/gen5w/launcher/model/WidgetSpec;

    .line 69
    iget-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3b

    .line 70
    iget-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 72
    :cond_3b
    iget-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->extractPlaceholderKeys(Ljava/lang/String;Ljava/util/Set;)V

    .line 73
    iget-object v0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->extractPlaceholderKeys(Ljava/lang/String;Ljava/util/Set;)V

    .line 74
    iget-object p0, p0, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->extractPlaceholderKeys(Ljava/lang/String;Ljava/util/Set;)V

    :cond_4a
    return-void
.end method

.method public static collectTelemetryKeys(Lcom/gen5w/launcher/model/ThemePack;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gen5w/launcher/model/ThemePack;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_10

    .line 55
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    if-eqz v1, :cond_10

    .line 56
    iget-object p0, p0, Lcom/gen5w/launcher/model/ThemePack;->root:Lcom/gen5w/launcher/model/PanelSpec;

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->collectKeysRecursive(Lcom/gen5w/launcher/model/LayoutNode;Ljava/util/Set;)V

    :cond_10
    return-object v0
.end method

.method private static containsToken(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_18

    const/16 v0, 0x7b

    .line 1999
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_18

    const/16 v1, 0x7d

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-le v1, p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method private createChildLayoutParams(Lcom/gen5w/launcher/model/PanelSpec;Lcom/gen5w/launcher/model/LayoutNode;IZ)Landroid/view/ViewGroup$LayoutParams;
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1283
    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    const/4 v6, 0x0

    if-eqz v5, :cond_16

    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    aget v5, v5, v6

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v5

    move v10, v5

    goto :goto_17

    :cond_16
    const/4 v10, 0x0

    .line 1284
    :goto_17
    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    const/4 v7, 0x1

    if-eqz v5, :cond_27

    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    aget v5, v5, v7

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v5

    move v11, v5

    goto :goto_28

    :cond_27
    const/4 v11, 0x0

    .line 1285
    :goto_28
    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    const/4 v8, 0x2

    if-eqz v5, :cond_38

    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    aget v5, v5, v8

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v5

    move v12, v5

    goto :goto_39

    :cond_38
    const/4 v12, 0x0

    .line 1286
    :goto_39
    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    const/4 v9, 0x3

    if-eqz v5, :cond_49

    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->marginPx:[I

    aget v5, v5, v9

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v5

    move v13, v5

    goto :goto_4a

    :cond_49
    const/4 v13, 0x0

    .line 1287
    :goto_4a
    instance-of v5, v2, Lcom/gen5w/launcher/model/WidgetSpec;

    if-eqz v5, :cond_54

    move-object v5, v2

    check-cast v5, Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v5, v5, Lcom/gen5w/launcher/model/WidgetSpec;->kind:Ljava/lang/String;

    goto :goto_56

    :cond_54
    const-string v5, ""

    :goto_56
    const-string v14, "freeform"

    .line 1289
    iget-object v15, v1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_98

    iget-object v14, v2, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    if-eqz v14, :cond_98

    .line 1290
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    aget v3, v3, v8

    .line 1291
    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget-object v4, v2, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    aget v4, v4, v9

    .line 1292
    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v4

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1293
    iget-object v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    aget v3, v3, v6

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v3

    add-int/2addr v3, v10

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1294
    iget-object v2, v2, Lcom/gen5w/launcher/model/LayoutNode;->bounds:[F

    aget v2, v2, v7

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v2

    add-int/2addr v2, v11

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    return-object v1

    :cond_98
    const-string v7, "grid"

    .line 1297
    iget-object v8, v1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, -0x1

    if-eqz v7, :cond_da

    .line 1298
    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;

    iget v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->colSpan:I

    iget v4, v2, Lcom/gen5w/launcher/model/LayoutNode;->rowSpan:I

    .line 1302
    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    if-lez v5, :cond_b6

    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v5

    move v14, v5

    goto :goto_b7

    :cond_b6
    const/4 v14, -0x1

    .line 1303
    :goto_b7
    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    if-lez v5, :cond_c4

    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    int-to-float v5, v5

    invoke-direct {v0, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v5

    move v15, v5

    goto :goto_c5

    :cond_c4
    const/4 v15, -0x1

    :goto_c5
    iget-object v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    .line 1304
    invoke-static {v5, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v16

    iget-object v2, v2, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    const/16 v5, 0x30

    .line 1305
    invoke-static {v2, v5}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v17

    move-object v7, v1

    move v8, v3

    move v9, v4

    invoke-direct/range {v7 .. v17}, Lcom/gen5w/launcher/render/LayoutEngine$GridPanelView$LayoutParams;-><init>(IIIIIIIIII)V

    return-object v1

    :cond_da
    const-string v7, "flex_row"

    .line 1307
    iget-object v9, v1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/high16 v9, 0x41b00000    # 22.0f

    const/4 v14, 0x0

    const/4 v15, -0x2

    if-eqz v7, :cond_14a

    const-string v1, "progress_bar"

    .line 1308
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f7

    const/high16 v1, 0x435c0000    # 220.0f

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v1

    move v15, v1

    .line 1309
    :cond_f7
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_ff

    const/4 v15, 0x0

    goto :goto_10b

    :cond_ff
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    if-lez v1, :cond_10b

    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    int-to-float v1, v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v1

    move v15, v1

    .line 1310
    :cond_10b
    :goto_10b
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    if-lez v1, :cond_117

    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    int-to-float v1, v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v8

    goto :goto_123

    :cond_117
    const-string v1, "progress_bar"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_123

    invoke-direct {v0, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v8

    .line 1311
    :cond_123
    :goto_123
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    invoke-direct {v1, v15, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1312
    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1313
    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-eqz p4, :cond_135

    if-lez p3, :cond_135

    move/from16 v3, p3

    goto :goto_136

    :cond_135
    const/4 v3, 0x0

    :goto_136
    add-int/2addr v12, v3

    .line 1314
    iput v12, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1315
    iput v13, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1316
    iget-object v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    iget-object v2, v2, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    const/16 v4, 0x10

    invoke-static {v3, v2, v6, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveCombinedGravity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v2

    if-eqz v2, :cond_149

    .line 1317
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    :cond_149
    return-object v1

    :cond_14a
    const-string v7, "flex_col"

    .line 1320
    iget-object v1, v1, Lcom/gen5w/launcher/model/PanelSpec;->layout:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a3

    .line 1321
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    if-lez v1, :cond_15f

    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    int-to-float v1, v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v8

    :cond_15f
    const-string v1, "progress_bar"

    .line 1322
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16c

    invoke-direct {v0, v9}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v1

    move v15, v1

    .line 1323
    :cond_16c
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    cmpl-float v1, v1, v14

    if-lez v1, :cond_174

    const/4 v15, 0x0

    goto :goto_180

    :cond_174
    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    if-lez v1, :cond_180

    iget v1, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    int-to-float v1, v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v1

    move v15, v1

    .line 1324
    :cond_180
    :goto_180
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v2, Lcom/gen5w/launcher/model/LayoutNode;->flexWeight:F

    invoke-direct {v1, v8, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1325
    iput v10, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1326
    iput v11, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1327
    iput v12, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eqz p4, :cond_194

    if-lez p3, :cond_194

    move/from16 v3, p3

    goto :goto_195

    :cond_194
    const/4 v3, 0x0

    :goto_195
    add-int/2addr v13, v3

    .line 1328
    iput v13, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1329
    iget-object v2, v2, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    invoke-static {v2, v6}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_1a2

    .line 1330
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    :cond_1a2
    return-object v1

    .line 1333
    :cond_1a3
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 1334
    iget v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    if-lez v3, :cond_1b1

    iget v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->width:I

    int-to-float v3, v3

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/LayoutEngine;->sx(F)I

    move-result v3

    goto :goto_1b2

    :cond_1b1
    const/4 v3, -0x2

    .line 1335
    :goto_1b2
    iget v4, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    if-lez v4, :cond_1bd

    iget v4, v2, Lcom/gen5w/launcher/model/LayoutNode;->height:I

    int-to-float v4, v4

    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->sy(F)I

    move-result v15

    :cond_1bd
    invoke-direct {v1, v3, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1336
    iput v10, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1337
    iput v11, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1338
    iput v12, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1339
    iput v13, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1340
    iget-object v3, v2, Lcom/gen5w/launcher/model/LayoutNode;->horizontalAlign:Ljava/lang/String;

    iget-object v2, v2, Lcom/gen5w/launcher/model/LayoutNode;->verticalAlign:Ljava/lang/String;

    invoke-static {v3, v2, v6, v6}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveCombinedGravity(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v2

    if-eqz v2, :cond_1d4

    .line 1341
    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :cond_1d4
    return-object v1
.end method

.method private createIconOrAnimView(Lcom/gen5w/launcher/model/WidgetSpec;I)Landroid/view/View;
    .registers 10

    .line 1912
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    if-eqz v0, :cond_3a

    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3a

    .line 1913
    new-instance p2, Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p2, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;-><init>(Landroid/content/Context;)V

    .line 1914
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->animIcon:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1915
    invoke-static {v3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->isGifAsset(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1916
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v3, v0}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGif(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;I)V

    goto :goto_36

    .line 1918
    :cond_2a
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v4, p1, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimFps:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p2

    invoke-virtual/range {v1 .. v6}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setFrames(Lcom/gen5w/launcher/render/AssetResolver;Ljava/lang/String;IZI)V

    .line 1920
    :goto_36
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->registerMediaLayerAnim(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    return-object p2

    .line 1923
    :cond_3a
    iget-object v0, p1, Lcom/gen5w/launcher/model/WidgetSpec;->icon:Ljava/lang/String;

    iget-object p1, p1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->iconTint:I

    invoke-direct {p0, v0, p2, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->createIconView(Ljava/lang/String;II)Landroid/widget/ImageView;

    move-result-object p1

    return-object p1
.end method

.method private createIconView(Ljava/lang/String;II)Landroid/widget/ImageView;
    .registers 5

    .line 1927
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/render/AssetResolver;->loadDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_a

    const/4 p1, 0x0

    return-object p1

    .line 1931
    :cond_a
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p3, :cond_15

    .line 1933
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p3, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1935
    :cond_15
    new-instance p3, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1936
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1937
    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1938
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setMinimumWidth(I)V

    .line 1939
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setMinimumHeight(I)V

    return-object p3
.end method

.method private effectiveAccentColor(Lcom/gen5w/launcher/model/WidgetStyle;)I
    .registers 3

    if-eqz p1, :cond_9

    .line 1066
    iget-boolean v0, p1, Lcom/gen5w/launcher/model/WidgetStyle;->hasAccentColorOverride:Z

    if-eqz v0, :cond_9

    .line 1067
    iget p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    return p1

    .line 1069
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v0, :cond_1a

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object p1, p1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget p1, p1, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    goto :goto_22

    :cond_1a
    if-eqz p1, :cond_1f

    iget p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    goto :goto_22

    :cond_1f
    const p1, -0xc74208

    :goto_22
    return p1
.end method

.method private effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I
    .registers 3

    if-eqz p1, :cond_9

    .line 1059
    iget-boolean v0, p1, Lcom/gen5w/launcher/model/WidgetStyle;->hasCornerRadiusOverride:Z

    if-eqz v0, :cond_9

    .line 1060
    iget p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    return p1

    .line 1062
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v0, v0, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    if-eqz v0, :cond_1a

    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object p1, p1, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget p1, p1, Lcom/gen5w/launcher/model/ThemeTokens;->cornerRadiusPx:I

    goto :goto_21

    :cond_1a
    if-eqz p1, :cond_1f

    iget p1, p1, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    goto :goto_21

    :cond_1f
    const/16 p1, 0x14

    :goto_21
    return p1
.end method

.method private static extractPlaceholderKeys(Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_45

    .line 79
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_45

    :cond_9
    const/4 v0, 0x0

    .line 81
    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_44

    const/16 v1, 0x7b

    .line 82
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    if-gez v0, :cond_19

    goto :goto_44

    :cond_19
    const/16 v1, 0x7d

    add-int/lit8 v0, v0, 0x1

    .line 84
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_24

    goto :goto_44

    .line 86
    :cond_24
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_41

    const-string v2, "value"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_41

    .line 88
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_41
    add-int/lit8 v0, v1, 0x1

    goto :goto_a

    :cond_44
    :goto_44
    return-void

    :cond_45
    :goto_45
    return-void
.end method

.method private finalizeInteractiveOrStatic(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)V
    .registers 4

    if-eqz p3, :cond_d

    .line 1986
    iget-object p3, p2, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p1, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyInteractiveStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1987
    iget-object p3, p2, Lcom/gen5w/launcher/model/LayoutNode;->action:Lcom/gen5w/launcher/model/ActionSpec;

    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->bindClickAndAnim(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Lcom/gen5w/launcher/model/ActionSpec;)V

    goto :goto_1c

    .line 1989
    :cond_d
    iget-object p3, p2, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    invoke-direct {p0, p1, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->applyContainerStyle(Landroid/view/View;Lcom/gen5w/launcher/model/WidgetStyle;)V

    .line 1990
    iget-object p2, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/WidgetAnimator;->attach(Landroid/view/View;Lcom/gen5w/launcher/model/AnimationSpec;Z)Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/LayoutEngine;->registerIdleAnim(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)V

    :goto_1c
    return-void
.end method

.method private static hasAction(Lcom/gen5w/launcher/model/ActionSpec;)Z
    .registers 2

    if-eqz p0, :cond_1a

    .line 1995
    iget-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "none"

    iget-object p0, p0, Lcom/gen5w/launcher/model/ActionSpec;->type:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method private static makeStateDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 2078
    iget v0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->bgColor:I

    invoke-static {p0, v0, p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->buildFillDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-static {p1, v0, p3}, Lcom/gen5w/launcher/render/Glass;->wrap(Landroid/graphics/drawable/Drawable;IF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 2079
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2080
    iget p0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->pressedColor:I

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2081
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p0, 0x1

    if-lez p2, :cond_21

    add-int/2addr p2, p0

    const p3, -0x33000001    # -1.3421772E8f

    .line 2083
    invoke-virtual {v0, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2085
    :cond_21
    new-instance p2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 2086
    new-array p0, p0, [I

    const p3, 0x10100a7

    const/4 v1, 0x0

    aput p3, p0, v1

    invoke-virtual {p2, p0, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 2087
    new-array p0, v1, [I

    invoke-virtual {p2, p0, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p2
.end method

.method private populateStandalonePageIndicators()V
    .registers 19

    move-object/from16 v0, p0

    .line 1139
    iget-object v1, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_af

    iget-object v1, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pageIndicatorSlots:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    goto/16 :goto_af

    .line 1142
    :cond_18
    iget-object v1, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/HorizontalPagerView;

    .line 1143
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v2, v2, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pageIndicatorSlots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2b
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ae

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/FrameLayout;

    .line 1144
    invoke-virtual {v12}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1145
    invoke-virtual {v12}, Landroid/widget/FrameLayout;->getTag()Ljava/lang/Object;

    move-result-object v2

    .line 1146
    instance-of v3, v2, Lcom/gen5w/launcher/model/WidgetSpec;

    const/4 v4, 0x1

    const/4 v13, -0x2

    if-nez v3, :cond_68

    .line 1147
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_50

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_56

    :cond_50
    iget-object v2, v0, Lcom/gen5w/launcher/render/LayoutEngine;->pack:Lcom/gen5w/launcher/model/ThemePack;

    iget-object v2, v2, Lcom/gen5w/launcher/model/ThemePack;->tokens:Lcom/gen5w/launcher/model/ThemeTokens;

    iget v2, v2, Lcom/gen5w/launcher/model/ThemeTokens;->accentColor:I

    .line 1148
    :goto_56
    new-instance v3, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    iget-object v5, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {v3, v5, v1, v2, v4}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;IZ)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x11

    invoke-direct {v2, v13, v13, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v12, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2b

    .line 1152
    :cond_68
    check-cast v2, Lcom/gen5w/launcher/model/WidgetSpec;

    .line 1153
    invoke-static {v2}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveEffectiveIndicator(Lcom/gen5w/launcher/model/LayoutNode;)Lcom/gen5w/launcher/model/IndicatorStyle;

    move-result-object v5

    .line 1154
    invoke-virtual {v5}, Lcom/gen5w/launcher/model/IndicatorStyle;->isDisabled()Z

    move-result v3

    if-eqz v3, :cond_75

    goto :goto_2b

    .line 1157
    :cond_75
    iget-object v3, v5, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result v14

    .line 1158
    iget-object v3, v2, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetStyle;->verticalAlign:Ljava/lang/String;

    const/16 v4, 0x10

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result v15

    .line 1159
    new-instance v10, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;

    iget-object v3, v0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    iget-object v2, v2, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v6, v2, Lcom/gen5w/launcher/model/WidgetStyle;->accentColor:I

    iget-object v7, v0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    iget v8, v0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleX:F

    iget v9, v0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleY:F

    iget v4, v0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleMin:F

    move-object v2, v10

    move/from16 v16, v4

    move-object v4, v1

    move-object/from16 v17, v10

    move/from16 v10, v16

    invoke-direct/range {v2 .. v10}, Lcom/gen5w/launcher/render/HorizontalPagerView$PageDotsBar;-><init>(Landroid/content/Context;Lcom/gen5w/launcher/render/HorizontalPagerView;Lcom/gen5w/launcher/model/IndicatorStyle;ILcom/gen5w/launcher/render/AssetResolver;FFF)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    or-int v3, v14, v15

    invoke-direct {v2, v13, v13, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    move-object/from16 v3, v17

    invoke-virtual {v12, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2b

    :cond_ae
    return-void

    :cond_af
    :goto_af
    return-void
.end method

.method private registerCardFrameAnim(Lcom/gen5w/launcher/render/InteractiveCardFrame;)V
    .registers 6

    if-eqz p1, :cond_11

    .line 1080
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;

    iget v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, p1, v3}, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;-><init>(ILcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Lcom/gen5w/launcher/render/InteractiveCardFrame;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    return-void
.end method

.method private registerIdleAnim(Lcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;)V
    .registers 6

    if-eqz p1, :cond_11

    .line 1074
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;

    iget v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3, v3}, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;-><init>(ILcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Lcom/gen5w/launcher/render/InteractiveCardFrame;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    return-void
.end method

.method private registerMediaLayerAnim(Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V
    .registers 6

    if-eqz p1, :cond_11

    .line 1086
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object v0, v0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    new-instance v1, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;

    iget v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->currentBuildPageIndex:I

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3, p1}, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;-><init>(ILcom/gen5w/launcher/render/WidgetAnimator$IdleHandle;Lcom/gen5w/launcher/render/InteractiveCardFrame;Lcom/gen5w/launcher/render/AnimatedMediaLayer;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    return-void
.end method

.method private static resolveCombinedGravity(Ljava/lang/String;Ljava/lang/String;II)I
    .registers 4

    .line 2017
    invoke-static {p0, p2}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveHorizontalGravity(Ljava/lang/String;I)I

    move-result p0

    .line 2018
    invoke-static {p1, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->resolveVerticalGravity(Ljava/lang/String;I)I

    move-result p1

    if-nez p0, :cond_b

    return p1

    :cond_b
    if-nez p1, :cond_e

    return p0

    :cond_e
    or-int/2addr p0, p1

    return p0
.end method

.method private static resolveEffectiveIndicator(Lcom/gen5w/launcher/model/LayoutNode;)Lcom/gen5w/launcher/model/IndicatorStyle;
    .registers 4

    if-eqz p0, :cond_d

    .line 1106
    iget-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->indicator:Lcom/gen5w/launcher/model/IndicatorStyle;

    if-eqz v0, :cond_d

    .line 1107
    iget-object v0, p0, Lcom/gen5w/launcher/model/LayoutNode;->indicator:Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-virtual {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;->copy()Lcom/gen5w/launcher/model/IndicatorStyle;

    move-result-object v0

    goto :goto_12

    .line 1108
    :cond_d
    new-instance v0, Lcom/gen5w/launcher/model/IndicatorStyle;

    invoke-direct {v0}, Lcom/gen5w/launcher/model/IndicatorStyle;-><init>()V

    :goto_12
    if-eqz p0, :cond_a3

    .line 1109
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    if-eqz v1, :cond_a3

    .line 1110
    iget-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    if-eqz v1, :cond_2c

    .line 1111
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->textAlign:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->align:Ljava/lang/String;

    .line 1113
    :cond_2c
    iget-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    if-eqz v1, :cond_40

    .line 1114
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->fontFamily:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontFamily:Ljava/lang/String;

    .line 1116
    :cond_40
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->indicator:Lcom/gen5w/launcher/model/IndicatorStyle;

    if-nez v1, :cond_a3

    instance-of v1, p0, Lcom/gen5w/launcher/model/WidgetSpec;

    if-eqz v1, :cond_a3

    .line 1117
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_61

    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    const/high16 v2, 0x41d00000    # 26.0f

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_61

    .line 1118
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->titleSizePx:F

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->textSizePx:F

    .line 1120
    :cond_61
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    const/16 v2, 0x14

    if-eq v1, v2, :cond_6f

    .line 1121
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->cornerRadiusPx:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->cornerRadiusPx:I

    .line 1123
    :cond_6f
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    const v2, -0xe0a07

    if-eq v1, v2, :cond_7e

    .line 1124
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->textColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->activeTextColor:I

    .line 1126
    :cond_7e
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    const v2, -0x6b5c48

    if-eq v1, v2, :cond_8d

    .line 1127
    iget-object v1, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v1, v1, Lcom/gen5w/launcher/model/WidgetStyle;->subTextColor:I

    iput v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->inactiveTextColor:I

    :cond_8d
    const-string v1, "normal"

    .line 1129
    iget-object v2, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-object v2, v2, Lcom/gen5w/launcher/model/WidgetStyle;->fontWeight:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9d

    const-string v1, "normal"

    .line 1130
    iput-object v1, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontWeight:Ljava/lang/String;

    .line 1132
    :cond_9d
    iget-object p0, p0, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget-boolean p0, p0, Lcom/gen5w/launcher/model/WidgetStyle;->fontItalic:Z

    iput-boolean p0, v0, Lcom/gen5w/launcher/model/IndicatorStyle;->fontItalic:Z

    :cond_a3
    return-object v0
.end method

.method private static resolveHorizontalGravity(Ljava/lang/String;I)I
    .registers 3

    const-string v0, "center"

    .line 2003
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const-string v0, "right"

    .line 2004
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x5

    return p0

    :cond_14
    const-string v0, "left"

    .line 2005
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x3

    return p0

    :cond_1e
    return p1
.end method

.method private static resolveVerticalGravity(Ljava/lang/String;I)I
    .registers 3

    const-string v0, "top"

    .line 2010
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 p0, 0x30

    return p0

    :cond_b
    const-string v0, "bottom"

    .line 2011
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/16 p0, 0x50

    return p0

    :cond_16
    const-string v0, "center"

    .line 2012
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/16 p0, 0x10

    return p0

    :cond_21
    return p1
.end method

.method private smin(F)I
    .registers 3

    .line 2131
    iget v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleMin:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private sx(F)I
    .registers 3

    .line 2123
    iget v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleX:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private sy(F)I
    .registers 3

    .line 2127
    iget v0, p0, Lcom/gen5w/launcher/render/LayoutEngine;->scaleY:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private wrapContainerEffectsIfNeeded(Landroid/view/View;Lcom/gen5w/launcher/model/LayoutNode;Z)Landroid/view/View;
    .registers 8

    .line 1944
    iget-object v0, p2, Lcom/gen5w/launcher/model/LayoutNode;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    .line 1945
    iget-object v1, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    if-eqz v1, :cond_11

    iget-object v1, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    if-eqz v1, :cond_11

    iget-object v1, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/AnimationSpec;->idleEffect:Ljava/lang/String;

    goto :goto_13

    :cond_11
    const-string v1, "none"

    .line 1946
    :goto_13
    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_46

    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_46

    const-string v2, "shimmer"

    .line 1947
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "glow"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "border_glow"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const-string v2, "ev_reactive"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    goto :goto_46

    :cond_44
    const/4 v2, 0x0

    goto :goto_47

    :cond_46
    :goto_46
    const/4 v2, 0x1

    :goto_47
    if-eqz v2, :cond_94

    if-eqz p3, :cond_60

    .line 1948
    iget-boolean p3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->transparent:Z

    if-eqz p3, :cond_60

    iget-object p3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgAnimAsset:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_60

    iget-object p3, v0, Lcom/gen5w/launcher/model/WidgetStyle;->bgBitmapAsset:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_60

    goto :goto_94

    .line 1951
    :cond_60
    new-instance p3, Lcom/gen5w/launcher/render/InteractiveCardFrame;

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->context:Landroid/content/Context;

    invoke-direct {p3, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;-><init>(Landroid/content/Context;)V

    .line 1952
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p1, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1954
    iget-object p1, p2, Lcom/gen5w/launcher/model/LayoutNode;->animation:Lcom/gen5w/launcher/model/AnimationSpec;

    iget-object p2, p0, Lcom/gen5w/launcher/render/LayoutEngine;->assets:Lcom/gen5w/launcher/render/AssetResolver;

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/LayoutEngine;->effectiveCornerRadiusPx(Lcom/gen5w/launcher/model/WidgetStyle;)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/LayoutEngine;->smin(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3, v0, p1, p2, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->configureVisualEffects(Lcom/gen5w/launcher/model/WidgetStyle;Lcom/gen5w/launcher/model/AnimationSpec;Lcom/gen5w/launcher/render/AssetResolver;F)V

    .line 1955
    invoke-direct {p0, p3}, Lcom/gen5w/launcher/render/LayoutEngine;->registerCardFrameAnim(Lcom/gen5w/launcher/render/InteractiveCardFrame;)V

    const-string p1, "ev_reactive"

    .line 1956
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_93

    .line 1957
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine;->bindings:Lcom/gen5w/launcher/render/LayoutEngine$Bindings;

    iget-object p1, p1, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evReactiveCards:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_93
    return-object p3

    :cond_94
    :goto_94
    return-object p1
.end method
