.class final Lcom/gen5w/launcher/StockButtonsOverlay;
.super Landroid/widget/FrameLayout;
.source "StockButtonsOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/StockButtonsOverlay$Listener;
    }
.end annotation


# static fields
.field private static final FILTER_ALL:Ljava/lang/String; = "All"


# instance fields
.field private final allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            ">;"
        }
    .end annotation
.end field

.field private final availabilityCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final filterBar:Landroid/widget/LinearLayout;

.field private hideMissing:Z

.field private final lastOutputView:Landroid/widget/TextView;

.field private final lastResultById:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final listHost:Landroid/widget/LinearLayout;

.field private final listener:Lcom/gen5w/launcher/StockButtonsOverlay$Listener;

.field private selectedCategory:Ljava/lang/String;

.field private final sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private final summaryLabel:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/StockButtonsOverlay$Listener;)V
    .registers 15

    .line 52
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->availabilityCache:Ljava/util/Map;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastResultById:Ljava/util/Map;

    const-string v0, "All"

    .line 48
    iput-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    .line 53
    iput-object p2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    .line 54
    iput-object p3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listener:Lcom/gen5w/launcher/StockButtonsOverlay$Listener;

    .line 55
    invoke-static {}, Lcom/gen5w/launcher/action/StockMenuCatalog;->buildAll()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->allItems:Ljava/util/List;

    .line 56
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->resolveAvailabilities()V

    const p2, -0x11f9f4ee

    .line 58
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/StockButtonsOverlay;->setBackgroundColor(I)V

    const/4 p2, 0x1

    .line 59
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/StockButtonsOverlay;->setClickable(Z)V

    .line 61
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    const/16 v2, 0x20

    .line 63
    invoke-virtual {p3, v2, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 64
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v1}, Lcom/gen5w/launcher/StockButtonsOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 69
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0xa

    .line 70
    invoke-virtual {v1, v0, v0, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 72
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 74
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "Stock Launcher_WP3 Buttons Tester"

    .line 75
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x41e00000    # 28.0f

    .line 78
    invoke-virtual {v6, v0, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 79
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->summaryLabel:Landroid/widget/TextView;

    .line 80
    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->summaryLabel:Landroid/widget/TextView;

    const v8, -0x6b5c48

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->summaryLabel:Landroid/widget/TextView;

    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v0, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 82
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    iget-object v6, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->summaryLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v0, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "Setup Theme Lab"

    const v6, -0xf1c4c2

    const v9, -0xef467f

    const/high16 v10, 0x41800000    # 16.0f

    .line 86
    invoke-static {p1, v5, v6, v9, v10}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v5

    .line 87
    new-instance v6, Lcom/gen5w/launcher/StockButtonsOverlay$1;

    invoke-direct {v6, p0}, Lcom/gen5w/launcher/StockButtonsOverlay$1;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 98
    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 99
    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "Close"

    const v6, -0xe1d6c5

    const v9, -0x9b8b75

    const/high16 v10, 0x41900000    # 18.0f

    .line 101
    invoke-static {p1, v5, v6, v9, v10}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v5

    .line 102
    new-instance v6, Lcom/gen5w/launcher/StockButtonsOverlay$2;

    invoke-direct {v6, p0}, Lcom/gen5w/launcher/StockButtonsOverlay$2;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    .line 116
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 118
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v0, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    .line 123
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    const-string v5, "Tap [Test (App)] or [Test (Root am)] on any stock button below to verify on unit."

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    const v5, -0x1d1710

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 125
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 126
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v1, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 127
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    invoke-virtual {v1, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 128
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 129
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 130
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    const v3, -0x27f2e4d2

    const v4, 0x5538bdf8

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v6, 0x2

    invoke-static {v3, v4, v5, v6}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 131
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 133
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 134
    iget-object v3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    invoke-virtual {p3, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 137
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listHost:Landroid/widget/LinearLayout;

    .line 138
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 139
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listHost:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {p2, v2, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v2, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V

    .line 145
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildList()V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/StockButtonsOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/StockButtonsOverlay;)Lcom/gen5w/launcher/StockButtonsOverlay$Listener;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listener:Lcom/gen5w/launcher/StockButtonsOverlay$Listener;

    return-object p0
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/StockButtonsOverlay;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/StockButtonsOverlay;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/StockButtonsOverlay;)V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildList()V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/StockButtonsOverlay;)Z
    .registers 1

    .line 30
    iget-boolean p0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    return p0
.end method

.method static synthetic access$502(Lcom/gen5w/launcher/StockButtonsOverlay;Z)Z
    .registers 2

    .line 30
    iput-boolean p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    return p1
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/StockButtonsOverlay;->recordResult(Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method

.method private buildItemCard(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Landroid/view/View;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 257
    iget-object v3, v0, Lcom/gen5w/launcher/StockButtonsOverlay;->availabilityCache:Ljava/util/Map;

    iget-object v4, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "MISSING"

    .line 258
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_2d

    const-string v4, "PKG MISSING"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    const-string v4, "NO ACT"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v4, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v4, 0x1

    :goto_2e
    const-string v7, "BCAST"

    .line 259
    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_41

    const-string v7, "PKG+BCAST"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3f

    goto :goto_41

    :cond_3f
    const/4 v7, 0x0

    goto :goto_42

    :cond_41
    :goto_41
    const/4 v7, 0x1

    .line 261
    :goto_42
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0xc

    const/16 v10, 0x10

    .line 263
    invoke-virtual {v8, v10, v9, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v4, :cond_57

    const v9, -0x66f3ece0

    goto :goto_5a

    :cond_57
    const v9, -0x27eee3d3

    :goto_5a
    if-eqz v4, :cond_60

    const v11, 0x33475569

    goto :goto_69

    :cond_60
    if-eqz v7, :cond_66

    const v11, 0x5538bdf8

    goto :goto_69

    :cond_66
    const v11, 0x5510b981

    :goto_69
    const/4 v12, 0x2

    const/high16 v13, 0x41600000    # 14.0f

    .line 264
    invoke-static {v9, v11, v13, v12}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 268
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 269
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 270
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 272
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 273
    iget-object v12, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v12, -0x1

    const v14, -0x6b5c48

    if-eqz v4, :cond_92

    const v15, -0x6b5c48

    goto :goto_93

    :cond_92
    const/4 v15, -0x1

    .line 274
    :goto_93
    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v15, 0x41980000    # 19.0f

    .line 276
    invoke-virtual {v11, v6, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 277
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 278
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 279
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v15, v6, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 282
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 283
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 284
    invoke-virtual {v11, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v3, 0x4

    const/16 v15, 0xa

    .line 285
    invoke-virtual {v11, v15, v3, v15, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v13, 0x41000000    # 8.0f

    if-eqz v4, :cond_e3

    const v4, -0x35a5b

    .line 287
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v4, 0x667f1d1d

    const v7, -0x7710bbbc

    .line 288
    invoke-static {v4, v7, v13, v5}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_10c

    :cond_e3
    if-eqz v7, :cond_f9

    const v4, -0x822c04

    .line 290
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v4, 0x660e4a6f

    const v7, -0x77c74208

    .line 291
    invoke-static {v4, v7, v13, v5}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_10c

    :cond_f9
    const v4, -0x911849

    .line 293
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v4, 0x66065f46

    const v7, -0x77ef467f

    .line 294
    invoke-static {v4, v7, v13, v5}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 296
    :goto_10c
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 297
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 300
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 301
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "  \u2022  "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->smaliRef:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "  \u2022  "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->describeTarget()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 303
    invoke-virtual {v4, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 304
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 305
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 306
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 308
    iput v3, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v3, 0x8

    .line 309
    iput v3, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 310
    invoke-virtual {v8, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 314
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 315
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 317
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 318
    iget-object v11, v0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastResultById:Ljava/util/Map;

    iget-object v12, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    if-nez v11, :cond_17d

    const-string v12, "Untested"

    goto :goto_17e

    :cond_17d
    move-object v12, v11

    .line 319
    :goto_17e
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 320
    invoke-static {v11}, Lcom/gen5w/launcher/StockButtonsOverlay;->colorForResult(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 321
    invoke-virtual {v9, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 322
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 323
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const-string v5, "Test (App)"

    const v7, -0xf1b591

    const v11, -0xc74208

    const/high16 v12, 0x41600000    # 14.0f

    .line 325
    invoke-static {v1, v5, v7, v11, v12}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v5

    .line 326
    new-instance v7, Lcom/gen5w/launcher/StockButtonsOverlay$5;

    invoke-direct {v7, v0, v2, v9}, Lcom/gen5w/launcher/StockButtonsOverlay$5;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Landroid/widget/TextView;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 334
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 336
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 337
    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    iget-object v3, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v5, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-eq v3, v5, :cond_1d9

    const-string v3, "Test (Root am)"

    const v5, -0xcee4b2

    const v7, -0x587406

    const/high16 v11, 0x41600000    # 14.0f

    .line 340
    invoke-static {v1, v3, v5, v7, v11}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v1

    .line 341
    new-instance v3, Lcom/gen5w/launcher/StockButtonsOverlay$6;

    invoke-direct {v3, v0, v2, v9}, Lcom/gen5w/launcher/StockButtonsOverlay$6;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Landroid/widget/TextView;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 355
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 357
    iput v15, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 358
    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 361
    :cond_1d9
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v6, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v8
.end method

.method private static colorForResult(Ljava/lang/String;)I
    .registers 2

    if-nez p0, :cond_6

    const p0, -0x9b8b75

    return p0

    :cond_6
    const-string v0, "OK:"

    .line 377
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const p0, -0xcb2c67

    return p0

    :cond_12
    const-string v0, "ERR:"

    .line 378
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const p0, -0x78e8f

    return p0

    :cond_1e
    const p0, -0x440dc

    return p0
.end method

.method private static makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 395
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 396
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 397
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 398
    invoke-virtual {v0, p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private static makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;
    .registers 6

    .line 383
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 384
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 385
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 386
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    .line 387
    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 388
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p0, 0x8

    const/16 p1, 0xe

    .line 389
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p0, 0x41200000    # 10.0f

    const/4 p1, 0x2

    .line 390
    invoke-static {p2, p3, p0, p1}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBox(IIFI)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private rebuildFilters()V
    .registers 10

    .line 162
    invoke-virtual {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 163
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const-string v2, "All"

    const-string v3, "Climate & EV"

    const-string v4, "Navi & Vehicle"

    const-string v5, "Radio & Media"

    const-string v6, "Phone & Rear"

    const-string v7, "System & Tools"

    .line 164
    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 172
    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1c
    const/high16 v5, 0x41700000    # 15.0f

    if-ge v4, v2, :cond_58

    aget-object v6, v1, v4

    .line 173
    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2e

    const v8, -0xf1b591

    goto :goto_31

    :cond_2e
    const v8, -0xece2d3

    :goto_31
    if-eqz v7, :cond_37

    const v7, -0xc74208

    goto :goto_3a

    :cond_37
    const v7, -0xccbeab

    .line 174
    :goto_3a
    invoke-static {v0, v6, v8, v7, v5}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v5

    .line 176
    new-instance v7, Lcom/gen5w/launcher/StockButtonsOverlay$3;

    invoke-direct {v7, p0, v6}, Lcom/gen5w/launcher/StockButtonsOverlay$3;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    .line 187
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 188
    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    .line 191
    :cond_58
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 192
    iget-object v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x1

    invoke-direct {v4, v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    iget-boolean v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    if-eqz v1, :cond_71

    const-string v1, "Showing: Available Only"

    goto :goto_8d

    :cond_71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Showing: All ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 195
    :goto_8d
    iget-boolean v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    if-eqz v2, :cond_95

    const v2, -0xf9a0ba

    goto :goto_98

    :cond_95
    const v2, -0xe1d6c5

    .line 196
    :goto_98
    iget-boolean v3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    if-eqz v3, :cond_a0

    const v3, -0xef467f

    goto :goto_a3

    :cond_a0
    const v3, -0xb8aa97

    .line 194
    :goto_a3
    invoke-static {v0, v1, v2, v3, v5}, Lcom/gen5w/launcher/StockButtonsOverlay;->makeBtn(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v0

    .line 197
    new-instance v1, Lcom/gen5w/launcher/StockButtonsOverlay$4;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/StockButtonsOverlay$4;-><init>(Lcom/gen5w/launcher/StockButtonsOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->filterBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private rebuildList()V
    .registers 13

    .line 210
    invoke-virtual {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 211
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 213
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 215
    iget-object v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_6b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    .line 216
    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->availabilityCache:Ljava/util/Map;

    iget-object v8, v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const-string v8, "MISSING"

    .line 217
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_47

    const-string v8, "PKG MISSING"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_47

    const-string v8, "NO ACT"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_46

    goto :goto_47

    :cond_46
    const/4 v6, 0x0

    :cond_47
    :goto_47
    if-nez v6, :cond_4b

    add-int/lit8 v4, v4, 0x1

    :cond_4b
    const-string v7, "All"

    .line 221
    iget-object v8, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_60

    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->selectedCategory:Ljava/lang/String;

    iget-object v8, v5, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_60

    goto :goto_16

    .line 224
    :cond_60
    iget-boolean v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->hideMissing:Z

    if-eqz v7, :cond_67

    if-eqz v6, :cond_67

    goto :goto_16

    .line 227
    :cond_67
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_16

    .line 230
    :cond_6b
    iget-object v2, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->summaryLabel:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Showing "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " of "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->allItems:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " Launcher_WP3 entries ("

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " resolved/broadcast on unit)"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    move-object v4, v2

    const/4 v2, 0x0

    .line 235
    :goto_a3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    if-ge v2, v5, :cond_e0

    .line 236
    rem-int/lit8 v5, v2, 0x2

    const/16 v8, 0xc

    const/4 v9, -0x2

    if-nez v5, :cond_c7

    .line 237
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 241
    iput v8, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 242
    iget-object v11, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->listHost:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    :cond_c7
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    invoke-direct {p0, v0, v10}, Lcom/gen5w/launcher/StockButtonsOverlay;->buildItemCard(Landroid/content/Context;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;)Landroid/view/View;

    move-result-object v10

    .line 245
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v3, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v5, :cond_da

    .line 247
    iput v8, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 249
    :cond_da
    invoke-virtual {v4, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a3

    .line 251
    :cond_e0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-ne v1, v6, :cond_f7

    if-eqz v4, :cond_f7

    .line 252
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_f7
    return-void
.end method

.method private recordResult(Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Landroid/widget/TextView;)V
    .registers 6

    .line 367
    iget-object v0, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastResultById:Ljava/util/Map;

    iget-object v1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-static {p2}, Lcom/gen5w/launcher/StockButtonsOverlay;->colorForResult(Ljava/lang/String;)I

    move-result v0

    .line 369
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 371
    iget-object p3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "  ->  "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 372
    iget-object p1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->lastOutputView:Landroid/widget/TextView;

    const p2, -0x9b8b75

    if-ne v0, p2, :cond_36

    const v0, -0x1d1710

    :cond_36
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private resolveAvailabilities()V
    .registers 6

    .line 155
    invoke-virtual {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->allItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    .line 157
    iget-object v3, p0, Lcom/gen5w/launcher/StockButtonsOverlay;->availabilityCache:Ljava/util/Map;

    iget-object v4, v2, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->resolveAvailability(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_26
    return-void
.end method


# virtual methods
.method reload()V
    .registers 1

    .line 149
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->resolveAvailabilities()V

    .line 150
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildFilters()V

    .line 151
    invoke-direct {p0}, Lcom/gen5w/launcher/StockButtonsOverlay;->rebuildList()V

    return-void
.end method
