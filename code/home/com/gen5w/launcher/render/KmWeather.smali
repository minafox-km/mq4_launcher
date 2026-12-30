.class public final Lcom/gen5w/launcher/render/KmWeather;
.super Ljava/lang/Object;
.source "KmWeather.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmWeather$Icon;
    }
.end annotation


# static fields
.field private static final ASK:Ljava/lang/String; = "com.hkmc.intent.action.request_weather_from_navi"

.field private static final ASK_EVERY:J = 0x124f80L

.field static final CLEAR:I = 0x1

.field static final CLOUD:I = 0x3

.field static final FOG:I = 0x8

.field private static final FULL:Ljava/lang/String; = "res_weather_info_from_cds_to_tmu"

.field private static final MARK:Ljava/lang/Object;

.field private static final NAVI:Ljava/lang/String; = "com.hkmc.extras.weather.navi_"

.field static final NONE:I = 0x0

.field private static final OLD:J = 0xa4cb80L

.field static final PARTLY:I = 0x2

.field static final RAIN:I = 0x4

.field private static final SHORT:Ljava/lang/String; = "com.hkmc.intent.action.response_weather_to_navi"

.field static final SLEET:I = 0x6

.field static final SNOW:I = 0x5

.field static final STOCK:Ljava/lang/String; = "com.hkmc.telematics.Weather"

.field private static final TAG:Ljava/lang/String; = "KmWeather"

.field static final THUNDER:I = 0x7

.field private static final VIEWS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Landroid/widget/LinearLayout;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private static app:Landroid/content/Context;

.field private static brief:I

.field private static briefAt:J

.field static volatile carTemp:Ljava/lang/String;

.field private static code:I

.field private static codeAt:J

.field private static main:Landroid/os/Handler;

.field private static openedAt:J

.field private static prefs:Landroid/content/SharedPreferences;

.field private static temp:F

.field private static tempAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    const/4 v1, -0x1

    .line 67
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->VIEWS:Ljava/util/Map;

    .line 68
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->MARK:Ljava/lang/Object;

    .line 73
    const/high16 v0, 0x7fc00000    # Float.NaN

    sput v0, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    .line 74
    sput v1, Lcom/gen5w/launcher/render/KmWeather;->code:I

    .line 75
    sput v1, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 57
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmWeather;->note(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Ljava/util/List;I)V
    .registers 3

    .prologue
    .line 57
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/KmWeather;->root(Landroid/content/Context;Ljava/util/List;I)V

    return-void
.end method

.method static synthetic access$1000(JJ)Z
    .registers 6

    .prologue
    .line 57
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/KmWeather;->fresh(JJ)Z

    move-result v0

    return v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 57
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Landroid/content/Intent;)V
    .registers 1

    .prologue
    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmWeather;->full(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Intent;)V
    .registers 1

    .prologue
    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmWeather;->brief(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/Map;
    .registers 1

    .prologue
    .line 57
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->VIEWS:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$600(Landroid/widget/TextView;)V
    .registers 1

    .prologue
    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmWeather;->show(Landroid/widget/TextView;)V

    return-void
.end method

.method static synthetic access$700()Landroid/content/Context;
    .registers 1

    .prologue
    .line 57
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$800()J
    .registers 2

    .prologue
    .line 57
    sget-wide v0, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    return-wide v0
.end method

.method static synthetic access$900()J
    .registers 2

    .prologue
    .line 57
    sget-wide v0, Lcom/gen5w/launcher/render/KmWeather;->briefAt:J

    return-wide v0
.end method

.method private static brief(Landroid/content/Intent;)V
    .registers 6

    .prologue
    .line 303
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 304
    if-nez v0, :cond_7

    .line 313
    :goto_6
    return-void

    .line 305
    :cond_7
    const-string v1, "com.hkmc.extras.weather.navi_result"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 306
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    const-string v2, "0"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_29

    :cond_21
    const-string v0, "KmWeather"

    const-string v1, "short: no data"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 307
    :cond_29
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 308
    const-string v1, "com.hkmc.extras.weather.navi_weathertype"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmWeather;->number(Ljava/lang/Object;)F

    move-result v1

    const-string v4, "com.hkmc.extras.weather.navi_temp"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->number(Ljava/lang/Object;)F

    move-result v0

    .line 309
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_4f

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    sput v4, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    sput-wide v2, Lcom/gen5w/launcher/render/KmWeather;->briefAt:J

    .line 310
    :cond_4f
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-nez v4, :cond_59

    sput v0, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    sput-wide v2, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    .line 311
    :cond_59
    const-string v2, "KmWeather"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "short: kind="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " temp="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->save()V

    goto :goto_6
.end method

.method private static first(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .prologue
    .line 334
    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_15

    move-object v0, p0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    :goto_14
    return-object v0

    :cond_15
    const/4 v0, 0x0

    goto :goto_14
.end method

.method private static fresh(JJ)Z
    .registers 8

    .prologue
    const-wide/32 v2, 0xa4cb80

    .line 261
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_17

    sub-long v0, p2, p0

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    sub-long v0, p0, p2

    cmp-long v0, v0, v2

    if-gez v0, :cond_17

    const/4 v0, 0x1

    :goto_16
    return v0

    :cond_17
    const/4 v0, 0x0

    goto :goto_16
.end method

.method private static freshBrief()Z
    .registers 4

    .prologue
    .line 241
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-ltz v0, :cond_12

    sget-wide v0, Lcom/gen5w/launcher/render/KmWeather;->briefAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/KmWeather;->fresh(JJ)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static freshCode()Z
    .registers 4

    .prologue
    .line 240
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->code:I

    if-lez v0, :cond_12

    sget-wide v0, Lcom/gen5w/launcher/render/KmWeather;->codeAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/gen5w/launcher/render/KmWeather;->fresh(JJ)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method

.method private static full(Landroid/content/Intent;)V
    .registers 7

    .prologue
    .line 316
    const-class v0, Lcom/gen5w/launcher/render/KmWeather;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 317
    const-string v0, "ReadAndSaveWeatherParcelable"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 318
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getmReadAndSaveWeatherInfoList"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 319
    const-string v1, "getmReadAndSavePresentWeatherInfoList"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->first(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 320
    if-nez v0, :cond_31

    const-string v0, "KmWeather"

    const-string v1, "full: empty"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    :goto_30
    return-void

    .line 321
    :cond_31
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 322
    const-string v1, "getIcon"

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmWeather;->number(Ljava/lang/Object;)F

    move-result v1

    const-string v4, "getValue"

    invoke-static {v0, v4}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmWeather;->number(Ljava/lang/Object;)F

    move-result v4

    .line 323
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_63

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v1, v5

    if-ltz v5, :cond_63

    const/high16 v5, 0x42200000    # 40.0f

    cmpg-float v5, v1, v5

    if-gtz v5, :cond_63

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    sput v5, Lcom/gen5w/launcher/render/KmWeather;->code:I

    sput-wide v2, Lcom/gen5w/launcher/render/KmWeather;->codeAt:J

    .line 324
    :cond_63
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-nez v5, :cond_6d

    sput v4, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    sput-wide v2, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    .line 325
    :cond_6d
    const-string v2, "KmWeather"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "full: code="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " temp="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " unit="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "getUnit"

    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " dust="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "getFindDust"

    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/KmWeather;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->save()V

    goto/16 :goto_30
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 338
    if-nez p0, :cond_4

    .line 342
    :goto_3
    return-object v0

    .line 340
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v1, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_15} :catch_17

    move-result-object v0

    goto :goto_3

    .line 341
    :catch_17
    move-exception v1

    goto :goto_3
.end method

.method static isMine(Landroid/view/View;)Z
    .registers 3

    .prologue
    .line 82
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/gen5w/launcher/render/KmWeather;->MARK:Ljava/lang/Object;

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method static kind()I
    .registers 5

    .prologue
    const/4 v3, 0x4

    const/4 v2, 0x3

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 244
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->freshCode()Z

    move-result v4

    if-eqz v4, :cond_11

    sget v0, Lcom/gen5w/launcher/render/KmWeather;->code:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->kindOf(I)I

    move-result v0

    .line 245
    :cond_10
    :goto_10
    return v0

    :cond_11
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->freshBrief()Z

    move-result v4

    if-eqz v4, :cond_10

    sget v4, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-nez v4, :cond_1d

    move v0, v1

    goto :goto_10

    :cond_1d
    sget v4, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-ne v4, v1, :cond_23

    move v0, v2

    goto :goto_10

    :cond_23
    sget v1, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2a

    move v0, v3

    goto :goto_10

    :cond_2a
    sget v1, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-ne v1, v2, :cond_30

    const/4 v0, 0x5

    goto :goto_10

    :cond_30
    sget v1, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-ne v1, v3, :cond_10

    const/4 v0, 0x6

    goto :goto_10
.end method

.method static kindOf(I)I
    .registers 6

    .prologue
    const/4 v2, 0x5

    const/4 v1, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v0, 0x1

    .line 359
    if-ne p0, v0, :cond_8

    .line 367
    :goto_7
    return v0

    .line 360
    :cond_8
    if-eq p0, v4, :cond_f

    if-eq p0, v2, :cond_f

    const/4 v0, 0x6

    if-ne p0, v0, :cond_11

    :cond_f
    move v0, v4

    goto :goto_7

    .line 361
    :cond_11
    if-eq p0, v3, :cond_15

    if-ne p0, v1, :cond_17

    :cond_15
    move v0, v3

    goto :goto_7

    .line 362
    :cond_17
    const/4 v0, 0x7

    if-lt p0, v0, :cond_20

    const/16 v0, 0x11

    if-gt p0, v0, :cond_20

    move v0, v1

    goto :goto_7

    .line 363
    :cond_20
    const/16 v0, 0x12

    if-lt p0, v0, :cond_2a

    const/16 v0, 0x19

    if-gt p0, v0, :cond_2a

    move v0, v2

    goto :goto_7

    .line 364
    :cond_2a
    const/16 v0, 0x1a

    if-lt p0, v0, :cond_34

    const/16 v0, 0x26

    if-gt p0, v0, :cond_34

    const/4 v0, 0x6

    goto :goto_7

    .line 365
    :cond_34
    const/16 v0, 0x27

    if-ne p0, v0, :cond_3a

    const/4 v0, 0x7

    goto :goto_7

    .line 366
    :cond_3a
    const/16 v0, 0x28

    if-ne p0, v0, :cond_41

    const/16 v0, 0x8

    goto :goto_7

    .line 367
    :cond_41
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static name()Ljava/lang/String;
    .registers 2

    .prologue
    .line 249
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->freshCode()Z

    move-result v0

    if-eqz v0, :cond_d

    sget v0, Lcom/gen5w/launcher/render/KmWeather;->code:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->nameOf(I)Ljava/lang/String;

    move-result-object v0

    .line 250
    :goto_c
    return-object v0

    :cond_d
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->freshBrief()Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, ""

    goto :goto_c

    :cond_16
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    if-nez v0, :cond_1d

    const-string v0, "\ub9d1\uc74c"

    goto :goto_c

    :cond_1d
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_25

    const-string v0, "\ud750\ub9bc"

    goto :goto_c

    :cond_25
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2d

    const-string v0, "\ube44"

    goto :goto_c

    :cond_2d
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_35

    const-string v0, "\ub208"

    goto :goto_c

    :cond_35
    sget v0, Lcom/gen5w/launcher/render/KmWeather;->brief:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3d

    const-string v0, "\ube44/\ub208"

    goto :goto_c

    :cond_3d
    const-string v0, ""

    goto :goto_c
.end method

.method static nameOf(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 371
    sparse-switch p0, :sswitch_data_8c

    .line 382
    const/4 v0, 0x7

    if-lt p0, v0, :cond_25

    const/16 v0, 0x9

    if-gt p0, v0, :cond_25

    const-string v0, "\uc18c\ub098\uae30"

    .line 392
    :goto_c
    return-object v0

    .line 372
    :sswitch_d
    const-string v0, "\ub9d1\uc74c"

    goto :goto_c

    .line 373
    :sswitch_10
    const-string v0, "\uad6c\ub984 \uc870\uae08"

    goto :goto_c

    .line 374
    :sswitch_13
    const-string v0, "\uad6c\ub984 \ub9ce\uc74c"

    goto :goto_c

    .line 375
    :sswitch_16
    const-string v0, "\ud750\ub9bc"

    goto :goto_c

    .line 376
    :sswitch_19
    const-string v0, "\ud750\ub9b0 \ud6c4 \uac2c"

    goto :goto_c

    .line 377
    :sswitch_1c
    const-string v0, "\ub9d1\uc740 \ud6c4 \ud750\ub9bc"

    goto :goto_c

    .line 378
    :sswitch_1f
    const-string v0, "\ucc9c\ub465 \ubc88\uac1c"

    goto :goto_c

    .line 379
    :sswitch_22
    const-string v0, "\uc548\uac1c"

    goto :goto_c

    .line 383
    :cond_25
    const/16 v0, 0xa

    if-lt p0, v0, :cond_30

    const/16 v0, 0xc

    if-gt p0, v0, :cond_30

    const-string v0, "\ud750\ub9b0 \ud6c4 \ube44"

    goto :goto_c

    .line 384
    :cond_30
    const/16 v0, 0xd

    if-lt p0, v0, :cond_3b

    const/16 v0, 0xe

    if-gt p0, v0, :cond_3b

    const-string v0, "\ucc28\ucc28 \ube44"

    goto :goto_c

    .line 385
    :cond_3b
    const/16 v0, 0xf

    if-lt p0, v0, :cond_46

    const/16 v0, 0x11

    if-gt p0, v0, :cond_46

    const-string v0, "\ube44 \uc628 \ud6c4 \uac2c"

    goto :goto_c

    .line 386
    :cond_46
    const/16 v0, 0x12

    if-lt p0, v0, :cond_51

    const/16 v0, 0x14

    if-gt p0, v0, :cond_51

    const-string v0, "\ud750\ub9b0 \ud6c4 \ub208"

    goto :goto_c

    .line 387
    :cond_51
    const/16 v0, 0x15

    if-lt p0, v0, :cond_5c

    const/16 v0, 0x16

    if-gt p0, v0, :cond_5c

    const-string v0, "\ucc28\ucc28 \ub208"

    goto :goto_c

    .line 388
    :cond_5c
    const/16 v0, 0x17

    if-lt p0, v0, :cond_67

    const/16 v0, 0x19

    if-gt p0, v0, :cond_67

    const-string v0, "\ub208 \uc628 \ud6c4 \uac2c"

    goto :goto_c

    .line 389
    :cond_67
    const/16 v0, 0x1a

    if-lt p0, v0, :cond_72

    const/16 v0, 0x1e

    if-gt p0, v0, :cond_72

    const-string v0, "\ube44 \ub610\ub294 \ub208"

    goto :goto_c

    .line 390
    :cond_72
    const/16 v0, 0x1f

    if-lt p0, v0, :cond_7d

    const/16 v0, 0x23

    if-gt p0, v0, :cond_7d

    const-string v0, "\ub208 \ub610\ub294 \ube44"

    goto :goto_c

    .line 391
    :cond_7d
    const/16 v0, 0x24

    if-lt p0, v0, :cond_88

    const/16 v0, 0x26

    if-gt p0, v0, :cond_88

    const-string v0, "\ube44/\ub208 \ud6c4 \uac2c"

    goto :goto_c

    .line 392
    :cond_88
    const-string v0, ""

    goto :goto_c

    .line 371
    nop

    :sswitch_data_8c
    .sparse-switch
        0x1 -> :sswitch_d
        0x2 -> :sswitch_10
        0x3 -> :sswitch_13
        0x4 -> :sswitch_16
        0x5 -> :sswitch_19
        0x6 -> :sswitch_1c
        0x27 -> :sswitch_1f
        0x28 -> :sswitch_22
    .end sparse-switch
.end method

.method private static note(Landroid/content/Context;Ljava/lang/String;)V
    .registers 10

    .prologue
    .line 176
    const-string v0, "KmWeather"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    :try_start_5
    new-instance v1, Ljava/io/File;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v2, "km-weather.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 179
    new-instance v2, Ljava/io/FileWriter;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_4b

    const/4 v0, 0x1

    :goto_1f
    invoke-direct {v2, v1, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v2}, Ljava/io/FileWriter;->close()V
    :try_end_4a
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_4a} :catch_4d

    .line 184
    :goto_4a
    return-void

    .line 179
    :cond_4b
    const/4 v0, 0x0

    goto :goto_1f

    .line 182
    :catch_4d
    move-exception v0

    goto :goto_4a
.end method

.method private static number(Ljava/lang/Object;)F
    .registers 3

    .prologue
    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 347
    instance-of v1, p0, Ljava/lang/Number;

    if-eqz v1, :cond_d

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 352
    :cond_c
    :goto_c
    return v0

    .line 348
    :cond_d
    if-eqz p0, :cond_c

    .line 350
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_1a
    .catch Ljava/lang/NumberFormatException; {:try_start_f .. :try_end_1a} :catch_1c

    move-result v0

    goto :goto_c

    .line 351
    :catch_1c
    move-exception v1

    goto :goto_c
.end method

.method static open(Landroid/content/Context;)V
    .registers 13

    .prologue
    const/16 v11, 0x20

    const/4 v2, 0x0

    .line 119
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 120
    sget-wide v4, Lcom/gen5w/launcher/render/KmWeather;->openedAt:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x4b0

    cmp-long v3, v4, v6

    if-gez v3, :cond_12

    .line 146
    :goto_11
    return-void

    .line 121
    :cond_12
    sput-wide v0, Lcom/gen5w/launcher/render/KmWeather;->openedAt:J

    .line 122
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 123
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 125
    const-string v0, "com.hkmc.telematics.Weather.ui.WeatherActivity"

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    :try_start_27
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 129
    const-string v1, "com.hkmc.telematics.Weather"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 130
    if-eqz v1, :cond_52

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_52

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_52

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    :cond_52
    const-string v1, "com.hkmc.telematics.Weather"

    const/4 v6, 0x1

    invoke-virtual {v0, v1, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v6, v0, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    .line 132
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 133
    if-eqz v6, :cond_8f

    array-length v8, v6

    move v1, v2

    :goto_64
    if-ge v1, v8, :cond_8f

    aget-object v9, v6, v1

    .line 134
    const/16 v0, 0x20

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v10, v9, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-boolean v0, v9, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v0, :cond_8c

    const-string v0, ""

    :goto_7a
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    iget-object v0, v9, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->rank(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_88

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_88
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_64

    .line 134
    :cond_8c
    const-string v0, "(closed)"

    goto :goto_7a

    .line 137
    :cond_8f
    new-instance v0, Lcom/gen5w/launcher/render/KmWeather$2;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmWeather$2;-><init>()V

    invoke-static {v7, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 140
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9b
    :goto_9b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ActivityInfo;

    iget-object v6, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9b

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_b4
    .catch Ljava/lang/Throwable; {:try_start_27 .. :try_end_b4} :catch_b5

    goto :goto_9b

    .line 141
    :catch_b5
    move-exception v0

    .line 142
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 144
    :cond_bd
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "screens:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/KmWeather;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 145
    invoke-static {v3, v4, v2}, Lcom/gen5w/launcher/render/KmWeather;->root(Landroid/content/Context;Ljava/util/List;I)V

    goto/16 :goto_11
.end method

.method static rank(Ljava/lang/String;)I
    .registers 10

    .prologue
    const/16 v0, 0x8

    const/4 v2, 0x6

    const/4 v3, 0x3

    const/4 v1, 0x0

    .line 168
    const/16 v4, 0x2e

    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 169
    const/16 v4, 0x9

    new-array v6, v4, [Ljava/lang/String;

    const-string v4, "popup"

    aput-object v4, v6, v1

    const/4 v4, 0x1

    const-string v7, "dialog"

    aput-object v7, v6, v4

    const/4 v4, 0x2

    const-string v7, "setting"

    aput-object v7, v6, v4

    const-string v4, "split"

    aput-object v4, v6, v3

    const/4 v4, 0x4

    const-string v7, "test"

    aput-object v7, v6, v4

    const/4 v4, 0x5

    const-string v7, "permission"

    aput-object v7, v6, v4

    const-string v4, "notice"

    aput-object v4, v6, v2

    const/4 v4, 0x7

    const-string v7, "alert"

    aput-object v7, v6, v4

    const-string v4, "debug"

    aput-object v4, v6, v0

    array-length v7, v6

    move v4, v1

    :goto_46
    if-ge v4, v7, :cond_55

    aget-object v8, v6, v4

    .line 170
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_52

    const/4 v0, -0x1

    .line 171
    :goto_51
    return v0

    .line 169
    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_46

    .line 171
    :cond_55
    const-string v4, "weatheractivity"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8d

    :goto_5d
    const-string v4, "main"

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_8f

    :goto_65
    add-int/2addr v2, v0

    const-string v0, "weather"

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_91

    move v0, v3

    :goto_6f
    add-int/2addr v0, v2

    .line 172
    const-string v2, "list"

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_88

    const-string v2, "search"

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_88

    const-string v2, "detail"

    invoke-virtual {v5, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_89

    :cond_88
    const/4 v1, -0x3

    :cond_89
    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x3

    .line 171
    goto :goto_51

    :cond_8d
    move v0, v1

    goto :goto_5d

    :cond_8f
    move v2, v1

    goto :goto_65

    :cond_91
    move v0, v1

    goto :goto_6f
.end method

.method private static root(Landroid/content/Context;Ljava/util/List;I)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .prologue
    .line 150
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_9

    const/4 v0, 0x4

    if-lt p2, v0, :cond_19

    .line 151
    :cond_9
    const-string v0, "not opened"

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmWeather;->note(Landroid/content/Context;Ljava/lang/String;)V

    .line 152
    const-string v0, "\ub0a0\uc528 \ud654\uba74\uc744 \uc5f4\uc9c0 \ubabb\ud588\uc5b4\uc694"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 164
    :goto_18
    return-void

    .line 155
    :cond_19
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 156
    const-string v0, "start"

    const-string v1, "com.hkmc.telematics.Weather"

    const-string v3, "android.intent.action.MAIN"

    const-string v4, ""

    const-string v5, ""

    const-string v6, ""

    new-instance v7, Lcom/gen5w/launcher/render/KmWeather$3;

    invoke-direct {v7, p0, v2, p1, p2}, Lcom/gen5w/launcher/render/KmWeather$3;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;I)V

    invoke-static/range {v0 .. v7}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    goto :goto_18
.end method

.method private static save()V
    .registers 4

    .prologue
    .line 330
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "temp"

    sget v2, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "tempAt"

    sget-wide v2, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "code"

    sget v2, Lcom/gen5w/launcher/render/KmWeather;->code:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "codeAt"

    sget-wide v2, Lcom/gen5w/launcher/render/KmWeather;->codeAt:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 331
    return-void
.end method

.method private static show(Landroid/widget/TextView;)V
    .registers 9

    .prologue
    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 211
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->kind()I

    move-result v4

    .line 212
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->name()Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-static {}, Lcom/gen5w/launcher/render/KmWeather;->temperature()F

    move-result v5

    .line 214
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 215
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v7

    if-nez v7, :cond_28

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v7, 0xb0

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 216
    :cond_28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3c

    .line 217
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_39

    const/16 v5, 0x20

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 218
    :cond_39
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_3c
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 221
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_53

    move v0, v1

    .line 222
    :goto_47
    invoke-virtual {p0}, Landroid/widget/TextView;->getVisibility()I

    move-result v6

    if-eq v6, v0, :cond_50

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 223
    :cond_50
    if-ne v0, v1, :cond_55

    .line 237
    :cond_52
    :goto_52
    return-void

    :cond_53
    move v0, v2

    .line 221
    goto :goto_47

    .line 224
    :cond_55
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_62

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 225
    :cond_62
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    .line 226
    const/4 v1, 0x6

    if-lt v0, v1, :cond_73

    const/16 v1, 0x13

    if-lt v0, v1, :cond_8f

    :cond_73
    const/4 v0, 0x1

    move v1, v0

    :goto_75
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v5

    .line 227
    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 228
    aget-object v6, v0, v2

    instance-of v6, v6, Lcom/gen5w/launcher/render/KmWeather$Icon;

    if-eqz v6, :cond_91

    aget-object v0, v0, v2

    check-cast v0, Lcom/gen5w/launcher/render/KmWeather$Icon;

    .line 229
    :goto_87
    if-nez v4, :cond_93

    .line 230
    if-eqz v0, :cond_52

    invoke-virtual {p0, v3, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_52

    :cond_8f
    move v1, v2

    .line 226
    goto :goto_75

    :cond_91
    move-object v0, v3

    .line 228
    goto :goto_87

    .line 231
    :cond_93
    if-eqz v0, :cond_a1

    iget v6, v0, Lcom/gen5w/launcher/render/KmWeather$Icon;->kind:I

    if-ne v6, v4, :cond_a1

    iget-boolean v6, v0, Lcom/gen5w/launcher/render/KmWeather$Icon;->night:Z

    if-ne v6, v1, :cond_a1

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/KmWeather$Icon;->day:Z

    if-eq v0, v5, :cond_52

    .line 232
    :cond_a1
    new-instance v0, Lcom/gen5w/launcher/render/KmWeather$Icon;

    invoke-direct {v0, v4, v1, v5}, Lcom/gen5w/launcher/render/KmWeather$Icon;-><init>(IZZ)V

    .line 233
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    const v4, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 234
    invoke-virtual {v0, v2, v2, v1, v1}, Lcom/gen5w/launcher/render/KmWeather$Icon;->setBounds(IIII)V

    .line 235
    invoke-virtual {p0, v0, v3, v3, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_52
.end method

.method static start(Landroid/content/Context;)V
    .registers 7

    .prologue
    const-wide/16 v4, 0x0

    .line 267
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    if-eqz v0, :cond_7

    .line 300
    :goto_6
    return-void

    .line 268
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    .line 269
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    if-nez v0, :cond_13

    sput-object p0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    .line 270
    :cond_13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->main:Landroid/os/Handler;

    .line 271
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    const-string v1, "km_weather"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    .line 272
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "temp"

    const/high16 v2, 0x7fc00000    # Float.NaN

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    .line 273
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "tempAt"

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    .line 274
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "code"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/KmWeather;->code:I

    .line 275
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "codeAt"

    invoke-interface {v0, v1, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/KmWeather;->codeAt:J

    .line 277
    :try_start_54
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "res_weather_info_from_cds_to_tmu"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 278
    const-string v1, "com.hkmc.intent.action.response_weather_to_navi"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 279
    sget-object v1, Lcom/gen5w/launcher/render/KmWeather;->app:Landroid/content/Context;

    new-instance v2, Lcom/gen5w/launcher/render/KmWeather$5;

    invoke-direct {v2}, Lcom/gen5w/launcher/render/KmWeather$5;-><init>()V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_6a
    .catch Ljava/lang/Throwable; {:try_start_54 .. :try_end_6a} :catch_77

    .line 292
    :goto_6a
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->main:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmWeather$6;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/KmWeather$6;-><init>()V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_6

    .line 289
    :catch_77
    move-exception v0

    .line 290
    const-string v1, "KmWeather"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "register: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6a
.end method

.method static temperature()F
    .registers 6

    .prologue
    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 255
    sget-wide v2, Lcom/gen5w/launcher/render/KmWeather;->tempAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/gen5w/launcher/render/KmWeather;->fresh(JJ)Z

    move-result v0

    if-eqz v0, :cond_2a

    sget v0, Lcom/gen5w/launcher/render/KmWeather;->temp:F

    .line 256
    :goto_10
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_1c

    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->carTemp:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->number(Ljava/lang/Object;)F

    move-result v0

    .line 257
    :cond_1c
    const/high16 v2, -0x3d900000    # -60.0f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_29

    const/high16 v2, 0x428c0000    # 70.0f

    cmpg-float v2, v0, v2

    if-gez v2, :cond_29

    move v1, v0

    :cond_29
    return v1

    :cond_2a
    move v0, v1

    .line 255
    goto :goto_10
.end method

.method static tick(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 6

    .prologue
    const/4 v3, -0x2

    .line 86
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->start(Landroid/content/Context;)V

    .line 87
    sget-object v0, Lcom/gen5w/launcher/render/KmWeather;->VIEWS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 88
    if-nez v0, :cond_82

    .line 89
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    sget-object v1, Lcom/gen5w/launcher/render/KmWeather;->MARK:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 91
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 92
    invoke-virtual {p1}, Landroid/widget/TextView;->getIncludeFontPadding()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 93
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 94
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    div-float/2addr v1, v2

    .line 95
    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 96
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 97
    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 98
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 99
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 101
    const/16 v3, 0x50

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 102
    const v3, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 103
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 104
    new-instance v1, Lcom/gen5w/launcher/render/KmWeather$1;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/KmWeather$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    invoke-virtual {p0, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    sget-object v1, Lcom/gen5w/launcher/render/KmWeather;->VIEWS:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmWeather;->touch(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 111
    :cond_82
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmWeather;->show(Landroid/widget/TextView;)V

    .line 112
    return-void
.end method

.method private static touch(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 3

    .prologue
    .line 188
    new-instance v0, Lcom/gen5w/launcher/render/KmWeather$4;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/KmWeather$4;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 208
    return-void
.end method
