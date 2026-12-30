.class public final Lcom/gen5w/launcher/render/SeasonMode;
.super Ljava/lang/Object;
.source "SeasonMode.java"


# static fields
.field private static final KIND:[[Ljava/lang/String;

.field private static final SLOTS_VERSION:I = 0x8

.field static final SUMMER:Ljava/lang/String; = "s0=season_summer,s1=climate,s2=ac,s3=seat_vent_driver,s4=seat_vent_passenger,s5=window_open,s6=window_close,s7=window_vent,s8=recirc,s9=door_lock,s10=trunk,s11=rear_defrost,s12=wheel_heat,s13=seat_heat_driver,s14=seat_heat_passenger,s15=seat_heat_rl,s16=seat_heat_rr"

.field static final WINTER:Ljava/lang/String; = "s0=season_winter,s1=climate,s2=ac,s3=seat_heat_driver,s4=seat_heat_passenger,s5=seat_heat_rl,s6=seat_heat_rr,s7=wheel_heat,s8=rear_defrost,s9=door_lock,s10=trunk,s11=window_open,s12=window_close,s13=window_vent,s14=recirc,s15=seat_vent_driver,s16=seat_vent_passenger"


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .prologue
    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 104
    const/16 v0, 0xb

    new-array v0, v0, [[Ljava/lang/String;

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "climate"

    aput-object v2, v1, v4

    const-string v2, "\uacf5\uc870"

    aput-object v2, v1, v5

    aput-object v1, v0, v4

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "ac"

    aput-object v2, v1, v4

    const-string v2, "\uc5d0\uc5b4\ucee8"

    aput-object v2, v1, v5

    aput-object v1, v0, v5

    new-array v1, v6, [Ljava/lang/String;

    const-string v2, "seat_heat"

    aput-object v2, v1, v4

    const-string v2, "\uc2dc\ud2b8 \uc5f4\uc120"

    aput-object v2, v1, v5

    aput-object v1, v0, v6

    const/4 v1, 0x3

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "seat_vent"

    aput-object v3, v2, v4

    const-string v3, "\uc2dc\ud2b8 \ud1b5\ud48d"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x4

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "wheel_heat"

    aput-object v3, v2, v4

    const-string v3, "\ud578\ub4e4 \uc5f4\uc120"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "rear_defrost"

    aput-object v3, v2, v4

    const-string v3, "\ub4b7\uc720\ub9ac"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "front_defrost"

    aput-object v3, v2, v4

    const-string v3, "\uc55e\uc720\ub9ac"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "recirc"

    aput-object v3, v2, v4

    const-string v3, "\ub0b4\uae30 \uc21c\ud658"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "door_lock"

    aput-object v3, v2, v4

    const-string v3, "\ubb38 \uc7a0\uae08"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "trunk"

    aput-object v3, v2, v4

    const-string v3, "\ud2b8\ub801\ud06c"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v6, [Ljava/lang/String;

    const-string v3, "window"

    aput-object v3, v2, v4

    const-string v3, "\ucc3d\ubb38"

    aput-object v3, v2, v5

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/SeasonMode;->KIND:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static handle(Landroid/app/Activity;Ljava/lang/Object;)Z
    .registers 7

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 70
    if-nez p1, :cond_5

    .line 89
    :cond_4
    :goto_4
    return v0

    .line 71
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "type"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 72
    const-string v3, "km_source_open"

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 73
    invoke-static {p0}, Lcom/gen5w/launcher/render/MusicSource;->open(Landroid/content/Context;)V

    move v0, v1

    .line 74
    goto :goto_4

    .line 76
    :cond_20
    const-string v3, "km_setup"

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 77
    invoke-static {p0}, Lcom/gen5w/launcher/render/Setup;->open(Landroid/content/Context;)V

    move v0, v1

    .line 78
    goto :goto_4

    .line 80
    :cond_31
    const-string v3, "km_check"

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 81
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->fromMenu()V

    move v0, v1

    .line 82
    goto :goto_4

    .line 84
    :cond_42
    const-string v3, "km_season"

    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 85
    invoke-static {p0}, Lcom/gen5w/launcher/render/SeasonMode;->toggle(Landroid/app/Activity;)V
    :try_end_51
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_51} :catch_53

    move v0, v1

    .line 89
    goto :goto_4

    .line 86
    :catch_53
    move-exception v1

    goto :goto_4
.end method

.method public static init(Landroid/content/Context;Landroid/content/SharedPreferences;)V
    .registers 10

    .prologue
    const/16 v5, 0x8

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 46
    :try_start_4
    const-string v2, "km_center_ring"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 47
    const-string v2, "slots_version"

    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 48
    if-lt v4, v5, :cond_15

    .line 65
    :goto_14
    return-void

    .line 49
    :cond_15
    const/4 v2, 0x4

    if-ge v4, v2, :cond_7c

    move v2, v0

    :goto_19
    const/4 v5, 0x7

    if-ge v4, v5, :cond_1d

    move v1, v0

    .line 50
    :cond_1d
    const-string v0, "summer"

    const-string v4, "season"

    const-string v5, "winter"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 51
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 52
    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3b
    :goto_3b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_86

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 53
    if-eqz v2, :cond_54

    const-string v7, "palette_index_"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_54

    invoke-interface {v5, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 54
    :cond_54
    const-string v7, "shortcut_slots_"

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3b

    .line 55
    if-nez v4, :cond_7e

    invoke-interface {v5, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :try_end_61
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_61} :catch_62

    goto :goto_3b

    .line 62
    :catch_62
    move-exception v0

    .line 63
    const-string v1, "SeasonMode"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14

    :cond_7c
    move v2, v1

    .line 49
    goto :goto_19

    .line 55
    :cond_7e
    if-eqz v1, :cond_3b

    :try_start_80
    const-string v7, "s0=season_summer,s1=climate,s2=ac,s3=seat_vent_driver,s4=seat_vent_passenger,s5=window_open,s6=window_close,s7=window_vent,s8=recirc,s9=door_lock,s10=trunk,s11=rear_defrost,s12=wheel_heat,s13=seat_heat_driver,s14=seat_heat_passenger,s15=seat_heat_rl,s16=seat_heat_rr"

    invoke-interface {v5, v0, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3b

    .line 58
    :cond_86
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 59
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "slots_winter"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "slots_version"

    const/16 v3, 0x8

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 60
    if-eqz v1, :cond_a2

    const-string v1, "slots_summer"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 61
    :cond_a2
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_a5
    .catch Ljava/lang/Throwable; {:try_start_80 .. :try_end_a5} :catch_62

    goto/16 :goto_14
.end method

.method private static packId(Landroid/app/Activity;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 168
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentPack"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 169
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 170
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 171
    if-nez v0, :cond_16

    const/4 v0, 0x0

    .line 172
    :goto_15
    return-object v0

    :cond_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_15
.end method

.method private static slotPrefs()Landroid/content/SharedPreferences;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 161
    const-string v0, "com.gen5w.launcher.model.ShortcutSlots"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 162
    const-string v1, "prefs"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 163
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 164
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/SharedPreferences;

    return-object v0
.end method

.method private static toggle(Landroid/app/Activity;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v9, 0x0

    .line 127
    invoke-static {}, Lcom/gen5w/launcher/render/SeasonMode;->slotPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    .line 128
    invoke-static {p0}, Lcom/gen5w/launcher/render/SeasonMode;->packId(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v1

    .line 129
    if-eqz v2, :cond_d

    if-nez v1, :cond_e

    .line 148
    :cond_d
    :goto_d
    return-void

    .line 130
    :cond_e
    const-string v0, "km_center_ring"

    invoke-virtual {p0, v0, v9}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 131
    const-string v0, "season"

    const-string v4, "winter"

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 132
    const-string v0, "winter"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f4

    const-string v0, "summer"

    .line 133
    :goto_26
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "shortcut_slots_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 134
    const-string v1, ""

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 135
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_4f

    const-string v1, "winter"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f8

    const-string v1, "s0=season_winter,s1=climate,s2=ac,s3=seat_heat_driver,s4=seat_heat_passenger,s5=seat_heat_rl,s6=seat_heat_rr,s7=wheel_heat,s8=rear_defrost,s9=door_lock,s10=trunk,s11=window_open,s12=window_close,s13=window_vent,s14=recirc,s15=seat_vent_driver,s16=seat_vent_passenger"

    .line 137
    :cond_4f
    :goto_4f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "season_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lcom/gen5w/launcher/render/SeasonMode;->withSlot0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "slots_"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v7, ""

    invoke-interface {v3, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 139
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-lez v7, :cond_fc

    :goto_85
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "season_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lcom/gen5w/launcher/render/SeasonMode;->withSlot0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 140
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "slots_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "season"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 141
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 143
    :try_start_cb
    const-string v1, "summer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10c

    const-string v0, "\uc5ec\ub984 \ubc30\uce58\ub85c \ubc14\uafe8\uc5b4\uc694"

    :goto_d5
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_dd
    .catch Ljava/lang/Throwable; {:try_start_cb .. :try_end_dd} :catch_10f

    .line 145
    :goto_dd
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "requestWindowModeRecreate"

    new-array v2, v9, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 146
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 147
    new-array v1, v9, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    .line 132
    :cond_f4
    const-string v0, "winter"

    goto/16 :goto_26

    .line 135
    :cond_f8
    const-string v1, "s0=season_summer,s1=climate,s2=ac,s3=seat_vent_driver,s4=seat_vent_passenger,s5=window_open,s6=window_close,s7=window_vent,s8=recirc,s9=door_lock,s10=trunk,s11=rear_defrost,s12=wheel_heat,s13=seat_heat_driver,s14=seat_heat_passenger,s15=seat_heat_rl,s16=seat_heat_rr"

    goto/16 :goto_4f

    .line 139
    :cond_fc
    const-string v1, "summer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_108

    const-string v1, "s0=season_summer,s1=climate,s2=ac,s3=seat_vent_driver,s4=seat_vent_passenger,s5=window_open,s6=window_close,s7=window_vent,s8=recirc,s9=door_lock,s10=trunk,s11=rear_defrost,s12=wheel_heat,s13=seat_heat_driver,s14=seat_heat_passenger,s15=seat_heat_rl,s16=seat_heat_rr"

    goto/16 :goto_85

    :cond_108
    const-string v1, "s0=season_winter,s1=climate,s2=ac,s3=seat_heat_driver,s4=seat_heat_passenger,s5=seat_heat_rl,s6=seat_heat_rr,s7=wheel_heat,s8=rear_defrost,s9=door_lock,s10=trunk,s11=window_open,s12=window_close,s13=window_vent,s14=recirc,s15=seat_vent_driver,s16=seat_vent_passenger"

    goto/16 :goto_85

    .line 143
    :cond_10c
    :try_start_10c
    const-string v0, "\uaca8\uc6b8 \ubc30\uce58\ub85c \ubc14\uafe8\uc5b4\uc694"
    :try_end_10e
    .catch Ljava/lang/Throwable; {:try_start_10c .. :try_end_10e} :catch_10f

    goto :goto_d5

    .line 144
    :catch_10f
    move-exception v0

    goto :goto_dd
.end method

.method private static withSlot0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .prologue
    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "s0="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 152
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    :goto_13
    if-ge v0, v3, :cond_4b

    aget-object v4, v2, v0

    .line 153
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_25

    const-string v5, "s0="

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_28

    .line 152
    :cond_25
    :goto_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    .line 154
    :cond_28
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_25

    .line 155
    const/16 v5, 0x2c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_25

    .line 157
    :cond_4b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static words(Landroid/app/Activity;I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 94
    const-string v0, ""

    .line 96
    :try_start_2
    invoke-static {}, Lcom/gen5w/launcher/render/SeasonMode;->slotPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "shortcut_slots_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/gen5w/launcher/render/SeasonMode;->packId(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_22} :catch_4c

    move-result-object v0

    .line 100
    :goto_23
    const-string v1, "summer"

    const-string v2, "km_center_ring"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "season"

    const-string v4, "winter"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 101
    if-eqz v0, :cond_40

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_44

    :cond_40
    if-eqz v1, :cond_49

    const-string v0, "s0=season_summer,s1=climate,s2=ac,s3=seat_vent_driver,s4=seat_vent_passenger,s5=window_open,s6=window_close,s7=window_vent,s8=recirc,s9=door_lock,s10=trunk,s11=rear_defrost,s12=wheel_heat,s13=seat_heat_driver,s14=seat_heat_passenger,s15=seat_heat_rl,s16=seat_heat_rr"

    :cond_44
    :goto_44
    invoke-static {v0, p1}, Lcom/gen5w/launcher/render/SeasonMode;->words(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_49
    const-string v0, "s0=season_winter,s1=climate,s2=ac,s3=seat_heat_driver,s4=seat_heat_passenger,s5=seat_heat_rl,s6=seat_heat_rr,s7=wheel_heat,s8=rear_defrost,s9=door_lock,s10=trunk,s11=window_open,s12=window_close,s13=window_vent,s14=recirc,s15=seat_vent_driver,s16=seat_vent_passenger"

    goto :goto_44

    .line 97
    :catch_4c
    move-exception v1

    goto :goto_23
.end method

.method static words(Ljava/lang/String;I)Ljava/lang/String;
    .registers 13

    .prologue
    const/16 v8, 0x11

    const/4 v10, 0x1

    const/4 v2, 0x0

    .line 108
    new-array v3, v8, [Ljava/lang/String;

    .line 109
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v1, v2

    :goto_e
    if-ge v1, v5, :cond_36

    aget-object v6, v4, v1

    .line 110
    const/16 v0, 0x3d

    invoke-virtual {v6, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 112
    const/4 v0, 0x2

    if-ge v7, v0, :cond_2c

    move v0, v2

    .line 113
    :goto_1c
    if-lez v0, :cond_28

    if-ge v0, v8, :cond_28

    add-int/lit8 v7, v7, 0x1

    :try_start_22
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v0

    .line 109
    :cond_28
    :goto_28
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_e

    .line 112
    :cond_2c
    const/4 v0, 0x1

    invoke-virtual {v6, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_34
    .catch Ljava/lang/NumberFormatException; {:try_start_22 .. :try_end_34} :catch_9b

    move-result v0

    goto :goto_1c

    .line 118
    :cond_36
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 119
    mul-int/lit8 v0, p1, 0x8

    add-int/lit8 v0, v0, 0x1

    :goto_3f
    mul-int/lit8 v1, p1, 0x8

    add-int/lit8 v1, v1, 0x8

    if-gt v0, v1, :cond_6e

    sget-object v5, Lcom/gen5w/launcher/render/SeasonMode;->KIND:[[Ljava/lang/String;

    array-length v6, v5

    move v1, v2

    :goto_49
    if-ge v1, v6, :cond_6b

    aget-object v7, v5, v1

    .line 120
    aget-object v8, v3, v0

    if-eqz v8, :cond_68

    aget-object v8, v3, v0

    aget-object v9, v7, v2

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_68

    aget-object v8, v7, v10

    invoke-interface {v4, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_68

    aget-object v7, v7, v10

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    :cond_68
    add-int/lit8 v1, v1, 0x1

    goto :goto_49

    :cond_6b
    add-int/lit8 v0, v0, 0x1

    goto :goto_3f

    .line 121
    :cond_6e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_77
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_96

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_93

    const-string v1, " \u00b7 "

    :goto_8b
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_77

    :cond_93
    const-string v1, ""

    goto :goto_8b

    .line 123
    :cond_96
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 114
    :catch_9b
    move-exception v0

    goto :goto_28
.end method
