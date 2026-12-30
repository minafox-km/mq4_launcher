.class final Lcom/gen5w/launcher/AppDrawerOverlay;
.super Landroid/widget/FrameLayout;
.source "AppDrawerOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    }
.end annotation


# static fields
.field private static final DRAWER_COLS:I = 0x5

.field private static final ICON_GRID_COLS:I = 0x7


# instance fields
.field private cachedModEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;"
        }
    .end annotation
.end field

.field private final container:Landroid/widget/LinearLayout;

.field private final listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

.field private final manageBtn:Landroid/widget/TextView;

.field private manageMode:Z

.field private final modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final modalScrim:Landroid/widget/FrameLayout;

.field private final resetAllBtn:Landroid/widget/TextView;

.field private final sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private final subtitleLabel:Landroid/widget/TextView;

.field private final svgToggleBtn:Landroid/widget/TextView;

.field private final titleLabel:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/AppDrawerOverlay$Listener;)V
    .registers 14

    .line 66
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    .line 63
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 67
    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    .line 68
    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    const p2, -0x13f9f3ea

    .line 69
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/AppDrawerOverlay;->setBackgroundColor(I)V

    const/4 p2, 0x1

    .line 70
    invoke-virtual {p0, p2}, Lcom/gen5w/launcher/AppDrawerOverlay;->setClickable(Z)V

    .line 72
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 73
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x16

    const/16 v2, 0x20

    .line 74
    invoke-virtual {p3, v2, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 75
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 79
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xe

    .line 80
    invoke-virtual {v1, v0, v0, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 82
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    .line 86
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    const-string v5, "All Applications"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 89
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 90
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    .line 93
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    const v5, -0x6b5c48

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 94
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v0, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 95
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v4, v0, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Car Controls"

    const v4, -0xc74208

    const v7, -0xf1caac

    .line 99
    invoke-static {p1, v3, v7, v4}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 100
    new-instance v7, Lcom/gen5w/launcher/AppDrawerOverlay$1;

    invoke-direct {v7, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$1;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0xa

    .line 113
    invoke-virtual {v7, v0, v0, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 114
    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Setup Theme Lab"

    const v7, -0xf1c4c2

    const v9, -0xef467f

    .line 116
    invoke-static {p1, v3, v7, v9}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 117
    new-instance v7, Lcom/gen5w/launcher/AppDrawerOverlay$2;

    invoke-direct {v7, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$2;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 130
    invoke-virtual {v7, v0, v0, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 131
    invoke-virtual {v1, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "SVG Icons: ON"

    const v7, -0xf3d2b8

    .line 133
    invoke-static {p1, v3, v7, v4}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    .line 134
    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/gen5w/launcher/AppDrawerOverlay$3;

    invoke-direct {v4, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$3;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 145
    invoke-virtual {v3, v0, v0, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 146
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Reset Defaults"

    const v4, -0xc4e2ec

    const v7, -0x68cea

    .line 148
    invoke-static {p1, v3, v4, v7}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->resetAllBtn:Landroid/widget/TextView;

    .line 149
    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->resetAllBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/gen5w/launcher/AppDrawerOverlay$4;

    invoke-direct {v4, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$4;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 160
    invoke-virtual {v3, v0, v0, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 161
    iget-object v4, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->resetAllBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Manage / Hide Apps"

    const v4, -0xb8aa97

    const v7, -0xe1d6c5

    .line 163
    invoke-static {p1, v3, v7, v4}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageBtn:Landroid/widget/TextView;

    .line 164
    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageBtn:Landroid/widget/TextView;

    new-instance v9, Lcom/gen5w/launcher/AppDrawerOverlay$5;

    invoke-direct {v9, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$5;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 174
    invoke-virtual {v3, v0, v0, v8, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 175
    iget-object v6, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Close"

    .line 177
    invoke-static {p1, v3, v7, v4}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 178
    new-instance v4, Lcom/gen5w/launcher/AppDrawerOverlay$6;

    invoke-direct {v4, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$6;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 189
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 193
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    .line 194
    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    iget-object v3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 196
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    .line 199
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    const p3, -0x33fdf9e9    # -3.4084956E7f

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 200
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    const/16 p3, 0x8

    invoke-virtual {p1, p3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 201
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 202
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    new-instance p2, Lcom/gen5w/launcher/AppDrawerOverlay$7;

    invoke-direct {p2, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$7;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/AppDrawerOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->reload()V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/AppDrawerOverlay;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V

    return-void
.end method

.method static synthetic access$1000(Landroid/view/View;IIF)V
    .registers 4

    .line 41
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    return-void
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V
    .registers 4

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/AppDrawerOverlay;->updateModalPreviewIcon(Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/AppDrawerOverlay;)Z
    .registers 1

    .line 41
    iget-boolean p0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    return p0
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/AppDrawerOverlay;Z)Z
    .registers 2

    .line 41
    iput-boolean p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    return p1
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/AppDrawerOverlay;)Lcom/gen5w/launcher/AppDrawerOverlay$Listener;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->listener:Lcom/gen5w/launcher/AppDrawerOverlay$Listener;

    return-object p0
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/AppDrawerOverlay;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/List;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$502(Lcom/gen5w/launcher/AppDrawerOverlay;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 41
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$600(Ljava/util/List;Ljava/util/List;)Z
    .registers 2

    .line 41
    invoke-static {p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->sameModSignature(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/AppDrawerOverlay;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    return-void
.end method

.method static synthetic access$900(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/TextView;Z)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/AppDrawerOverlay;->syncVisibilityPill(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private addAppGrid(Ljava/util/List;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v2, v1

    const/4 v1, 0x0

    .line 332
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x4

    const/high16 v5, 0x3f800000    # 1.0f

    const/16 v6, 0xc

    if-ge v1, v3, :cond_46

    .line 333
    rem-int/lit8 v3, v1, 0x5

    const/4 v7, -0x2

    if-nez v3, :cond_2d

    .line 334
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 335
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 336
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 338
    iput v6, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 339
    iget-object v9, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    :cond_2d
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    .line 342
    invoke-direct {p0, v8}, Lcom/gen5w/launcher/AppDrawerOverlay;->createAppTile(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)Landroid/view/View;

    move-result-object v8

    .line 343
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v0, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-ge v3, v4, :cond_40

    .line 344
    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 345
    :cond_40
    invoke-virtual {v2, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 347
    :cond_46
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v1, 0x5

    rem-int/2addr p1, v1

    if-eqz p1, :cond_6b

    if-eqz v2, :cond_6b

    :goto_50
    if-ge p1, v1, :cond_6b

    .line 350
    new-instance v3, Landroid/view/View;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 351
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, 0x1

    invoke-direct {v7, v0, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-ge p1, v4, :cond_65

    .line 352
    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 353
    :cond_65
    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_50

    :cond_6b
    return-void
.end method

.method private addSectionHeader(Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 10

    .line 305
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 306
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 307
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 308
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz p4, :cond_1e

    const/16 p4, 0x16

    goto :goto_1f

    :cond_1e
    const/4 p4, 0x4

    .line 310
    :goto_1f
    iput p4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 p4, 0xa

    .line 311
    iput p4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 313
    new-instance p4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p4, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 314
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 316
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 317
    invoke-virtual {p4, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 318
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_74

    .line 320
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_74

    .line 321
    new-instance p1, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p1, p3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 322
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "  \u2022  "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x6b5c48

    .line 323
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    .line 324
    invoke-virtual {p1, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 325
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 327
    :cond_74
    iget-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static applyBox(Landroid/view/View;IIF)V
    .registers 5

    .line 831
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 832
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 p1, 0x2

    .line 833
    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 834
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 835
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private createAppTile(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)Landroid/view/View;
    .registers 14

    .line 359
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 360
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 361
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xe

    const/16 v4, 0xc

    .line 362
    invoke-virtual {v0, v3, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v3, 0x4c

    .line 363
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 364
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_28

    const v3, 0x3f0f5c29    # 0.56f

    goto :goto_2a

    :cond_28
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_2a
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 366
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v3, :cond_35

    const v3, -0xe5ebf5

    goto :goto_40

    :cond_35
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz v3, :cond_3d

    const v3, -0x33f2dcc3    # -3.6998388E7f

    goto :goto_40

    :cond_3d
    const v3, -0x47f0e8d6

    .line 367
    :goto_40
    iget-boolean v6, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    const v7, -0xc74208

    if-eqz v6, :cond_4b

    const v6, -0x4bacf7

    goto :goto_56

    :cond_4b
    iget-boolean v6, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz v6, :cond_53

    const v6, -0xc74208

    goto :goto_56

    :cond_53
    const v6, -0xe1c5a1

    :goto_56
    const/high16 v8, 0x41600000    # 14.0f

    .line 368
    invoke-static {v0, v3, v6, v8}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 370
    new-instance v3, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 371
    iget-object v6, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_6e

    .line 372
    iget-object v6, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_79

    .line 374
    :cond_6e
    iget-object v6, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    iget-boolean v8, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    invoke-static {v6, v8}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeMonogramFallback(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 376
    :goto_79
    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 377
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x30

    invoke-direct {v6, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 378
    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 379
    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 382
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 385
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 386
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 388
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 389
    iget-object v9, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 390
    iget-boolean v9, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    const v10, -0x21976

    if-eqz v9, :cond_bf

    const v9, -0x21976

    goto :goto_c0

    :cond_bf
    const/4 v9, -0x1

    :goto_c0
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 391
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v9, 0x41800000    # 16.0f

    .line 392
    invoke-virtual {v2, v1, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 393
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 394
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 395
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v1, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    iget-boolean v2, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v2, :cond_f2

    const-string v2, "HIDDEN"

    const v7, -0xbae5fd

    const v9, -0x2688fa

    .line 398
    invoke-direct {p0, v2, v10, v7, v9}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeTinyBadge(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_10d

    .line 399
    :cond_f2
    iget-boolean v2, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz v2, :cond_10d

    iget-object v2, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->badgeText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10d

    .line 400
    iget-object v2, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->badgeText:Ljava/lang/String;

    const v9, -0x451903

    const v10, -0xf3b592

    invoke-direct {p0, v2, v9, v10, v7}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeTinyBadge(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    :cond_10d
    :goto_10d
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 404
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v2, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 405
    iget-object v7, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->subtitle:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 406
    iget-boolean v7, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-eqz v7, :cond_126

    const v7, -0x6c3a03

    goto :goto_129

    :cond_126
    const v7, -0x6b5c48

    :goto_129
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 407
    invoke-virtual {v2, v1, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 408
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 409
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 410
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    iget-boolean v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v2, :cond_1a7

    .line 415
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 416
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v3, :cond_158

    const-string v3, "SHOW"

    goto :goto_15a

    :cond_158
    const-string v3, "HIDE"

    :goto_15a
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v3, :cond_165

    const v3, -0x791054

    goto :goto_168

    :cond_165
    const v3, -0x35a5b

    :goto_168
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 418
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 419
    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v1, 0x8

    .line 420
    invoke-virtual {v2, v4, v1, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 421
    iget-boolean v3, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v3, :cond_182

    const v3, -0xebacd3

    goto :goto_185

    :cond_182
    const v3, -0xbaf5f6

    :goto_185
    iget-boolean v4, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-eqz v4, :cond_18d

    const v4, -0xdd3aa2

    goto :goto_190

    :cond_18d
    const v4, -0x10bbbc

    :goto_190
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v2, v3, v4, v5}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 422
    new-instance v3, Lcom/gen5w/launcher/AppDrawerOverlay$9;

    invoke-direct {v3, p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay$9;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 430
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 432
    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 433
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 436
    :cond_1a7
    new-instance v1, Lcom/gen5w/launcher/AppDrawerOverlay$10;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay$10;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 451
    new-instance v1, Lcom/gen5w/launcher/AppDrawerOverlay$11;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay$11;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private dismissCustomizeModal()V
    .registers 4

    .line 784
    :try_start_0
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_16

    .line 786
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_16
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_16} :catch_16

    .line 790
    :catch_16
    :cond_16
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 791
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private static makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 820
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 821
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 822
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 823
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41700000    # 15.0f

    .line 824
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0xa

    const/16 p1, 0x12

    .line 825
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p0, 0x41200000    # 10.0f

    .line 826
    invoke-static {v0, p2, p3, p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    return-object v0
.end method

.method private makeModalLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 795
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 796
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x1d1710

    .line 797
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 798
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 v1, 0x41700000    # 15.0f

    .line 799
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v1, 0x6

    .line 800
    invoke-virtual {v0, p1, p1, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeModePill(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/util/List;)Landroid/widget/TextView;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "Landroid/widget/ImageView;",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;)",
            "Landroid/widget/TextView;"
        }
    .end annotation

    .line 742
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, -0xe1d6c5

    const v2, -0xccbeab

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 743
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 744
    new-instance v0, Lcom/gen5w/launcher/AppDrawerOverlay$19;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/gen5w/launcher/AppDrawerOverlay$19;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-interface {p6, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 751
    new-instance v0, Lcom/gen5w/launcher/AppDrawerOverlay$20;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p3

    move-object v4, p2

    move-object v5, p6

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/gen5w/launcher/AppDrawerOverlay$20;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;[Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private static makeMonogramFallback(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;
    .registers 9

    const-string v0, ""

    if-eqz p0, :cond_6b

    .line 860
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v0

    const/4 v0, 0x0

    .line 861
    :goto_11
    array-length v4, v1

    const/4 v5, 0x2

    if-ge v0, v4, :cond_45

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v4, v5, :cond_45

    .line 862
    aget-object v4, v1, v0

    const-string v5, "[^A-Za-z0-9]"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 863
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_42

    .line 864
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    .line 867
    :cond_45
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6a

    const-string v0, "[^A-Za-z0-9]"

    const-string v1, ""

    .line 868
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 869
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6a

    .line 870
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    goto :goto_6b

    :cond_6a
    move-object v0, v3

    .line 874
    :cond_6b
    :goto_6b
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_73

    const-string v0, "APP"

    .line 876
    :cond_73
    new-instance p0, Lcom/gen5w/launcher/AppDrawerOverlay$21;

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/AppDrawerOverlay$21;-><init>(ZLjava/lang/String;)V

    return-object p0
.end method

.method private makeTinyBadge(Ljava/lang/String;III)Landroid/widget/TextView;
    .registers 7

    .line 805
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 806
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 807
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 808
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 p2, 0x41200000    # 10.0f

    .line 809
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x2

    const/4 p2, 0x7

    .line 810
    invoke-virtual {v0, p2, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 811
    invoke-static {v0, p3, p4, p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 812
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 p2, 0x6

    .line 814
    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 815
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
    .registers 31

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 463
    iget-object v0, v7, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v9, 0x1

    .line 464
    new-array v10, v9, [Z

    iget-boolean v0, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    const/4 v11, 0x0

    aput-boolean v0, v10, v11

    .line 465
    new-array v12, v9, [Ljava/lang/String;

    iget-object v0, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->iconOverride:Ljava/lang/String;

    aput-object v0, v12, v11

    .line 467
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 468
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x12

    const/16 v1, 0x18

    .line 469
    invoke-virtual {v13, v1, v0, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 470
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const v14, -0xc74208

    const v0, -0xf0e8d6

    const/high16 v2, 0x41800000    # 16.0f

    .line 471
    invoke-static {v13, v0, v14, v2}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 473
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v15, -0x2

    const/16 v2, 0x500

    invoke-direct {v0, v2, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x11

    .line 474
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v2, 0x28

    .line 475
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 476
    iget-object v1, v7, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v13, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 480
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 481
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0xc

    .line 482
    invoke-virtual {v0, v11, v11, v11, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 484
    new-instance v4, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v4, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 485
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 486
    aget-object v2, v12, v11

    invoke-direct {v7, v4, v8, v2}, Lcom/gen5w/launcher/AppDrawerOverlay;->updateModalPreviewIcon(Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V

    .line 487
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x34

    const/16 v14, 0x34

    invoke-direct {v2, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xe

    .line 488
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 489
    invoke-virtual {v0, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 492
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 493
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v3, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "Customize App"

    .line 494
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, -0x1

    .line 495
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 496
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v6, 0x41a80000    # 21.0f

    .line 497
    invoke-virtual {v3, v11, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 498
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 500
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 501
    iget-object v6, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, -0x9b8b75

    .line 502
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 503
    invoke-virtual {v3, v11, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 504
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 505
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 506
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 507
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v11, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, ""

    const v6, -0xebacd3

    const v15, -0xdd3aa2

    invoke-static {v2, v3, v6, v15}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 510
    aget-boolean v3, v10, v11

    invoke-direct {v7, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->syncVisibilityPill(Landroid/widget/TextView;Z)V

    .line 511
    new-instance v3, Lcom/gen5w/launcher/AppDrawerOverlay$12;

    invoke-direct {v3, v7, v10, v2}, Lcom/gen5w/launcher/AppDrawerOverlay$12;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;[ZLandroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 520
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 523
    new-instance v15, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v15, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 524
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 525
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "Display Name"

    .line 527
    invoke-direct {v7, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeModalLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 528
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 530
    new-instance v3, Landroid/widget/EditText;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 531
    iget-object v0, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 532
    invoke-virtual {v3, v14}, Landroid/widget/EditText;->setTextColor(I)V

    const v0, -0x9b8b75

    .line 533
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v0, "Enter clean display name"

    .line 534
    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41880000    # 17.0f

    .line 535
    invoke-virtual {v3, v11, v0}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 536
    invoke-virtual {v3, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v2, 0x6

    .line 537
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 538
    invoke-virtual {v3, v5, v1, v5, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    const v0, -0xf6eee2

    const v1, -0xccbeab

    const/high16 v5, 0x41200000    # 10.0f

    .line 539
    invoke-static {v3, v0, v1, v5}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 540
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v14, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    .line 542
    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 543
    invoke-virtual {v6, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    iget-object v0, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->nameSuggestions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_24f

    .line 547
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "Quick Name Suggestions (tap to fill):"

    .line 548
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x6b5c48

    .line 549
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 550
    invoke-virtual {v0, v11, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 551
    invoke-virtual {v0, v11, v11, v11, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 552
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    move-object v2, v0

    const/4 v0, 0x0

    .line 556
    :goto_18e
    iget-object v1, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->nameSuggestions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_220

    .line 557
    rem-int/lit8 v1, v0, 0x4

    if-nez v1, :cond_1b1

    .line 558
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 560
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 562
    iput v5, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 563
    invoke-virtual {v6, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    :cond_1b1
    iget-object v9, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->nameSuggestions:Ljava/util/List;

    invoke-interface {v9, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 566
    new-instance v11, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v11, v14}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 567
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v14, -0x451903

    .line 568
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 569
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v14, 0x41500000    # 13.0f

    const/4 v5, 0x0

    .line 570
    invoke-virtual {v11, v5, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v14, 0x11

    .line 571
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x1

    .line 572
    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 573
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 v5, 0x9

    const/16 v14, 0x9

    move-object/from16 v19, v4

    const/16 v4, 0xa

    .line 574
    invoke-virtual {v11, v4, v5, v4, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    const v4, -0xf3d2b8

    const v5, -0xfd7b39

    const/high16 v14, 0x41000000    # 8.0f

    .line 575
    invoke-static {v11, v4, v5, v14}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 576
    new-instance v4, Lcom/gen5w/launcher/AppDrawerOverlay$13;

    invoke-direct {v4, v7, v3, v9}, Lcom/gen5w/launcher/AppDrawerOverlay$13;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 584
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v9, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v5, 0x3

    if-ge v1, v5, :cond_212

    const/16 v1, 0x8

    .line 585
    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 586
    :cond_212
    invoke-virtual {v2, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    move-object/from16 v4, v19

    const/16 v5, 0x8

    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v14, -0x1

    goto/16 :goto_18e

    :cond_220
    move-object/from16 v19, v4

    .line 588
    iget-object v0, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->nameSuggestions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x4

    rem-int/2addr v0, v1

    if-eqz v0, :cond_251

    if-eqz v2, :cond_251

    :goto_22e
    if-ge v0, v1, :cond_251

    .line 591
    new-instance v4, Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 592
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/4 v11, 0x1

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v9, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v9, 0x3

    if-ge v0, v9, :cond_249

    const/16 v9, 0x8

    .line 593
    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 594
    :cond_249
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_22e

    :cond_24f
    move-object/from16 v19, v4

    :cond_251
    const/high16 v14, 0x3f800000    # 1.0f

    const-string v0, "Icon Style & Built-in SVG Picker"

    .line 599
    invoke-direct {v7, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeModalLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/16 v5, 0x8

    .line 600
    invoke-virtual {v0, v1, v2, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 601
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 603
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 604
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 605
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 606
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {v4, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xa

    .line 608
    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const-string v16, "Auto Curated"

    const-string v17, ""

    move-object v0, v7

    const/16 v14, 0xa

    move-object/from16 v1, v16

    move-object/from16 v2, v17

    move-object/from16 v16, v3

    move-object v3, v12

    move-object/from16 v20, v4

    move-object/from16 v17, v19

    move-object/from16 v4, v17

    move-object v5, v8

    move-object/from16 v21, v6

    const/high16 v14, 0x3f800000    # 1.0f

    move-object v6, v9

    .line 610
    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeModePill(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/util/List;)Landroid/widget/TextView;

    move-result-object v6

    const-string v1, "Original APK Icon"

    const-string v2, "apk"

    move-object/from16 v22, v6

    move-object v6, v9

    .line 612
    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeModePill(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/util/List;)Landroid/widget/TextView;

    move-result-object v0

    .line 614
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0xa

    .line 615
    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    move-object/from16 v4, v22

    .line 616
    invoke-virtual {v11, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, v20

    move-object/from16 v6, v21

    .line 618
    invoke-virtual {v6, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 621
    invoke-static {}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->getIconChoices()Ljava/util/List;

    move-result-object v11

    const/4 v0, 0x0

    const/4 v5, 0x0

    .line 623
    :goto_2cd
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_3c4

    .line 624
    rem-int/lit8 v4, v5, 0x7

    if-nez v4, :cond_2f3

    .line 625
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 626
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 627
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x8

    .line 629
    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 630
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2f5

    :cond_2f3
    const/16 v3, 0x8

    :goto_2f5
    move-object v2, v0

    .line 632
    invoke-interface {v11, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    .line 633
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v0, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 634
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x11

    .line 635
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v14, 0x6

    .line 636
    invoke-virtual {v0, v14, v3, v14, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 638
    new-instance v3, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v3, v14}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 639
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v23, v2

    iget-object v2, v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->svgPath:Ljava/lang/String;

    move/from16 v24, v4

    iget-boolean v4, v8, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    invoke-static {v14, v2, v4}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_331

    .line 640
    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 641
    :cond_331
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 642
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x24

    const/16 v14, 0x24

    invoke-direct {v2, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 644
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 645
    iget-object v3, v1, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x1d1710

    .line 646
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v4, 0x0

    .line 647
    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v14, 0x11

    .line 648
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v3, 0x1

    .line 649
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 650
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v3, 0x4

    .line 651
    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 652
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    new-instance v2, Lcom/gen5w/launcher/AppDrawerOverlay$14;

    invoke-direct {v2, v7, v1, v12, v0}, Lcom/gen5w/launcher/AppDrawerOverlay$14;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 661
    new-instance v4, Lcom/gen5w/launcher/AppDrawerOverlay$15;

    move-object v3, v0

    move-object v0, v4

    move-object/from16 v18, v1

    move-object v1, v7

    move-object/from16 v14, v23

    move-object v2, v12

    move-object/from16 v25, v11

    move-object/from16 v26, v12

    const/16 v12, 0x8

    move-object v11, v3

    move-object/from16 v3, v18

    move-object/from16 v27, v10

    move/from16 v12, v24

    move-object v10, v4

    move-object v4, v9

    move/from16 v18, v5

    move-object/from16 v5, v17

    move-object v7, v6

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/AppDrawerOverlay$15;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;[Ljava/lang/String;Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;Ljava/util/List;Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 671
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v1, 0x6

    if-ge v12, v1, :cond_3af

    const/16 v2, 0x8

    .line 672
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_3b1

    :cond_3af
    const/16 v2, 0x8

    .line 673
    :goto_3b1
    invoke-virtual {v14, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v18, 0x1

    move-object v6, v7

    move-object v0, v14

    move-object/from16 v11, v25

    move-object/from16 v12, v26

    move-object/from16 v10, v27

    move-object/from16 v7, p0

    const/high16 v14, 0x3f800000    # 1.0f

    goto/16 :goto_2cd

    :cond_3c4
    move-object v7, v6

    move-object/from16 v27, v10

    move-object/from16 v26, v12

    .line 676
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3cd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3dd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_3cd

    .line 678
    :cond_3dd
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x190

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 679
    invoke-virtual {v15, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 680
    invoke-virtual {v13, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    new-instance v6, Landroid/widget/LinearLayout;

    move-object/from16 v7, p0

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 684
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 685
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v1, 0xe

    .line 686
    invoke-virtual {v6, v0, v1, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 688
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Reset App"

    const v2, -0xc4e2ec

    const v3, -0x68cea

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 689
    new-instance v1, Lcom/gen5w/launcher/AppDrawerOverlay$16;

    invoke-direct {v1, v7, v8}, Lcom/gen5w/launcher/AppDrawerOverlay$16;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 698
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 700
    new-instance v0, Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Cancel"

    const v2, -0xe1d6c5

    const v3, -0xb8aa97

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 703
    new-instance v1, Lcom/gen5w/launcher/AppDrawerOverlay$17;

    invoke-direct {v1, v7}, Lcom/gen5w/launcher/AppDrawerOverlay$17;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 710
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xa

    .line 712
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 713
    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 715
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Save Changes"

    const v2, -0xfc965f

    const v3, -0xc74208

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeHeaderBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 716
    new-instance v10, Lcom/gen5w/launcher/AppDrawerOverlay$18;

    move-object v0, v10

    move-object v1, v7

    move-object/from16 v2, v16

    move-object v3, v8

    move-object/from16 v4, v27

    move-object/from16 v5, v26

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/AppDrawerOverlay$18;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;Landroid/widget/EditText;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;[Z[Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 728
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 729
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 731
    iget-object v0, v7, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 732
    iget-object v0, v7, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    return-void
.end method

.method private refreshFromCatalog()V
    .registers 4

    .line 258
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->syncHeaderState()V

    .line 260
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->cachedModEntries:Ljava/util/List;

    iget-boolean v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    .line 259
    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/action/AppLauncher;->loadDrawerSections(Landroid/content/Context;Ljava/util/List;Z)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;

    move-result-object v0

    .line 261
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->renderSections(Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;)V

    return-void
.end method

.method private renderSections(Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;)V
    .registers 6

    .line 277
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 278
    iget v0, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->hiddenCount:I

    if-lez v0, :cond_1d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->hiddenCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " hidden"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_1d
    const-string v0, "0 hidden"

    .line 279
    :goto_1f
    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_3a

    .line 280
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u2022  Tap an app to rename or change SVG icon, or tap HIDE / SHOW"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_50

    .line 282
    :cond_3a
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->subtitleLabel:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u2022  Long-press any app to rename, change SVG icon, or hide"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 285
    :goto_50
    iget-object v0, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_82

    .line 286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "STOCK LAUNCHER & HMG-API ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    .line 287
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NEMESIS, HMG-API mods & curated OEM vehicle shortcuts"

    const v2, -0xc74208

    const/4 v3, 0x0

    .line 286
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->addSectionHeader(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 291
    iget-object v0, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/AppDrawerOverlay;->addAppGrid(Ljava/util/List;)V

    .line 294
    :cond_82
    iget-object v0, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_bb

    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ALL INSTALLED APPS ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    .line 296
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Every installed head unit activity & third-party app"

    const v2, -0x6b5c48

    iget-object v3, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    .line 299
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    .line 295
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->addSectionHeader(Ljava/lang/String;Ljava/lang/String;IZ)V

    .line 300
    iget-object p1, p1, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/AppDrawerOverlay;->addAppGrid(Ljava/util/List;)V

    :cond_bb
    return-void
.end method

.method private static sameModSignature(Ljava/util/List;Ljava/util/List;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p0, :cond_5f

    if-eqz p1, :cond_5f

    .line 842
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_14

    goto :goto_5f

    :cond_14
    const/4 v2, 0x0

    .line 843
    :goto_15
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5e

    .line 844
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    .line 845
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;

    .line 846
    iget-object v5, v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    iget-object v6, v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    iget-object v5, v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    iget-object v6, v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    .line 847
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    iget-object v5, v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    iget-object v6, v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    .line 848
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    iget-object v5, v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    iget-object v6, v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    .line 849
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    iget-object v3, v3, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    iget-object v4, v4, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    .line 850
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-nez v3, :cond_5a

    goto :goto_5d

    :cond_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_5d
    :goto_5d
    return v1

    :cond_5e
    return v0

    :cond_5f
    :goto_5f
    return v1
.end method

.method private syncHeaderState()V
    .registers 9

    .line 265
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->isPreferSvgIcons(Landroid/content/Context;)Z

    move-result v0

    .line 266
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_f

    const-string v2, "SVG Icons: ON"

    goto :goto_11

    :cond_f
    const-string v2, "SVG Icons: OFF"

    :goto_11
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    const v2, -0xe1d6c5

    if-eqz v0, :cond_1f

    const v3, -0xf3caac

    goto :goto_22

    :cond_1f
    const v3, -0xe1d6c5

    :goto_22
    const v4, -0xb8aa97

    const v5, -0xc74208

    if-eqz v0, :cond_2e

    const v0, -0xc74208

    goto :goto_31

    :cond_2e
    const v0, -0xb8aa97

    :goto_31
    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v1, v3, v0, v6}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 268
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->svgToggleBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    const/16 v3, 0x8

    const/4 v7, 0x0

    if-eqz v1, :cond_41

    const/4 v1, 0x0

    goto :goto_43

    :cond_41
    const/16 v1, 0x8

    :goto_43
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 269
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->resetAllBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_4d

    const/4 v3, 0x0

    :cond_4d
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_59

    const-string v1, "Done Managing"

    goto :goto_5b

    :cond_59
    const-string v1, "Manage / Hide Apps"

    :goto_5b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_67

    const v2, -0xfc965f

    :cond_67
    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_6e

    const v4, -0xc74208

    :cond_6e
    invoke-static {v0, v2, v4, v6}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    .line 273
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->titleLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    if-eqz v1, :cond_7a

    const-string v1, "Manage Applications"

    goto :goto_7c

    :cond_7a
    const-string v1, "All Applications"

    :goto_7c
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private syncVisibilityPill(Landroid/widget/TextView;Z)V
    .registers 5

    if-eqz p2, :cond_5

    const-string v0, "Status: Hidden from Drawer"

    goto :goto_7

    :cond_5
    const-string v0, "Status: Visible in Drawer"

    .line 778
    :goto_7
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_10

    const v0, -0xbae5fd

    goto :goto_13

    :cond_10
    const v0, -0xebacd3

    :goto_13
    if-eqz p2, :cond_19

    const p2, -0x2688fa

    goto :goto_1c

    :cond_19
    const p2, -0xdd3aa2

    :goto_1c
    const/high16 v1, 0x41200000    # 10.0f

    .line 779
    invoke-static {p1, v0, p2, v1}, Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V

    return-void
.end method

.method private updateModalPreviewIcon(Landroid/widget/ImageView;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Ljava/lang/String;)V
    .registers 6

    if-eqz p3, :cond_1b

    .line 765
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "apk"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 766
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-boolean v1, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    invoke-static {v0, p3, v1}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_43

    :cond_1b
    const-string v0, ""

    .line 767
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_42

    .line 768
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/gen5w/launcher/action/AppCatalogOverrides;->isPreferSvgIcons(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_42

    iget-object p3, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->resolvedSvgPath:Ljava/lang/String;

    .line 769
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_42

    .line 770
    invoke-virtual {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->getContext()Landroid/content/Context;

    move-result-object p3

    iget-object v0, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->resolvedSvgPath:Ljava/lang/String;

    iget-boolean v1, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    invoke-static {p3, v0, v1}, Lcom/gen5w/launcher/action/AppLauncher;->buildBadgedSvgIcon(Landroid/content/Context;Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    goto :goto_43

    :cond_42
    const/4 p3, 0x0

    :goto_43
    if-nez p3, :cond_47

    .line 772
    iget-object p3, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    :cond_47
    if-nez p3, :cond_51

    .line 773
    iget-object p3, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    iget-boolean p2, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    invoke-static {p3, p2}, Lcom/gen5w/launcher/AppDrawerOverlay;->makeMonogramFallback(Ljava/lang/String;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    .line 774
    :cond_51
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method


# virtual methods
.method onBackPressed()Z
    .registers 4

    .line 214
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modalScrim:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 215
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V

    return v1

    .line 218
    :cond_d
    iget-boolean v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    .line 219
    iput-boolean v2, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    .line 220
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V

    return v1

    :cond_18
    return v2
.end method

.method reload()V
    .registers 5

    const/4 v0, 0x0

    .line 227
    iput-boolean v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->manageMode:Z

    .line 228
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->dismissCustomizeModal()V

    .line 229
    invoke-direct {p0}, Lcom/gen5w/launcher/AppDrawerOverlay;->refreshFromCatalog()V

    .line 230
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay;->modRefreshRunning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    .line 233
    :cond_13
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/gen5w/launcher/AppDrawerOverlay$8;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/AppDrawerOverlay$8;-><init>(Lcom/gen5w/launcher/AppDrawerOverlay;)V

    const-string v3, "drawer-mod-refresh"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 253
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 254
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
