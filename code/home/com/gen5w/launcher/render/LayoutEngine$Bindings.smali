.class public final Lcom/gen5w/launcher/render/LayoutEngine$Bindings;
.super Ljava/lang/Object;
.source "LayoutEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/LayoutEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Bindings"
.end annotation


# instance fields
.field public final animGates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final animSwitches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;",
            ">;"
        }
    .end annotation
.end field

.field private animationsActive:Z

.field public barToggleSub:Landroid/widget/TextView;

.field private final clockDateFormat:Ljava/text/SimpleDateFormat;

.field public final clockDates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final clockTimeFormat:Ljava/text/SimpleDateFormat;

.field public final clockTimes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field public final dynamicTexts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final evHeroes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final evReactiveCards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/InteractiveCardFrame;",
            ">;"
        }
    .end annotation
.end field

.field public final imageFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final pageIndicatorSlots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field

.field public final pagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/HorizontalPagerView;",
            ">;"
        }
    .end annotation
.end field

.field public preferCelsius:Z

.field public preferMph:Z

.field public final progressBars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final ringGauges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final scopedAnims:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;",
            ">;"
        }
    .end annotation
.end field

.field final shortcutLeds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/ShortcutLedDrawable;",
            ">;"
        }
    .end annotation
.end field

.field public soundToggleSub:Landroid/widget/TextView;

.field public final switcherPills:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;",
            ">;"
        }
    .end annotation
.end field

.field public final telemetryBadges:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimes:Ljava/util/List;

    .line 218
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockDates:Ljava/util/List;

    .line 219
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->telemetryBadges:Ljava/util/List;

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->dynamicTexts:Ljava/util/List;

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->progressBars:Ljava/util/List;

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evHeroes:Ljava/util/List;

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->ringGauges:Ljava/util/List;

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evReactiveCards:Ljava/util/List;

    .line 225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->switcherPills:Ljava/util/List;

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    .line 227
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pageIndicatorSlots:Ljava/util/List;

    .line 228
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    .line 229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animGates:Ljava/util/List;

    .line 230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animSwitches:Ljava/util/List;

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->imageFiles:Ljava/util/List;

    .line 232
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shortcutLeds:Ljava/util/List;

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferMph:Z

    .line 236
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    const/4 v0, 0x1

    .line 237
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animationsActive:Z

    .line 238
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "h:mm a"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimeFormat:Ljava/text/SimpleDateFormat;

    .line 239
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "EEE, MMM d"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockDateFormat:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method static synthetic access$200(Lcom/gen5w/launcher/render/LayoutEngine$Bindings;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    .registers 6

    .line 216
    invoke-direct/range {p0 .. p5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private defaultSensorMax(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D
    .registers 10

    .line 551
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "hv.battery_temp_min"

    .line 552
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 553
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldPackTempUseFahrenheit(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    const-wide p1, 0x4061800000000000L    # 140.0

    goto :goto_1a

    :cond_18
    const-wide/high16 p1, 0x404e000000000000L    # 60.0

    :goto_1a
    return-wide p1

    :cond_1b
    const-string v1, "outside_temp"

    .line 555
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-wide/high16 v2, 0x4049000000000000L    # 50.0

    const-wide/high16 v4, 0x405e000000000000L    # 120.0

    if-eqz v1, :cond_39

    if-eqz p2, :cond_38

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_38

    move-wide v2, v4

    :cond_38
    return-wide v2

    :cond_39
    const-string v1, "outside_temp_f"

    .line 556
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_54

    if-eqz p2, :cond_52

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "C"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_52

    goto :goto_53

    :cond_52
    move-wide v2, v4

    :goto_53
    return-wide v2

    :cond_54
    const-string v1, "speed"

    .line 557
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_63

    goto :goto_68

    :cond_63
    const-wide v4, 0x4066800000000000L    # 180.0

    :goto_68
    return-wide v4

    :cond_69
    const-string v1, "hv.range"

    .line 558
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_83

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7d

    const-wide p1, 0x4075e00000000000L    # 350.0

    goto :goto_82

    :cond_7d
    const-wide p1, 0x4081300000000000L    # 550.0

    :goto_82
    return-wide p1

    :cond_83
    const-string v1, "odometer"

    .line 559
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9d

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_97

    const-wide p1, 0x40f86a0000000000L    # 100000.0

    goto :goto_9c

    :cond_97
    const-wide p1, 0x4103880000000000L    # 160000.0

    :goto_9c
    return-wide p1

    :cond_9d
    const-string p1, "charging.remain_min"

    .line 560
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ab

    const-wide p1, 0x4082c00000000000L    # 600.0

    return-wide p1

    :cond_ab
    const-string p1, "climate.fan_speed"

    .line 561
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b6

    const-wide/high16 p1, 0x4020000000000000L    # 8.0

    return-wide p1

    :cond_b6
    const-string p1, "climate.auto_level"

    .line 562
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-wide/high16 v1, 0x4008000000000000L    # 3.0

    if-eqz p1, :cond_c1

    return-wide v1

    :cond_c1
    const-string p1, "climate.vent_mode"

    .line 563
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-wide/high16 v3, 0x4014000000000000L    # 5.0

    if-eqz p1, :cond_cc

    return-wide v3

    :cond_cc
    const-string p1, "climate.driver_temp"

    .line 564
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b0

    const-string p1, "climate.passenger_temp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_de

    goto/16 :goto_2b0

    :cond_de
    const-string p1, "audio.volume"

    .line 567
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ec

    const-wide p1, 0x4046800000000000L    # 45.0

    return-wide p1

    :cond_ec
    const-string p1, "steering.angle"

    .line 568
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_fa

    const-wide p1, 0x4080e00000000000L    # 540.0

    return-wide p1

    :cond_fa
    const-string p1, "energy.drivetrain_kw"

    .line 569
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_108

    const-wide p1, 0x4062c00000000000L    # 150.0

    return-wide p1

    :cond_108
    const-string p1, "energy.climate_kw"

    .line 570
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_113

    const-wide/high16 p1, 0x4024000000000000L    # 10.0

    return-wide p1

    :cond_113
    const-string p1, "energy.care_kw"

    .line 571
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11e

    const-wide/high16 p1, 0x402e000000000000L    # 15.0

    return-wide p1

    :cond_11e
    const-string p1, "energy.electronics_w"

    .line 572
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12c

    const-wide p1, 0x4097700000000000L    # 1500.0

    return-wide p1

    :cond_12c
    const-string p1, "hv.conditioning"

    .line 573
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_137

    const-wide/high16 p1, 0x4000000000000000L    # 2.0

    return-wide p1

    :cond_137
    const-string p1, "conditioning.state"

    .line 574
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_140

    return-wide v3

    :cond_140
    const-string p1, "tyre."

    .line 575
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_156

    const-string p1, "_psi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_156

    const-wide p1, 0x404b800000000000L    # 55.0

    return-wide p1

    :cond_156
    const-string p1, "seat_heat."

    .line 576
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2af

    const-string p1, "seat_vent."

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_168

    goto/16 :goto_2af

    :cond_168
    const-string p1, "wheel_heat"

    .line 577
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "defogger"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "engine_sound.on"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "gear.park"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "parking_brake"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "charging"

    .line 578
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "hv.ready"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "moving"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "hv.conditioning_active"

    .line 579
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "hv.conditioning_failure"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "hv.v2l_active"

    .line 580
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "driving.restricted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "battery12v.saver"

    .line 581
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "battery12v.sensor_invalid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "battery12v.sensor_error"

    .line 582
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "guide_lines"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.on"

    .line 583
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.auto"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.ac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.heat"

    .line 584
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.rear_on"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.rear_lock"

    .line 585
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.air_clean"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.recirc"

    .line 586
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.sync"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.driver_only"

    .line 587
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.front_defrost"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.smart_vent"

    .line 588
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.auto_defog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "climate.after_blow"

    .line 589
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "audio.muted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "sunroof.open"

    .line 590
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "trunk.open"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "trunk.ptg_state"

    .line 591
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "hood.open"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "charge_door.open"

    .line 592
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "door."

    .line 593
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "window."

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2ac

    const-string p1, "tyre."

    .line 594
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2a9

    const-string p1, "_status"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2a9

    goto :goto_2ac

    :cond_2a9
    const-wide/high16 p1, 0x4059000000000000L    # 100.0

    return-wide p1

    :cond_2ac
    :goto_2ac
    const-wide/high16 p1, 0x3ff0000000000000L    # 1.0

    return-wide p1

    :cond_2af
    :goto_2af
    return-wide v1

    .line 565
    :cond_2b0
    :goto_2b0
    invoke-direct {p0, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->isClimateCelsius(Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Z

    move-result p1

    if-eqz p1, :cond_2b9

    const-wide/high16 p1, 0x403b000000000000L    # 27.0

    goto :goto_2be

    :cond_2b9
    const-wide p1, 0x4054800000000000L    # 82.0

    :goto_2be
    return-wide p1
.end method

.method private defaultSensorMin(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D
    .registers 12

    .line 537
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "hv.battery_temp_min"

    .line 538
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-wide/16 v2, 0x0

    const-wide/high16 v4, -0x3fcc000000000000L    # -20.0

    if-eqz v1, :cond_19

    .line 539
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldPackTempUseFahrenheit(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_17

    goto :goto_18

    :cond_17
    move-wide v2, v4

    :goto_18
    return-wide v2

    :cond_19
    const-string p1, "outside_temp"

    .line 541
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-wide/high16 v6, -0x3fc2000000000000L    # -30.0

    if-eqz p1, :cond_36

    if-eqz p2, :cond_34

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_35

    :cond_34
    move-wide v4, v6

    :goto_35
    return-wide v4

    :cond_36
    const-string p1, "outside_temp_f"

    .line 542
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_50

    if-eqz p2, :cond_4f

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "C"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_4f

    move-wide v4, v6

    :cond_4f
    return-wide v4

    :cond_50
    const-string p1, "climate.driver_temp"

    .line 543
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_70

    const-string p1, "climate.passenger_temp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_61

    goto :goto_70

    :cond_61
    const-string p1, "steering.angle"

    .line 546
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6f

    const-wide p1, -0x3f7f200000000000L    # -540.0

    return-wide p1

    :cond_6f
    return-wide v2

    .line 544
    :cond_70
    :goto_70
    invoke-direct {p0, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->isClimateCelsius(Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Z

    move-result p1

    if-eqz p1, :cond_79

    const-wide/high16 p1, 0x4031000000000000L    # 17.0

    goto :goto_7b

    :cond_79
    const-wide/high16 p1, 0x404f000000000000L    # 62.0

    :goto_7b
    return-wide p1
.end method

.method private static fmtBinaryFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "--"

    .line 868
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "--"

    return-object p0

    :cond_b
    const-string v0, "1"

    .line 869
    invoke-static {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_19

    :cond_18
    move-object p1, p2

    :goto_19
    return-object p1
.end method

.method private static fmtDurationMin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "--"

    .line 890
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "--"

    return-object p0

    .line 891
    :cond_b
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 893
    :cond_25
    :try_start_25
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    if-gtz p1, :cond_32

    const-string p1, "--"

    return-object p1

    :cond_32
    const/16 v0, 0x3c

    if-lt p1, v0, :cond_67

    .line 896
    div-int/lit8 v1, p1, 0x3c

    .line 897
    rem-int/2addr p1, v0

    if-nez p1, :cond_4d

    .line 898
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "h"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_66

    :cond_4d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "h "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "m"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_66
    return-object p1

    .line 900
    :cond_67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "m"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_78
    .catch Ljava/lang/NumberFormatException; {:try_start_25 .. :try_end_78} :catch_79

    return-object p1

    :catch_79
    return-object p0
.end method

.method private fmtTemp(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;
    .registers 5

    .line 911
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_52

    const-string v0, "--"

    .line 912
    iget-object v2, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00b0C"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    const-string v0, "--"

    .line 913
    iget-object v2, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    const-string v0, "outside_temp_f"

    const-string v2, "C"

    .line 914
    invoke-direct {p0, v0, v2, p1, v1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 915
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\u00b0C"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4f
    const-string p1, "--\u00b0C"

    return-object p1

    :cond_52
    const-string v0, "--"

    .line 919
    iget-object v2, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00b0F"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_74
    const-string v0, "--"

    .line 920
    iget-object v2, p1, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9c

    const-string v0, "outside_temp"

    const-string v2, "F"

    .line 921
    invoke-direct {p0, v0, v2, p1, v1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 922
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\u00b0F"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9c
    const-string p1, "--\u00b0F"

    return-object p1
.end method

.method private static fmtUnit(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "--"

    .line 907
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "--"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    :cond_1a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_2d
    return-object p0
.end method

.method private static fmtVentMode(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "--"

    .line 878
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "--"

    return-object p0

    .line 879
    :cond_b
    invoke-static {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "0"

    .line 880
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string p0, "AUTO"

    return-object p0

    :cond_1a
    const-string v0, "1"

    .line 881
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    const-string p0, "FACE"

    return-object p0

    :cond_25
    const-string v0, "2"

    .line 882
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string p0, "BI-LVL"

    return-object p0

    :cond_30
    const-string v0, "3"

    .line 883
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string p0, "FLOOR"

    return-object p0

    :cond_3b
    const-string v0, "4"

    .line 884
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    const-string p0, "FLR+DEF"

    return-object p0

    :cond_46
    const-string v0, "5"

    .line 885
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    const-string v0, "10"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    goto :goto_69

    .line 886
    :cond_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "M"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_69
    :goto_69
    const-string p0, "DEFROST"

    return-object p0
.end method

.method private static fmtZeroFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "--"

    .line 873
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "--"

    return-object p0

    :cond_b
    const-string v0, "0"

    .line 874
    invoke-static {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_19

    :cond_18
    move-object p1, p2

    :goto_19
    return-object p1
.end method

.method private formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;
    .registers 12

    if-nez p1, :cond_4

    const-string p1, ""

    .line 465
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    if-eqz p5, :cond_19

    if-eqz p2, :cond_19

    .line 466
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_19

    .line 467
    invoke-direct {p0, p2, p3, p4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1b

    :cond_19
    const-string p1, ""

    :goto_1b
    return-object p1

    :cond_1c
    const-string p5, "{value}"

    .line 471
    invoke-virtual {p1, p5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p5

    if-eqz p5, :cond_36

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_36

    const-string p5, "{value}"

    .line 472
    invoke-direct {p0, p2, p3, p4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p5, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_36
    const/16 p5, 0x7b

    .line 474
    invoke-virtual {p1, p5}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_3f

    return-object p1

    .line 477
    :cond_3f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 479
    :goto_4c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_ac

    .line 480
    invoke-virtual {p1, p5, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    if-gez v3, :cond_60

    .line 482
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {v0, p1, v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_ac

    :cond_60
    const/16 v4, 0x7d

    add-int/lit8 v5, v3, 0x1

    .line 485
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-gez v4, :cond_72

    .line 487
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {v0, p1, v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_ac

    .line 490
    :cond_72
    invoke-virtual {v0, p1, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 491
    invoke-virtual {p1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 492
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a9

    if-eqz p2, :cond_9b

    .line 493
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9b

    .line 494
    invoke-static {v2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p2}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    const/4 v3, 0x1

    goto :goto_9c

    :cond_9b
    const/4 v3, 0x0

    :goto_9c
    if-eqz v3, :cond_a0

    move-object v3, p3

    goto :goto_a2

    :cond_a0
    const-string v3, ""

    .line 495
    :goto_a2
    invoke-direct {p0, v2, v3, p4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a9
    add-int/lit8 v2, v4, 0x1

    goto :goto_4c

    .line 499
    :cond_ac
    :goto_ac
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private isClimateCelsius(Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2a

    .line 525
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2a

    .line 526
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "C"

    .line 527
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_21

    return v1

    :cond_21
    const-string v2, "F"

    .line 528
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2a

    return v0

    :cond_2a
    if-eqz p2, :cond_33

    const-string p1, "climate.temp_unit"

    .line 530
    invoke-virtual {p2, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_35

    :cond_33
    const-string p1, "--"

    :goto_35
    const-string p2, "C"

    .line 531
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3e

    return v1

    :cond_3e
    const-string p2, "F"

    .line 532
    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_47

    return v0

    .line 533
    :cond_47
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    return p1
.end method

.method private static parsePctSafe(Ljava/lang/String;F)F
    .registers 4

    if-eqz p0, :cond_22

    :try_start_2
    const-string v0, "--"

    .line 411
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_22

    :cond_11
    const/4 v0, 0x0

    const/high16 v1, 0x42c80000    # 100.0f

    .line 412
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_20
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_20} :catch_21

    return p0

    :catch_21
    return p1

    :cond_22
    :goto_22
    return p1
.end method

.method private parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F
    .registers 11

    if-eqz p1, :cond_102

    .line 601
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_102

    .line 602
    :cond_a
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_13

    const-string p2, ""

    goto :goto_17

    .line 603
    :cond_13
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 604
    :goto_17
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "--"

    .line 605
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_24

    return p4

    :cond_24
    const-string v2, "climate.driver_temp"

    .line 608
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_34

    const-string v2, "climate.passenger_temp"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    :cond_34
    const-string v2, "LO"

    .line 609
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_42

    .line 610
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMin(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide p1

    double-to-float p1, p1

    return p1

    :cond_42
    const-string v2, "HI"

    .line 612
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 613
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMax(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide p1

    double-to-float p1, p1

    return p1

    :cond_50
    const-string v2, "OFF"

    .line 615
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5a

    const/4 p1, 0x0

    return p1

    .line 620
    :cond_5a
    :try_start_5a
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const-string v2, "hv.battery_temp_min"

    .line 621
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x42000000    # 32.0f

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v5, 0x41100000    # 9.0f

    if-eqz v2, :cond_78

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldPackTempUseFahrenheit(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_78

    mul-float v1, v1, v5

    div-float/2addr v1, v4

    add-float/2addr v1, v3

    goto/16 :goto_100

    :cond_78
    const-string v2, "climate.driver_temp"

    .line 623
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f6

    const-string v2, "climate.passenger_temp"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8a

    goto/16 :goto_f6

    :cond_8a
    const-string p3, "outside_temp"

    .line 625
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a5

    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string v2, "F"

    invoke-virtual {p3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_a5

    mul-float v1, v1, v5

    div-float/2addr v1, v4

    add-float/2addr v1, v3

    goto :goto_100

    :cond_a5
    const-string p3, "outside_temp_f"

    .line 627
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_c0

    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    const-string v2, "C"

    invoke-virtual {p3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_c0

    sub-float/2addr v1, v3

    mul-float v1, v1, v4

    div-float/2addr v1, v5

    goto :goto_100

    :cond_c0
    const-string p3, "speed"

    .line 629
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const v2, 0x3f1f122b

    if-eqz p3, :cond_d4

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d4

    mul-float v1, v1, v2

    goto :goto_100

    :cond_d4
    const-string p3, "odometer"

    .line 631
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_e5

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_e5

    mul-float v1, v1, v2

    goto :goto_100

    :cond_e5
    const-string p3, "hv.range"

    .line 633
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_100

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_100

    mul-float v1, v1, v2

    goto :goto_100

    :cond_f6
    :goto_f6
    const-string p1, "climate.temp_unit"

    .line 624
    invoke-virtual {p3, p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->convertClimateTemp(FLjava/lang/String;Ljava/lang/String;)F

    move-result v1
    :try_end_100
    .catch Ljava/lang/NumberFormatException; {:try_start_5a .. :try_end_100} :catch_101

    :cond_100
    :goto_100
    return v1

    :catch_101
    return p4

    :cond_102
    :goto_102
    return p4
.end method

.method private resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;
    .registers 10

    if-eqz p1, :cond_a8b

    .line 643
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_a8b

    .line 644
    :cond_e
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 645
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_1b

    const-string p2, ""

    goto :goto_1f

    .line 646
    :cond_1b
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_1f
    const-string v1, "hv.soc"

    .line 648
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_31

    const-string p2, "%"

    :cond_31
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtUnit(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_36
    const-string v1, "battery12v.soc"

    .line 649
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->aux12vSoc:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_48

    const-string p2, "%"

    :cond_48
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtUnit(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4d
    const-string v1, "hv.battery_temp_min"

    .line 650
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x7fc00000    # Float.NaN

    if-eqz v1, :cond_af

    .line 651
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldPackTempUseFahrenheit(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_60

    const-string v1, "\u00b0F"

    goto :goto_62

    :cond_60
    const-string v1, "\u00b0C"

    .line 653
    :goto_62
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "--"

    .line 654
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_87

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_7f

    move-object p2, v1

    :cond_7f
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 655
    :cond_87
    invoke-direct {p0, p1, p2, p3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 656
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-eqz p3, :cond_94

    const-string p1, "--"

    return-object p1

    .line 657
    :cond_94
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a7

    move-object p2, v1

    :cond_a7
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_af
    const-string v1, "outside_temp_f"

    .line 659
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_19b

    .line 660
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_dd

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "C"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_dd

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "F"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_dd

    const/4 v3, 0x1

    .line 661
    :cond_dd
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e6

    const-string p1, "\u00b0F"

    goto :goto_e7

    :cond_e6
    move-object p1, p2

    :goto_e7
    if-eqz v3, :cond_13d

    const-string v1, "--"

    .line 663
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_109

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-static {p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_109
    const-string v1, "--"

    .line 664
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0, p2, p3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 665
    :cond_12b
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_13d
    const-string p2, "--"

    .line 667
    iget-object v0, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_15d

    .line 668
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-static {p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15d
    const-string p2, "--"

    .line 670
    iget-object v0, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_189

    const-string p2, "outside_temp"

    const-string v0, "F"

    .line 671
    invoke-direct {p0, p2, v0, p3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p2

    .line 672
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_189

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 674
    :cond_189
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_19b
    const-string v1, "outside_temp"

    .line 676
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28e

    .line 677
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1c6

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "F"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1c6

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "C"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1c6

    const/4 v3, 0x1

    .line 678
    :cond_1c6
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1cf

    const-string p1, "\u00b0C"

    goto :goto_1d0

    :cond_1cf
    move-object p1, p2

    :goto_1d0
    if-eqz v3, :cond_226

    const-string v1, "--"

    .line 680
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-static {p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1f2
    const-string v1, "--"

    .line 681
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_214

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0, p2, p3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 682
    :cond_214
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_226
    const-string p2, "--"

    .line 684
    iget-object v0, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_246

    .line 685
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempC:Ljava/lang/String;

    invoke-static {p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_246
    const-string p2, "--"

    .line 687
    iget-object v0, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->outsideTempF:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_27c

    const-string p2, "outside_temp_f"

    const-string v0, "C"

    .line 688
    invoke-direct {p0, p2, v0, p3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p2

    .line 689
    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-nez p3, :cond_27c

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p2, p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p2, v0

    invoke-static {p2}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 691
    :cond_27c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_28e
    const-string v1, "odometer"

    .line 693
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2fd

    .line 694
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 695
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2b2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2b9

    :cond_2b2
    if-eqz v0, :cond_2b7

    const-string v0, " mi"

    goto :goto_2b9

    :cond_2b7
    const-string v0, " km"

    :goto_2b9
    const-string v1, "--"

    .line 696
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->odometer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "--"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 697
    :cond_2d5
    invoke-direct {p0, p1, p2, p3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 698
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.0f"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {p3, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2fd
    const-string v1, "speed"

    .line 700
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35c

    .line 701
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 702
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_321

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_328

    :cond_321
    if-eqz v0, :cond_326

    const-string v0, " mph"

    goto :goto_328

    :cond_326
    const-string v0, " km/h"

    :goto_328
    const-string v1, "--"

    .line 703
    iget-object v2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->speed:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_344

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "--"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 704
    :cond_344
    invoke-direct {p0, p1, p2, p3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 705
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_35c
    const-string v1, "gear.park"

    .line 707
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_377

    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p1, :cond_36b

    const-string p1, "--"

    goto :goto_376

    :cond_36b
    invoke-virtual {p3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isInPark()Z

    move-result p1

    if-eqz p1, :cond_374

    const-string p1, "PARK"

    goto :goto_376

    :cond_374
    const-string p1, "DRIVE"

    :goto_376
    return-object p1

    :cond_377
    const-string v1, "parking_brake"

    .line 708
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39c

    .line 709
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "--"

    .line 710
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_38e

    const-string p1, "--"

    goto :goto_39b

    :cond_38e
    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_399

    const-string p1, "EPB ON"

    goto :goto_39b

    :cond_399
    const-string p1, "RELEASED"

    :goto_39b
    return-object p1

    :cond_39c
    const-string v1, "moving"

    .line 712
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c1

    .line 713
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "--"

    .line 714
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3b3

    const-string p1, "--"

    goto :goto_3c0

    :cond_3b3
    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3be

    const-string p1, "MOVING"

    goto :goto_3c0

    :cond_3be
    const-string p1, "STOPPED"

    :goto_3c0
    return-object p1

    :cond_3c1
    const-string v1, "charging"

    .line 716
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3dc

    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p1, :cond_3d0

    const-string p1, "--"

    goto :goto_3db

    :cond_3d0
    invoke-virtual {p3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isChargingActive()Z

    move-result p1

    if-eqz p1, :cond_3d9

    const-string p1, "CHARGING"

    goto :goto_3db

    :cond_3d9
    const-string p1, "IDLE"

    :goto_3db
    return-object p1

    :cond_3dc
    const-string v1, "hv.ready"

    .line 717
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f7

    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p1, :cond_3eb

    const-string p1, "--"

    goto :goto_3f6

    :cond_3eb
    invoke-virtual {p3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isReady()Z

    move-result p1

    if-eqz p1, :cond_3f4

    const-string p1, "READY"

    goto :goto_3f6

    :cond_3f4
    const-string p1, "STANDBY"

    :goto_3f6
    return-object p1

    :cond_3f7
    const-string v1, "hv.conditioning"

    .line 718
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_41c

    .line 719
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "--"

    .line 720
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_40e

    const-string p1, "--"

    goto :goto_41b

    :cond_40e
    const-string p2, "2"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_419

    const-string p1, "ON"

    goto :goto_41b

    :cond_419
    const-string p1, "OFF"

    :goto_41b
    return-object p1

    :cond_41c
    const-string v1, "hv.conditioning_active"

    .line 722
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_441

    .line 723
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "--"

    .line 724
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_433

    const-string p1, "--"

    goto :goto_440

    :cond_433
    const-string p2, "1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43e

    const-string p1, "HEATING"

    goto :goto_440

    :cond_43e
    const-string p1, "IDLE"

    :goto_440
    return-object p1

    :cond_441
    const-string v1, "wheel_heat"

    .line 726
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a6a

    const-string v1, "defogger"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a6a

    const-string v1, "engine_sound.on"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45b

    goto/16 :goto_a6a

    :cond_45b
    const-string v1, "seat_heat."

    .line 730
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a14

    const-string v1, "seat_vent."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_46d

    goto/16 :goto_a14

    :cond_46d
    const-string v1, "driving.restricted"

    .line 741
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48c

    .line 742
    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p1, :cond_47c

    const-string p1, "--"

    goto :goto_48b

    :cond_47c
    const-string p1, "1"

    iget-object p2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->drivingRestricted:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_489

    const-string p1, "LOCKED"

    goto :goto_48b

    :cond_489
    const-string p1, "OPEN"

    :goto_48b
    return-object p1

    :cond_48c
    const-string v1, "gear_speed"

    .line 744
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50b

    .line 745
    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-nez p1, :cond_49b

    const-string p1, "--"

    return-object p1

    .line 746
    :cond_49b
    invoke-virtual {p3}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isInPark()Z

    move-result p1

    if-eqz p1, :cond_4a4

    const-string p1, "PARK"

    return-object p1

    :cond_4a4
    const-string p1, "--"

    .line 747
    iget-object p2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->speed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b1

    const-string p1, "DRIVE"

    return-object p1

    .line 748
    :cond_4b1
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferMph:Z

    if-eqz p1, :cond_4d3

    const-string p1, "speed_mph"

    const-string p2, "mph"

    .line 749
    invoke-direct {p0, p1, p2, p3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 750
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " mph"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4d3
    const-string p1, "speed_kmh"

    const-string p2, "km/h"

    .line 752
    invoke-direct {p0, p1, p2, p3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 753
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    if-eqz p2, :cond_4f5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->speed:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " km/h"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_50a

    :cond_4f5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " km/h"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_50a
    return-object p1

    :cond_50b
    const-string v1, "pedal.accel"

    .line 755
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_555

    .line 756
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 757
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_539

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_531

    const-string p2, "%"

    :cond_531
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_554

    :cond_539
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_54d

    const-string p2, "%"

    :cond_54d
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_554
    return-object p1

    :cond_555
    const-string v1, "steering.angle"

    .line 759
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59f

    .line 760
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 761
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_583

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "--"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_57b

    const-string p2, "\u00b0"

    :cond_57b
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_59e

    :cond_583
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_597

    const-string p2, "\u00b0"

    :cond_597
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_59e
    return-object p1

    :cond_59f
    const-string v1, "hv.range"

    .line 763
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_616

    .line 764
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    .line 765
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5c3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5ca

    :cond_5c3
    if-eqz v1, :cond_5c8

    const-string v1, " mi"

    goto :goto_5ca

    :cond_5c8
    const-string v1, " km"

    .line 766
    :goto_5ca
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "--"

    .line 767
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e8

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "--"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 768
    :cond_5e8
    invoke-direct {p0, p1, p2, p3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result p1

    .line 769
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    if-eqz p2, :cond_602

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_615

    :cond_602
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_615
    return-object p1

    :cond_616
    const-string p1, "charging.remain_min"

    .line 771
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_627

    .line 772
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtDurationMin(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_627
    const-string p1, "climate.driver_temp"

    .line 774
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_953

    const-string p1, "climate.passenger_temp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_639

    goto/16 :goto_953

    :cond_639
    const-string p1, "climate.fan_speed"

    .line 796
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_687

    .line 797
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 798
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_650

    const-string p1, "--"

    return-object p1

    .line 799
    :cond_650
    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 800
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_66a

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_66a
    const-string p2, "0"

    .line 801
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_675

    const-string p1, "OFF"

    goto :goto_686

    :cond_675
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Lvl "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_686
    return-object p1

    :cond_687
    const-string p1, "climate.auto_level"

    .line 803
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6e5

    .line 804
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 805
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_69e

    const-string p1, "--"

    return-object p1

    .line 806
    :cond_69e
    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 807
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_6b8

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6b8
    const-string p2, "0"

    .line 808
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6c3

    const-string p1, "OFF"

    return-object p1

    :cond_6c3
    const-string p2, "1"

    .line 809
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6ce

    const-string p1, "LOW"

    return-object p1

    :cond_6ce
    const-string p2, "2"

    .line 810
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6d9

    const-string p1, "MED"

    return-object p1

    :cond_6d9
    const-string p2, "3"

    .line 811
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6e4

    const-string p1, "HIGH"

    return-object p1

    :cond_6e4
    return-object p1

    :cond_6e5
    const-string p1, "climate.on"

    .line 814
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.auto"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.ac"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.heat"

    .line 815
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.rear_on"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.rear_lock"

    .line 816
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.air_clean"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.recirc"

    .line 817
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.sync"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.driver_only"

    .line 818
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.front_defrost"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.smart_vent"

    .line 819
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.auto_defog"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "climate.after_blow"

    .line 820
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "guide_lines"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "battery12v.saver"

    .line 821
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_946

    const-string p1, "hv.v2l_active"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_76f

    goto/16 :goto_946

    :cond_76f
    const-string p1, "climate.vent_mode"

    .line 824
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_780

    .line 825
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtVentMode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_780
    const-string p1, "door.any_open"

    .line 827
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_795

    .line 828
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "ALL CLOSED"

    const-string p3, "DOOR OPEN"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtZeroFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_795
    const-string p1, "door.lock_state"

    .line 830
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_939

    const-string p1, "door.lock."

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7a7

    goto/16 :goto_939

    :cond_7a7
    const-string p1, "door."

    .line 833
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7b7

    const-string p1, "door.lock"

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_92c

    :cond_7b7
    const-string p1, "trunk.open"

    .line 834
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92c

    const-string p1, "trunk.ptg_state"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92c

    const-string p1, "hood.open"

    .line 835
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92c

    const-string p1, "charge_door.open"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7d9

    goto/16 :goto_92c

    :cond_7d9
    const-string p1, "audio.volume"

    .line 838
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_80f

    .line 839
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 840
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_7f0

    const-string p1, "--"

    return-object p1

    .line 841
    :cond_7f0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_7fb

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_80e

    :cond_7fb
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_80e
    return-object p1

    :cond_80f
    const-string p1, "audio.muted"

    .line 843
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_824

    .line 844
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "MUTED"

    const-string p3, "ACTIVE"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtBinaryFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_824
    const-string p1, "tyre."

    .line 846
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_841

    const-string p1, "_status"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_841

    .line 847
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OK"

    const-string p3, "LOW"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtZeroFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_841
    const-string p1, "window."

    .line 849
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_91f

    const-string p1, "sunroof.open"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_853

    goto/16 :goto_91f

    :cond_853
    const-string p1, "energy.drivetrain_kw"

    .line 852
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e2

    const-string p1, "energy.climate_kw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8e2

    const-string p1, "energy.care_kw"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_86d

    goto/16 :goto_8e2

    :cond_86d
    const-string p1, "energy.electronics_w"

    .line 856
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8b2

    .line 857
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 858
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_884

    const-string p1, "--"

    goto :goto_8b1

    :cond_884
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_899

    const-string p1, " W"

    goto :goto_8aa

    :cond_899
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_8aa
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_8b1
    return-object p1

    .line 860
    :cond_8b2
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "--"

    .line 861
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8dd

    .line 862
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_8c9

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8dc

    :cond_8c9
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_8dc
    return-object p1

    .line 864
    :cond_8dd
    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    const-string p1, "--"

    return-object p1

    .line 853
    :cond_8e2
    :goto_8e2
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 854
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_8f1

    const-string p1, "--"

    goto :goto_91e

    :cond_8f1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_906

    const-string p1, " kW"

    goto :goto_917

    :cond_906
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_917
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_91e
    return-object p1

    .line 850
    :cond_91f
    :goto_91f
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "CLOSED"

    const-string p3, "OPEN"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtZeroFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 836
    :cond_92c
    :goto_92c
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "CLOSED"

    const-string p3, "OPEN"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtZeroFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 831
    :cond_939
    :goto_939
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "LOCKED"

    const-string p3, "UNLOCKED"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtBinaryFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 822
    :cond_946
    :goto_946
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "ON"

    const-string p3, "OFF"

    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtBinaryFlag(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 775
    :cond_953
    :goto_953
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "--"

    .line 776
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_962

    const-string p1, "--"

    return-object p1

    :cond_962
    const-string v0, "OFF"

    .line 777
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a0d

    const-string v0, "LO"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a0d

    const-string v0, "HI"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_97c

    goto/16 :goto_a0d

    :cond_97c
    const-string v0, "climate.temp_unit"

    .line 780
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 782
    :try_start_982
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    .line 783
    invoke-static {v0, p3, p2}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->convertClimateTemp(FLjava/lang/String;Ljava/lang/String;)F

    move-result v1

    .line 784
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9a4

    .line 785
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 787
    :cond_9a4
    invoke-static {v0, p3}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->isClimateValueCelsius(FLjava/lang/String;)Z

    move-result v0

    .line 788
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Lcom/gen5w/launcher/ipc/TemperatureNormalizer;->formatCompact(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_9b9

    const-string v0, "\u00b0C"

    goto :goto_9bb

    :cond_9b9
    const-string v0, "\u00b0F"

    :goto_9bb
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_9c2
    .catch Ljava/lang/NumberFormatException; {:try_start_982 .. :try_end_9c2} :catch_9c3

    return-object v0

    .line 790
    :catch_9c3
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9dd

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9dd
    const-string p2, "C"

    .line 791
    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9e8

    const-string p2, "\u00b0C"

    goto :goto_9f9

    :cond_9e8
    const-string p2, "F"

    .line 792
    invoke-virtual {p2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9f3

    :cond_9f0
    const-string p2, "\u00b0F"

    goto :goto_9f9

    :cond_9f3
    iget-boolean p2, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    if-eqz p2, :cond_9f0

    const-string p2, "\u00b0C"

    .line 793
    :goto_9f9
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 778
    :cond_a0d
    :goto_a0d
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 731
    :cond_a14
    :goto_a14
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "--"

    .line 732
    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a23

    const-string p1, "--"

    return-object p1

    .line 733
    :cond_a23
    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 734
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_a3d

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_a3d
    const-string p2, "0"

    .line 735
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a48

    const-string p1, "OFF"

    return-object p1

    :cond_a48
    const-string p2, "1"

    .line 736
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a53

    const-string p1, "LOW"

    return-object p1

    :cond_a53
    const-string p2, "2"

    .line 737
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a5e

    const-string p1, "MED"

    return-object p1

    :cond_a5e
    const-string p2, "3"

    .line 738
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a69

    const-string p1, "HIGH"

    return-object p1

    :cond_a69
    return-object p1

    .line 727
    :cond_a6a
    :goto_a6a
    invoke-virtual {p3, v0}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "--"

    .line 728
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a79

    const-string p1, "--"

    goto :goto_a8a

    :cond_a79
    const-string p2, "1"

    invoke-static {p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a88

    const-string p1, "ON"

    goto :goto_a8a

    :cond_a88
    const-string p1, "OFF"

    :goto_a8a
    return-object p1

    .line 643
    :cond_a8b
    :goto_a8b
    iget-boolean p1, p3, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-eqz p1, :cond_a92

    const-string p1, "OK"

    goto :goto_a94

    :cond_a92
    const-string p1, "--"

    :goto_a94
    return-object p1
.end method

.method private static setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V
    .registers 5

    .line 455
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->hasAccent:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->lastAccentColor:I

    if-ne v0, p1, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x1

    .line 458
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->hasAccent:Z

    .line 459
    iput p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->lastAccentColor:I

    .line 460
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->card:Landroid/view/View;

    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetSpec;->style:Lcom/gen5w/launcher/model/WidgetStyle;

    iget v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->borderPx:I

    iget p0, p0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->radiusPx:F

    # invokes: Lcom/gen5w/launcher/render/LayoutEngine;->makeStateDrawable(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;
    invoke-static {v1, p1, v2, p0}, Lcom/gen5w/launcher/render/LayoutEngine;->access$000(Lcom/gen5w/launcher/model/WidgetStyle;IIF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    if-nez p1, :cond_7

    const-string p1, ""

    .line 402
    :cond_7
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 403
    invoke-virtual {p1, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    return-void

    .line 406
    :cond_14
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private shouldPackTempUseFahrenheit(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const-string v0, "hv.battery_temp_min_f"

    .line 514
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const-string v0, "hv.battery_temp_min_c"

    .line 515
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_14

    return v0

    :cond_14
    if-eqz p2, :cond_3c

    .line 516
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3c

    .line 517
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "F"

    .line 518
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_33

    return v1

    :cond_33
    const-string p2, "C"

    .line 519
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3c

    return v0

    .line 521
    :cond_3c
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferCelsius:Z

    xor-int/2addr p1, v1

    return p1
.end method

.method private shouldUseMph(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const-string v0, "speed_mph"

    .line 503
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_69

    const-string v0, "odometer_mi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    const-string v0, "hv.range_mi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_69

    :cond_1a
    const-string v0, "speed_kmh"

    .line 504
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_68

    const-string v0, "odometer_km"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68

    const-string v0, "hv.range_km"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_68

    :cond_34
    if-eqz p2, :cond_65

    .line 505
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_65

    .line 506
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "mph"

    .line 507
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_64

    const-string p2, "mi"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5b

    goto :goto_64

    :cond_5b
    const-string p2, "km"

    .line 508
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_65

    return v2

    :cond_64
    :goto_64
    return v1

    .line 510
    :cond_65
    iget-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferMph:Z

    return p1

    :cond_68
    :goto_68
    return v2

    :cond_69
    :goto_69
    return v1
.end method

.method private static stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ".0"

    .line 928
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_13
    return-object p0
.end method


# virtual methods
.method public navigateToPage(Ljava/lang/String;)Z
    .registers 6

    .line 270
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x1

    if-eqz p1, :cond_5d

    .line 273
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5d

    const-string v2, "next"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_5d

    :cond_20
    const-string v2, "prev"

    .line 278
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 279
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gen5w/launcher/render/HorizontalPagerView;

    .line 280
    invoke-virtual {p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getPageCount()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 281
    invoke-virtual {p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v2

    sub-int/2addr v2, v0

    add-int/2addr v2, v1

    rem-int/2addr v2, v1

    invoke-virtual {p1, v2, v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    return v0

    .line 284
    :cond_43
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_49
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gen5w/launcher/render/HorizontalPagerView;

    .line 285
    invoke-virtual {v3, p1, v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPageByIdOrIndex(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_49

    return v0

    :cond_5c
    return v1

    .line 274
    :cond_5d
    :goto_5d
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/gen5w/launcher/render/HorizontalPagerView;

    .line 275
    invoke-virtual {p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p1}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getPageCount()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    rem-int/2addr v1, v2

    invoke-virtual {p1, v1, v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->setCurrentPage(IZ)V

    return v0
.end method

.method public release()V
    .registers 3

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animationsActive:Z

    .line 261
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;

    .line 262
    invoke-virtual {v1}, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->release()V

    goto :goto_9

    .line 264
    :cond_19
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->switcherPills:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;

    .line 265
    invoke-virtual {v1}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto :goto_1f

    :cond_2f
    return-void
.end method

.method public setAnimationsActive(Z)V
    .registers 3

    .line 242
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animationsActive:Z

    .line 243
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->syncScopedAnimations()V

    if-nez p1, :cond_1d

    .line 245
    iget-object p1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->switcherPills:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;

    .line 246
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto :goto_d

    :cond_1d
    return-void
.end method

.method public syncScopedAnimations()V
    .registers 8

    .line 252
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    goto :goto_17

    :cond_b
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->pagers:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/HorizontalPagerView;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/HorizontalPagerView;->getCurrentPage()I

    move-result v0

    .line 253
    :goto_17
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->scopedAnims:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;

    .line 254
    iget v4, v3, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->pageIndex:I

    const/4 v5, 0x1

    if-ltz v4, :cond_35

    iget v4, v3, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->pageIndex:I

    if-ne v4, v0, :cond_33

    goto :goto_35

    :cond_33
    const/4 v4, 0x0

    goto :goto_36

    :cond_35
    :goto_35
    const/4 v4, 0x1

    .line 255
    :goto_36
    iget-boolean v6, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animationsActive:Z

    if-eqz v6, :cond_3e

    if-nez v4, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v5, 0x0

    :cond_3e
    :goto_3e
    invoke-virtual {v3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$PageScopedAnim;->applyPaused(Z)V

    goto :goto_1d

    :cond_42
    return-void
.end method

.method public updateClock()V
    .registers 5

    .line 293
    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockDates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    .line 296
    :cond_11
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    .line 297
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimeFormat:Ljava/text/SimpleDateFormat;

    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimes:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/gen5w/launcher/render/ClockMode;->time(Ljava/text/SimpleDateFormat;Ljava/util/Date;Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 298
    invoke-static {v0}, Lcom/gen5w/launcher/render/ClockMode;->date(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 299
    iget-object v2, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockTimes:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-static {v3, v1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_28

    .line 300
    :cond_38
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->clockDates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_3e

    :cond_4e
    return-void
.end method

.method public updateSwitcher(Lcom/gen5w/launcher/ipc/SwitcherClient$Status;)V
    .registers 10

    .line 419
    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;

    if-eqz v0, :cond_20

    iget-object v0, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_20

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " \u2022 v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_22

    :cond_20
    const-string v0, ""

    .line 420
    :goto_22
    iget-object v1, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->switcherPills:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_128

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;

    .line 421
    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    if-nez v3, :cond_50

    .line 422
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    const-string v4, "SWITCHER OFFLINE"

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 423
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    const-string v4, "Manual / Stock Mode"

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    const v3, -0x6b5c48

    .line 424
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V

    .line 425
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto :goto_28

    .line 426
    :cond_50
    iget-wide v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_9d

    .line 427
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "TEST MODE: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "s"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 428
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tap to Confirm or Revert"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    const v3, -0xa61f5

    .line 429
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V

    .line 430
    iget-boolean v3, p0, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animationsActive:Z

    if-eqz v3, :cond_99

    .line 431
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->startPulse()V

    goto :goto_28

    .line 433
    :cond_99
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto :goto_28

    .line 435
    :cond_9d
    iget-object v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_cd

    .line 436
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    const-string v4, "SAFE MODE"

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 437
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    const v3, -0x10bbbc

    .line 438
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V

    .line 439
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto/16 :goto_28

    .line 440
    :cond_cd
    iget-boolean v3, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->isCustomHome:Z

    if-eqz v3, :cond_100

    .line 441
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    const-string v4, "DEFAULT HOME"

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 442
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v5, p1, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->homeEnabled:Z

    if-eqz v5, :cond_e6

    const-string v5, "5-Layer Failsafe Armed"

    goto :goto_e8

    :cond_e6
    const-string v5, "Active"

    :goto_e8
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    const v3, -0xef467f

    .line 443
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V

    .line 444
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto/16 :goto_28

    .line 446
    :cond_100
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->title:Landroid/widget/TextView;

    const-string v4, "STOCK HOME ACTIVE"

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 447
    iget-object v3, v2, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->sub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Tap to Test / Enable Custom"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    const v3, -0xc74208

    .line 448
    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setCardAccent(Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;I)V

    .line 449
    invoke-virtual {v2}, Lcom/gen5w/launcher/render/LayoutEngine$SwitcherBinding;->stopPulse()V

    goto/16 :goto_28

    :cond_128
    return-void
.end method

.method public updateTelemetry(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V
    .registers 21

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    .line 304
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animGates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v8, 0x1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;

    .line 305
    iget-object v2, v1, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;->layer:Lcom/gen5w/launcher/render/AnimatedMediaLayer;

    const-string v3, "1"

    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$AnimGateBinding;->key:Ljava/lang/String;

    invoke-virtual {v7, v1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v8

    invoke-virtual {v2, v1}, Lcom/gen5w/launcher/render/AnimatedMediaLayer;->setGatePaused(Z)V

    goto :goto_a

    .line 307
    :cond_2a
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->animSwitches:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;

    .line 308
    iget-object v2, v1, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->key:Ljava/lang/String;

    invoke-virtual {v7, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine$AnimSwitchBinding;->apply(Ljava/lang/String;)V

    goto :goto_30

    .line 310
    :cond_46
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->imageFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;

    .line 311
    invoke-virtual {v1, v7}, Lcom/gen5w/launcher/render/LayoutEngine$ImageFileBinding;->apply(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)V

    goto :goto_4c

    .line 313
    :cond_5c
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->shortcutLeds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;

    .line 314
    iget-object v2, v1, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->key:Ljava/lang/String;

    invoke-virtual {v7, v2}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->getRaw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/ShortcutLedDrawable;->setValue(Ljava/lang/String;)V

    goto :goto_62

    .line 316
    :cond_78
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->telemetryBadges:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;

    .line 317
    iget-object v2, v1, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;->valueView:Landroid/widget/TextView;

    iget-object v3, v1, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$BadgeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v1, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    invoke-direct {v6, v3, v1, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_7e

    .line 319
    :cond_9c
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->dynamicTexts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_a2
    :goto_a2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_106

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;

    .line 320
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->titleView:Landroid/widget/TextView;

    if-eqz v0, :cond_cc

    .line 321
    iget-object v11, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->titleView:Landroid/widget/TextView;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    iget-boolean v5, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->titleBlankUsesValue:Z

    move-object v0, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 323
    :cond_cc
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->subView:Landroid/widget/TextView;

    if-eqz v0, :cond_e9

    .line 324
    iget-object v11, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->subView:Landroid/widget/TextView;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->subtitle:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    iget-boolean v5, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->subBlankUsesValue:Z

    move-object v0, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 326
    :cond_e9
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->badgeView:Landroid/widget/TextView;

    if-eqz v0, :cond_a2

    .line 327
    iget-object v11, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->badgeView:Landroid/widget/TextView;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->badgeText:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v2, v0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$DynamicTextBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_a2

    .line 330
    :cond_106
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->progressBars:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_10c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-wide/high16 v1, 0x4059000000000000L    # 100.0

    const/high16 v3, 0x7fc00000    # Float.NaN

    const/4 v4, 0x0

    if-eqz v0, :cond_197

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;

    .line 331
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v5, v0, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    .line 332
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v11, v0, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    .line 333
    invoke-direct {v6, v5, v11, v7, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result v0

    .line 334
    iget-object v3, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->minValue:Ljava/lang/Double;

    if-eqz v3, :cond_139

    iget-object v3, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->minValue:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    goto :goto_13d

    :cond_139
    invoke-direct {v6, v5, v11, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMin(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide v12

    .line 335
    :goto_13d
    iget-object v3, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->maxValue:Ljava/lang/Double;

    if-eqz v3, :cond_14c

    iget-object v3, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->maxValue:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    goto :goto_150

    :cond_14c
    invoke-direct {v6, v5, v11, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMax(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide v14

    .line 336
    :goto_150
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_164

    cmpg-double v3, v14, v12

    if-gtz v3, :cond_15b

    goto :goto_164

    :cond_15b
    float-to-double v3, v0

    sub-double/2addr v3, v12

    mul-double v3, v3, v1

    sub-double/2addr v14, v12

    div-double/2addr v3, v14

    double-to-float v4, v3

    move v12, v4

    goto :goto_165

    :cond_164
    :goto_164
    const/4 v12, 0x0

    :goto_165
    const-string v0, ""

    .line 338
    iget-object v1, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-boolean v1, v1, Lcom/gen5w/launcher/model/WidgetSpec;->showText:Z

    if-eqz v1, :cond_190

    .line 339
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    if-eqz v0, :cond_18c

    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v0, v0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18c

    .line 340
    iget-object v0, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v1, v0, Lcom/gen5w/launcher/model/WidgetSpec;->title:Ljava/lang/String;

    const/4 v13, 0x1

    move-object v0, v6

    move-object v2, v5

    move-object v3, v11

    move-object v4, v7

    move v5, v13

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->formatDynamicText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_190

    .line 342
    :cond_18c
    invoke-direct {v6, v5, v11, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v0

    .line 345
    :cond_190
    :goto_190
    iget-object v1, v10, Lcom/gen5w/launcher/render/LayoutEngine$ProgressBarBinding;->bar:Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;

    invoke-virtual {v1, v12, v0}, Lcom/gen5w/launcher/render/LayoutEngine$LinearGaugeView;->setTelemetry(FLjava/lang/String;)V

    goto/16 :goto_10c

    .line 347
    :cond_197
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->ringGauges:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/high16 v9, -0x40800000    # -1.0f

    const/4 v10, 0x0

    if-eqz v5, :cond_227

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;

    .line 348
    iget-object v11, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v11, v11, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    if-eqz v11, :cond_1c2

    iget-object v11, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v11, v11, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1bd

    goto :goto_1c2

    :cond_1bd
    iget-object v11, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v11, v11, Lcom/gen5w/launcher/model/WidgetSpec;->telemetryKey:Ljava/lang/String;

    goto :goto_1c4

    :cond_1c2
    :goto_1c2
    const-string v11, "hv.soc"

    .line 349
    :goto_1c4
    iget-object v12, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v12, v12, Lcom/gen5w/launcher/model/WidgetSpec;->unit:Ljava/lang/String;

    .line 350
    invoke-direct {v6, v11, v12, v7, v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result v13

    .line 351
    iget-object v14, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v14, v14, Lcom/gen5w/launcher/model/WidgetSpec;->minValue:Ljava/lang/Double;

    if-eqz v14, :cond_1db

    iget-object v14, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v14, v14, Lcom/gen5w/launcher/model/WidgetSpec;->minValue:Ljava/lang/Double;

    invoke-virtual {v14}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    goto :goto_1df

    :cond_1db
    invoke-direct {v6, v11, v12, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMin(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide v14

    .line 352
    :goto_1df
    iget-object v3, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->maxValue:Ljava/lang/Double;

    if-eqz v3, :cond_1ee

    iget-object v3, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->spec:Lcom/gen5w/launcher/model/WidgetSpec;

    iget-object v3, v3, Lcom/gen5w/launcher/model/WidgetSpec;->maxValue:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    goto :goto_1f2

    :cond_1ee
    invoke-direct {v6, v11, v12, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->defaultSensorMax(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)D

    move-result-wide v16

    .line 353
    :goto_1f2
    invoke-static {v13}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_206

    cmpg-double v3, v16, v14

    if-gtz v3, :cond_1fd

    goto :goto_206

    :cond_1fd
    float-to-double v8, v13

    sub-double/2addr v8, v14

    mul-double v8, v8, v1

    sub-double v16, v16, v14

    div-double v8, v8, v16

    double-to-float v9, v8

    .line 354
    :cond_206
    :goto_206
    invoke-direct {v6, v11, v12, v7}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->resolveTelemetryValue(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "hv.soc"

    .line 355
    invoke-static {v11}, Lcom/gen5w/launcher/ipc/TelemetryModel;->canonicalKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 356
    iget-object v5, v5, Lcom/gen5w/launcher/render/LayoutEngine$RingGaugeBinding;->gauge:Lcom/gen5w/launcher/render/CircularRingGaugeView;

    if-eqz v8, :cond_21f

    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isChargingActive()Z

    move-result v8

    if-eqz v8, :cond_21f

    const/4 v10, 0x1

    :cond_21f
    invoke-static {v5, v9, v3, v10, v11}, Lcom/gen5w/launcher/render/RpmMode;->set(Lcom/gen5w/launcher/render/CircularRingGaugeView;FLjava/lang/String;ZLjava/lang/String;)V

    const/high16 v3, 0x7fc00000    # Float.NaN

    const/4 v8, 0x1

    goto/16 :goto_19d

    .line 358
    :cond_227
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evReactiveCards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_254

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/InteractiveCardFrame;

    .line 359
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isChargingActive()Z

    move-result v2

    if-eqz v2, :cond_243

    const v2, -0xef467f

    goto :goto_250

    :cond_243
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isReady()Z

    move-result v2

    if-eqz v2, :cond_24d

    const v2, -0xc74208

    goto :goto_250

    :cond_24d
    const v2, -0x9b8b75

    .line 360
    :goto_250
    invoke-virtual {v1, v2}, Lcom/gen5w/launcher/render/InteractiveCardFrame;->setDynamicGlowColor(I)V

    goto :goto_22d

    .line 362
    :cond_254
    iget-object v0, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->evHeroes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;

    .line 363
    invoke-virtual {v7, v9}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->parseHvSocPercent(F)F

    move-result v2

    .line 364
    iget-object v3, v1, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->socValue:Landroid/widget/TextView;

    const-string v5, "--"

    iget-object v8, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_279

    const-string v5, "--%"

    goto :goto_290

    :cond_279
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->hvSoc:Ljava/lang/String;

    invoke-static {v8}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "%"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_290
    invoke-static {v3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 365
    iget-object v3, v1, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->gaugeView:Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;

    cmpg-float v5, v2, v4

    if-gez v5, :cond_29a

    const/4 v2, 0x0

    :cond_29a
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isChargingActive()Z

    move-result v5

    invoke-virtual {v3, v2, v5}, Lcom/gen5w/launcher/render/LayoutEngine$SocGaugeView;->setProgress(FZ)V

    .line 367
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isChargingActive()Z

    move-result v2

    if-eqz v2, :cond_2aa

    const-string v2, "CHARGING ACTIVE"

    goto :goto_2fa

    .line 369
    :cond_2aa
    invoke-virtual/range {p1 .. p1}, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->isReady()Z

    move-result v2

    if-eqz v2, :cond_2b3

    const-string v2, "EV READY"

    goto :goto_2fa

    .line 371
    :cond_2b3
    iget-boolean v2, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->connected:Z

    if-eqz v2, :cond_2ba

    const-string v2, "STANDBY"

    goto :goto_2fa

    .line 373
    :cond_2ba
    iget-object v2, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2f8

    .line 374
    iget-object v2, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2a

    if-le v2, v3, :cond_2e4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    invoke-virtual {v5, v10, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2e6

    :cond_2e4
    iget-object v2, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->error:Ljava/lang/String;

    .line 375
    :goto_2e6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "HMG-API: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2fa

    :cond_2f8
    const-string v2, "HMG-API LINKING..."

    .line 379
    :goto_2fa
    iget-object v3, v1, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->statusChip:Landroid/widget/TextView;

    invoke-static {v3, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 380
    invoke-direct/range {p0 .. p1}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtTemp(Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;)Ljava/lang/String;

    move-result-object v2

    .line 382
    iget-boolean v3, v6, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->preferMph:Z

    if-eqz v3, :cond_344

    const-string v3, "--"

    .line 383
    iget-object v5, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->odometer:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_315

    const-string v3, "-- mi"

    const/4 v12, 0x1

    goto :goto_34d

    :cond_315
    const-string v3, "odometer_mi"

    const-string v5, "mi"

    .line 385
    invoke-direct {v6, v3, v5, v7, v4}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->parseTelemetryNumeric(Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;F)F

    move-result v3

    .line 386
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "%.0f"

    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    aput-object v3, v13, v10

    invoke-static {v8, v11, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->stripTrailingZero(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " mi"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_34d

    :cond_344
    const/4 v12, 0x1

    .line 389
    iget-object v3, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->odometer:Ljava/lang/String;

    const-string v5, " km"

    invoke-static {v3, v5}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtUnit(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 391
    :goto_34d
    iget-object v1, v1, Lcom/gen5w/launcher/render/LayoutEngine$EvHeroBinding;->auxDetail:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "12V AUX "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v7, Lcom/gen5w/launcher/ipc/TelemetryModel$Snapshot;->aux12vSoc:Ljava/lang/String;

    const-string v11, "%"

    invoke-static {v8, v11}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->fmtUnit(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "   \u2022   EXT "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "   \u2022   ODO "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/LayoutEngine$Bindings;->setTextIfChanged(Landroid/widget/TextView;Ljava/lang/String;)V

    goto/16 :goto_25a

    :cond_37d
    return-void
.end method
