.class final Lcom/gen5w/launcher/CarControlOverlayDialog;
.super Landroid/widget/FrameLayout;
.source "CarControlOverlayDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;,
        Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;,
        Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    }
.end annotation


# static fields
.field private static final BG_CARD:I = -0xf1e8d7

.field private static final BORDER_CARD:I = -0xe1c5a1

.field private static final BTN_IDLE_BG:I = -0xe9ddc8

.field private static final BTN_IDLE_BORDER:I = -0xccbeab

.field static final REQUIRED_HMG_KEYS:[Ljava/lang/String;


# instance fields
.field private final acBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final afterBlowBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final airCleanBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final autoBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final autoDefogBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final chargeDoorBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final doorsStatusPill:Landroid/widget/TextView;

.field private final driverOnlyBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final driverTempValue:Landroid/widget/TextView;

.field private final drvSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final drvSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final fanSpeedValue:Landroid/widget/TextView;

.field private final fanStepButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;",
            ">;"
        }
    .end annotation
.end field

.field private final frontDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final heatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final hoodStatusPill:Landroid/widget/TextView;

.field private final listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

.field private final lockAllBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final lockStatusPill:Landroid/widget/TextView;

.field private final muteBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final parkPill:Landroid/widget/TextView;

.field private final passSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final passSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final passTempValue:Landroid/widget/TextView;

.field private final powerBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final precondBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final rearDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final rearHvacBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final rearLockBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final recircBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final rlSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final rrSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final smartVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

.field private final statusLine:Landroid/widget/TextView;

.field private final syncBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final tempArgsC:[Ljava/lang/String;

.field private final tempArgsF:[Ljava/lang/String;

.field private final tempPresetButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;",
            ">;"
        }
    .end annotation
.end field

.field private final trunkStatusPill:Landroid/widget/TextView;

.field private final trunkToggleBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

.field private final ventButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;",
            ">;"
        }
    .end annotation
.end field

.field private final volumeValue:Landroid/widget/TextView;

.field private final wheelHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const-string v0, "seat_heat.driver"

    const-string v1, "seat_heat.passenger"

    const-string v2, "seat_heat.rear_left"

    const-string v3, "seat_heat.rear_right"

    const-string v4, "seat_vent.driver"

    const-string v5, "seat_vent.passenger"

    const-string v6, "wheel_heat"

    const-string v7, "defogger"

    const-string v8, "hv.conditioning_active"

    .line 30
    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/CarControlOverlayDialog;->REQUIRED_HMG_KEYS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;)V
    .registers 22

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 115
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->ventButtons:Ljava/util/List;

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanStepButtons:Ljava/util/List;

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempPresetButtons:Ljava/util/List;

    const-string v8, "LO"

    const-string v9, "66"

    const-string v10, "68"

    const-string v11, "70"

    const-string v12, "72"

    const-string v13, "74"

    const-string v14, "76"

    const-string v15, "HI"

    .line 111
    filled-new-array/range {v8 .. v15}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    const-string v8, "LO"

    const-string v9, "18"

    const-string v10, "20"

    const-string v11, "21"

    const-string v12, "22"

    const-string v13, "23"

    const-string v14, "25"

    const-string v15, "HI"

    .line 112
    filled-new-array/range {v8 .. v15}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsC:[Ljava/lang/String;

    move-object/from16 v0, p2

    .line 116
    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    move-object/from16 v0, p3

    .line 117
    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    const v0, -0x11faf4ea

    .line 118
    invoke-virtual {v6, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setBackgroundColor(I)V

    const/4 v8, 0x1

    .line 119
    invoke-virtual {v6, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setClickable(Z)V

    .line 121
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0xe

    const/16 v2, 0x18

    .line 123
    invoke-virtual {v0, v2, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 124
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 128
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 129
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0xa

    .line 130
    invoke-virtual {v1, v9, v9, v9, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 132
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "Live Car Controls"

    .line 135
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 137
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v10, 0x41c00000    # 24.0f

    .line 138
    invoke-virtual {v5, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 139
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    .line 142
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    const-string v10, "Direct Gen5W Binder Console \u2014 Climate, Doors, Locks, Trunk/Hatch, Windows & Seats"

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    const v10, -0x6b5c48

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v5, v9, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 145
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 146
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 147
    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v5, v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "SHIFT: --"

    const v5, -0x9b8b75

    const v12, -0xe1d6c5

    .line 150
    invoke-static {v7, v4, v12, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    .line 151
    iget-object v4, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    invoke-static {v9, v9, v3, v9}, Lcom/gen5w/launcher/CarControlOverlayDialog;->wrapLp(IIII)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Close"

    .line 153
    invoke-static {v7, v3, v12, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeHeaderButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 154
    new-instance v4, Lcom/gen5w/launcher/CarControlOverlayDialog$1;

    invoke-direct {v4, v6}, Lcom/gen5w/launcher/CarControlOverlayDialog$1;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 169
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 173
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 174
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 175
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 176
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v12, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f8f5c29    # 1.12f

    invoke-direct {v3, v9, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0xc

    .line 179
    invoke-virtual {v3, v9, v9, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 180
    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 183
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 184
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v13, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "SET AC & CLIMATE CONTROL (IDATCService / IVRService)"

    .line 191
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 192
    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v2, "Power"

    const-string v3, "climate_toggle"

    const-string v4, ""

    const v5, -0xf15a17

    move-object v0, v6

    move-object v1, v11

    .line 195
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->powerBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "AUTO"

    const-string v3, "climate_auto_toggle"

    const-string v4, ""

    const v5, -0xef467f

    move-object v0, v6

    .line 196
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->autoBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "A/C"

    const-string v3, "climate_ac_toggle"

    const-string v4, ""

    const v5, -0xc74208

    move-object v0, v6

    .line 197
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->acBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "HEAT"

    const-string v3, "climate_heat_toggle"

    const-string v4, ""

    const v5, -0x68cea

    move-object v0, v6

    .line 198
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->heatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "MAX A/C"

    const-string v3, "climate_max_ac"

    const-string v4, ""

    const v5, -0xfc965f

    move-object v0, v6

    .line 199
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "MAX Def"

    const-string v3, "climate_max_defrost"

    const-string v4, ""

    const v5, -0x2688fa

    .line 200
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 201
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v2, "Recirc"

    const-string v3, "climate_recirc_toggle"

    const-string v4, ""

    const v5, -0xf15a17

    move-object v1, v11

    .line 204
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->recircBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "SYNC"

    const-string v3, "climate_sync_toggle"

    const-string v4, ""

    const v5, -0xc74208

    move-object v0, v6

    .line 205
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->syncBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Drv Only"

    const-string v3, "climate_driver_only_toggle"

    const-string v4, ""

    const v5, -0xf15a17

    move-object v0, v6

    .line 206
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->driverOnlyBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Frnt Def"

    const-string v3, "climate_front_defrost_toggle"

    const-string v4, ""

    const v5, -0xa61f5

    move-object v0, v6

    .line 207
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->frontDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Rear Def"

    const-string v3, "rear_defrost_toggle"

    const-string v4, ""

    move-object v0, v6

    .line 208
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Wheel"

    const-string v3, "wheel_heat_toggle"

    const-string v4, ""

    const v5, -0x10bbbc

    move-object v0, v6

    .line 209
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->wheelHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 210
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Direct Air Vent Mode:"

    .line 212
    invoke-static {v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSubCaption(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 213
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v0, "Face"

    const-string v1, "Bi-Lvl"

    const-string v2, "Floor"

    const-string v3, "Flr+Def"

    const-string v4, "Defrost"

    .line 214
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "1"

    const-string v1, "2"

    const-string v2, "3"

    const-string v3, "4"

    const-string v4, "5"

    .line 215
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v15

    const/4 v5, 0x0

    .line 216
    :goto_25b
    array-length v0, v14

    if-ge v5, v0, :cond_279

    .line 217
    aget-object v2, v14, v5

    const-string v3, "climate_vent_set"

    aget-object v4, v15, v5

    const v16, -0xfd7b39

    move-object v0, v6

    move-object v1, v11

    move/from16 v17, v5

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    .line 218
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->ventButtons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v17, 0x1

    goto :goto_25b

    .line 220
    :cond_279
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Dual-Zone Target Temp & Blower Steppers:"

    .line 222
    invoke-static {v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSubCaption(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "Driver"

    const-string v2, "climate_driver_temp_down"

    const-string v3, "climate_driver_temp_up"

    .line 224
    invoke-direct {v6, v0, v1, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStepperWidget(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->driverTempValue:Landroid/widget/TextView;

    const-string v1, "Passenger"

    const-string v2, "climate_passenger_temp_down"

    const-string v3, "climate_passenger_temp_up"

    .line 225
    invoke-direct {v6, v0, v1, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStepperWidget(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->passTempValue:Landroid/widget/TextView;

    const-string v1, "Fan Speed"

    const-string v2, "climate_fan_down"

    const-string v3, "climate_fan_up"

    .line 226
    invoke-direct {v6, v0, v1, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStepperWidget(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanSpeedValue:Landroid/widget/TextView;

    .line 227
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Set AC Quick Temperature (Applies Cabin Target):"

    .line 229
    invoke-static {v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSubCaption(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    .line 231
    :goto_2be
    iget-object v2, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2fa

    .line 233
    iget-object v2, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {v7, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeFlexButton(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 234
    new-instance v3, Lcom/gen5w/launcher/CarControlOverlayDialog$2;

    invoke-direct {v3, v6, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog$2;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object v3, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 244
    iget-object v3, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    array-length v3, v3

    sub-int/2addr v3, v8

    if-ge v1, v3, :cond_2e2

    const/4 v3, 0x1

    goto :goto_2e3

    :cond_2e2
    const/4 v3, 0x0

    :goto_2e3
    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 245
    iget-object v3, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempPresetButtons:Ljava/util/List;

    new-instance v4, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    iget-object v5, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    aget-object v5, v5, v1

    const v11, -0xfd7b39

    invoke-direct {v4, v2, v5, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;-><init>(Landroid/widget/TextView;Ljava/lang/String;I)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2be

    .line 247
    :cond_2fa
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "Set AC Direct Blower Fan Level:"

    .line 249
    invoke-static {v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSubCaption(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const/4 v14, 0x0

    :goto_30b
    const/16 v0, 0x8

    if-gt v14, v0, :cond_331

    if-nez v14, :cond_315

    const-string v0, "OFF"

    :goto_313
    move-object v2, v0

    goto :goto_31a

    .line 252
    :cond_315
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_313

    :goto_31a
    const-string v3, "climate_fan_set"

    .line 253
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const v5, -0xf15a17

    move-object v0, v6

    move-object v1, v11

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    .line 254
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanStepButtons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_30b

    .line 256
    :cond_331
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "CABIN CLIMATE EXTRAS & REAR HVAC"

    .line 258
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 259
    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v11

    const-string v2, "Smart Vent"

    const-string v3, "climate_smart_vent_toggle"

    const-string v4, ""

    const v5, -0xeb475a

    move-object v0, v6

    move-object v1, v11

    .line 261
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->smartVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Auto Defog"

    const-string v3, "climate_auto_defog_toggle"

    const-string v4, ""

    move-object v0, v6

    .line 262
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->autoDefogBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "After-Blow"

    const-string v3, "climate_after_blow_toggle"

    const-string v4, ""

    move-object v0, v6

    .line 263
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->afterBlowBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Air Clean"

    const-string v3, "climate_air_clean_toggle"

    const-string v4, ""

    const v5, -0xf18b70

    move-object v0, v6

    .line 264
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->airCleanBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Rear HVAC"

    const-string v3, "rear_climate_toggle"

    const-string v4, ""

    const v5, -0xf15a17

    move-object v0, v6

    .line 265
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearHvacBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Rear Lock"

    const-string v3, "rear_climate_lock_toggle"

    const-string v4, ""

    const v5, -0xa61f5

    move-object v0, v6

    .line 266
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearLockBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Rear -"

    const-string v3, "rear_climate_temp_down"

    const-string v4, ""

    const v5, -0xe2b128

    move-object v0, v6

    .line 267
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Rear +"

    const-string v3, "rear_climate_temp_up"

    const-string v4, ""

    .line 268
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 269
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "LIVE BODY STATUS & DOORS / LOCKS / TRUNK (IBCM / IVR)"

    .line 272
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 273
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 275
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "LOCKS: --"

    const v11, -0xccbeab

    const v12, -0xecddc8

    .line 276
    invoke-static {v7, v1, v12, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockStatusPill:Landroid/widget/TextView;

    const-string v1, "DOORS: --"

    .line 277
    invoke-static {v7, v1, v12, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->doorsStatusPill:Landroid/widget/TextView;

    const-string v1, "TRUNK: --"

    .line 278
    invoke-static {v7, v1, v12, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkStatusPill:Landroid/widget/TextView;

    const-string v1, "HOOD: --"

    .line 279
    invoke-static {v7, v1, v12, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->hoodStatusPill:Landroid/widget/TextView;

    .line 280
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockStatusPill:Landroid/widget/TextView;

    invoke-static {v0, v1, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 281
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->doorsStatusPill:Landroid/widget/TextView;

    invoke-static {v0, v1, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 282
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkStatusPill:Landroid/widget/TextView;

    invoke-static {v0, v1, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 283
    iget-object v1, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->hoodStatusPill:Landroid/widget/TextView;

    invoke-static {v0, v1, v9}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 284
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 286
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v2, "Lock Doors"

    const-string v3, "door_lock"

    const-string v4, ""

    const v5, -0xef467f

    move-object v0, v6

    move-object v1, v9

    .line 287
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockAllBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Unlock Doors"

    const-string v3, "door_unlock"

    const-string v4, ""

    const v5, -0xa61f5

    move-object v0, v6

    .line 288
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Open All Doors"

    const-string v3, "door_open_all"

    const-string v4, ""

    const v5, -0xfd7b39

    .line 289
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Close All Doors"

    const-string v3, "door_close_all"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 290
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 291
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v2, "Open Trunk"

    const-string v3, "trunk_open"

    const-string v4, ""

    const v5, -0xfd7b39

    move-object v1, v9

    .line 294
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Close Trunk"

    const-string v3, "trunk_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 295
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Trunk/Hatch"

    const-string v3, "trunk_toggle"

    const-string v4, ""

    const v5, -0xa61f5

    .line 296
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkToggleBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Open Charge"

    const-string v3, "charge_door_open"

    const-string v4, ""

    const v5, -0xf15a17

    move-object v0, v6

    .line 297
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->chargeDoorBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Close Charge"

    const-string v3, "charge_door_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    move-object v0, v6

    .line 298
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 299
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 301
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    const-string v2, "Hatch Lv1"

    const-string v3, "trunk_height_set"

    const-string v4, "1"

    const v5, -0xfc965f

    move-object v1, v9

    .line 302
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Hatch Lv2"

    const-string v3, "trunk_height_set"

    const-string v4, "2"

    .line 303
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Hatch Lv3"

    const-string v3, "trunk_height_set"

    const-string v4, "3"

    .line 304
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Hatch Full"

    const-string v3, "trunk_height_set"

    const-string v4, "4"

    .line 305
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Speed Fast"

    const-string v3, "trunk_speed_set"

    const-string v4, "2"

    const v5, -0xf18b70

    .line 306
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 307
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "POWER WINDOWS, SUNROOF & SUNSHADE"

    .line 309
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 310
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v2, "All Down"

    const-string v3, "window_all_open"

    const-string v4, ""

    const v5, -0xfd7b39

    move-object v0, v6

    move-object v1, v10

    .line 313
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Half 50%"

    const-string v3, "window_all_half"

    const-string v4, ""

    .line 314
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Vent 25%"

    const-string v3, "window_all_vent"

    const-string v4, ""

    const v5, -0xf15a17

    .line 315
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "All Up"

    const-string v3, "window_all_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 316
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Roof Open"

    const-string v3, "sunroof_open"

    const-string v4, ""

    const v5, -0xfc965f

    .line 317
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Roof Close"

    const-string v3, "sunroof_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 318
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 319
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 321
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v2, "FL Down"

    const-string v3, "window_fl_open"

    const-string v4, ""

    const v5, -0xfc965f

    move-object v1, v10

    .line 322
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "FL Up"

    const-string v3, "window_fl_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 323
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "FR Down"

    const-string v3, "window_fr_open"

    const-string v4, ""

    const v5, -0xfc965f

    .line 324
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "FR Up"

    const-string v3, "window_fr_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 325
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Shade Open"

    const-string v3, "sunshade_open"

    const-string v4, ""

    const v5, -0xf18b70

    .line 326
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 327
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 329
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v2, "RL Down"

    const-string v3, "window_rl_open"

    const-string v4, ""

    const v5, -0xfc965f

    move-object v1, v10

    .line 330
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "RL Up"

    const-string v3, "window_rl_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 331
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "RR Down"

    const-string v3, "window_rr_open"

    const-string v4, ""

    const v5, -0xfc965f

    .line 332
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "RR Up"

    const-string v3, "window_rr_close"

    const-string v4, ""

    const v5, -0xe1c5a1

    .line 333
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Shade Close"

    const-string v3, "sunshade_close"

    const-string v4, ""

    .line 334
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 335
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "SEATS (HEAT / VENT / REAR) \u00b7 AUDIO & EV BATTERY"

    .line 337
    invoke-direct {v6, v7, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 338
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 340
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v2, "Drv Heat"

    const-string v3, "seat_heat_driver_cycle"

    const-string v4, ""

    const v5, -0x10bbbc

    move-object v0, v6

    move-object v1, v10

    .line 341
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->drvSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Drv Vent"

    const-string v3, "seat_vent_driver_cycle"

    const-string v4, ""

    const v5, -0xc74208

    move-object v0, v6

    .line 342
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->drvSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Pass Heat"

    const-string v3, "seat_heat_passenger_cycle"

    const-string v4, ""

    const v5, -0x10bbbc

    move-object v0, v6

    .line 343
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->passSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Pass Vent"

    const-string v3, "seat_vent_passenger_cycle"

    const-string v4, ""

    const v5, -0xc74208

    move-object v0, v6

    .line 344
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->passSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "RL Heat"

    const-string v3, "seat_heat_rl_cycle"

    const-string v4, ""

    const v5, -0x10bbbc

    move-object v0, v6

    .line 345
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->rlSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "RR Heat"

    const-string v3, "seat_heat_rr_cycle"

    const-string v4, ""

    move-object v0, v6

    .line 346
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->rrSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 347
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v10

    const-string v2, "Vol -"

    const-string v3, "volume_down"

    const-string v4, ""

    const v5, -0xe1c5a1

    move-object v0, v6

    move-object v1, v10

    .line 350
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v0, "VOL --"

    .line 351
    invoke-static {v7, v0, v12, v11}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->volumeValue:Landroid/widget/TextView;

    .line 352
    iget-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->volumeValue:Landroid/widget/TextView;

    invoke-static {v10, v0, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    const-string v2, "Vol +"

    const-string v3, "volume_up"

    const-string v4, ""

    const v5, -0xfd7b39

    move-object v0, v6

    .line 353
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v2, "Mute"

    const-string v3, "volume_mute_toggle"

    const-string v4, ""

    const v5, -0x10bbbc

    .line 354
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->muteBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "Precond"

    const-string v3, "precondition_toggle"

    const-string v4, ""

    const v5, -0xa61f5

    move-object v0, v6

    .line 355
    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    move-result-object v0

    iput-object v0, v6, Lcom/gen5w/launcher/CarControlOverlayDialog;->precondBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 356
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->sound:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    return-object p0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/CarControlOverlayDialog;)Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->listener:Lcom/gen5w/launcher/CarControlOverlayDialog$Listener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/CarControlOverlayDialog;)[Ljava/lang/String;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/CarControlOverlayDialog;)Landroid/widget/TextView;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    return-object p0
.end method

.method private static addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V
    .registers 7

    .line 690
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p2, :cond_f

    const/4 p2, 0x6

    .line 692
    invoke-virtual {v0, v1, v1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 694
    :cond_f
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addCommandTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;
    .registers 8

    .line 565
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeFlexButton(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 566
    new-instance v1, Lcom/gen5w/launcher/CarControlOverlayDialog$4;

    invoke-direct {v1, p0, p3, p4}, Lcom/gen5w/launcher/CarControlOverlayDialog$4;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p3, 0x1

    .line 573
    invoke-static {p1, v0, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 574
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->normalizeRowMargins(Landroid/widget/LinearLayout;)V

    .line 575
    new-instance p1, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    invoke-direct {p1, v0, p2, p5}, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;-><init>(Landroid/widget/TextView;Ljava/lang/String;I)V

    return-object p1
.end method

.method private addStaticActionTile(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 579
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeFlexButton(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    const v0, -0xe9ddc8

    .line 580
    invoke-static {p2, v0, p5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 581
    new-instance p5, Lcom/gen5w/launcher/CarControlOverlayDialog$5;

    invoke-direct {p5, p0, p3, p4}, Lcom/gen5w/launcher/CarControlOverlayDialog$5;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p3, 0x1

    .line 588
    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->addButtonToRow(Landroid/widget/LinearLayout;Landroid/view/View;Z)V

    .line 589
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->normalizeRowMargins(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private addStepperWidget(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 13

    .line 593
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 594
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 595
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x5

    const/4 v4, 0x6

    .line 596
    invoke-virtual {v1, v4, v3, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0xefe3cd

    const v5, -0xd7bc95

    .line 597
    invoke-static {v1, v3, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 599
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 600
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x6b5c48

    .line 601
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x0

    const/high16 v5, 0x41200000    # 10.0f

    .line 602
    invoke-virtual {v3, p2, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v5, 0x11

    .line 603
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 604
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 606
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 607
    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 608
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v6, "-"

    .line 610
    invoke-direct {p0, v0, v6, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeMiniStepBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p3

    .line 611
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "--"

    .line 612
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, -0x1

    .line 613
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 614
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x41700000    # 15.0f

    .line 615
    invoke-virtual {v6, p2, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 616
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 617
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const-string v2, "+"

    .line 618
    invoke-direct {p0, v0, v2, p4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->makeMiniStepBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p4

    .line 620
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x22

    const/16 v5, 0x28

    invoke-direct {v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 621
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {p3, p2, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p2, v7, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 626
    invoke-virtual {p3, p2, p2, v4, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 627
    invoke-virtual {p1, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->normalizeRowMargins(Landroid/widget/LinearLayout;)V

    return-object v6
.end method

.method private static buildOpenDoorsSummary(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;
    .registers 4

    const-string v0, "door.any_open"

    .line 483
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "--"

    .line 484
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const-string p0, "DOORS: --"

    return-object p0

    :cond_11
    const-string v1, "1"

    .line 487
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string p0, "ALL DOORS CLOSED"

    return-object p0

    .line 490
    :cond_1c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OPEN:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "1"

    const-string v2, "door.fl"

    .line 491
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    const-string v1, " FL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_36
    const-string v1, "1"

    const-string v2, "door.fr"

    .line 492
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    const-string v1, " FR"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_49
    const-string v1, "1"

    const-string v2, "door.rl"

    .line 493
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    const-string v1, " RL"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5c
    const-string v1, "1"

    const-string v2, "door.rr"

    .line 494
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6f

    const-string p0, " RR"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    :cond_6f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/4 v1, 0x5

    if-ne p0, v1, :cond_79

    const-string p0, "DOOR OPEN"

    goto :goto_7d

    :cond_79
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_7d
    return-object p0
.end method

.method private dispatchCommand(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    if-nez p2, :cond_4

    const-string p2, ""

    .line 500
    :cond_4
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->statusLine:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sending: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c

    const-string v2, ""

    goto :goto_32

    :cond_1c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_32
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 501
    new-instance v0, Lcom/gen5w/launcher/CarControlOverlayDialog$3;

    invoke-direct {v0, p0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$3;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;)V

    invoke-static {p1, p2, v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->sendCarCommandAsync(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    return-void
.end method

.method private static formatClimateTemp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_b4

    .line 794
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b4

    const-string v0, "--"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_b4

    :cond_12
    const-string v0, "LO"

    .line 797
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_af

    const-string v0, "HI"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_af

    const-string v0, "OFF"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto/16 :goto_af

    .line 801
    :cond_2c
    :try_start_2c
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const-string v1, "\u00b0F"

    .line 802
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5e

    const/high16 v1, 0x42780000    # 62.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_41

    const-string v0, "LO"

    return-object v0

    :cond_41
    const/high16 v1, 0x42a40000    # 82.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4a

    const-string v0, "HI"

    return-object v0

    .line 805
    :cond_4a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5e
    const/high16 v1, 0x41880000    # 17.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_67

    const-string v0, "LO"

    return-object v0

    :cond_67
    const/high16 v1, 0x41d80000    # 27.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_70

    const-string v0, "HI"

    return-object v0

    .line 809
    :cond_70
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_8b

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_8f

    :cond_8b
    invoke-static {v0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v0

    .line 810
    :goto_8f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9e
    .catch Ljava/lang/NumberFormatException; {:try_start_2c .. :try_end_9e} :catch_9f

    return-object v0

    .line 812
    :catch_9f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 798
    :cond_af
    :goto_af
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b4
    :goto_b4
    const-string p0, "--"

    return-object p0
.end method

.method private static makeBadge(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 676
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 677
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x1d1710

    .line 678
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 679
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41300000    # 11.0f

    .line 680
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x11

    .line 681
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p0, 0x1

    .line 682
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 683
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 p0, 0x9

    const/16 p1, 0x8

    .line 684
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 685
    invoke-static {v0, p2, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    return-object v0
.end method

.method private static makeButtonRow(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 5

    .line 554
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    .line 555
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 556
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 557
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x7

    .line 559
    invoke-virtual {v1, p0, p0, p0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 560
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static makeFlexButton(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 651
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 652
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0xe0a07

    .line 653
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 654
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41400000    # 12.0f

    .line 655
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 656
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 657
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 658
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 p1, 0xa

    const/4 v1, 0x6

    .line 659
    invoke-virtual {v0, v1, p1, v1, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    const p1, -0xf15a17

    .line 660
    invoke-static {v0, p0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    return-object v0
.end method

.method private static makeHeaderButton(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 665
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 666
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    .line 667
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 668
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    const/high16 p1, 0x41600000    # 14.0f

    .line 669
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p0, 0x9

    const/16 p1, 0x12

    .line 670
    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 671
    invoke-static {v0, p2, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    return-object v0
.end method

.method private makeMiniStepBtn(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 5

    .line 633
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 634
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, -0x1

    .line 635
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 636
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    const/high16 p2, 0x41880000    # 17.0f

    .line 637
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 p1, 0x11

    .line 638
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const p1, -0xe1c5a1

    const p2, -0xc74208

    .line 639
    invoke-static {v0, p1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 640
    new-instance p1, Lcom/gen5w/launcher/CarControlOverlayDialog$6;

    invoke-direct {p1, p0, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog$6;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeSectionCard(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 9

    .line 520
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 521
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0xc

    const/16 v2, 0xa

    .line 522
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 523
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0xf1e8d7

    .line 524
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 525
    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v3, 0x2

    const v4, -0xe1c5a1

    .line 526
    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 527
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x0

    .line 531
    invoke-virtual {v1, v4, v4, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 532
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x822c04

    .line 536
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 537
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 538
    invoke-virtual {v1, v4, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x6

    .line 539
    invoke-virtual {v1, v3, v4, v4, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 540
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static makeSubCaption(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 4

    .line 545
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 546
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0x6b5c48

    .line 547
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    const/high16 p1, 0x41300000    # 11.0f

    .line 548
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 p1, 0x2

    const/4 v1, 0x4

    .line 549
    invoke-virtual {v0, p1, p1, p0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static normalizeRowMargins(Landroid/widget/LinearLayout;)V
    .registers 7

    .line 698
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_2a

    .line 700
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 701
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_27

    .line 702
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    add-int/lit8 v5, v0, -0x1

    if-ge v2, v5, :cond_20

    const/4 v5, 0x6

    goto :goto_21

    :cond_20
    const/4 v5, 0x0

    .line 703
    :goto_21
    invoke-virtual {v4, v1, v1, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 704
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_2a
    return-void
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .registers 2

    .line 823
    :try_start_0
    invoke-static {p0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stripZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return p0

    :catch_d
    return p1
.end method

.method private static setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 729
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stripZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 730
    invoke-static {p1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->parseIntSafe(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x1

    if-lez p1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 731
    :goto_f
    iput-boolean v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->active:Z

    if-lez p1, :cond_2f

    .line 733
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_36

    .line 735
    :cond_2f
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 737
    :goto_36
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    if-lez p1, :cond_3b

    const/4 p2, 0x1

    :cond_3b
    iget p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    invoke-static {v1, p2, p0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    return-void
.end method

.method private static setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    if-nez p1, :cond_7

    const-string p1, ""

    .line 745
    :cond_7
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 746
    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 749
    :cond_14
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 717
    iput-boolean p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->active:Z

    if-eqz p1, :cond_26

    .line 718
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    .line 719
    iget-object p3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_51

    :cond_26
    if-nez p1, :cond_4a

    .line 720
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4a

    .line 721
    iget-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_51

    .line 723
    :cond_4a
    iget-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->baseLabel:Ljava/lang/String;

    invoke-static {p2, p3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 725
    :goto_51
    iget-object p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    iget p0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    invoke-static {p2, p1, p0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    return-void
.end method

.method private static stripZero(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, "--"

    return-object p0

    :cond_5
    const-string v0, ".0"

    .line 818
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_18
    return-object p0
.end method

.method private static styleButton(Landroid/widget/TextView;ZI)V
    .registers 4

    if-eqz p1, :cond_17

    const/high16 p1, 0x55000000

    const v0, 0xffffff

    and-int/2addr v0, p2

    or-int/2addr p1, v0

    .line 755
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 756
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_2c

    .line 757
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_2c

    :cond_17
    const p1, -0xe9ddc8

    const p2, -0xccbeab

    .line 760
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 761
    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p1

    const p2, -0x342a1f

    if-eq p1, p2, :cond_2c

    .line 762
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method private static stylePill(Landroid/view/View;II)V
    .registers 6

    .line 773
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;

    const/4 v1, 0x2

    if-eqz v0, :cond_23

    .line 774
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;

    .line 775
    iget v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->fillColor:I

    if-ne v0, p1, :cond_18

    iget v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->strokeColor:I

    if-ne v0, p2, :cond_18

    return-void

    .line 778
    :cond_18
    iput p1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->fillColor:I

    .line 779
    iput p2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->strokeColor:I

    .line 780
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->setColor(I)V

    .line 781
    invoke-virtual {p0, v1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->setStroke(II)V

    return-void

    .line 784
    :cond_23
    new-instance v0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;-><init>(Lcom/gen5w/launcher/CarControlOverlayDialog$1;)V

    .line 785
    iput p1, v0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->fillColor:I

    .line 786
    iput p2, v0, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->strokeColor:I

    .line 787
    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->setColor(I)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 788
    invoke-virtual {v0, p1}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->setCornerRadius(F)V

    .line 789
    invoke-virtual {v0, v1, p2}, Lcom/gen5w/launcher/CarControlOverlayDialog$PillDrawable;->setStroke(II)V

    .line 790
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static wrapLp(IIII)Landroid/widget/LinearLayout$LayoutParams;
    .registers 6

    .line 710
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 712
    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method


# virtual methods
.method update(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 15

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "gear.park"

    .line 363
    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "--"

    .line 364
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v2, -0xef467f

    const v3, -0x83d2ee

    const v4, -0xf9b1c5

    const v5, -0xa61f5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_32

    .line 365
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    const-string v1, "SHIFT: --"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 366
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    const v1, -0xe1d6c5

    const v8, -0x9b8b75

    invoke-static {v0, v1, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    goto :goto_69

    :cond_32
    const-string v1, "1"

    .line 368
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    const-string v1, "true"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_43

    goto :goto_45

    :cond_43
    const/4 v0, 0x0

    goto :goto_46

    :cond_45
    :goto_45
    const/4 v0, 0x1

    .line 369
    :goto_46
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    if-eqz v0, :cond_4d

    const-string v8, "PARK"

    goto :goto_4f

    :cond_4d
    const-string v8, "DRIVE / GEAR"

    :goto_4f
    invoke-static {v1, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 370
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->parkPill:Landroid/widget/TextView;

    if-eqz v0, :cond_5a

    const v8, -0xf9b1c5

    goto :goto_5d

    :cond_5a
    const v8, -0x83d2ee

    :goto_5d
    if-eqz v0, :cond_63

    const v0, -0xef467f

    goto :goto_66

    :cond_63
    const v0, -0xa61f5

    :goto_66
    invoke-static {v1, v8, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    :goto_69
    const-string v0, "1"

    const-string v1, "door.lock_state"

    .line 374
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "door.lock_state"

    .line 375
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 376
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockStatusPill:Landroid/widget/TextView;

    const-string v9, "--"

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_88

    const-string v9, "LOCKS: --"

    goto :goto_8f

    :cond_88
    if-eqz v0, :cond_8d

    const-string v9, "LOCKED"

    goto :goto_8f

    :cond_8d
    const-string v9, "UNLOCKED"

    :goto_8f
    invoke-static {v8, v9}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 377
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockStatusPill:Landroid/widget/TextView;

    const-string v9, "--"

    .line 378
    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const v10, -0xecddc8

    if-eqz v9, :cond_a3

    const v3, -0xecddc8

    goto :goto_a8

    :cond_a3
    if-eqz v0, :cond_a8

    const v3, -0xf9b1c5

    :cond_a8
    :goto_a8
    const-string v4, "--"

    .line 379
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const v4, -0xccbeab

    if-eqz v1, :cond_b7

    const v2, -0xccbeab

    goto :goto_bd

    :cond_b7
    if-eqz v0, :cond_ba

    goto :goto_bd

    :cond_ba
    const v2, -0xa61f5

    .line 377
    :goto_bd
    invoke-static {v8, v3, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 381
    invoke-static {p1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->buildOpenDoorsSummary(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    const-string v3, "door.any_open"

    .line 382
    invoke-virtual {p1, v3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 383
    iget-object v3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->doorsStatusPill:Landroid/widget/TextView;

    invoke-static {v3, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 384
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->doorsStatusPill:Landroid/widget/TextView;

    if-eqz v2, :cond_dd

    const v3, -0x80e2e3

    goto :goto_e0

    :cond_dd
    const v3, -0xecddc8

    :goto_e0
    if-eqz v2, :cond_e6

    const v2, -0x10bbbc

    goto :goto_e9

    :cond_e6
    const v2, -0xccbeab

    :goto_e9
    invoke-static {v1, v3, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    const-string v1, "trunk.open"

    .line 388
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    .line 389
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 390
    iget-object v3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkStatusPill:Landroid/widget/TextView;

    const-string v8, "--"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_105

    const-string v1, "TRUNK: --"

    goto :goto_10c

    :cond_105
    if-eqz v2, :cond_10a

    const-string v1, "TRUNK OPEN"

    goto :goto_10c

    :cond_10a
    const-string v1, "TRUNK CLOSED"

    :goto_10c
    invoke-static {v3, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 391
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkStatusPill:Landroid/widget/TextView;

    const v3, -0x87caf1

    if-eqz v2, :cond_11a

    const v8, -0x87caf1

    goto :goto_11d

    :cond_11a
    const v8, -0xecddc8

    :goto_11d
    if-eqz v2, :cond_123

    const v9, -0xa61f5

    goto :goto_126

    :cond_123
    const v9, -0xccbeab

    :goto_126
    invoke-static {v1, v8, v9}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    const-string v1, "hood.open"

    .line 395
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v8, "1"

    .line 396
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 397
    iget-object v9, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->hoodStatusPill:Landroid/widget/TextView;

    const-string v11, "--"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_142

    const-string v1, "HOOD: --"

    goto :goto_149

    :cond_142
    if-eqz v8, :cond_147

    const-string v1, "HOOD OPEN"

    goto :goto_149

    :cond_147
    const-string v1, "HOOD CLOSED"

    :goto_149
    invoke-static {v9, v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 398
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->hoodStatusPill:Landroid/widget/TextView;

    if-eqz v8, :cond_151

    goto :goto_154

    :cond_151
    const v3, -0xecddc8

    :goto_154
    if-eqz v8, :cond_159

    const v4, -0xa61f5

    :cond_159
    invoke-static {v1, v3, v4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stylePill(Landroid/view/View;II)V

    .line 403
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->powerBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.on"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, "OFF"

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 404
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->autoBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.auto"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 405
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->acBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.ac"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 406
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->heatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.heat"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 407
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->recircBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.recirc"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, "Fresh"

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 408
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->syncBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.sync"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 409
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->driverOnlyBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.driver_only"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 410
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->frontDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.front_defrost"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 411
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearDefrostBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "defogger"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 412
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->wheelHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "wheel_heat"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 413
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->smartVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.smart_vent"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 414
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->autoDefogBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.auto_defog"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 415
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->afterBlowBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.after_blow"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 416
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->airCleanBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.air_clean"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 417
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearHvacBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.rear_on"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->rearLockBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "1"

    const-string v4, "climate.rear_lock"

    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "ON"

    const-string v5, ""

    invoke-static {v1, v3, v4, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    const-string v1, "C"

    const-string v3, "climate.temp_unit"

    .line 420
    invoke-virtual {p1, v3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2bd

    const-string v3, "\u00b0C"

    goto :goto_2bf

    :cond_2bd
    const-string v3, "\u00b0F"

    :goto_2bf
    const-string v4, "climate.driver_temp"

    .line 422
    invoke-virtual {p1, v4}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->formatClimateTemp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "climate.passenger_temp"

    .line 423
    invoke-virtual {p1, v5}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->formatClimateTemp(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 424
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->driverTempValue:Landroid/widget/TextView;

    invoke-static {v8, v4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 425
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->passTempValue:Landroid/widget/TextView;

    invoke-static {v8, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    if-eqz v1, :cond_2e2

    .line 428
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsC:[Ljava/lang/String;

    goto :goto_2e4

    :cond_2e2
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempArgsF:[Ljava/lang/String;

    :goto_2e4
    const/4 v5, 0x0

    .line 429
    :goto_2e5
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempPresetButtons:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_377

    array-length v8, v1

    if-ge v5, v8, :cond_377

    .line 430
    iget-object v8, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->tempPresetButtons:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 431
    aget-object v9, v1, v5

    const-string v10, "LO"

    .line 432
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_31d

    const-string v10, "HI"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_30b

    goto :goto_31d

    :cond_30b
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "\u00b0"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_31e

    :cond_31d
    :goto_31d
    move-object v10, v9

    .line 433
    :goto_31e
    iget-object v11, v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    invoke-virtual {v11}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_32f

    .line 434
    iget-object v11, v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    :cond_32f
    const-string v11, ".0"

    const-string v12, ""

    .line 436
    invoke-virtual {v4, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "\u00b0"

    invoke-virtual {v11, v3, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_366

    const-string v11, "LO"

    .line 437
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_353

    const-string v11, "LO"

    invoke-virtual {v11, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_366

    :cond_353
    const-string v11, "HI"

    .line 438
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_364

    const-string v9, "HI"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_364

    goto :goto_366

    :cond_364
    const/4 v9, 0x0

    goto :goto_367

    :cond_366
    :goto_366
    const/4 v9, 0x1

    .line 439
    :goto_367
    iget-object v11, v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    invoke-static {v11, v10}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 440
    iget-object v10, v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    iget v8, v8, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    invoke-static {v10, v9, v8}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2e5

    :cond_377
    const-string v1, "climate.vent_mode"

    .line 444
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stripZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "1"

    .line 445
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, -0x1

    if-eqz v3, :cond_38c

    const/4 v1, 0x0

    goto :goto_3be

    :cond_38c
    const-string v3, "2"

    .line 446
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_396

    const/4 v1, 0x1

    goto :goto_3be

    :cond_396
    const-string v3, "3"

    .line 447
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a0

    const/4 v1, 0x2

    goto :goto_3be

    :cond_3a0
    const-string v3, "4"

    .line 448
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3aa

    const/4 v1, 0x3

    goto :goto_3be

    :cond_3aa
    const-string v3, "5"

    .line 449
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bd

    const-string v3, "10"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3bb

    goto :goto_3bd

    :cond_3bb
    const/4 v1, -0x1

    goto :goto_3be

    :cond_3bd
    :goto_3bd
    const/4 v1, 0x4

    :goto_3be
    const/4 v3, 0x0

    .line 450
    :goto_3bf
    iget-object v5, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->ventButtons:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_3de

    .line 451
    iget-object v5, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->ventButtons:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 452
    iget-object v8, v5, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    if-ne v3, v1, :cond_3d5

    const/4 v9, 0x1

    goto :goto_3d6

    :cond_3d5
    const/4 v9, 0x0

    :goto_3d6
    iget v5, v5, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    invoke-static {v8, v9, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3bf

    :cond_3de
    const-string v1, "climate.fan_speed"

    .line 456
    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stripZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 457
    iget-object v3, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanSpeedValue:Landroid/widget/TextView;

    const-string v5, "--"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3f5

    const-string v5, "--"

    goto :goto_411

    :cond_3f5
    const-string v5, "0"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_400

    const-string v5, "OFF"

    goto :goto_411

    :cond_400
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "LVL "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_411
    invoke-static {v3, v5}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 458
    invoke-static {v1, v4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->parseIntSafe(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x0

    .line 459
    :goto_419
    iget-object v4, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanStepButtons:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_438

    .line 460
    iget-object v4, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->fanStepButtons:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    .line 461
    iget-object v5, v4, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->view:Landroid/widget/TextView;

    if-ne v3, v1, :cond_42f

    const/4 v8, 0x1

    goto :goto_430

    :cond_42f
    const/4 v8, 0x0

    :goto_430
    iget v4, v4, Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;->onColor:I

    invoke-static {v5, v8, v4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->styleButton(Landroid/widget/TextView;ZI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_419

    .line 465
    :cond_438
    iget-object v1, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->lockAllBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v3, "ON"

    const-string v4, ""

    invoke-static {v1, v0, v3, v4}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 466
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->trunkToggleBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "OPEN"

    const-string v3, "CLOSED"

    invoke-static {v0, v2, v1, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 467
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->chargeDoorBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "1"

    const-string v2, "charge_door.open"

    invoke-virtual {p1, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "OPEN"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 468
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->drvSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_heat.driver"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Heat"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->drvSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_vent.driver"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cool"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->passSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_heat.passenger"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Heat"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->passSeatVentBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_vent.passenger"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Cool"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->rlSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_heat.rear_left"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Heat"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->rrSeatHeatBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "seat_heat.rear_right"

    invoke-virtual {p1, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Heat"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setLevelState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "audio.volume"

    .line 475
    invoke-virtual {p1, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->stripZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    const-string v2, "audio.muted"

    .line 476
    invoke-virtual {p1, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 477
    iget-object v2, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->volumeValue:Landroid/widget/TextView;

    if-eqz v1, :cond_4ca

    const-string v0, "MUTED"

    goto :goto_4e6

    :cond_4ca
    const-string v3, "--"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4d5

    const-string v0, "VOL --"

    goto :goto_4e6

    :cond_4d5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "VOL "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4e6
    invoke-static {v2, v0}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->muteBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v2, "ON"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    .line 479
    iget-object v0, p0, Lcom/gen5w/launcher/CarControlOverlayDialog;->precondBtn:Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;

    const-string v1, "1"

    const-string v2, "hv.conditioning_active"

    invoke-virtual {p1, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v1, "ACTIVE"

    const-string v2, ""

    invoke-static {v0, p1, v1, v2}, Lcom/gen5w/launcher/CarControlOverlayDialog;->setTileState(Lcom/gen5w/launcher/CarControlOverlayDialog$ToggleTile;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
