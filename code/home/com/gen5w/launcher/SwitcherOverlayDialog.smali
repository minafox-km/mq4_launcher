.class final Lcom/gen5w/launcher/SwitcherOverlayDialog;
.super Landroid/widget/FrameLayout;
.source "SwitcherOverlayDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;
    }
.end annotation


# instance fields
.field private final actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

.field private final confirmBtn:Landroid/widget/TextView;

.field private final failsafeDetail:Landroid/widget/TextView;

.field private final packDetail:Landroid/widget/TextView;

.field private final promptChooserBtn:Landroid/widget/TextView;

.field private final sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private final statusSummary:Landroid/widget/TextView;

.field private final telemetryDetail:Landroid/widget/TextView;

.field private final testBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 51
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v2, p2

    .line 52
    iput-object v2, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-object/from16 v2, p3

    .line 53
    iput-object v2, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    const v2, -0x11f9f4ee

    .line 54
    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setBackgroundColor(I)V

    const/4 v2, 0x1

    .line 55
    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->setClickable(Z)V

    .line 57
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x18

    const/16 v5, 0x24

    .line 59
    invoke-virtual {v3, v5, v4, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 60
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 62
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 63
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 64
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, 0xe

    .line 65
    invoke-virtual {v4, v6, v6, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 67
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "Home Switcher \u2022 5-Layer Failsafe & Pack Inspector"

    .line 68
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 70
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41d80000    # 27.0f

    .line 71
    invoke-virtual {v9, v6, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 72
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v10, v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "Close"

    const v10, -0xe1d6c5

    const v13, -0x9b8b75

    .line 74
    invoke-static {v1, v9, v10, v13}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    .line 75
    new-instance v13, Lcom/gen5w/launcher/SwitcherOverlayDialog$1;

    invoke-direct {v13, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$1;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 86
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 87
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 91
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v14, "Checking home-switcher..."

    .line 93
    invoke-static {v1, v13, v14}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const-string v14, ""

    .line 94
    invoke-static {v1, v13, v14}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addMono(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->failsafeDetail:Landroid/widget/TextView;

    const-string v14, "Choose Default Home App (System Prompt)"

    const v15, -0xf9a0ba

    const v7, -0xcb2c67

    .line 96
    invoke-static {v1, v14, v15, v7}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    .line 97
    iget-object v7, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    const/16 v14, 0x11

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 98
    iget-object v7, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/gen5w/launcher/SwitcherOverlayDialog$2;

    invoke-direct {v2, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$2;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 107
    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 108
    iget-object v7, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    invoke-virtual {v13, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0xa

    .line 114
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const-string v14, "Test Custom Home (45s)"

    const v10, -0xc74208

    const v5, -0xf1b591

    .line 116
    invoke-static {v1, v14, v5, v10}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->testBtn:Landroid/widget/TextView;

    .line 117
    iget-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->testBtn:Landroid/widget/TextView;

    new-instance v14, Lcom/gen5w/launcher/SwitcherOverlayDialog$3;

    invoke-direct {v14, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$3;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v5, "Confirm Custom Home"

    const v14, -0xef467f

    .line 124
    invoke-static {v1, v5, v15, v14}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    .line 125
    iget-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    new-instance v14, Lcom/gen5w/launcher/SwitcherOverlayDialog$4;

    invoke-direct {v14, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$4;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->testBtn:Landroid/widget/TextView;

    invoke-static {v2, v5, v11, v8}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addWeightedBtn(Landroid/widget/LinearLayout;Landroid/view/View;FI)V

    .line 133
    iget-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    invoke-static {v2, v5, v11, v6}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addWeightedBtn(Landroid/widget/LinearLayout;Landroid/view/View;FI)V

    .line 134
    invoke-virtual {v13, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 140
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const-string v7, "Revert to Stock Home"

    const v14, -0x80e2e3

    const v15, -0x10bbbc

    .line 142
    invoke-static {v1, v7, v14, v15}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    .line 143
    new-instance v14, Lcom/gen5w/launcher/SwitcherOverlayDialog$5;

    invoke-direct {v14, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$5;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v14, "Clear Boot Strikes"

    const v15, -0xccbeab

    const v10, -0x6b5c48

    .line 150
    invoke-static {v1, v14, v15, v10}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v10

    .line 151
    new-instance v14, Lcom/gen5w/launcher/SwitcherOverlayDialog$6;

    invoke-direct {v14, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$6;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-static {v2, v7, v11, v8}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addWeightedBtn(Landroid/widget/LinearLayout;Landroid/view/View;FI)V

    .line 159
    invoke-static {v2, v10, v11, v6}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addWeightedBtn(Landroid/widget/LinearLayout;Landroid/view/View;FI)V

    .line 160
    invoke-virtual {v13, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Open Stock Launcher (Stay Here)"

    const v5, -0x9f5a06

    const v7, -0xe1d6c5

    .line 162
    invoke-static {v1, v2, v7, v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x11

    .line 163
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 164
    new-instance v7, Lcom/gen5w/launcher/SwitcherOverlayDialog$7;

    invoke-direct {v7, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$7;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v7, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 174
    invoke-virtual {v13, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "Open Stock Launcher Buttons Tester"

    const v7, -0xe1c5a1

    const v14, -0xc74208

    .line 176
    invoke-static {v1, v2, v7, v14}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 177
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 178
    new-instance v5, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;

    invoke-direct {v5, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$8;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 188
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 189
    invoke-virtual {v13, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    const/4 v5, 0x1

    .line 193
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v5, "Built-in MQ4 Hybrid screen"

    .line 195
    invoke-static {v1, v2, v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v5, ""

    .line 198
    invoke-static {v1, v2, v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addMono(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->packDetail:Landroid/widget/TextView;

    const-string v5, "Open Theme Store & Packs"

    const v7, -0xf9a0ba

    const v10, -0xef467f

    .line 200
    invoke-static {v1, v5, v7, v10}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v7, 0x11

    .line 201
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 202
    new-instance v7, Lcom/gen5w/launcher/SwitcherOverlayDialog$9;

    invoke-direct {v7, v0}, Lcom/gen5w/launcher/SwitcherOverlayDialog$9;-><init>(Lcom/gen5w/launcher/SwitcherOverlayDialog;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 210
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v7, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 212
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v8, 0xe

    .line 213
    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 214
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v7, 0x8

    .line 217
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v5, "Live HMG-API Vehicle Telemetry"

    .line 220
    invoke-static {v1, v2, v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    const-string v5, "Waiting for telemetry..."

    .line 221
    invoke-static {v1, v2, v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog;->addMono(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->telemetryDetail:Landroid/widget/TextView;

    .line 223
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x10

    .line 224
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 225
    invoke-virtual {v9, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    invoke-virtual {v4, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 228
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/SwitcherOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/SwitcherOverlayDialog;)Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    return-object p0
.end method

.method private static addHeading(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 312
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 314
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 315
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p2, 0x41a80000    # 21.0f

    .line 316
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 317
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x8

    .line 319
    iput p2, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 320
    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static addMono(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 325
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x342a1f

    .line 327
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 328
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p2, 0x41600000    # 14.0f

    .line 329
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 330
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static addWeightedBtn(Landroid/widget/LinearLayout;Landroid/view/View;FI)V
    .registers 7

    .line 351
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 352
    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 353
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static makeBtn(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 335
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 336
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 337
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 338
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41880000    # 17.0f

    .line 339
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 340
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p0, 0xd

    const/16 p1, 0x12

    .line 341
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 342
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 343
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 344
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 p1, 0x2

    .line 345
    invoke-virtual {p0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 346
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 4

    .line 301
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 p0, 0x12

    const/16 v1, 0x16

    .line 302
    invoke-virtual {v0, v1, p0, v1, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 303
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x27f1e8da

    .line 304
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 305
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v1, 0x2

    const v2, 0x44477ba8

    .line 306
    invoke-virtual {p0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 307
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method


# virtual methods
.method update(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 11

    .line 233
    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1c

    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    const-string v3, "android/"

    .line 234
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    const-string v3, "ResolverActivity"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    :cond_1a
    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 235
    :goto_1d
    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    if-nez v3, :cond_32

    .line 236
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const-string v3, "home-switcher service OFFLINE"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const v3, -0x35a5b

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_bb

    .line 238
    :cond_32
    iget-wide v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    const v3, -0x32cb3

    if-lez v7, :cond_60

    .line 239
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "45s Deadman Test Active \u2014 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "s left"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 240
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_bb

    .line 241
    :cond_60
    iget-object v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_89

    .line 242
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SAFE MODE TRIPPED: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const v3, -0x78e8f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_bb

    .line 244
    :cond_89
    iget-boolean v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->isCustomHome:Z

    if-eqz v4, :cond_9d

    .line 245
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const-string v3, "Gen5W Home is DEFAULT HOME"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const v3, -0xcb2c67

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_bb

    :cond_9d
    if-eqz v0, :cond_ac

    .line 248
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const-string v4, "Press HOME Button to Pick Default Launcher"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_bb

    .line 251
    :cond_ac
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const-string v3, "Stock Launcher_WP3 is active HOME"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->statusSummary:Landroid/widget/TextView;

    const v3, -0xc74208

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 255
    :goto_bb
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 256
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->promptChooserBtn:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->isEnabled()Z

    move-result v3

    const v4, 0x3ee66666    # 0.45f

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_d4

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_d7

    :cond_d4
    const v3, 0x3ee66666    # 0.45f

    :goto_d7
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 257
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 258
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_ed

    const/high16 v4, 0x3f800000    # 1.0f

    :cond_ed
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 259
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->confirmBtn:Landroid/widget/TextView;

    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->isCustomHome:Z

    if-eqz v3, :cond_fd

    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->homeEnabled:Z

    if-eqz v3, :cond_fd

    const-string v3, "Default Home Confirmed \u2713"

    goto :goto_ff

    :cond_fd
    const-string v3, "Set & Confirm Default Home"

    :goto_ff
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object v0, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->testBtn:Landroid/widget/TextView;

    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "APK Version    : "

    .line 263
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (code "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionCode:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Preferred HOME : "

    .line 264
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "Confirmed Boot : "

    .line 265
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->homeEnabled:Z

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "Boot Strikes   : "

    .line 266
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->strikes:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / 2\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Boot Grace Left: "

    .line 267
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->graceRemainingSec:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "s\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Health Confirm : "

    .line 268
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->healthConfirmRemainingSec:J

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "s\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "USB Safety     : "

    .line 269
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->usbSignal:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "Launcher PID   : "

    .line 270
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appPid:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  (60s transitions: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->crashesIn60s:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Last Event     : "

    .line 271
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastEvent:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    iget-object v4, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastError:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1b2

    const-string v4, "\nLast Error     : "

    .line 273
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastError:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    :cond_1b2
    iget-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->failsafeDetail:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 277
    iget-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    invoke-interface {p1}, Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;->getCurrentPack()Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p1

    .line 278
    invoke-static {}, Lcom/gen5w/launcher/render/ThemePackLoader;->findUsbPreviewDir()Ljava/io/File;

    move-result-object v0

    .line 279
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Pack ID / Name : "

    .line 280
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v5, "Format / Ver   : v"

    .line 281
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v5, "Source Mode    : "

    .line 282
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->actions:Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;

    invoke-interface {v5}, Lcom/gen5w/launcher/SwitcherOverlayDialog$Actions;->getPackSourceMode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  ("

    .line 283
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/gen5w/launcher/model/ThemePack;->sourceLabel:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "Reference Grid : "

    .line 284
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Lcom/gen5w/launcher/model/ThemePack;->referenceWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v5, 0x78

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v5, p1, Lcom/gen5w/launcher/model/ThemePack;->referenceHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v5, "Backdrop Mode  : "

    .line 285
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/gen5w/launcher/model/ThemePack;->background:Lcom/gen5w/launcher/model/BackgroundSpec;

    iget-object p1, p1, Lcom/gen5w/launcher/model/BackgroundSpec;->type:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "USB Preview    : "

    .line 286
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v0, :cond_245

    const-string p1, "Not found (/Gen5WLauncher/pack/layout.json)"

    goto :goto_249

    :cond_245
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    :goto_249
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    iget-object p1, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->packDetail:Landroid/widget/TextView;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 290
    iget-boolean v0, p2, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez v0, :cond_26e

    const-string v0, "HMG-API Status : disconnected ("

    .line 291
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_29d

    .line 293
    :cond_26e
    iget-object p2, p2, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->allValues:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_278
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    const-string v3, "%-20s : %s\n"

    const/4 v4, 0x2

    .line 294
    new-array v4, v4, [Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    aput-object v0, v4, v2

    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_278

    .line 297
    :cond_29d
    :goto_29d
    iget-object p2, p0, Lcom/gen5w/launcher/SwitcherOverlayDialog;->telemetryDetail:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
