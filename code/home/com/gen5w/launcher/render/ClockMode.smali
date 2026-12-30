.class public final Lcom/gen5w/launcher/render/ClockMode;
.super Ljava/lang/Object;
.source "ClockMode.java"


# static fields
.field private static final H24:Ljava/text/SimpleDateFormat;

.field private static final HOOKED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final KDATE:Ljava/text/SimpleDateFormat;

.field private static volatile h24:Z

.field private static last12:Ljava/text/SimpleDateFormat;

.field private static lastViews:Ljava/util/List;

.field private static loaded:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 25
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/ClockMode;->HOOKED:Ljava/util/Map;

    .line 26
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/gen5w/launcher/render/ClockMode;->H24:Ljava/text/SimpleDateFormat;

    .line 27
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "M\uc6d4 d\uc77c(E)"

    sget-object v2, Ljava/util/Locale;->KOREAN:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/gen5w/launcher/render/ClockMode;->KDATE:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .prologue
    .line 24
    sget-boolean v0, Lcom/gen5w/launcher/render/ClockMode;->h24:Z

    return v0
.end method

.method static synthetic access$002(Z)Z
    .registers 1

    .prologue
    .line 24
    sput-boolean p0, Lcom/gen5w/launcher/render/ClockMode;->h24:Z

    return p0
.end method

.method static synthetic access$100(Ljava/util/Date;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 24
    invoke-static {p0}, Lcom/gen5w/launcher/render/ClockMode;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$200()Ljava/util/List;
    .registers 1

    .prologue
    .line 24
    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->lastViews:Ljava/util/List;

    return-object v0
.end method

.method public static date(Ljava/util/Date;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 31
    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->KDATE:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static format(Ljava/util/Date;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 88
    sget-boolean v0, Lcom/gen5w/launcher/render/ClockMode;->h24:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->H24:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 89
    :goto_a
    return-object v0

    :cond_b
    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->last12:Ljava/text/SimpleDateFormat;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->last12:Ljava/text/SimpleDateFormat;

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_16
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm a"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    goto :goto_a
.end method

.method private static hook(Landroid/widget/TextView;)V
    .registers 5

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 93
    sget-boolean v0, Lcom/gen5w/launcher/render/ClockMode;->loaded:Z

    if-nez v0, :cond_1a

    .line 94
    sput-boolean v3, Lcom/gen5w/launcher/render/ClockMode;->loaded:Z

    .line 95
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_center_ring"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "clock24"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/render/ClockMode;->h24:Z

    .line 99
    :cond_1a
    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->HOOKED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 117
    :goto_22
    return-void

    .line 100
    :cond_23
    sget-object v0, Lcom/gen5w/launcher/render/ClockMode;->HOOKED:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    invoke-virtual {p0, v3}, Landroid/view/View;->setClickable(Z)V

    .line 102
    new-instance v0, Lcom/gen5w/launcher/render/ClockMode$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/ClockMode$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_22
.end method

.method private static oneLine(Landroid/widget/TextView;)V
    .registers 16

    .prologue
    const/high16 v14, 0x3f000000    # 0.5f

    const/4 v13, 0x0

    const/4 v8, 0x1

    const/4 v12, -0x2

    const/4 v5, 0x0

    .line 36
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 37
    instance-of v1, v0, Landroid/widget/LinearLayout;

    if-nez v1, :cond_f

    .line 64
    :goto_e
    return-void

    .line 38
    :cond_f
    check-cast v0, Landroid/widget/LinearLayout;

    .line 39
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 40
    :cond_1a
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 41
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v9, v1, v2

    move v4, v5

    .line 42
    :goto_26
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v4, v1, :cond_9c

    .line 43
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 44
    invoke-static {v3}, Lcom/gen5w/launcher/render/KmWeather;->isMine(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 42
    :cond_36
    :goto_36
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_26

    .line 45
    :cond_3a
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 46
    instance-of v1, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_93

    move-object v1, v2

    .line 47
    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    move-object v6, v1

    .line 51
    :goto_46
    iget v1, v6, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-ne v1, v12, :cond_56

    iget v1, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v1, v1, v13

    if-nez v1, :cond_56

    iget v1, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v7, 0x50

    if-eq v1, v7, :cond_9a

    :cond_56
    move v7, v8

    .line 52
    :goto_57
    iput v12, v6, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 53
    iput v13, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 54
    const/16 v1, 0x50

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 55
    if-eq v3, p0, :cond_8b

    instance-of v1, v3, Landroid/widget/TextView;

    if-eqz v1, :cond_8b

    move-object v1, v3

    .line 56
    check-cast v1, Landroid/widget/TextView;

    .line 57
    mul-float v10, v9, v14

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 58
    iget v11, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    if-ne v11, v10, :cond_76

    iget v11, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-eqz v11, :cond_7b

    :cond_76
    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    move v7, v8

    .line 59
    :cond_7b
    invoke-virtual {v1}, Landroid/widget/TextView;->getTextSize()F

    move-result v10

    sub-float/2addr v10, v9

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v14

    if-lez v10, :cond_8b

    invoke-virtual {v1, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 61
    :cond_8b
    if-nez v7, :cond_8f

    if-eq v6, v2, :cond_36

    :cond_8f
    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_36

    .line 48
    :cond_93
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object v6, v1

    goto :goto_46

    :cond_9a
    move v7, v5

    .line 51
    goto :goto_57

    .line 63
    :cond_9c
    invoke-static {v0, p0}, Lcom/gen5w/launcher/render/KmWeather;->tick(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    goto/16 :goto_e
.end method

.method public static time(Ljava/text/SimpleDateFormat;Ljava/util/Date;Ljava/util/List;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 74
    sput-object p0, Lcom/gen5w/launcher/render/ClockMode;->last12:Ljava/text/SimpleDateFormat;

    .line 75
    sput-object p2, Lcom/gen5w/launcher/render/ClockMode;->lastViews:Ljava/util/List;

    .line 76
    if-eqz p2, :cond_26

    .line 77
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 78
    instance-of v0, v1, Landroid/widget/TextView;

    if-eqz v0, :cond_a

    move-object v0, v1

    .line 79
    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ClockMode;->hook(Landroid/widget/TextView;)V

    .line 80
    :try_start_1e
    check-cast v1, Landroid/widget/TextView;

    invoke-static {v1}, Lcom/gen5w/launcher/render/ClockMode;->oneLine(Landroid/widget/TextView;)V
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_23} :catch_24

    goto :goto_a

    :catch_24
    move-exception v0

    goto :goto_a

    .line 84
    :cond_26
    invoke-static {p1}, Lcom/gen5w/launcher/render/ClockMode;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
