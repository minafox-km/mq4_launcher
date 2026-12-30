.class final Lkm/mq4/side/CarPage;
.super Landroid/widget/FrameLayout;
.source "CarPage.java"

# interfaces
.implements Lkm/mq4/side/Deck$Page;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/CarPage$Head;,
        Lkm/mq4/side/CarPage$Tile;,
        Lkm/mq4/side/CarPage$Tiles;
    }
.end annotation


# static fields
.field private static final ALL:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lkm/mq4/side/CarPage$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private static final COOL:I = -0xc74208

.field private static final HEAT:I = -0x46dc4

.field static final ONCE:I = 0x2

.field private static final PLAIN:I = -0x1d1710

.field static final SEAT:I = 0x1

.field private static final SEND:Ljava/util/concurrent/ExecutorService;

.field static final SUMMER:Ljava/lang/String; = "climate,ac,seat_vent_driver,seat_vent_passenger,window_open,window_close,window_vent,recirc,door_lock,trunk,rear_defrost,wheel_heat,seat_heat_driver,seat_heat_passenger,seat_heat_rl,seat_heat_rr"

.field static final SWITCH:I = 0x0

.field static final WINTER:Ljava/lang/String; = "climate,ac,seat_heat_driver,seat_heat_passenger,seat_heat_rl,seat_heat_rr,wheel_heat,rear_defrost,door_lock,trunk,window_open,window_close,window_vent,recirc,seat_vent_driver,seat_vent_passenger"

.field private static banner:Landroid/graphics/Bitmap;


# instance fields
.field private final deck:Lkm/mq4/side/Deck;

.field private final head:Lkm/mq4/side/CarPage$Head;

.field private note:Ljava/lang/String;

.field private noteUntil:J


# direct methods
.method static constructor <clinit>()V
    .registers 10

    .prologue
    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lkm/mq4/side/CarPage;->ALL:Ljava/util/Map;

    .line 57
    const-string v0, "climate"

    const-string v1, "\uacf5\uc870"

    const-string v2, "climate"

    const v3, -0x1d1710

    const/4 v4, 0x0

    const-string v5, "climate.on"

    const-string v6, "climate_auto_power_toggle"

    const/4 v7, 0x0

    const-string v8, "\ucf1c\uc9d0"

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string v0, "ac"

    const-string v1, "\uc5d0\uc5b4\ucee8"

    const-string v2, "ac"

    const v3, -0xc74208

    const/4 v4, 0x0

    const-string v5, "climate.ac"

    const-string v6, "climate_ac_toggle"

    const/4 v7, 0x0

    const-string v8, "\ucf1c\uc9d0"

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 59
    const-string v0, "wheel_heat"

    const-string v1, "\ud578\ub4e4 \uc5f4\uc120"

    const-string v2, "steering"

    const v3, -0x46dc4

    const/4 v4, 0x0

    const-string v5, "wheel_heat"

    const-string v6, "wheel_heat_toggle"

    const/4 v7, 0x0

    const-string v8, "\ucf1c\uc9d0"

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "rear_defrost"

    const-string v1, "\ub4b7\uc720\ub9ac \uc5f4\uc120"

    const-string v2, "rear_defrost"

    const v3, -0x46dc4

    const/4 v4, 0x0

    const-string v5, "defogger"

    const-string v6, "rear_defrost_toggle"

    const/4 v7, 0x0

    const-string v8, "\ucf1c\uc9d0"

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 61
    const-string v0, "recirc"

    const-string v1, "\ub0b4\uae30 \uc21c\ud658"

    const-string v2, "recirc"

    const v3, -0x1d1710

    const/4 v4, 0x0

    const-string v5, "climate.recirc"

    const-string v6, "climate_recirc_toggle"

    const/4 v7, 0x0

    const-string v8, "\ucf1c\uc9d0"

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string v0, "seat_heat_driver"

    const-string v1, "\uc6b4\uc804\uc11d \uc5f4\uc120"

    const-string v2, "seat"

    const v3, -0x46dc4

    const/4 v4, 0x1

    const-string v5, "seat_heat.driver"

    const-string v6, "seat_heat_driver_cycle"

    const/4 v7, 0x0

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 63
    const-string v0, "seat_heat_passenger"

    const-string v1, "\uc870\uc218\uc11d \uc5f4\uc120"

    const-string v2, "seat"

    const v3, -0x46dc4

    const/4 v4, 0x1

    const-string v5, "seat_heat.passenger"

    const-string v6, "seat_heat_passenger_cycle"

    const/4 v7, 0x1

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 64
    const-string v0, "seat_heat_rl"

    const-string v1, "\ud6c4\uc11d \uc5f4\uc120 \uc88c"

    const-string v2, "seat"

    const v3, -0x46dc4

    const/4 v4, 0x1

    const-string v5, "seat_heat.rear_left"

    const-string v6, "seat_heat_rl_cycle"

    const/4 v7, 0x0

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string v0, "seat_heat_rr"

    const-string v1, "\ud6c4\uc11d \uc5f4\uc120 \uc6b0"

    const-string v2, "seat"

    const v3, -0x46dc4

    const/4 v4, 0x1

    const-string v5, "seat_heat.rear_right"

    const-string v6, "seat_heat_rr_cycle"

    const/4 v7, 0x1

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string v0, "seat_vent_driver"

    const-string v1, "\uc6b4\uc804\uc11d \ud1b5\ud48d"

    const-string v2, "seat_vent"

    const v3, -0xc74208

    const/4 v4, 0x1

    const-string v5, "seat_vent.driver"

    const-string v6, "seat_vent_driver_cycle"

    const/4 v7, 0x0

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string v0, "seat_vent_passenger"

    const-string v1, "\uc870\uc218\uc11d \ud1b5\ud48d"

    const-string v2, "seat_vent"

    const v3, -0xc74208

    const/4 v4, 0x1

    const-string v5, "seat_vent.passenger"

    const-string v6, "seat_vent_passenger_cycle"

    const/4 v7, 0x1

    const-string v8, ""

    const-string v9, "\uaebc\uc9d0"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string v0, "door_lock"

    const-string v1, "\ub3c4\uc5b4 \uc7a0\uae08"

    const-string v2, "door_lock"

    const v3, -0x1d1710

    const/4 v4, 0x0

    const-string v5, "door.lock_state"

    const-string v6, "door_lock_toggle"

    const/4 v7, 0x0

    const-string v8, "\uc7a0\uae40"

    const-string v9, "\uc5f4\ub9bc"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string v0, "trunk"

    const-string v1, "\ud2b8\ub801\ud06c"

    const-string v2, "trunk"

    const v3, -0x1d1710

    const/4 v4, 0x0

    const-string v5, "trunk.open"

    const-string v6, "trunk_toggle"

    const/4 v7, 0x0

    const-string v8, "\uc5f4\ub9bc"

    const-string v9, "P\ub2e8"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string v0, "window_open"

    const-string v1, "\ucc3d\ubb38 \uc5f4\uae30"

    const-string v2, "window_open"

    const v3, -0x1d1710

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "window_all_open"

    const/4 v7, 0x0

    const-string v8, "\uc804\uccb4"

    const-string v9, "\uc804\uccb4"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 71
    const-string v0, "window_close"

    const-string v1, "\ucc3d\ubb38 \ub2eb\uae30"

    const-string v2, "window_close"

    const v3, -0x1d1710

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "window_all_close"

    const/4 v7, 0x0

    const-string v8, "\uc804\uccb4"

    const-string v9, "\uc804\uccb4"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string v0, "window_vent"

    const-string v1, "\ucc3d\ubb38 \ud658\uae30"

    const-string v2, "window_vent"

    const v3, -0x1d1710

    const/4 v4, 0x2

    const/4 v5, 0x0

    const-string v6, "window_all_vent"

    const/4 v7, 0x0

    const-string v8, "\uc804\uccb4"

    const-string v9, "\uc804\uccb4"

    invoke-static/range {v0 .. v9}, Lkm/mq4/side/CarPage;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    .line 75
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/CarPage;->SEND:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v4, 0x0

    const/4 v3, -0x1

    .line 82
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 78
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/CarPage;->note:Ljava/lang/String;

    .line 83
    new-instance v0, Lkm/mq4/side/Deck;

    invoke-direct {v0, p1, v4}, Lkm/mq4/side/Deck;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    .line 84
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    new-instance v1, Lkm/mq4/side/CarPage$Tiles;

    invoke-direct {v1, p0, p1, v4}, Lkm/mq4/side/CarPage$Tiles;-><init>(Lkm/mq4/side/CarPage;Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lkm/mq4/side/Deck;->addView(Landroid/view/View;)V

    .line 85
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    new-instance v1, Lkm/mq4/side/CarPage$Tiles;

    const/4 v2, 0x1

    invoke-direct {v1, p0, p1, v2}, Lkm/mq4/side/CarPage$Tiles;-><init>(Lkm/mq4/side/CarPage;Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lkm/mq4/side/Deck;->addView(Landroid/view/View;)V

    .line 86
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    invoke-direct {p0}, Lkm/mq4/side/CarPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "car"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1, v4}, Lkm/mq4/side/Deck;->go(IZ)V

    .line 87
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    new-instance v1, Lkm/mq4/side/CarPage$1;

    invoke-direct {v1, p0}, Lkm/mq4/side/CarPage$1;-><init>(Lkm/mq4/side/CarPage;)V

    invoke-virtual {v0, v1}, Lkm/mq4/side/Deck;->listen(Lkm/mq4/side/Deck$Listener;)V

    .line 90
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/CarPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v0, Lkm/mq4/side/CarPage$Head;

    invoke-direct {v0, p0, p1}, Lkm/mq4/side/CarPage$Head;-><init>(Lkm/mq4/side/CarPage;Landroid/content/Context;)V

    iput-object v0, p0, Lkm/mq4/side/CarPage;->head:Lkm/mq4/side/CarPage$Head;

    .line 92
    iget-object v0, p0, Lkm/mq4/side/CarPage;->head:Lkm/mq4/side/CarPage$Head;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/CarPage;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    return-void
.end method

.method static synthetic access$000(Lkm/mq4/side/CarPage;)Landroid/content/SharedPreferences;
    .registers 2

    .prologue
    .line 29
    invoke-direct {p0}, Lkm/mq4/side/CarPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lkm/mq4/side/CarPage;)Lkm/mq4/side/CarPage$Head;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lkm/mq4/side/CarPage;->head:Lkm/mq4/side/CarPage$Head;

    return-object v0
.end method

.method static synthetic access$200()Landroid/graphics/Bitmap;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static synthetic access$202(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 1

    .prologue
    .line 29
    sput-object p0, Lkm/mq4/side/CarPage;->banner:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$300(Lkm/mq4/side/CarPage;)Z
    .registers 2

    .prologue
    .line 29
    invoke-direct {p0}, Lkm/mq4/side/CarPage;->winter()Z

    move-result v0

    return v0
.end method

.method static synthetic access$400(Lkm/mq4/side/CarPage;)Lkm/mq4/side/Deck;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    return-object v0
.end method

.method static synthetic access$500(Lkm/mq4/side/CarPage;)J
    .registers 3

    .prologue
    .line 29
    iget-wide v0, p0, Lkm/mq4/side/CarPage;->noteUntil:J

    return-wide v0
.end method

.method static synthetic access$600(Lkm/mq4/side/CarPage;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 29
    iget-object v0, p0, Lkm/mq4/side/CarPage;->note:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$700()Ljava/util/Map;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/CarPage;->ALL:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$800(Lkm/mq4/side/CarPage;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 29
    invoke-direct {p0, p1}, Lkm/mq4/side/CarPage;->say(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900()Ljava/util/concurrent/ExecutorService;
    .registers 1

    .prologue
    .line 29
    sget-object v0, Lkm/mq4/side/CarPage;->SEND:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 96
    invoke-virtual {p0}, Lkm/mq4/side/CarPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_side"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static read(Lkm/mq4/side/CarPage$Tile;)V
    .registers 7

    .prologue
    const/4 v1, -0x1

    .line 118
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tile;->key:Ljava/lang/String;

    if-eqz v0, :cond_f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lkm/mq4/side/CarPage$Tile;->keepUntil:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_10

    .line 125
    :cond_f
    :goto_f
    return-void

    .line 119
    :cond_10
    iget-object v0, p0, Lkm/mq4/side/CarPage$Tile;->key:Ljava/lang/String;

    invoke-static {v0}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 121
    :try_start_16
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_24

    move v0, v1

    :goto_1d
    iput v0, p0, Lkm/mq4/side/CarPage$Tile;->level:I
    :try_end_1f
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_1f} :catch_20

    goto :goto_f

    .line 122
    :catch_20
    move-exception v0

    .line 123
    iput v1, p0, Lkm/mq4/side/CarPage$Tile;->level:I

    goto :goto_f

    .line 121
    :cond_24
    const/4 v2, 0x0

    const/4 v3, 0x3

    :try_start_26
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I
    :try_end_35
    .catch Ljava/lang/NumberFormatException; {:try_start_26 .. :try_end_35} :catch_20

    move-result v0

    goto :goto_1d
.end method

.method private say(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 109
    iput-object p1, p0, Lkm/mq4/side/CarPage;->note:Ljava/lang/String;

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xa28

    add-long/2addr v0, v2

    iput-wide v0, p0, Lkm/mq4/side/CarPage;->noteUntil:J

    .line 111
    iget-object v0, p0, Lkm/mq4/side/CarPage;->head:Lkm/mq4/side/CarPage$Head;

    invoke-virtual {v0}, Lkm/mq4/side/CarPage$Head;->postInvalidate()V

    .line 112
    new-instance v0, Lkm/mq4/side/CarPage$2;

    invoke-direct {v0, p0}, Lkm/mq4/side/CarPage$2;-><init>(Lkm/mq4/side/CarPage;)V

    const-wide/16 v2, 0xa5a

    invoke-virtual {p0, v0, v2, v3}, Lkm/mq4/side/CarPage;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 115
    return-void
.end method

.method private static t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 21

    .prologue
    .line 53
    sget-object v10, Lkm/mq4/side/CarPage;->ALL:Ljava/util/Map;

    new-instance v0, Lkm/mq4/side/CarPage$Tile;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lkm/mq4/side/CarPage$Tile;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v10, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    return-void
.end method

.method private winter()Z
    .registers 5

    .prologue
    .line 100
    const-string v0, "summer"

    invoke-direct {p0}, Lkm/mq4/side/CarPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "season"

    const-string v3, "winter"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    :goto_15
    return v0

    :cond_16
    const/4 v0, 0x0

    goto :goto_15
.end method


# virtual methods
.method public active(Z)V
    .registers 6

    .prologue
    .line 104
    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    invoke-virtual {v0, p1}, Lkm/mq4/side/Deck;->active(Z)V

    .line 105
    if-eqz p1, :cond_e

    iget-object v0, p0, Lkm/mq4/side/CarPage;->deck:Lkm/mq4/side/Deck;

    const-wide/16 v2, 0x578

    invoke-virtual {v0, v2, v3}, Lkm/mq4/side/Deck;->marks(J)V

    .line 106
    :cond_e
    return-void
.end method
