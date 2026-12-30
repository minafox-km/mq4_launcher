.class public final Lcom/gen5w/launcher/render/Setup;
.super Landroid/view/View;
.source "Setup.java"


# static fields
.field private static final AWD:I = 0xf2

.field private static final BACK:I = 0x12b

.field private static final CELL:F = 262.0f

.field private static final CLOSE:I = 0x1

.field private static final COL:F = 400.0f

.field private static final COLOUR:I = 0x104

.field private static final CROW:F = 84.0f

.field private static final EMPTY:I = 0x12a

.field private static final HOME:I = 0xfa

.field private static final ITEMS:I = 0x12c

.field private static final KIND:I = 0xc8

.field private static final LINK:I = 0xd2

.field private static final NAMES:[Ljava/lang/String;

.field private static final OBDUSUAL:I = 0xf0

.field private static final PART:I = 0x122

.field private static final ROW:F = 62.0f

.field private static final ROW0:F = 226.0f

.field private static final ROWS:I = 0x64

.field private static final SAVE:I = 0x2

.field private static final SKY:I = 0x10e

.field private static final SKYSHOW:I = 0x111

.field private static final SLOTS:I = 0xdc

.field private static final STEP:F = 502.0f

.field static final TAB:[Ljava/lang/String;

.field private static final TABS:I = 0xa

.field private static final TAG:Ljava/lang/String; = "KmSetup"

.field private static final TONE:[I

.field private static final TYRES:I = 0xf1

.field private static final USUAL:I = 0x3

.field private static final WIDE:F = 476.0f

.field private static draft:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private static tab:I

.field private static view:Lcom/gen5w/launcher/render/Setup;

.field static volatile wanted:Z


# instance fields
.field private volatile asker:Ljava/lang/Thread;

.field private final bold:Landroid/graphics/Typeface;

.field private buttons:[Ljava/lang/String;

.field private volatile data:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private day:Z

.field private held:I

.field private volatile link:[Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private final p:Landroid/graphics/Paint;

.field private part:I

.field private final plain:Landroid/graphics/Typeface;

.field private final r:Landroid/graphics/RectF;

.field private slot:I

.field private word:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x5

    .line 33
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\uc704\uc82f \ubc30\uce58"

    aput-object v1, v0, v4

    const-string v1, "\uc9c0\ub3c4"

    aput-object v1, v0, v5

    const-string v1, "OBD"

    aput-object v1, v0, v6

    const-string v1, "\ud654\uba74"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\ud648 \uc124\uc815"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/Setup;->TAB:[Ljava/lang/String;

    .line 271
    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "\ud654\uc774\ud2b8"

    aput-object v1, v0, v4

    const-string v1, "\uc5d0\uba54\ub784\ub4dc"

    aput-object v1, v0, v5

    const-string v1, "\ube14\ub8e8"

    aput-object v1, v0, v6

    const-string v1, "\ub808\ub4dc"

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "\ud37c\ud50c"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/Setup;->NAMES:[Ljava/lang/String;

    .line 272
    new-array v0, v3, [I

    fill-array-data v0, :array_40

    sput-object v0, Lcom/gen5w/launcher/render/Setup;->TONE:[I

    return-void

    nop

    :array_40
    .array-data 4
        -0x1d1710
        -0xcb2c67
        -0x9f5a06
        -0x78e8f
        -0x587406
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 6

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 55
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    .line 43
    const-string v0, "sans-serif"

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->bold:Landroid/graphics/Typeface;

    const-string v0, "sans-serif"

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->plain:Landroid/graphics/Typeface;

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->main:Landroid/os/Handler;

    .line 47
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    .line 51
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "1"

    aput-object v1, v0, v3

    const-string v1, "\ud655\uc778\ud558\ub294 \uc911"

    aput-object v1, v0, v2

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->link:[Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    .line 55
    return-void
.end method

.method static synthetic access$000(Lcom/gen5w/launcher/render/Setup;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 31
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/Setup;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 31
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$102(Lcom/gen5w/launcher/render/Setup;Ljava/util/Map;)Ljava/util/Map;
    .registers 2

    .prologue
    .line 31
    iput-object p1, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    return-object p1
.end method

.method static synthetic access$202(Lcom/gen5w/launcher/render/Setup;[Ljava/lang/String;)[Ljava/lang/String;
    .registers 2

    .prologue
    .line 31
    iput-object p1, p0, Lcom/gen5w/launcher/render/Setup;->link:[Ljava/lang/String;

    return-object p1
.end method

.method private act(I)V
    .registers 8

    .prologue
    const/16 v5, 0xd2

    const/16 v3, 0xc9

    const/4 v4, -0x1

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 192
    const-string v2, ""

    iput-object v2, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    .line 193
    const/16 v2, 0x12b

    if-ne p1, v2, :cond_15

    iput v4, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    .line 233
    :cond_11
    :goto_11
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->invalidate()V

    .line 234
    :goto_14
    return-void

    .line 194
    :cond_15
    const/16 v2, 0x122

    if-lt p1, v2, :cond_22

    const/16 v2, 0x126

    if-ge p1, v2, :cond_22

    add-int/lit16 v0, p1, -0x122

    iput v0, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    goto :goto_11

    .line 195
    :cond_22
    const/16 v2, 0x12a

    if-eq p1, v2, :cond_2a

    const/16 v2, 0x12c

    if-lt p1, v2, :cond_49

    .line 196
    :cond_2a
    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    const/16 v0, 0x12a

    if-ne p1, v0, :cond_38

    const-string v0, "none"

    :goto_32
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/ObdPage;->put(ILjava/lang/String;)V

    .line 197
    iput v4, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    goto :goto_11

    .line 196
    :cond_38
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v0

    add-int/lit16 v3, p1, -0x12c

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v1

    goto :goto_32

    .line 198
    :cond_49
    if-ne p1, v0, :cond_4f

    .line 199
    invoke-static {}, Lcom/gen5w/launcher/render/Setup;->close()V

    goto :goto_14

    .line 201
    :cond_4f
    const/16 v2, 0xa

    if-lt p1, v2, :cond_62

    sget-object v2, Lcom/gen5w/launcher/render/Setup;->TAB:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, 0xa

    if-ge p1, v2, :cond_62

    .line 202
    add-int/lit8 v0, p1, -0xa

    sput v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    .line 203
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ask()V

    goto :goto_11

    .line 204
    :cond_62
    const/16 v2, 0x64

    if-lt p1, v2, :cond_76

    const/16 v2, 0x76

    if-ge p1, v2, :cond_76

    add-int/lit8 v0, p1, -0x64

    div-int/lit8 v0, v0, 0x6

    add-int/lit8 v1, p1, -0x64

    rem-int/lit8 v1, v1, 0x6

    invoke-direct {p0, v0, v1}, Lcom/gen5w/launcher/render/Setup;->toggle(II)V

    goto :goto_11

    .line 205
    :cond_76
    const/4 v2, 0x3

    if-ne p1, v2, :cond_80

    invoke-static {}, Lcom/gen5w/launcher/render/Columns;->usual()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    goto :goto_11

    .line 206
    :cond_80
    const/4 v2, 0x2

    if-ne p1, v2, :cond_87

    .line 207
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->save()V

    goto :goto_14

    .line 209
    :cond_87
    const/16 v2, 0xca

    if-lt p1, v2, :km_kind

    const/16 v2, 0xcc

    if-gt p1, v2, :km_kind

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    add-int/lit16 v1, p1, -0xca

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmZoom;->set(Landroid/content/Context;I)V

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmShare;->map(Landroid/content/Context;)V

    goto/16 :goto_11

    :km_kind
    const/16 v2, 0xcd

    if-eq p1, v2, :km_autoon

    const/16 v2, 0xce

    if-ne p1, v2, :km_noauto

    const/4 v1, 0x0

    goto :km_autoset

    :km_autoon
    const/4 v1, 0x1

    :km_autoset
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmStock;->set(Landroid/content/Context;Z)V

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmShare;->map(Landroid/content/Context;)V

    goto/16 :goto_11

    :km_noauto
    const/16 v2, 0xcf

    if-lt p1, v2, :km_nopaint

    const/16 v2, 0xd0

    if-gt p1, v2, :km_nopaint

    add-int/lit16 v1, p1, -0xcf

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v1, :km_blue

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->tap(Landroid/content/Context;)V

    goto :km_told

    :km_blue
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPaint;->tap(Landroid/content/Context;I)V

    :km_told

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmShare;->map(Landroid/content/Context;)V

    goto/16 :goto_11

    :km_nopaint
    const/16 v2, 0xc8

    if-eq p1, v2, :cond_8d

    if-ne p1, v3, :cond_9a

    :cond_8d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v2

    if-ne p1, v3, :cond_98

    :goto_93
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/MapCard;->kind(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :cond_98
    move v0, v1

    goto :goto_93

    .line 210
    :cond_9a
    const/16 v2, 0xdc

    if-lt p1, v2, :cond_ba

    const/16 v2, 0xec

    if-ge p1, v2, :cond_ba

    .line 211
    add-int/lit16 v0, p1, -0xdc

    iput v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    .line 212
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->places(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->partOf(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    goto/16 :goto_11

    .line 214
    :cond_ba
    const/16 v2, 0x104

    if-lt p1, v2, :cond_cc

    sget-object v2, Lcom/gen5w/launcher/render/Setup;->NAMES:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit16 v2, v2, 0x104

    if-ge p1, v2, :cond_cc

    add-int/lit16 v0, p1, -0x104

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/KmMode;->set(Landroid/content/Context;Z)V

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->colour(I)V

    goto/16 :goto_11

    .line 215
    :cond_cc
    const/16 v2, 0x10e

    if-lt p1, v2, :cond_df

    const/16 v2, 0x111

    if-ge p1, v2, :cond_df

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    add-int/lit16 v1, p1, -0x10e

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/SkyScene;->mode(Landroid/content/Context;I)V

    goto/16 :goto_11

    .line 216
    :cond_df
    const/16 v2, 0x112

    if-lt p1, v2, :km_nostrip

    const/16 v2, 0x113

    if-gt p1, v2, :km_nostrip

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    const/16 v2, 0x112

    if-eq p1, v2, :km_stripon

    const/4 v1, 0x0

    :km_stripon

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmTop;->set(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :km_nostrip
    const/16 v2, 0x114

    if-ne p1, v2, :km_nomode

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmMode;->on(Landroid/content/Context;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmMode;->set(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :km_nomode
    const/16 v2, 0x111

    if-ne p1, v2, :cond_ee

    .line 217
    invoke-static {}, Lcom/gen5w/launcher/render/Setup;->close()V

    .line 218
    invoke-static {}, Lcom/gen5w/launcher/render/SkyScene;->show()V

    .line 219
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->toFront()V

    goto/16 :goto_14

    .line 221
    :cond_ee
    const/16 v2, 0xf0

    if-ne p1, v2, :cond_f8

    const/4 v0, 0x0

    invoke-static {v1, v0}, Lcom/gen5w/launcher/render/ObdPage;->put(ILjava/lang/String;)V

    goto/16 :goto_11

    .line 222
    :cond_f8
    const/16 v2, 0xf2

    if-eq p1, v2, :cond_100

    const/16 v2, 0xf1

    if-ne p1, v2, :cond_10f

    :cond_100
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0xf2

    if-ne p1, v3, :cond_10d

    :goto_108
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/ObdPage;->drive(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :cond_10d
    move v0, v1

    goto :goto_108

    .line 223
    :cond_10f
    const/16 v0, 0xd3

    if-lt p1, v0, :km_nosw

    const/16 v0, 0xd4

    if-gt p1, v0, :km_nosw

    const/4 v1, 0x1

    if-ne p1, v0, :km_swon

    const/4 v1, 0x0

    :km_swon
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmObd;->set(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :km_nosw
    if-ne p1, v5, :cond_120

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->idle()Z

    move-result v0

    if-eqz v0, :cond_120

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->again(Landroid/content/Context;)V

    goto/16 :goto_11

    .line 224
    :cond_120
    if-ne p1, v5, :cond_164

    .line 226
    :try_start_122
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.palisade.aawidget"

    const-string v4, "com.palisade.aawidget.SettingsActivity"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x10000000

    .line 227
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 226
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_143
    .catch Ljava/lang/Throwable; {:try_start_122 .. :try_end_143} :catch_145

    goto/16 :goto_11

    .line 228
    :catch_145
    move-exception v0

    .line 229
    const-string v1, "KmSetup"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "obd: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    const-string v0, "MQ4 OBD Widget \uc571\uc774 \uc124\uce58\ub418\uc5b4 \uc788\uc9c0 \uc54a\uc544\uc694"

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    goto/16 :goto_11

    .line 232
    :cond_164
    const/16 v0, 0xfb

    if-lt p1, v0, :km_nodial

    const/16 v0, 0xfd

    if-gt p1, v0, :km_nodial

    add-int/lit16 v1, p1, -0xfa

    const/4 v0, 0x3

    if-ne v1, v0, :km_dialset

    const/4 v1, 0x0

    :km_dialset
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmDial;->set(Landroid/content/Context;I)V

    goto/16 :goto_11

    :km_nodial
    const/16 v0, 0xfe

    if-lt p1, v0, :km_nosoon

    const/16 v0, 0xff

    if-gt p1, v0, :km_nosoon

    const/4 v1, 0x1

    const/16 v0, 0xfe

    if-eq p1, v0, :km_soonon

    const/4 v1, 0x0

    :km_soonon
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmSoon;->set(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :km_nosoon
    const/16 v0, 0x100

    if-lt p1, v0, :km_nopan

    const/16 v0, 0x101

    if-gt p1, v0, :km_nopan

    const/4 v1, 0x1

    if-ne p1, v0, :km_panon

    const/4 v1, 0x0

    :km_panon
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmPan;->set(Landroid/content/Context;Z)V

    goto/16 :goto_11

    :km_nopan
    const/16 v0, 0xfa

    if-ne p1, v0, :cond_11

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->chooser()V

    goto/16 :goto_11
.end method

.method private ask()V
    .registers 3

    .prologue
    .line 101
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getWindowVisibility()I

    move-result v0

    if-eqz v0, :cond_f

    .line 102
    :cond_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    .line 120
    :cond_e
    :goto_e
    return-void

    .line 105
    :cond_f
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    if-nez v0, :cond_e

    .line 106
    new-instance v0, Lcom/gen5w/launcher/render/Setup$1;

    const-string v1, "km-setup-obd"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/Setup$1;-><init>(Lcom/gen5w/launcher/render/Setup;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    .line 118
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 119
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_e
.end method

.method private blue()I
    .registers 2

    .prologue
    .line 329
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xda9c15

    :goto_7
    return v0

    :cond_8
    const v0, -0x9f5a06

    goto :goto_7
.end method

.method private button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V
    .registers 15

    .prologue
    const/4 v7, 0x1

    .line 366
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 370
    :goto_7
    return-void

    .line 367
    :cond_8
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    add-float v4, v0, v1

    .line 368
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    if-eqz p5, :cond_45

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_41

    const v0, -0x191512

    :goto_2b
    invoke-direct {p0, p1, v1, v0}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 369
    const/high16 v5, 0x41b80000    # 23.0f

    if-eqz p5, :cond_71

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_6d

    const v6, -0x72685e

    :goto_39
    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move v8, v7

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    goto :goto_7

    .line 368
    :cond_41
    const v0, -0xe3dcd4

    goto :goto_2b

    :cond_45
    if-eqz p4, :cond_5c

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-ne v0, p2, :cond_57

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_53

    const v0, -0xe2b041

    goto :goto_2b

    :cond_53
    const v0, -0x734104

    goto :goto_2b

    :cond_57
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v0

    goto :goto_2b

    :cond_5c
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_68

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-eq v0, p2, :cond_68

    const v0, -0x251e17

    goto :goto_2b

    :cond_68
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v0

    goto :goto_2b

    .line 369
    :cond_6d
    const v6, -0x91867b

    goto :goto_39

    :cond_71
    if-eqz p4, :cond_78

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->onBlue()I

    move-result v6

    goto :goto_39

    :cond_78
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    goto :goto_39
.end method

.method private chooser()V
    .registers 10

    .prologue
    const/4 v1, 0x0

    .line 309
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v2

    .line 310
    invoke-static {}, Lcom/gen5w/launcher/render/Setup;->close()V

    .line 312
    :try_start_c
    const-string v0, "com.gen5w.launcher.model.ActionSpec"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 313
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    .line 314
    const-string v0, "type"

    invoke-virtual {v3, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const-string v5, "home_chooser"

    invoke-virtual {v0, v4, v5}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 316
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_24} :catch_51

    move-result-object v0

    :goto_25
    if-eqz v0, :cond_3f

    if-nez v1, :cond_3f

    .line 317
    :try_start_29
    const-string v5, "handleWidgetAction"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Class;

    const/4 v7, 0x0

    const-class v8, Landroid/view/View;

    aput-object v8, v6, v7

    const/4 v7, 0x1

    aput-object v3, v6, v7

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_39
    .catch Ljava/lang/NoSuchMethodException; {:try_start_29 .. :try_end_39} :catch_6b
    .catch Ljava/lang/Throwable; {:try_start_29 .. :try_end_39} :catch_51

    move-result-object v1

    .line 316
    :goto_3a
    :try_start_3a
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_25

    .line 318
    :cond_3f
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 319
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v5, 0x0

    aput-object v5, v0, v3

    const/4 v3, 0x1

    aput-object v4, v0, v3

    invoke-virtual {v1, v2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_3a .. :try_end_50} :catch_51

    .line 323
    :goto_50
    return-void

    .line 320
    :catch_51
    move-exception v0

    .line 321
    const-string v1, "KmSetup"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "home_chooser: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_50

    .line 317
    :catch_6b
    move-exception v5

    goto :goto_3a
.end method

.method public static close()V
    .registers 3

    .prologue
    const/4 v2, 0x0

    .line 75
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->homeKey()V

    .line 76
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    .line 77
    sput-object v2, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    .line 78
    sget-object v1, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    .line 79
    sput-object v2, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    .line 80
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Setup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_20

    invoke-virtual {v1}, Lcom/gen5w/launcher/render/Setup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 81
    :cond_20
    return-void
.end method

.method private colour()I
    .registers 4

    .prologue
    .line 284
    :try_start_0
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->pack()Ljava/lang/Object;

    move-result-object v0

    .line 285
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "paletteIndex"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_11} :catch_13

    move-result v0

    .line 287
    :goto_12
    return v0

    .line 286
    :catch_13
    move-exception v0

    .line 287
    const/4 v0, -0x1

    goto :goto_12
.end method

.method private colour(I)V
    .registers 10

    .prologue
    .line 293
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->colour()I

    move-result v0

    if-ne p1, v0, :cond_7

    .line 305
    :goto_6
    return-void

    .line 295
    :cond_7
    :try_start_7
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 296
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->pack()Ljava/lang/Object;

    move-result-object v1

    .line 297
    const-string v2, "com.gen5w.launcher.model.ThemePalettes"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "select"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "id"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    aput-object v1, v4, v5

    const/4 v1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    # KM: in place, without a new activity (KmMode)
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmMode;->anew(Landroid/app/Activity;)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->invalidate()V
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_62} :catch_63

    goto :goto_6

    .line 301
    :catch_63
    move-exception v0

    .line 302
    const-string v1, "KmSetup"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "colour: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    const-string v0, "\uc0c9\uc0c1\uc744 \ubc14\uafb8\uc9c0 \ubabb\ud588\uc5b4\uc694"

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    goto :goto_6
.end method

.method private cols()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 185
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    .line 186
    :cond_e
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    return-object v0
.end method

.method private dirty()Z
    .registers 3

    .prologue
    .line 189
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    if-eqz v0, :cond_1e

    sget-object v0, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->write(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/Columns;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/Columns;->write(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const/4 v0, 0x1

    :goto_1d
    return v0

    :cond_1e
    const/4 v0, 0x0

    goto :goto_1d
.end method

.method private edge(Landroid/graphics/Canvas;FFI)V
    .registers 9

    .prologue
    const/high16 v3, 0x40000000    # 2.0f

    .line 349
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 350
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 351
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 352
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    div-float v1, p3, v3

    div-float v2, p3, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 353
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 354
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    neg-float v1, p3

    div-float/2addr v1, v3

    neg-float v2, p3

    div-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 355
    return-void
.end method

.method private fill(Landroid/graphics/Canvas;FI)V
    .registers 6

    .prologue
    .line 343
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 344
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 345
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, p2, p2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 346
    return-void
.end method

.method private hit(FF)I
    .registers 13

    .prologue
    const/4 v9, 0x1

    const/high16 v8, 0x40800000    # 4.0f

    const/high16 v7, 0x40400000    # 3.0f

    const/4 v1, 0x0

    const/4 v4, 0x2

    .line 164
    const/16 v0, 0xd

    new-array v3, v0, [[I

    new-array v0, v4, [I

    fill-array-data v0, :array_b6

    aput-object v0, v3, v1

    new-array v0, v4, [I

    fill-array-data v0, :array_be

    aput-object v0, v3, v9

    new-array v0, v4, [I

    fill-array-data v0, :array_c6

    aput-object v0, v3, v4

    const/4 v0, 0x3

    new-array v2, v4, [I

    fill-array-data v2, :array_ce

    aput-object v2, v3, v0

    const/4 v0, 0x4

    new-array v2, v4, [I

    fill-array-data v2, :array_d6

    aput-object v2, v3, v0

    const/4 v0, 0x5

    new-array v2, v4, [I

    fill-array-data v2, :array_de

    aput-object v2, v3, v0

    const/4 v0, 0x6

    new-array v2, v4, [I

    fill-array-data v2, :array_e6

    aput-object v2, v3, v0

    const/4 v0, 0x7

    new-array v2, v4, [I

    fill-array-data v2, :array_ee

    aput-object v2, v3, v0

    const/16 v0, 0x8

    new-array v2, v4, [I

    fill-array-data v2, :array_f6

    aput-object v2, v3, v0

    const/16 v0, 0x9

    new-array v2, v4, [I

    fill-array-data v2, :array_fe

    aput-object v2, v3, v0

    const/16 v0, 0xa

    new-array v2, v4, [I

    fill-array-data v2, :array_106

    aput-object v2, v3, v0

    const/16 v0, 0xb

    new-array v2, v4, [I

    fill-array-data v2, :array_10e

    aput-object v2, v3, v0

    const/16 v0, 0xc

    new-array v2, v4, [I

    fill-array-data v2, :array_116

    aput-object v2, v3, v0

    .line 165
    array-length v4, v3

    move v2, v1

    :goto_77
    if-ge v2, v4, :cond_b3

    aget-object v5, v3, v2

    aget v0, v5, v1

    :goto_7d
    aget v6, v5, v9

    if-gt v0, v6, :cond_af

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    move-result v6

    if-eqz v6, :cond_ac

    iget-object v6, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v8

    cmpl-float v6, p1, v6

    if-ltz v6, :cond_ac

    iget-object v6, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v8

    cmpg-float v6, p1, v6

    if-gez v6, :cond_ac

    iget-object v6, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    cmpl-float v6, p2, v6

    if-ltz v6, :cond_ac

    iget-object v6, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v6, v7

    cmpg-float v6, p2, v6

    if-gez v6, :cond_ac

    .line 166
    :goto_ab
    return v0

    .line 165
    :cond_ac
    add-int/lit8 v0, v0, 0x1

    goto :goto_7d

    :cond_af
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_77

    :cond_b3
    move v0, v1

    .line 166
    goto :goto_ab

    .line 164
    nop

    :array_b6
    .array-data 4
        0x12a
        0x12b
    .end array-data

    :array_be
    .array-data 4
        0x122
        0x125
    .end array-data

    :array_c6
    .array-data 4
        0x1
        0x3
    .end array-data

    :array_ce
    .array-data 4
        0xa
        0xe
    .end array-data

    :array_d6
    .array-data 4
        0x64
        0x75
    .end array-data

    :array_de
    .array-data 4
        0xc8
        0xd0
    .end array-data

    :array_e6
    .array-data 4
        0xd2
        0xd4
    .end array-data

    :array_ee
    .array-data 4
        0xdc
        0xeb
    .end array-data

    :array_f6
    .array-data 4
        0xf0
        0xf2
    .end array-data

    :array_fe
    .array-data 4
        0xfa
        0x101
    .end array-data

    :array_106
    .array-data 4
        0x104
        0x108
    .end array-data

    :array_10e
    .array-data 4
        0x10e
        0x114
    .end array-data

    :array_116
    .array-data 4
        0x12c
        0x155
    .end array-data
.end method

.method private home(Landroid/graphics/Canvas;)V
    .registers 11

    .prologue
    .line 523
    const/high16 v2, 0x43c80000    # 400.0f

    const v3, 0x42dc0000    # 110.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const v5, 0x42d80000    # 108.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 524
    const-string v2, "\ud648 \ud654\uba74 \uc571 \uace0\ub974\uae30"

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x431a0000    # 154.0f

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 525
    const-string v2, "\uc9c0\uae08 \uc815\ud574 \ub454 \ud648 \ud654\uba74\uc744 \ud480\uace0, \ud648\ub7f0\ucc98\uc640 \uc21c\uc815 \ud648 \uac00\uc6b4\ub370 \ub2e4\uc2dc \uace0\ub974\ub294 \ucc3d\uc744 \uc5f4\uc5b4\uc694."

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x43430000    # 195.0f

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 527
    const/16 v2, 0xfa

    const-string v3, "\ud648 \ud654\uba74 \uc571 \uace0\ub974\uae30"

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 528
    const/high16 v2, 0x43c80000    # 400.0f

    const v3, 0x43640000    # 228.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const v5, 0x43400000    # 192.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    const-string v2, "\uc804\ud654 \uc791\uc740 \ucc3d"

    const v3, 0x43d70000

    const v4, 0x43890000    # 274.0f

    const v5, 0x41e00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\uce74\ud50c\ub808\uc774 \uc804\ud654\ub97c \ubcf4\ub358 \ud654\uba74 \uc704\uc5d0 \uc791\uc740 \ucc3d\uc73c\ub85c \ubcf4\uc5ec \uc918\uc694. \ucf1c \ub450\uba74 \uc2dc\ub9ac\uc640 \uac70\ub294 \uc804\ud654\ub3c4 \ud070 \ud654\uba74\uc73c\ub85c \ub118\uc5b4\uac00\uc9c0 \uc54a\uc544\uc694."

    const v3, 0x43d70000

    const v4, 0x439e8000    # 317.0f

    const v5, 0x41b80000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmDial;->is(Landroid/content/Context;I)Z

    move-result v4

    const/16 v2, 0xfb

    const-string v3, "\ucf1c\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmDial;->is(Landroid/content/Context;I)Z

    move-result v4

    const/16 v2, 0xfc

    const-string v3, "\ubca8 \uc6b8\ub9b0 \ub4a4\ub9cc"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmDial;->is(Landroid/content/Context;I)Z

    move-result v4

    const/16 v2, 0xfd

    const-string v3, "\ub044\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/high16 v2, 0x43c80000    # 400.0f

    const v3, 0x43d70000    # 430.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const v5, 0x43020000    # 130.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    const-string v2, "\uce74\ud50c\ub808\uc774 \ube68\ub9ac \uc5f0\uacb0"

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x43ed0000    # 474.0f

    const/high16 v5, 0x41e00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\uc2dc\ub3d9 \ub4a4 \ube14\ub8e8\ud22c\uc2a4\uc640 \ucc28\uc758 \uce74\ud50c\ub808\uc774 \uc571\uc744 \ucc28\ub840\ub97c \uae30\ub2e4\ub9ac\uc9c0 \uc54a\uace0 \uba3c\uc800 \ucf1c\uc11c \uc77c\ucc0d \ubd99\uac8c \ud574\uc694."

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x43ff8000    # 511.0f

    const/high16 v5, 0x41b80000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\uc9c0\ub09c\ubc88\uc5d0 \uce74\ud50c\ub808\uc774\ub85c \ub4e3\uace0 \uc788\uc5c8\uc73c\uba74 \uc74c\uc545\ub3c4 \uc774\uc5b4\uc11c \ud2c0\uc5b4\uc694. \ub2e4\uc74c \uc2dc\ub3d9\ubd80\ud130 \uc801\uc6a9\ub3fc\uc694."

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x44074000    # 541.0f

    const/high16 v5, 0x41b80000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmSoon;->on(Landroid/content/Context;)Z

    move-result v4

    const/16 v2, 0xfe

    const-string v3, "\ucf1c\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmSoon;->on(Landroid/content/Context;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    const/16 v2, 0xff

    const-string v3, "\ub044\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const v2, 0x43c80000

    const v3, 0x440e8000

    const v4, 0x44b90000

    const v5, 0x43020000

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    const-string v2, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1 \uc571"

    const v3, 0x43d70000

    const v4, 0x44198000

    const v5, 0x41e00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\ud3f0\uc758 \uc778\ud130\ub137\uc744 \ube14\ub8e8\ud22c\uc2a4\ub85c \ucc28\uc5d0 \ub098\ub220 \uc8fc\ub294 \uc571(bluetooth.pan)\uc774\uc5d0\uc694."

    const v3, 0x43d70000

    const v4, 0x4422c000

    const v5, 0x41b80000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\ubc14\ub85c \uc801\uc6a9\ub3fc\uc694. \ub044\uba74 \uc2dc\ub3d9 \ub54c\ub3c4 \ucf1c\uc9c0\uc9c0 \uc54a\uace0, \ucf24 \ub54c\ub294 \ube14\ub8e8\ud22c\uc2a4\uac00 \uc7a0\uae50 \ub04a\uae38 \uc218 \uc788\uc5b4\uc694."

    const v3, 0x43d70000

    const v4, 0x442a4000

    const v5, 0x41b80000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmPan;->on(Landroid/content/Context;)Z

    move-result v4

    const/16 v2, 0x100

    const-string v3, "\ucf1c\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmPan;->on(Landroid/content/Context;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    const/16 v2, 0x101

    const-string v3, "\ub044\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    return-void
.end method

.method private static host(Landroid/content/Context;)Landroid/app/Activity;
    .registers 3

    .prologue
    .line 60
    move-object v0, p0

    :goto_1
    instance-of v1, v0, Landroid/app/Activity;

    if-nez v1, :cond_10

    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_10

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_1

    .line 61
    :cond_10
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_17

    check-cast v0, Landroid/app/Activity;

    :goto_16
    return-object v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method private idle()Z
    .registers 4

    .prologue
    .line 463
    const-string v0, "idle"

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    const-string v2, "obd"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private ink()I
    .registers 2

    .prologue
    .line 327
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xe1dad3

    :goto_7
    return v0

    :cond_8
    const v0, -0x70504

    goto :goto_7
.end method

.method private maps(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    .line 439
    const-string v2, "\uc9c0\ub3c4 \uc704\uc82f\uc5d0 \ub098\uc62c \uc9c0\ub3c4\ub97c \uace0\ub974\uc138\uc694. \uace0\ub974\uba74 \ubc14\ub85c \ubc14\ub00c\uc5b4\uc694."

    const/high16 v3, 0x43cb0000    # 406.0f

    const/high16 v4, 0x430a0000    # 138.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 440
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->two(Landroid/content/Context;)Z

    move-result v10

    .line 441
    const/4 v0, 0x2

    new-array v11, v0, [[Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\uc21c\uc815 \uc9c0\ub3c4"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "\uc21c\uc815 \ub0b4\ube44\uc758 \uc9c0\ub3c4\ub97c \uadf8\ub300\ub85c \ubcf4\uc5ec \uc918\uc694."

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "\uc9c0\ub3c4\uac00 \ub450 \uc5f4\uc5d0 \ud568\uaed8 \ubcf4\uc774\uba74 \ud55c\ucabd\uc740 2D\ub85c \ub098\uc640\uc694."

    aput-object v3, v1, v2

    aput-object v1, v11, v0

    const/4 v1, 0x1

    const/4 v0, 0x3

    new-array v2, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "2D \uc9c0\ub3c4"

    aput-object v3, v2, v0

    const/4 v0, 0x1

    const-string v3, "\ud648\ub7f0\ucc98\uac00 \uc800\uc7a5\ub41c \uc9c0\ub3c4\ub85c \uc9c1\uc811 \uadf8\ub824\uc694."

    aput-object v3, v2, v0

    const/4 v3, 0x2

    .line 442
    invoke-static {}, Lcom/gen5w/launcher/render/MapPack;->found()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_110

    const-string v0, "\uc9c0\ub3c4 \ud30c\uc77c\uc774 \uc5c6\uc5b4\uc694. MQ4Home \ud3f4\ub354\uac00 \ub4e0 USB\ub97c \uaf42\uc544 \uc8fc\uc138\uc694."

    :goto_4a
    aput-object v0, v2, v3

    aput-object v2, v11, v1

    .line 443
    const/4 v0, 0x0

    move v9, v0

    :goto_50
    const/4 v0, 0x2

    if-ge v9, v0, :cond_15a

    .line 444
    const/4 v0, 0x1

    if-ne v9, v0, :cond_114

    const/4 v0, 0x1

    :goto_57
    if-ne v10, v0, :cond_117

    const/4 v0, 0x1

    .line 445
    :goto_5a
    add-int/lit16 v1, v9, 0xc8

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 446
    const/high16 v2, 0x41d00000    # 26.0f

    if-eqz v0, :cond_11f

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v1, :cond_11a

    const v1, -0x231803

    :goto_6a
    invoke-direct {p0, p1, v2, v1}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 447
    const/high16 v3, 0x41d00000    # 26.0f

    if-eqz v0, :cond_139

    const/high16 v1, 0x40400000    # 3.0f

    move v2, v1

    :goto_74
    if-eqz v0, :cond_13e

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v1

    :goto_7a
    invoke-direct {p0, p1, v3, v2, v1}, Lcom/gen5w/launcher/render/Setup;->edge(Landroid/graphics/Canvas;FFI)V

    .line 448
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42400000    # 48.0f

    add-float v12, v1, v2

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/high16 v2, 0x42780000    # 62.0f

    add-float v13, v1, v2

    .line 449
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 450
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 451
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    if-eqz v0, :cond_14c

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v1

    :goto_a3
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 452
    const/high16 v1, 0x41700000    # 15.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v12, v13, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 453
    if-eqz v0, :cond_bd

    .line 454
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 455
    const/high16 v0, 0x41000000    # 8.0f

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v12, v13, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 457
    :cond_bd
    aget-object v0, v11, v9

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const/high16 v0, 0x42100000    # 36.0f

    add-float v3, v12, v0

    const/high16 v0, 0x41200000    # 10.0f

    add-float v4, v13, v0

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 458
    aget-object v0, v11, v9

    const/4 v1, 0x1

    aget-object v2, v0, v1

    const/high16 v0, 0x41600000    # 14.0f

    sub-float v3, v12, v0

    const/high16 v0, 0x42940000    # 74.0f

    add-float v4, v13, v0

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 459
    aget-object v0, v11, v9

    const/4 v1, 0x2

    aget-object v2, v0, v1

    const/high16 v0, 0x41600000    # 14.0f

    sub-float v3, v12, v0

    const/high16 v0, 0x42e00000    # 112.0f

    add-float v4, v13, v0

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 443
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto/16 :goto_50

    .line 442
    :cond_110
    const-string v0, "\uae38\uc548\ub0b4 \uc911\uc5d0 \uc5b4\ub5a4 \uc9c0\ub3c4\ub97c \ubcfc\uc9c0\ub294 \uc544\ub798\uc5d0\uc11c \uace8\ub77c\uc694."

    goto/16 :goto_4a

    .line 444
    :cond_114
    const/4 v0, 0x0

    goto/16 :goto_57

    :cond_117
    const/4 v0, 0x0

    goto/16 :goto_5a

    .line 446
    :cond_11a
    const v1, -0xe3d3ba

    goto/16 :goto_6a

    :cond_11f
    iget v1, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    add-int/lit16 v3, v9, 0xc8

    if-ne v1, v3, :cond_12d

    add-int/lit16 v1, v9, 0xc8

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v1

    goto/16 :goto_6a

    :cond_12d
    iget-boolean v1, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v1, :cond_134

    const/4 v1, -0x1

    goto/16 :goto_6a

    :cond_134
    const v1, -0xe9e4de

    goto/16 :goto_6a

    .line 447
    :cond_139
    const/high16 v1, 0x3fc00000    # 1.5f

    move v2, v1

    goto/16 :goto_74

    :cond_13e
    iget-boolean v1, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v1, :cond_147

    const v1, -0x231d18

    goto/16 :goto_7a

    :cond_147
    const v1, -0xd9d1c8

    goto/16 :goto_7a

    .line 451
    :cond_14c
    iget-boolean v1, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v1, :cond_155

    const v1, -0x655a4f

    goto/16 :goto_a3

    :cond_155
    const v1, -0xa69a8d

    goto/16 :goto_a3

    .line 461
    :cond_15a
    const-string v2, "2D \uc9c0\ub3c4 \ud06c\uae30"

    const v3, 0x43cb0000

    const v4, 0x43f00000

    const v5, 0x41f00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\ud06c\uac8c \ud560\uc218\ub85d \ubcf4\uc774\ub294 \ubc94\uc704\uac00 \uc881\uc544\uc838\uc694. \uc0ac\uc774\ub4dc\ub7f0\ucc98\uc5d0\ub3c4 \uc801\uc6a9\ub3fc\uc694."

    const v3, 0x43cb0000

    const v4, 0x44018000

    const v5, 0x41b00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmZoom;->step(Landroid/content/Context;)I

    move-result v9

    const/16 v2, 0xca

    const-string v3, "\ub113\uac8c"

    const/4 v4, 0x0

    const/4 v5, 0

    if-ne v9, v5, :km_size0

    const/4 v4, 0x1

    :km_size0
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/16 v2, 0xcb

    const-string v3, "\ubcf4\ud1b5"

    const/4 v4, 0x0

    const/4 v5, 1

    if-ne v9, v5, :km_size1

    const/4 v4, 0x1

    :km_size1
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/16 v2, 0xcc

    const-string v3, "\ud06c\uac8c"

    const/4 v4, 0x0

    const/4 v5, 2

    if-ne v9, v5, :km_size2

    const/4 v4, 0x1

    :km_size2
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const-string v2, "\uae38\uc548\ub0b4 \uc911\uc5d0\ub294"

    const v3, 0x449d0000

    const v4, 0x43f00000

    const v5, 0x41f00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "2D\ub97c \uace0\ub974\uba74 \ub3c4\ub85c\uc5d0 \ub098\uc11c\uae30 \uc804\uae4c\uc9c0\ub9cc \uc21c\uc815 \uc9c0\ub3c4\uc608\uc694."

    const v3, 0x449d0000

    const v4, 0x44018000

    const v5, 0x41b00000

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmStock;->auto(Landroid/content/Context;)Z

    move-result v9

    const/16 v2, 0xcd

    const-string v3, "\uc21c\uc815 \uc9c0\ub3c4\ub85c"

    const/4 v4, 0x0

    if-eqz v9, :km_auto0

    const/4 v4, 0x1

    :km_auto0
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/16 v2, 0xce

    const-string v3, "2D \uc9c0\ub3c4\uc5d0 \ud45c\uc2dc"

    const/4 v4, 0x0

    if-nez v9, :km_auto1

    const/4 v4, 0x1

    :km_auto1
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmPaint;->on(Landroid/content/Context;)Z

    move-result v4

    const/16 v2, 0xcf

    const-string v3, "\uc21c\uc815 \uc9c0\ub3c4\uc758 \uae38\uc744 \ud30c\ub780\uc0c9\uc73c\ub85c"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->on(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->words(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/16 v2, 0xd0


    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    return-void
.end method

.method private missing()Ljava/lang/String;
    .registers 4

    .prologue
    .line 244
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->cols()Ljava/util/List;

    move-result-object v2

    .line 245
    const/4 v0, 0x0

    move v1, v0

    :goto_6
    const/4 v0, 0x3

    if-ge v1, v0, :cond_2f

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uc5f4\uc5d0 \uc704\uc82f\uc744 \ud558\ub098 \uc774\uc0c1 \uace8\ub77c \uc8fc\uc138\uc694"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 246
    :goto_2a
    return-object v0

    .line 245
    :cond_2b
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_6

    .line 246
    :cond_2f
    const-string v0, ""

    goto :goto_2a
.end method

.method private obd(Landroid/graphics/Canvas;)V
    .registers 14

    .prologue
    .line 466
    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v3, 0x42dc0000    # 110.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x42c40000    # 98.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 467
    const-string v2, "\uc5f0\uacb0 \uc124\uc815"

    const/high16 v3, 0x43d60000    # 428.0f

    const/high16 v4, 0x43290000    # 169.0f

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 468
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->link:[Ljava/lang/String;

    .line 469
    const-string v0, "0"

    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1aa

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_1a5

    const v0, -0xea7fc3

    .line 470
    :goto_34
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 471
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 472
    const v0, 0x44138000    # 590.0f

    const/high16 v2, 0x43200000    # 160.0f

    const/high16 v3, 0x40e00000    # 7.0f

    iget-object v4, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 473
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1d1

    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    .line 474
    :goto_56
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmObd;->words(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x44188000    # 610.0f

    const/high16 v4, 0x43280000    # 168.0f

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 475
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmObd;->on(Landroid/content/Context;Ljava/util/Map;)Z

    move-result v4

    const/16 v2, 0xd3

    const-string v3, "\ucf1c\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmObd;->on(Landroid/content/Context;Ljava/util/Map;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    const/16 v2, 0xd4

    const-string v3, "\ub044\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/16 v2, 0xd2

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->idle()Z

    move-result v0

    if-eqz v0, :cond_1f6

    const-string v3, "\ub2e4\uc2dc \uc5f0\uacb0"

    :goto_72
    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 476
    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v3, 0x435a0000    # 218.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x43ec0000    # 472.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 477
    const-string v2, "OBD \ud654\uba74 \ubc30\uce58"

    const/high16 v3, 0x43d60000    # 428.0f

    const/high16 v4, 0x43830000    # 262.0f

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 478
    const-string v2, "\uce78\uc744 \ub204\ub974\uba74 \ubcf4\uc5ec \uc904 \uac12\uc744 \uace0\ub97c \uc218 \uc788\uc5b4\uc694"

    const v3, 0x441a8000    # 618.0f

    const v4, 0x43828000    # 261.0f

    const/high16 v5, 0x41a80000    # 21.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 479
    const/16 v2, 0xf0

    const-string v3, "\ucc98\uc74c \ubc30\uce58\ub85c"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 480
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->data:Ljava/util/Map;

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->twoWheels(Ljava/util/Map;)Z

    move-result v10

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->drive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1fa

    if-nez v10, :cond_1fa

    const/4 v0, 0x1

    move v9, v0

    .line 481
    :goto_cd
    const-string v2, "\ubc14\ud034 \uc606 \ud45c\uc2dc"

    const v3, 0x44a44000    # 1314.0f

    const v4, 0x43828000    # 261.0f

    const/high16 v5, 0x41a80000    # 21.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x2

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 482
    const/16 v2, 0xf1

    const-string v3, "\uacf5\uae30\uc555"

    if-nez v9, :cond_1fe

    const/4 v4, 0x1

    :goto_e9
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 483
    const/16 v2, 0xf2

    if-eqz v10, :cond_201

    const-string v3, "4\ub95c \uac12 \uc5c6\uc74c"

    :goto_f5
    move-object v0, p0

    move-object v1, p1

    move v4, v9

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 484
    const-string v2, "\uc67c\ucabd \uce74\ub4dc"

    const/high16 v3, 0x43d70000    # 430.0f

    const/high16 v4, 0x439d0000    # 314.0f

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 485
    const-string v2, "\uc624\ub978\ucabd \uce74\ub4dc"

    const v3, 0x4493e000    # 1183.0f

    const/high16 v4, 0x439d0000    # 314.0f

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 486
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->places(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v10

    .line 487
    const/4 v0, 0x0

    move v9, v0

    :goto_12d
    const/16 v0, 0x10

    if-ge v9, v0, :cond_223

    .line 488
    aget-object v0, v10, v9

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->item(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 489
    add-int/lit16 v0, v9, 0xdc

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 490
    const/high16 v0, 0x41800000    # 16.0f

    add-int/lit16 v1, v9, 0xdc

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 491
    rem-int/lit8 v0, v9, 0x8

    const/4 v1, 0x2

    if-ge v0, v1, :cond_205

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud070 \uce78 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 v1, v9, 0x8

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_163
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41a00000    # 20.0f

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x41e00000    # 28.0f

    add-float v4, v0, v1

    const/high16 v5, 0x41880000    # 17.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 492
    if-nez v11, :cond_21e

    const-string v2, ""

    :goto_184
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41a00000    # 20.0f

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/high16 v1, 0x42680000    # 58.0f

    add-float v4, v0, v1

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 487
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_12d

    .line 469
    :cond_1a5
    const v0, -0xb52180

    goto/16 :goto_34

    :cond_1aa
    const-string v0, "1"

    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c3

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_1be

    const v0, -0xfc965f

    goto/16 :goto_34

    :cond_1be
    const v0, -0xc74208

    goto/16 :goto_34

    :cond_1c3
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_1cc

    const v0, -0x3dbef4

    goto/16 :goto_34

    :cond_1cc
    const v0, -0x46dc4

    goto/16 :goto_34

    .line 473
    :cond_1d1
    const/4 v0, 0x1

    aget-object v0, v1, v0

    const-string v1, " \u00b7 \ub20c\ub7ec\uc11c \ucf1c\uae30"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u00b7 \ub20c\ub7ec\uc11c \uc124\uc815"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u00b7 \ub20c\ub7ec\uc11c \ub4f1\ub85d"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, " \u00b7 \ub20c\ub7ec\uc11c \ub2e4\uc2dc \uc5f0\uacb0"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_56

    .line 475
    :cond_1f6
    const-string v3, "OBD \uc571 \uc5f4\uae30"

    goto/16 :goto_72

    .line 480
    :cond_1fa
    const/4 v0, 0x0

    move v9, v0

    goto/16 :goto_cd

    .line 482
    :cond_1fe
    const/4 v4, 0x0

    goto/16 :goto_e9

    .line 483
    :cond_201
    const-string v3, "\ub3d9\ub825 \ubc30\ubd84"

    goto/16 :goto_f5

    .line 491
    :cond_205
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\uc791\uc740 \uce78 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    rem-int/lit8 v1, v9, 0x8

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto/16 :goto_163

    .line 492
    :cond_21e
    const/4 v0, 0x1

    aget-object v2, v11, v0

    goto/16 :goto_184

    .line 494
    :cond_223
    return-void
.end method

.method private onBlue()I
    .registers 2

    .prologue
    .line 330
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_6

    const/4 v0, -0x1

    :goto_5
    return v0

    :cond_6
    const v0, -0xf4ede0

    goto :goto_5
.end method

.method static open(Landroid/content/Context;)V
    .registers 5

    .prologue
    const/4 v3, -0x1

    .line 65
    invoke-static {p0}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_b

    sget-object v1, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    if-eqz v1, :cond_c

    .line 71
    :cond_b
    :goto_b
    return-void

    .line 67
    :cond_c
    sget-boolean v1, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    if-nez v1, :cond_13

    const/4 v1, 0x0

    sput-object v1, Lcom/gen5w/launcher/render/Setup;->draft:Ljava/util/List;

    .line 68
    :cond_13
    const/4 v1, 0x1

    sput-boolean v1, Lcom/gen5w/launcher/render/Setup;->wanted:Z

    .line 69
    new-instance v1, Lcom/gen5w/launcher/render/Setup;

    invoke-direct {v1, v0}, Lcom/gen5w/launcher/render/Setup;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    .line 70
    sget-object v1, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b
.end method

.method private pack()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 276
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 277
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentPack"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 278
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 279
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private panel(Landroid/graphics/Canvas;FFFF)V
    .registers 9

    .prologue
    const/high16 v2, 0x41d00000    # 26.0f

    .line 358
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    .line 359
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_1a

    const/4 v0, -0x1

    :goto_a
    invoke-direct {p0, p1, v2, v0}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 360
    const/high16 v1, 0x3fc00000    # 1.5f

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_1e

    const v0, -0x231d18

    :goto_16
    invoke-direct {p0, p1, v2, v1, v0}, Lcom/gen5w/launcher/render/Setup;->edge(Landroid/graphics/Canvas;FFI)V

    .line 361
    return-void

    .line 359
    :cond_1a
    const v0, -0xe9e4de

    goto :goto_a

    .line 360
    :cond_1e
    const v0, -0xd9d1c8

    goto :goto_16
.end method

.method private place(I)Z
    .registers 9

    .prologue
    const/high16 v4, 0x42580000    # 54.0f

    const/high16 v3, 0x41c00000    # 24.0f

    const/4 v1, 0x0

    const/high16 v6, 0x42780000    # 62.0f

    const/4 v0, 0x1

    .line 134
    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    if-ltz v2, :cond_78

    .line 135
    const/16 v2, 0x12b

    if-ne p1, v2, :cond_1a

    const v0, 0x44d98000    # 1740.0f

    const/high16 v1, 0x430c0000    # 140.0f

    invoke-direct {p0, v0, v3, v1, v4}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    .line 160
    :cond_19
    :goto_19
    return v0

    .line 136
    :cond_1a
    const/16 v2, 0x12a

    if-ne p1, v2, :cond_28

    const v0, 0x44c64000    # 1586.0f

    const/high16 v1, 0x430c0000    # 140.0f

    invoke-direct {p0, v0, v3, v1, v4}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto :goto_19

    .line 137
    :cond_28
    const/16 v2, 0x122

    if-lt p1, v2, :cond_44

    sget-object v2, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit16 v2, v2, 0x122

    if-ge p1, v2, :cond_44

    const v0, 0x44458000    # 790.0f

    add-int/lit16 v1, p1, -0x122

    int-to-float v1, v1

    const/high16 v2, 0x43440000    # 196.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x433a0000    # 186.0f

    invoke-direct {p0, v0, v3, v1, v4}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto :goto_19

    .line 138
    :cond_44
    const/16 v2, 0x12c

    if-lt p1, v2, :cond_76

    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    invoke-static {v2}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit16 v2, v2, 0x12c

    if-ge p1, v2, :cond_76

    const/high16 v2, 0x422c0000    # 43.0f

    add-int/lit16 v3, p1, -0x12c

    rem-int/lit8 v3, v3, 0x7

    int-to-float v3, v3

    const/high16 v4, 0x43830000    # 262.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x43160000    # 150.0f

    add-int/lit16 v4, p1, -0x12c

    div-int/lit8 v4, v4, 0x7

    int-to-float v4, v4

    const/high16 v5, 0x42a80000    # 84.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x43780000    # 248.0f

    const/high16 v5, 0x42900000    # 72.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_76
    move v0, v1

    goto :goto_19

    .line 140
    :cond_78
    if-ne p1, v0, :cond_84

    const v0, 0x44d98000    # 1740.0f

    const/high16 v1, 0x430c0000    # 140.0f

    invoke-direct {p0, v0, v3, v1, v4}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto :goto_19

    .line 141
    :cond_84
    const/16 v2, 0xa

    if-lt p1, v2, :cond_a4

    sget-object v2, Lcom/gen5w/launcher/render/Setup;->TAB:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit8 v2, v2, 0xa

    if-ge p1, v2, :cond_a4

    const/high16 v0, 0x42200000    # 40.0f

    const/high16 v1, 0x42dc0000    # 110.0f

    add-int/lit8 v2, p1, -0xa

    int-to-float v2, v2

    const/high16 v3, 0x42c40000    # 98.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const/high16 v2, 0x439b0000    # 310.0f

    const/high16 v3, 0x42a80000    # 84.0f

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 142
    :cond_a4
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    if-nez v2, :cond_eb

    .line 143
    const/4 v2, 0x3

    if-ne p1, v2, :cond_b7

    const/high16 v0, 0x43c80000    # 400.0f

    const/high16 v1, 0x441d0000    # 628.0f

    const/high16 v2, 0x435c0000    # 220.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 144
    :cond_b7
    const/4 v2, 0x2

    if-ne p1, v2, :cond_c6

    const/high16 v0, 0x44cd0000    # 1640.0f

    const/high16 v1, 0x441d0000    # 628.0f

    const/high16 v2, 0x43700000    # 240.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 145
    :cond_c6
    add-int/lit8 v2, p1, -0x64

    .line 146
    if-ltz v2, :cond_e8

    const/16 v3, 0x12

    if-ge v2, v3, :cond_e8

    const/high16 v3, 0x43ce0000    # 412.0f

    div-int/lit8 v4, v2, 0x6

    int-to-float v4, v4

    const/high16 v5, 0x43fb0000    # 502.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x43620000    # 226.0f

    rem-int/lit8 v2, v2, 0x6

    int-to-float v2, v2

    mul-float/2addr v2, v6

    add-float/2addr v2, v4

    const/high16 v4, 0x43e20000    # 452.0f

    const/high16 v5, 0x42600000    # 56.0f

    invoke-direct {p0, v3, v2, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_e8
    move v0, v1

    goto/16 :goto_19

    .line 148
    :cond_eb
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    if-ne v2, v0, :cond_111

    const/16 v2, 0xca

    if-lt p1, v2, :km_two

    const/16 v2, 0xcc

    if-gt p1, v2, :km_two

    const/high16 v2, 0x43c80000    # 400.0f

    add-int/lit16 v3, p1, -0xca

    int-to-float v3, v3

    const/high16 v4, 0x43840000    # 264.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const v3, 0x44078000    # 542.0f

    const/high16 v4, 0x43780000    # 248.0f

    const/high16 v5, 0x42900000    # 72.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_two
    const/16 v2, 0xcd

    if-lt p1, v2, :km_two2

    const/16 v2, 0xce

    if-gt p1, v2, :km_two2

    const v2, 0x449c4000    # 1250.0f

    add-int/lit16 v3, p1, -0xcd

    int-to-float v3, v3

    const/high16 v4, 0x43840000    # 264.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const v3, 0x44078000    # 542.0f

    const/high16 v4, 0x43780000    # 248.0f

    const/high16 v5, 0x42900000    # 72.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_two2
    const/16 v2, 0xcf

    if-lt p1, v2, :km_two3

    const/16 v2, 0xd0

    if-gt p1, v2, :km_two3

    const/high16 v2, 0x43c80000    # 400.0f

    add-int/lit16 v3, p1, -0xcf

    int-to-float v3, v3

    const v4, 0x4404c000    # 531.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const v3, 0x441e8000    # 634.0f

    const v4, 0x4400c000    # 515.0f

    const/high16 v5, 0x42800000    # 64.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_two3
    const/16 v2, 0xc8

    if-eq p1, v2, :cond_f7

    const/16 v2, 0xc9

    if-ne p1, v2, :cond_10e

    :cond_f7
    const/high16 v2, 0x43c80000    # 400.0f

    add-int/lit16 v3, p1, -0xc8

    int-to-float v3, v3

    const v4, 0x443c4000    # 753.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x43340000    # 180.0f

    const v4, 0x4435c000    # 727.0f

    const/high16 v5, 0x43660000    # 230.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_10e
    move v0, v1

    goto/16 :goto_19

    .line 149
    :cond_111
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_191

    .line 150
    # KM: OBD 연결 켜기 0xd3, 끄기 0xd4
    const/16 v2, 0xd3

    if-lt p1, v2, :km_nolink

    const/16 v2, 0xd4

    if-gt p1, v2, :km_nolink

    add-int/lit16 v0, p1, -0xd3

    int-to-float v0, v0

    const/high16 v1, 0x430a0000    # 138.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44a60000    # 1328.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43000000    # 128.0f

    const/high16 v2, 0x43020000    # 130.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_nolink
    const/16 v2, 0xd2

    if-ne p1, v2, :cond_127

    const v0, 0x44ca8000    # 1620.0f

    const/high16 v1, 0x43000000    # 128.0f

    const/high16 v2, 0x43700000    # 240.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 151
    :cond_127
    const/16 v2, 0xf0

    if-ne p1, v2, :cond_13a

    const v0, 0x44cf8000    # 1660.0f

    const/high16 v1, 0x43620000    # 226.0f

    const/high16 v2, 0x43480000    # 200.0f

    const/high16 v3, 0x42480000    # 50.0f

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 152
    :cond_13a
    const/16 v2, 0xf1

    if-ne p1, v2, :cond_14d

    const v0, 0x44a64000    # 1330.0f

    const/high16 v1, 0x43620000    # 226.0f

    const/high16 v2, 0x42ec0000    # 118.0f

    const/high16 v3, 0x42480000    # 50.0f

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 153
    :cond_14d
    const/16 v2, 0xf2

    if-ne p1, v2, :cond_15f

    const/high16 v0, 0x44b60000    # 1456.0f

    const/high16 v1, 0x43620000    # 226.0f

    const/high16 v2, 0x433e0000    # 190.0f

    const/high16 v3, 0x42480000    # 50.0f

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 154
    :cond_15f
    add-int/lit16 v2, p1, -0xdc

    .line 155
    if-ltz v2, :cond_18e

    const/16 v3, 0x10

    if-ge v2, v3, :cond_18e

    const/high16 v3, 0x43d10000    # 418.0f

    div-int/lit8 v4, v2, 0x8

    int-to-float v4, v4

    const v5, 0x443c4000    # 753.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    rem-int/lit8 v4, v2, 0x2

    int-to-float v4, v4

    const/high16 v5, 0x43af0000    # 350.0f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x43a60000    # 332.0f

    rem-int/lit8 v2, v2, 0x8

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    const/high16 v5, 0x42ac0000    # 86.0f

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    const v4, 0x43aa8000    # 341.0f

    const/high16 v5, 0x42980000    # 76.0f

    invoke-direct {p0, v3, v2, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_18e
    move v0, v1

    goto/16 :goto_19

    .line 157
    :cond_191
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1b1

    const/16 v2, 0x10e

    if-lt p1, v2, :cond_1b1

    const/16 v2, 0x111

    if-ge p1, v2, :cond_1b1

    const/high16 v0, 0x43d70000    # 430.0f

    add-int/lit16 v1, p1, -0x10e

    int-to-float v1, v1

    const/high16 v2, 0x43440000    # 196.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const/high16 v1, 0x43ed0000    # 474.0f

    const/high16 v2, 0x43380000    # 184.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 158
    :cond_1b1
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x3

    if-ne v2, v3, :km_nostrip

    const/16 v2, 0x112

    if-lt p1, v2, :km_nostrip

    const/16 v2, 0x113

    if-gt p1, v2, :km_nostrip

    const v0, 0x44b88000    # 1476.0f

    add-int/lit16 v1, p1, -0x112

    int-to-float v1, v1

    const/high16 v2, 0x43440000    # 196.0f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    const v1, 0x44194000    # 613.0f

    const/high16 v2, 0x43380000    # 184.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_nostrip
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x3

    if-ne v2, v3, :km_nomode

    const/16 v2, 0x114

    if-ne p1, v2, :km_nomode

    const v0, 0x44b88000    # 1476.0f

    const/high16 v1, 0x43080000    # 136.0f

    const/high16 v2, 0x43be0000    # 380.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_nomode
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1c6

    const/16 v2, 0x111

    if-ne p1, v2, :cond_1c6

    const/high16 v0, 0x44cd0000    # 1640.0f

    const/high16 v1, 0x43ed0000    # 474.0f

    const/high16 v2, 0x43520000    # 210.0f

    invoke-direct {p0, v0, v1, v2, v6}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    .line 159
    :cond_1c6
    sget v2, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1ee

    const/16 v2, 0x104

    if-lt p1, v2, :cond_1eb

    sget-object v2, Lcom/gen5w/launcher/render/Setup;->NAMES:[Ljava/lang/String;

    array-length v2, v2

    add-int/lit16 v2, v2, 0x104

    if-ge p1, v2, :cond_1eb

    const/high16 v2, 0x43d60000    # 428.0f

    add-int/lit16 v3, p1, -0x104

    int-to-float v3, v3

    const/high16 v4, 0x43900000    # 288.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x43560000    # 214.0f

    const/high16 v4, 0x43880000    # 272.0f

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_1eb
    move v0, v1

    goto/16 :goto_19

    .line 160
    :cond_1ee
    const/16 v2, 0xfb

    if-lt p1, v2, :km_nodial

    const/16 v2, 0xfd

    if-gt p1, v2, :km_nodial

    add-int/lit16 v2, p1, -0xfb

    int-to-float v2, v2

    const/high16 v3, 0x43840000    # 264.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x43d70000    # 430.0f

    add-float/2addr v2, v3

    const v3, 0x43a90000

    const/high16 v4, 0x43780000    # 248.0f

    const/high16 v5, 0x42840000    # 66.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_nodial
    const/16 v2, 0xfe

    if-lt p1, v2, :km_nosoon

    const/16 v2, 0x101

    if-gt p1, v2, :km_nosoon

    const v2, 0x44b88000    # 1476.0f

    add-int/lit16 v3, p1, -0xfe

    and-int/lit8 v3, v3, 0x1

    int-to-float v3, v3

    const/high16 v4, 0x43440000    # 196.0f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const v3, 0x43e70000

    const/16 v4, 0x100

    if-lt p1, v4, :km_soonrow

    const v3, 0x44168000

    :km_soonrow

    const/high16 v4, 0x43380000    # 184.0f

    const/high16 v5, 0x42840000    # 66.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v0

    goto/16 :goto_19

    :km_nosoon
    const/16 v2, 0xfa

    if-ne p1, v2, :cond_200

    const v2, 0x44c08000    # 1540.0f

    const v3, 0x43030000

    const/high16 v4, 0x43a00000    # 320.0f

    const/high16 v5, 0x42840000    # 66.0f

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/gen5w/launcher/render/Setup;->set(FFFF)Z

    move-result v2

    if-nez v2, :cond_19

    :cond_200
    move v0, v1

    goto/16 :goto_19
.end method

.method private save()V
    .registers 5

    .prologue
    .line 250
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->missing()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    .line 268
    :goto_a
    return-void

    .line 251
    :cond_b
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->dirty()Z

    move-result v0

    if-nez v0, :cond_19

    .line 252
    const-string v0, "\ubc14\ub010 \uac83\uc774 \uc5c6\uc5b4\uc694"

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    .line 253
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->invalidate()V

    goto :goto_a

    .line 256
    :cond_19
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->cols()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/Columns;->save(Landroid/content/Context;Ljava/util/List;)V

    .line 257
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    .line 258
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->homeNext()V

    .line 259
    invoke-static {}, Lcom/gen5w/launcher/render/Setup;->close()V

    .line 261
    :try_start_32
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "requestWindowModeRecreate"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 262
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 263
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    const-string v1, "\uc704\uc82f \ubc30\uce58\ub97c \uc800\uc7a5\ud588\uc5b4\uc694"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_32 .. :try_end_53} :catch_54

    goto :goto_a

    .line 265
    :catch_54
    move-exception v0

    .line 266
    const-string v1, "KmSetup"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "save: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a
.end method

.method private screen(Landroid/graphics/Canvas;)V
    .registers 13

    .prologue
    .line 497
    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v3, 0x42dc0000    # 110.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x435c0000    # 220.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 498
    const-string v2, "\uc0c9\uc0c1"

    const/high16 v3, 0x43d70000    # 430.0f

    const/high16 v4, 0x432c0000    # 172.0f

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 499
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b9

    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    :goto_2a
    const/high16 v3, 0x43fc0000    # 504.0f

    const/high16 v4, 0x432b0000    # 171.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 500
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->colour()I

    move-result v10

    .line 501
    const/4 v0, 0x0

    move v9, v0

    :goto_41
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-ge v9, v0, :cond_c8

    .line 502
    add-int/lit16 v0, v9, 0x104

    .line 503
    if-ne v9, v10, :cond_bd

    const/4 v7, 0x1

    .line 504
    :goto_4b
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 505
    const/high16 v1, 0x41a00000    # 20.0f

    if-eqz v7, :cond_c3

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_bf

    const v0, -0x231803

    :goto_59
    invoke-direct {p0, p1, v1, v0}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 506
    if-eqz v7, :cond_69

    const/high16 v0, 0x41a00000    # 20.0f

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/gen5w/launcher/render/Setup;->edge(Landroid/graphics/Canvas;FFI)V

    .line 507
    :cond_69
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    .line 508
    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    const/high16 v3, 0x41b00000    # 22.0f

    add-float/2addr v3, v0

    const/high16 v4, 0x41b80000    # 23.0f

    sub-float v4, v1, v4

    const/high16 v5, 0x42880000    # 68.0f

    add-float/2addr v5, v0

    const/high16 v6, 0x41b80000    # 23.0f

    add-float/2addr v6, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 509
    const/high16 v2, 0x41400000    # 12.0f

    sget-object v3, Lcom/gen5w/launcher/render/Setup;->TONE:[I

    aget v3, v3, v9

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 510
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v2, :cond_9e

    if-nez v9, :cond_9e

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x3fc00000    # 1.5f

    const v4, -0x655a4f

    invoke-direct {p0, p1, v2, v3, v4}, Lcom/gen5w/launcher/render/Setup;->edge(Landroid/graphics/Canvas;FFI)V

    .line 511
    :cond_9e
    sget-object v2, Lcom/gen5w/launcher/render/Setup;->NAMES:[Ljava/lang/String;

    aget-object v2, v2, v9

    const/high16 v3, 0x42ac0000    # 86.0f

    add-float/2addr v3, v0

    const/high16 v0, 0x41100000    # 9.0f

    add-float v4, v1, v0

    const/high16 v5, 0x41c80000    # 25.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 501
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_41

    .line 499
    :cond_b9
    const-string v2, "\uace0\ub974\uba74 \ubc14\ub85c \ubc14\ub00c\uc5b4\uc694"

    goto/16 :goto_2a

    .line 503
    :cond_bd
    const/4 v7, 0x0

    goto :goto_4b

    .line 505
    :cond_bf
    const v0, -0xe3d3ba

    goto :goto_59

    :cond_c3
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v0

    goto :goto_59

    .line 513
    :cond_c8
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmMode;->on(Landroid/content/Context;)Z

    move-result v4

    const/16 v2, 0x114

    const-string v3, "\ub4dc\ub77c\uc774\ube0c \ubaa8\ub4dc\uc5d0 \ub530\ub77c \ubc14\uafb8\uae30"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/high16 v2, 0x43c80000    # 400.0f

    const/high16 v3, 0x43af0000    # 350.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x43580000    # 216.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 514
    const-string v2, "\uccab \ud398\uc774\uc9c0 \ub0a0\uc528 \uc7a5\uba74"

    const/high16 v3, 0x43d70000    # 430.0f

    const/high16 v4, 0x43cc0000    # 408.0f

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 515
    const-string v2, "\uc9c0\uae08 \ub0a0\uc528\uc5d0 \ub9de\ucdb0 \ub208\uc774\ub098 \ube44\uac00 \ub0b4\ub824\uc694. \ucf1c \ub450\uc5b4\ub3c4 \ub2ec\ub9b4 \ub54c\ub294 \uc591\uc774 \uc904\uc5b4\uc694."

    const/high16 v3, 0x43d70000    # 430.0f

    const/high16 v4, 0x43e00000    # 448.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 516
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/SkyScene;->mode(Landroid/content/Context;)I

    move-result v7

    .line 517
    const/4 v0, 0x3

    new-array v8, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "\ucf1c\uae30"

    aput-object v1, v8, v0

    const/4 v0, 0x1

    const-string v1, "\uc815\ucc28 \ub54c\ub9cc"

    aput-object v1, v8, v0

    const/4 v0, 0x2

    const-string v1, "\ub044\uae30"

    aput-object v1, v8, v0

    .line 518
    const/4 v0, 0x0

    move v6, v0

    :goto_117
    const/4 v0, 0x3

    if-ge v6, v0, :cond_12d

    add-int/lit16 v2, v6, 0x10e

    aget-object v3, v8, v6

    if-ne v6, v7, :cond_12b

    const/4 v4, 0x1

    :goto_121
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_117

    :cond_12b
    const/4 v4, 0x0

    goto :goto_121

    .line 519
    :cond_12d
    const/16 v2, 0x111

    const-string v3, "\ubaa8\ub450 \ubbf8\ub9ac \ubcf4\uae30"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 520
    const/high16 v2, 0x43c80000    # 400.0f

    const v3, 0x44128000    # 586.0f

    const/high16 v4, 0x44b90000    # 1480.0f

    const/high16 v5, 0x42e80000    # 116.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    const-string v2, "\uc21c\uc815 \ub0b4\ube44\uc758 \ubbf8\ub2c8 \uc568\ubc94"

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x441ec000    # 635.0f

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const-string v2, "\uc9c0\ub3c4 \uc624\ub978\ucabd \uc544\ub798\uc5d0 \uc9c0\uae08 \ub178\ub798\ub97c \ubcf4\uc5ec \uc918\uc694. \uac80\uc0c9\uc774\ub098 \uba54\ub274\uc5d0\uc11c\ub294 \uc800\uc808\ub85c \uc228\uc5b4\uc694."

    const/high16 v3, 0x43d70000    # 430.0f

    const v4, 0x44288000    # 674.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    const/16 v2, 0x112

    const-string v3, "\ucf1c\uae30"

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmTop;->on(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    const/16 v2, 0x113

    const-string v3, "\ub044\uae30"

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmTop;->on(Landroid/content/Context;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    return-void
.end method

.method private set(FFFF)Z
    .registers 8

    .prologue
    .line 128
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    add-float v1, p1, p3

    add-float v2, p2, p4

    invoke-virtual {v0, p1, p2, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method private sub()I
    .registers 2

    .prologue
    .line 328
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_8

    const v0, -0xb5a99e

    :goto_7
    return v0

    :cond_8
    const v0, -0x362e27

    goto :goto_7
.end method

.method private tile(I)I
    .registers 3

    .prologue
    .line 363
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-ne v0, p1, :cond_10

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_c

    const v0, -0x2a2219

    :goto_b
    return v0

    :cond_c
    const v0, -0xc7bdb1

    goto :goto_b

    :cond_10
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_18

    const v0, -0x120e0b

    goto :goto_b

    :cond_18
    const v0, -0xddd5cc

    goto :goto_b
.end method

.method private toggle(II)V
    .registers 6

    .prologue
    .line 238
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->cols()Ljava/util/List;

    move-result-object v1

    .line 239
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 240
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    :cond_1d
    return-void
.end method

.method private values(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    .line 532
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->places(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v11

    .line 533
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->part(I)Ljava/util/List;

    move-result-object v12

    .line 534
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    const/16 v2, 0x8

    if-ge v0, v2, :cond_a3

    const-string v0, "\uc67c\ucabd \uce74\ub4dc "

    :goto_1b
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    rem-int/lit8 v0, v0, 0x8

    const/4 v2, 0x2

    if-ge v0, v2, :cond_a7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud070 \uce78 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    rem-int/lit8 v2, v2, 0x8

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3f
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\uc5d0 \ubcf4\uc5ec \uc904 \uac12"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42840000    # 66.0f

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 535
    const-string v2, "\ub2e4\ub978 \uce78\uc5d0 \uc788\ub294 \uac12\uc744 \uace0\ub974\uba74 \uc11c\ub85c \uc790\ub9ac\uac00 \ubc14\ub00c\uc5b4\uc694."

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42ec0000    # 118.0f

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 536
    const/16 v2, 0x12b

    const-string v3, "\ucde8\uc18c"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 537
    const/16 v2, 0x12a

    const-string v3, "\ube44\uc6b0\uae30"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 538
    const/4 v0, 0x0

    move v6, v0

    :goto_89
    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    array-length v0, v0

    if-ge v6, v0, :cond_c4

    add-int/lit16 v2, v6, 0x122

    sget-object v0, Lcom/gen5w/launcher/render/ObdPage;->PARTS:[Ljava/lang/String;

    aget-object v3, v0, v6

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->part:I

    if-ne v6, v0, :cond_c2

    const/4 v4, 0x1

    :goto_99
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto :goto_89

    .line 534
    :cond_a3
    const-string v0, "\uc624\ub978\ucabd \uce74\ub4dc "

    goto/16 :goto_1b

    :cond_a7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uc791\uc740 \uce78 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    rem-int/lit8 v2, v2, 0x8

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3f

    .line 538
    :cond_c2
    const/4 v4, 0x0

    goto :goto_99

    .line 539
    :cond_c4
    const/4 v0, 0x0

    move v9, v0

    :goto_c6
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-ge v9, v0, :cond_178

    .line 540
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    aget-object v1, v11, v0

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v10, 0x0

    .line 541
    array-length v2, v11

    const/4 v0, 0x0

    move v1, v0

    :goto_e1
    if-ge v1, v2, :cond_f9

    aget-object v3, v11, v1

    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v0, v0, v4

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_179

    const/4 v0, 0x1

    :goto_f5
    add-int/lit8 v1, v1, 0x1

    move v10, v0

    goto :goto_e1

    .line 542
    :cond_f9
    add-int/lit16 v0, v9, 0x12c

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 543
    const/high16 v1, 0x41800000    # 16.0f

    if-eqz v7, :cond_171

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_16d

    const v0, -0x231803

    :goto_109
    invoke-direct {p0, p1, v1, v0}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 544
    if-eqz v7, :cond_119

    const/high16 v0, 0x41800000    # 16.0f

    const/high16 v1, 0x40200000    # 2.5f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/gen5w/launcher/render/Setup;->edge(Landroid/graphics/Canvas;FFI)V

    .line 545
    :cond_119
    invoke-interface {v12, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, 0x41900000    # 18.0f

    add-float v3, v0, v1

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    add-float v4, v0, v1

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 546
    if-eqz v10, :cond_168

    if-nez v7, :cond_168

    .line 547
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 548
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 549
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 539
    :cond_168
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto/16 :goto_c6

    .line 543
    :cond_16d
    const v0, -0xe3d3ba

    goto :goto_109

    :cond_171
    add-int/lit16 v0, v9, 0x12c

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v0

    goto :goto_109

    .line 552
    :cond_178
    return-void

    :cond_179
    move v0, v10

    goto/16 :goto_f5
.end method

.method private widgets(Landroid/graphics/Canvas;)V
    .registers 21

    .prologue
    .line 398
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->cols()Ljava/util/List;

    move-result-object v15

    .line 399
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->buttons:[Ljava/lang/String;

    if-nez v3, :cond_31

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/SeasonMode;->words(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/render/Setup;->host(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/gen5w/launcher/render/SeasonMode;->words(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    move-object/from16 v0, p0

    iput-object v3, v0, Lcom/gen5w/launcher/render/Setup;->buttons:[Ljava/lang/String;

    .line 400
    :cond_31
    const-string v5, "\uc5f4\ub9c8\ub2e4 \uc704\uc82f\uc744 \uace0\ub974\uc138\uc694. \uc5ec\ub7ec \uac1c\uba74 \uc704\uc544\ub798\ub85c \ubc00\uc5b4 \uc22b\uc790 \uc21c\uc11c\ub300\ub85c \ubc14\uafd4\uc694. \uac19\uc740 \uc704\uc82f\uc744 \uc5ec\ub7ec \uc5f4\uc5d0 \ub123\uc5b4\ub3c4 \ub3fc\uc694."

    const/high16 v6, 0x43cb0000    # 406.0f

    const/high16 v7, 0x430a0000    # 138.0f

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 401
    const/4 v3, 0x0

    move v14, v3

    :goto_48
    const/4 v3, 0x3

    if-ge v14, v3, :cond_26f

    .line 402
    const/high16 v3, 0x43c80000    # 400.0f

    int-to-float v4, v14

    const/high16 v5, 0x43fb0000    # 502.0f

    mul-float/2addr v4, v5

    add-float v5, v3, v4

    const/high16 v6, 0x43200000    # 160.0f

    const/high16 v7, 0x43ee0000    # 476.0f

    const/high16 v8, 0x43e10000    # 450.0f

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/gen5w/launcher/render/Setup;->panel(Landroid/graphics/Canvas;FFFF)V

    .line 403
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v4, v14, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uc5f4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v3, 0x43c80000    # 400.0f

    int-to-float v4, v14

    const/high16 v6, 0x43fb0000    # 502.0f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    const/high16 v4, 0x41d00000    # 26.0f

    add-float v6, v3, v4

    const/high16 v7, 0x434c0000    # 204.0f

    const/high16 v8, 0x41d80000    # 27.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v9

    const/4 v10, 0x1

    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 404
    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1d4

    const-string v5, "\uc120\ud0dd \uc5c6\uc74c"

    :goto_9f
    const/high16 v3, 0x43c80000    # 400.0f

    int-to-float v4, v14

    const/high16 v6, 0x43fb0000    # 502.0f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    const/high16 v4, 0x43ee0000    # 476.0f

    add-float/2addr v3, v4

    const/high16 v4, 0x41d00000    # 26.0f

    sub-float v6, v3, v4

    const/high16 v7, 0x434b0000    # 203.0f

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f8

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v3, :cond_1f3

    const v9, -0x3dbef4

    :goto_c6
    const/4 v10, 0x0

    const/4 v11, 0x2

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 405
    const/4 v3, 0x0

    move v13, v3

    :goto_d1
    const/4 v3, 0x6

    if-ge v13, v3, :cond_26a

    .line 406
    mul-int/lit8 v3, v14, 0x6

    add-int/lit8 v3, v3, 0x64

    add-int v4, v3, v13

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v16

    .line 407
    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 408
    const/high16 v5, 0x41800000    # 16.0f

    if-ltz v16, :cond_213

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-ne v3, v4, :cond_203

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v3, :cond_1fe

    const v3, -0x3c2905

    :goto_100
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0, v1, v5, v3}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 409
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v17

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/high16 v4, 0x42000000    # 32.0f

    sub-float v18, v3, v4

    .line 410
    const/4 v3, 0x4

    if-ge v13, v3, :cond_21b

    const-string v3, ""

    move-object v12, v3

    .line 411
    :goto_11f
    sget-object v3, Lcom/gen5w/launcher/render/Columns;->NAME:[Ljava/lang/String;

    aget-object v5, v3, v13

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41a00000    # 20.0f

    add-float v6, v3, v4

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_226

    const/high16 v3, 0x40000000    # 2.0f

    sub-float v7, v17, v3

    :goto_137
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_22c

    const/high16 v8, 0x41a80000    # 21.0f

    :goto_13f
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v9

    if-ltz v16, :cond_230

    const/4 v10, 0x1

    :goto_146
    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 412
    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_18f

    .line 413
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/Setup;->plain:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 414
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 415
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x43b90000    # 370.0f

    invoke-static {v12, v3, v4}, Lcom/gen5w/launcher/render/Playing;->fit(Ljava/lang/String;Landroid/graphics/Paint;F)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41a00000    # 20.0f

    add-float v6, v3, v4

    const/high16 v3, 0x41980000    # 19.0f

    add-float v7, v17, v3

    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 417
    :cond_18f
    if-ltz v16, :cond_233

    .line 418
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 419
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 420
    const/high16 v3, 0x41880000    # 17.0f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v18

    move/from16 v2, v17

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 421
    add-int/lit8 v3, v16, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const/high16 v3, 0x40e00000    # 7.0f

    add-float v7, v17, v3

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->onBlue()I

    move-result v9

    const/4 v10, 0x1

    const/4 v11, 0x1

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v6, v18

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 405
    :goto_1cf
    add-int/lit8 v3, v13, 0x1

    move v13, v3

    goto/16 :goto_d1

    .line 404
    :cond_1d4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v15, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\uac1c \uc120\ud0dd"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto/16 :goto_9f

    :cond_1f3
    const v9, -0x46dc4

    goto/16 :goto_c6

    :cond_1f8
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v9

    goto/16 :goto_c6

    .line 408
    :cond_1fe
    const v3, -0xd6bf9a

    goto/16 :goto_100

    :cond_203
    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v3, :cond_20e

    const v3, -0x231803

    goto/16 :goto_100

    :cond_20e
    const v3, -0xe3d3ba

    goto/16 :goto_100

    :cond_213
    move-object/from16 v0, p0

    invoke-direct {v0, v4}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v3

    goto/16 :goto_100

    .line 410
    :cond_21b
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->buttons:[Ljava/lang/String;

    add-int/lit8 v4, v13, -0x4

    aget-object v3, v3, v4

    move-object v12, v3

    goto/16 :goto_11f

    .line 411
    :cond_226
    const/high16 v3, 0x41000000    # 8.0f

    add-float v7, v17, v3

    goto/16 :goto_137

    :cond_22c
    const/high16 v8, 0x41b80000    # 23.0f

    goto/16 :goto_13f

    :cond_230
    const/4 v10, 0x0

    goto/16 :goto_146

    .line 423
    :cond_233
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 424
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x40200000    # 2.5f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 425
    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v3, :cond_266

    const v3, -0x655a4f

    :goto_252
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 426
    const/high16 v3, 0x41780000    # 15.5f

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v18

    move/from16 v2, v17

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_1cf

    .line 425
    :cond_266
    const v3, -0xa69a8d

    goto :goto_252

    .line 401
    :cond_26a
    add-int/lit8 v3, v14, 0x1

    move v14, v3

    goto/16 :goto_48

    .line 430
    :cond_26f
    const/4 v5, 0x3

    const-string v6, "\ucc98\uc74c \ubc30\uce58\ub85c"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 431
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->missing()Ljava/lang/String;

    move-result-object v9

    .line 432
    const/4 v5, 0x2

    const-string v6, "\uc800\uc7a5"

    const/4 v7, 0x1

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v3

    if-gtz v3, :cond_28f

    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->dirty()Z

    move-result v3

    if-nez v3, :cond_2cc

    :cond_28f
    const/4 v8, 0x1

    :goto_290
    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 433
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2ce

    move-object v5, v9

    .line 434
    :goto_29e
    const/4 v3, 0x2

    move-object/from16 v0, p0

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 435
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x41d00000    # 26.0f

    sub-float v6, v3, v4

    const v7, 0x4426c000    # 667.0f

    const/high16 v8, 0x41b00000    # 22.0f

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2ed

    move-object/from16 v0, p0

    iget-boolean v3, v0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v3, :cond_2e9

    const v9, -0x3dbef4

    :goto_2c2
    const/4 v10, 0x0

    const/4 v11, 0x2

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v3 .. v11}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 436
    return-void

    .line 432
    :cond_2cc
    const/4 v8, 0x0

    goto :goto_290

    .line 433
    :cond_2ce
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2dd

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/Setup;->word:Ljava/lang/String;

    goto :goto_29e

    :cond_2dd
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->dirty()Z

    move-result v3

    if-eqz v3, :cond_2e6

    const-string v5, "\uc800\uc7a5\uc744 \ub204\ub974\uba74 \ud648\uc5d0 \ubc18\uc601\ub3fc\uc694"

    goto :goto_29e

    :cond_2e6
    const-string v5, ""

    goto :goto_29e

    .line 435
    :cond_2e9
    const v9, -0x46dc4

    goto :goto_2c2

    :cond_2ed
    invoke-direct/range {p0 .. p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v9

    goto :goto_2c2
.end method

.method private write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F
    .registers 11

    .prologue
    .line 333
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 334
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    if-eqz p7, :cond_2f

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->bold:Landroid/graphics/Typeface;

    :goto_d
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 335
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 336
    iget-object v1, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    if-nez p8, :cond_32

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_1b
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 337
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 338
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 339
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    return v0

    .line 334
    :cond_2f
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->plain:Landroid/graphics/Typeface;

    goto :goto_d

    .line 336
    :cond_32
    const/4 v0, 0x1

    if-ne p8, v0, :cond_38

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_1b

    :cond_38
    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_1b
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 1

    .prologue
    .line 90
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 91
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ask()V

    .line 92
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .prologue
    const/4 v1, 0x0

    .line 84
    iput-object v1, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    .line 85
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    if-ne v0, p0, :cond_9

    sput-object v1, Lcom/gen5w/launcher/render/Setup;->view:Lcom/gen5w/launcher/render/Setup;

    .line 86
    :cond_9
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 87
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    .prologue
    .line 373
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    .line 374
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_31

    const v0, -0xe0b09

    :goto_d
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 375
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 376
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x44340000    # 720.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 377
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->slot:I

    if-ltz v0, :cond_35

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->values(Landroid/graphics/Canvas;)V

    .line 394
    :goto_2d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 395
    return-void

    .line 374
    :cond_31
    const v0, -0xf4f1ed

    goto :goto_d

    .line 379
    :cond_35
    const-string v2, "\uc124\uc815"

    const/high16 v3, 0x42700000    # 60.0f

    const/high16 v4, 0x42840000    # 66.0f

    const/high16 v5, 0x42180000    # 38.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 380
    const/4 v2, 0x1

    const-string v3, "\ub2eb\uae30"

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/Setup;->button(Landroid/graphics/Canvas;ILjava/lang/String;ZZ)V

    .line 381
    const/4 v0, 0x0

    move v9, v0

    :goto_54
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->TAB:[Ljava/lang/String;

    array-length v0, v0

    if-ge v9, v0, :cond_d4

    .line 382
    add-int/lit8 v0, v9, 0xa

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 383
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    if-ne v9, v0, :cond_c2

    const/4 v7, 0x1

    .line 384
    :goto_63
    if-nez v7, :cond_6b

    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    add-int/lit8 v1, v9, 0xa

    if-ne v0, v1, :cond_79

    :cond_6b
    const/high16 v1, 0x41b00000    # 22.0f

    if-eqz v7, :cond_c8

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/Setup;->day:Z

    if-eqz v0, :cond_c4

    const v0, -0x231803

    :goto_76
    invoke-direct {p0, p1, v1, v0}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 385
    :cond_79
    if-eqz v7, :cond_a0

    .line 386
    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x42200000    # 40.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/high16 v3, 0x41b00000    # 22.0f

    add-float/2addr v2, v3

    const/high16 v3, 0x42380000    # 46.0f

    iget-object v4, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x41b00000    # 22.0f

    sub-float/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 387
    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->blue()I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/Setup;->fill(Landroid/graphics/Canvas;FI)V

    .line 388
    add-int/lit8 v0, v9, 0xa

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->place(I)Z

    .line 390
    :cond_a0
    sget-object v0, Lcom/gen5w/launcher/render/Setup;->TAB:[Ljava/lang/String;

    aget-object v2, v0, v9

    const/high16 v3, 0x42900000    # 72.0f

    iget-object v0, p0, Lcom/gen5w/launcher/render/Setup;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    add-float v4, v0, v1

    const/high16 v5, 0x41d00000    # 26.0f

    if-eqz v7, :cond_cf

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ink()I

    move-result v6

    :goto_b8
    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lcom/gen5w/launcher/render/Setup;->write(Landroid/graphics/Canvas;Ljava/lang/String;FFFIZI)F

    .line 381
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_54

    .line 383
    :cond_c2
    const/4 v7, 0x0

    goto :goto_63

    .line 384
    :cond_c4
    const v0, -0xe3d3ba

    goto :goto_76

    :cond_c8
    add-int/lit8 v0, v9, 0xa

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/Setup;->tile(I)I

    move-result v0

    goto :goto_76

    .line 390
    :cond_cf
    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->sub()I

    move-result v6

    goto :goto_b8

    .line 392
    :cond_d4
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    if-nez v0, :cond_dd

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->widgets(Landroid/graphics/Canvas;)V

    goto/16 :goto_2d

    :cond_dd
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e7

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->maps(Landroid/graphics/Canvas;)V

    goto/16 :goto_2d

    :cond_e7
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f1

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->obd(Landroid/graphics/Canvas;)V

    goto/16 :goto_2d

    :cond_f1
    sget v0, Lcom/gen5w/launcher/render/Setup;->tab:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_fb

    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->screen(Landroid/graphics/Canvas;)V

    goto/16 :goto_2d

    :cond_fb
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/Setup;->home(Landroid/graphics/Canvas;)V

    goto/16 :goto_2d
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v5, 0x1

    const/4 v1, 0x0

    .line 170
    const/high16 v0, 0x44f00000    # 1920.0f

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->getWidth()I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    mul-float/2addr v2, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    mul-float/2addr v0, v3

    .line 171
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_2e

    move v0, v1

    :goto_20
    iget v2, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    .line 172
    if-nez v3, :cond_33

    iput v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    .line 178
    :cond_26
    :goto_26
    iget v0, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-eq v0, v2, :cond_2d

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/Setup;->invalidate()V

    .line 179
    :cond_2d
    return v5

    .line 171
    :cond_2e
    invoke-direct {p0, v2, v0}, Lcom/gen5w/launcher/render/Setup;->hit(FF)I

    move-result v0

    goto :goto_20

    .line 173
    :cond_33
    const/4 v4, 0x2

    if-ne v3, v4, :cond_3d

    iget v3, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    if-eq v0, v3, :cond_26

    iput v1, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    goto :goto_26

    .line 175
    :cond_3d
    iput v1, p0, Lcom/gen5w/launcher/render/Setup;->held:I

    .line 176
    if-ne v3, v5, :cond_26

    if-eqz v2, :cond_26

    if-ne v0, v2, :cond_26

    invoke-direct {p0, v2}, Lcom/gen5w/launcher/render/Setup;->act(I)V

    goto :goto_26
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    .prologue
    .line 95
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 96
    if-nez p1, :cond_9

    invoke-direct {p0}, Lcom/gen5w/launcher/render/Setup;->ask()V

    .line 97
    :goto_8
    return-void

    .line 96
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/Setup;->asker:Ljava/lang/Thread;

    goto :goto_8
.end method
