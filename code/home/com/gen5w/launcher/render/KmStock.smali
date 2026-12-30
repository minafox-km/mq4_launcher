.class final Lcom/gen5w/launcher/render/KmStock;
.super Ljava/lang/Object;
.source "KmStock.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmStock$Pick;
    }
.end annotation


# static fields
.field private static final CARDS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/ref/WeakReference",
            "<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final KEEP:J = 0x1f40L

.field static final KEY:Ljava/lang/String; = "map_guide"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PICK:Lcom/gen5w/launcher/render/KmStock$Pick;

.field private static final TICK:Ljava/lang/Runnable;

.field private static all:I

.field private static volatile choice:I

.field private static flat:Z

.field private static good:I

.field private static guided:Z

.field private static lastAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 23
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmStock;->MAIN:Landroid/os/Handler;

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    .line 26
    new-instance v0, Lcom/gen5w/launcher/render/KmStock$Pick;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmStock$Pick;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmStock;->PICK:Lcom/gen5w/launcher/render/KmStock$Pick;

    .line 32
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmStock;->choice:I

    .line 33
    new-instance v0, Lcom/gen5w/launcher/render/KmStock$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmStock$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/KmStock;->TICK:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 19
    invoke-static {}, Lcom/gen5w/launcher/render/KmStock;->tick()V

    return-void
.end method

.method static auto(Landroid/content/Context;)Z
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 103
    sget v1, Lcom/gen5w/launcher/render/KmStock;->choice:I

    if-ltz v1, :cond_a

    sget v1, Lcom/gen5w/launcher/render/KmStock;->choice:I

    :goto_7
    if-eqz v1, :cond_11

    :goto_9
    return v0

    :cond_a
    const-string v1, "map_guide"

    invoke-static {p0, v1, v0}, Lcom/gen5w/launcher/render/KmStock;->number(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    goto :goto_7

    :cond_11
    const/4 v0, 0x0

    goto :goto_9
.end method

.method static card(Landroid/view/View;Z)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 124
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    .line 125
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_11
    if-ltz v3, :cond_2e

    .line 126
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 127
    if-eqz v0, :cond_25

    if-ne v0, p0, :cond_2a

    .line 128
    :cond_25
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 125
    :cond_2a
    add-int/lit8 v0, v3, -0x1

    move v3, v0

    goto :goto_11

    .line 131
    :cond_2e
    if-eqz p1, :cond_6d

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "map_kind"

    invoke-static {v0, v3, v2}, Lcom/gen5w/launcher/render/KmStock;->number(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_6d

    move v0, v1

    .line 132
    :goto_3d
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmGuide;->want(Landroid/view/View;Z)V

    .line 133
    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/gen5w/launcher/render/KmStock;->TICK:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 134
    if-eqz v0, :cond_5b

    .line 135
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    if-eqz v4, :cond_5b

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/KmStock;->lastAt:J

    .line 141
    :cond_5b
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6c

    .line 142
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->TICK:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 144
    :cond_6c
    return-void

    :cond_6d
    move v0, v2

    .line 131
    goto :goto_3d
.end method

.method static draw(Landroid/graphics/Canvas;Landroid/view/View;)V
    .registers 5

    .prologue
    .line 226
    sget-boolean v0, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eqz v0, :cond_1f

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "map_kind"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/render/KmStock;->number(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmStock;->two(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 227
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmGuide;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 229
    :cond_1f
    return-void
.end method

.method private static number(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 4

    .prologue
    .line 49
    :try_start_0
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmStock;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    :try_end_7
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_7} :catch_9

    move-result p2

    .line 51
    :goto_8
    return p2

    .line 50
    :catch_9
    move-exception v0

    goto :goto_8
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sidewidget"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "km_side"

    :goto_e
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0

    :cond_14
    const-string v0, "km_center_ring"

    goto :goto_e
.end method

.method static set(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    .line 112
    if-eqz p1, :cond_1c

    const/4 v0, 0x1

    :goto_3
    sput v0, Lcom/gen5w/launcher/render/KmStock;->choice:I

    .line 113
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmStock;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_guide"

    sget v2, Lcom/gen5w/launcher/render/KmStock;->choice:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 114
    invoke-static {}, Lcom/gen5w/launcher/render/KmStock;->turn()V

    .line 115
    return-void

    .line 112
    :cond_1c
    const/4 v0, 0x0

    goto :goto_3
.end method

.method private static share(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 202
    sget v0, Lcom/gen5w/launcher/render/KmStock;->all:I

    if-lez v0, :cond_40

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "2D map for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/render/KmStock;->all:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s, whole way "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/render/KmStock;->good:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " s, now "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/render/KmRoute;->why:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmStock;->write(Landroid/content/Context;Ljava/lang/String;)V

    .line 205
    :cond_40
    const/4 v0, 0x0

    sput v0, Lcom/gen5w/launcher/render/KmStock;->good:I

    sput v0, Lcom/gen5w/launcher/render/KmStock;->all:I

    .line 206
    return-void
.end method

.method private static tick()V
    .registers 12

    .prologue
    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 147
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->TICK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 184
    :cond_11
    :goto_11
    return-void

    .line 151
    :cond_12
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->TICK:Ljava/lang/Runnable;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 152
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 153
    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/KmGuide;->on(J)Z

    move-result v0

    .line 154
    if-eqz v0, :cond_27

    .line 155
    sput-wide v6, Lcom/gen5w/launcher/render/KmStock;->lastAt:J

    .line 157
    :cond_27
    sget-boolean v1, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eqz v1, :cond_5e

    sget-boolean v1, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    if-nez v1, :cond_5e

    move v1, v2

    .line 158
    :goto_30
    const/4 v4, 0x0

    invoke-static {v4, v6, v7}, Lcom/gen5w/launcher/render/KmGuide;->ahead(FJ)Lcom/gen5w/launcher/render/KmGuide$Ahead;

    move-result-object v4

    .line 159
    if-eqz v4, :cond_60

    iget-boolean v4, v4, Lcom/gen5w/launcher/render/KmGuide$Ahead;->route:Z

    if-eqz v4, :cond_60

    move v4, v2

    .line 160
    :goto_3c
    sget-boolean v5, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eq v0, v5, :cond_64

    if-nez v0, :cond_4c

    sget-wide v8, Lcom/gen5w/launcher/render/KmStock;->lastAt:J

    sub-long v8, v6, v8

    const-wide/16 v10, 0x1f40

    cmp-long v5, v8, v10

    if-lez v5, :cond_64

    .line 161
    :cond_4c
    sput-boolean v0, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    .line 162
    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->PICK:Lcom/gen5w/launcher/render/KmStock$Pick;

    if-eqz v0, :cond_62

    if-eqz v4, :cond_62

    :goto_54
    invoke-virtual {v1, v6, v7, v2}, Lcom/gen5w/launcher/render/KmStock$Pick;->begin(JZ)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    .line 163
    invoke-static {}, Lcom/gen5w/launcher/render/KmStock;->turn()V

    goto :goto_11

    :cond_5e
    move v1, v3

    .line 157
    goto :goto_30

    :cond_60
    move v4, v3

    .line 159
    goto :goto_3c

    :cond_62
    move v2, v3

    .line 162
    goto :goto_54

    .line 166
    :cond_64
    sget-boolean v0, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eqz v0, :cond_11

    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 167
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 168
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/gen5w/launcher/render/KmStock;->auto(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 171
    invoke-static {v6, v7}, Lcom/gen5w/launcher/render/KmRoute;->whole(J)Z

    move-result v5

    .line 172
    sget-object v8, Lcom/gen5w/launcher/render/KmStock;->PICK:Lcom/gen5w/launcher/render/KmStock$Pick;

    invoke-virtual {v8, v6, v7, v4, v5}, Lcom/gen5w/launcher/render/KmStock$Pick;->step(JZZ)Z

    move-result v4

    sput-boolean v4, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    .line 173
    sget-boolean v4, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    if-eqz v4, :cond_b4

    .line 174
    sget v4, Lcom/gen5w/launcher/render/KmStock;->all:I

    add-int/lit8 v4, v4, 0x1

    sput v4, Lcom/gen5w/launcher/render/KmStock;->all:I

    .line 175
    sget v4, Lcom/gen5w/launcher/render/KmStock;->good:I

    if-eqz v5, :cond_bd

    :goto_a4
    add-int/2addr v2, v4

    sput v2, Lcom/gen5w/launcher/render/KmStock;->good:I

    .line 176
    sget v2, Lcom/gen5w/launcher/render/KmStock;->all:I

    rem-int/lit8 v2, v2, 0x78

    if-nez v2, :cond_b4

    .line 177
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmStock;->share(Landroid/content/Context;)V

    .line 180
    :cond_b4
    sget-boolean v0, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    if-ne v1, v0, :cond_11

    .line 181
    invoke-static {}, Lcom/gen5w/launcher/render/KmStock;->turn()V

    goto/16 :goto_11

    :cond_bd
    move v2, v3

    .line 175
    goto :goto_a4
.end method

.method static told(Z)V
    .registers 2

    .prologue
    .line 119
    if-eqz p0, :cond_6

    const/4 v0, 0x1

    :goto_3
    sput v0, Lcom/gen5w/launcher/render/KmStock;->choice:I

    .line 120
    return-void

    .line 119
    :cond_6
    const/4 v0, 0x0

    goto :goto_3
.end method

.method private static turn()V
    .registers 6

    .prologue
    const/4 v1, 0x0

    .line 209
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9e

    const/4 v0, 0x0

    .line 210
    :goto_a
    if-eqz v0, :cond_7b

    .line 211
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 212
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmStock;->share(Landroid/content/Context;)V

    .line 213
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-boolean v0, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eqz v0, :cond_ae

    const-string v0, "guided"

    :goto_1e
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", choice "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmStock;->auto(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b2

    const-string v0, "stock"

    :goto_30
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", shown "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmStock;->two(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b6

    const-string v0, "2D"

    :goto_42
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", way told "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v0, 0x0

    .line 214
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lcom/gen5w/launcher/render/KmGuide;->ahead(FJ)Lcom/gen5w/launcher/render/KmGuide$Ahead;

    move-result-object v0

    if-eqz v0, :cond_b9

    const/4 v0, 0x1

    :goto_58
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", painted "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/gen5w/launcher/render/KmRoute;->told:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/gen5w/launcher/render/KmRoute;->why:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-static {v2, v0}, Lcom/gen5w/launcher/render/KmStock;->write(Landroid/content/Context;Ljava/lang/String;)V

    .line 216
    :cond_7b
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_86
    :goto_86
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    .line 217
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 218
    if-eqz v0, :cond_86

    .line 219
    invoke-static {v0}, Lcom/gen5w/launcher/render/MapCard;->guided(Landroid/view/View;)V

    goto :goto_86

    .line 209
    :cond_9e
    sget-object v0, Lcom/gen5w/launcher/render/KmStock;->CARDS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto/16 :goto_a

    .line 213
    :cond_ae
    const-string v0, "over"

    goto/16 :goto_1e

    :cond_b2
    const-string v0, "2D"

    goto/16 :goto_30

    :cond_b6
    const-string v0, "stock"

    goto :goto_42

    :cond_b9
    move v0, v1

    .line 214
    goto :goto_58

    .line 222
    :cond_bb
    return-void
.end method

.method static two(Landroid/content/Context;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 108
    const-string v2, "map_kind"

    invoke-static {p0, v2, v1}, Lcom/gen5w/launcher/render/KmStock;->number(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_19

    sget-boolean v2, Lcom/gen5w/launcher/render/KmStock;->guided:Z

    if-eqz v2, :cond_18

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmStock;->auto(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_19

    sget-boolean v2, Lcom/gen5w/launcher/render/KmStock;->flat:Z

    if-eqz v2, :cond_19

    :cond_18
    :goto_18
    return v0

    :cond_19
    move v0, v1

    goto :goto_18
.end method

.method private static write(Landroid/content/Context;Ljava/lang/String;)V
    .registers 10

    .prologue
    .line 189
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "km-map.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 190
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    cmp-long v0, v4, v6

    if-gez v0, :cond_52

    const/4 v0, 0x1

    :goto_19
    invoke-direct {v2, v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_1c} :catch_59

    .line 192
    :try_start_1c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v3, "MM-dd HH:mm:ss "

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_4e
    .catchall {:try_start_1c .. :try_end_4e} :catchall_54

    .line 194
    :try_start_4e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 199
    :goto_51
    return-void

    .line 190
    :cond_52
    const/4 v0, 0x0

    goto :goto_19

    .line 194
    :catchall_54
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 195
    throw v0
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_59} :catch_59

    .line 196
    :catch_59
    move-exception v0

    .line 197
    const-string v1, "KmStock"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "note: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_51
.end method
