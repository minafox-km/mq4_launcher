.class public final Lcom/gen5w/launcher/render/Columns;
.super Ljava/lang/Object;
.source "Columns.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/Columns$Column;
    }
.end annotation


# static fields
.field private static final AT:Ljava/lang/String; = "col_at"

.field private static final CARD:[Ljava/lang/String;

.field static final CLOCK:I = 0x3

.field static final GAUGE:I = 0x2

.field static final ID:[Ljava/lang/String;

.field private static final KEY:Ljava/lang/String; = "col_widgets"

.field static final MAP:I = 0x1

.field static final MUSIC:I = 0x0

.field static final NAME:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "KmColumns"

.field private static final TALL:F = 589.0f

.field private static final TOP:F = 66.0f

.field private static final USUAL:Ljava/lang/String; = "music,map|gauge,clock|ctl1,ctl2"

.field private static final built:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static fresh:Z

.field private static nodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static now:[Lcom/gen5w/launcher/render/Columns$Column;

.field private static whole:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 29
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "music"

    aput-object v1, v0, v4

    const-string v1, "map"

    aput-object v1, v0, v3

    const-string v1, "gauge"

    aput-object v1, v0, v5

    const-string v1, "clock"

    aput-object v1, v0, v6

    const-string v1, "ctl1"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "ctl2"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    .line 30
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\uc74c\uc545"

    aput-object v1, v0, v4

    const-string v1, "\uc9c0\ub3c4"

    aput-object v1, v0, v3

    const-string v1, "\uc18d\ub3c4 \u00b7 RPM"

    aput-object v1, v0, v5

    const-string v1, "\uc544\ub0a0\ub85c\uadf8 \uc2dc\uacc4"

    aput-object v1, v0, v6

    const-string v1, "\ucc28\ub7c9 \uc81c\uc5b4 1"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "\ucc28\ub7c9 \uc81c\uc5b4 2"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->NAME:[Ljava/lang/String;

    .line 35
    sput-boolean v3, Lcom/gen5w/launcher/render/Columns;->fresh:Z

    .line 82
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "media_card"

    aput-object v1, v0, v4

    const-string v1, "map_card"

    aput-object v1, v0, v3

    const-string v1, "speed_card"

    aput-object v1, v0, v5

    const-string v1, "clock_card"

    aput-object v1, v0, v6

    const-string v1, "controls_card"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "controls2_card"

    aput-object v2, v0, v1

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->CARD:[Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .registers 1

    .prologue
    .line 25
    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->turned(Landroid/content/Context;)V

    return-void
.end method

.method static all()[Lcom/gen5w/launcher/render/Columns$Column;
    .registers 1

    .prologue
    .line 206
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    return-object v0
.end method

.method public static arrange(Landroid/view/View;)V
    .registers 4

    .prologue
    .line 135
    :try_start_0
    invoke-static {}, Lcom/gen5w/launcher/render/Columns;->restore()V

    .line 136
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 137
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/Columns;->holder(Landroid/view/View;I)Landroid/view/ViewGroup;

    move-result-object v0

    .line 138
    if-eqz v0, :cond_10

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->put(Landroid/view/ViewGroup;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_10} :catch_11

    .line 142
    :cond_10
    :goto_10
    return-void

    .line 139
    :catch_11
    move-exception v0

    .line 140
    const-string v1, "KmColumns"

    const-string v2, "arrange"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_10
.end method

.method static at(F)Lcom/gen5w/launcher/render/Columns$Column;
    .registers 7

    .prologue
    .line 236
    sget-object v2, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 237
    if-eqz v2, :cond_27

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    if-ge v1, v3, :cond_27

    aget-object v0, v2, v1

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->getLeft()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, p0, v4

    if-ltz v4, :cond_23

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->getLeft()I

    move-result v4

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    cmpg-float v4, p0, v4

    if-gez v4, :cond_23

    .line 238
    :goto_22
    return-object v0

    .line 237
    :cond_23
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    .line 238
    :cond_27
    const/4 v0, 0x0

    goto :goto_22
.end method

.method private static holder(Landroid/view/View;I)Landroid/view/ViewGroup;
    .registers 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 145
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_9

    const/4 v0, 0x6

    if-le p1, v0, :cond_b

    :cond_9
    move-object p0, v2

    .line 152
    :cond_a
    :goto_a
    return-object p0

    .line 146
    :cond_b
    check-cast p0, Landroid/view/ViewGroup;

    move v0, v1

    .line 147
    :goto_e
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_21

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/gen5w/launcher/render/ObdPage;

    if-nez v3, :cond_a

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 148
    :cond_1f
    add-int/lit8 v1, v1, 0x1

    :cond_21
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_35

    .line 149
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int/lit8 v3, p1, 0x1

    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/Columns;->holder(Landroid/view/View;I)Landroid/view/ViewGroup;

    move-result-object v0

    .line 150
    if-eqz v0, :cond_1f

    move-object p0, v0

    goto :goto_a

    :cond_35
    move-object p0, v2

    .line 152
    goto :goto_a
.end method

.method static holds(Landroid/view/View;)Z
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 218
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 219
    :goto_5
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_22

    .line 220
    instance-of v1, v0, Lcom/gen5w/launcher/render/Columns$Column;

    if-eqz v1, :cond_19

    check-cast v0, Lcom/gen5w/launcher/render/Columns$Column;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Columns$Column;->card()Landroid/view/View;

    move-result-object v0

    if-ne v0, p0, :cond_17

    const/4 v0, 0x1

    .line 224
    :goto_16
    return v0

    :cond_17
    move v0, v2

    .line 220
    goto :goto_16

    :cond_19
    move-object v1, v0

    .line 221
    check-cast v1, Landroid/view/View;

    .line 222
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object p0, v1

    goto :goto_5

    :cond_22
    move v0, v2

    .line 224
    goto :goto_16
.end method

.method static of(Ljava/lang/String;)I
    .registers 3

    .prologue
    .line 42
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_14

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 43
    :goto_10
    return v0

    .line 42
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 43
    :cond_14
    const/4 v0, -0x1

    goto :goto_10
.end method

.method static parse(Ljava/lang/String;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .prologue
    const/4 v10, 0x3

    const/4 v3, 0x0

    .line 48
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    if-nez p0, :cond_42

    new-array v0, v3, [Ljava/lang/String;

    :goto_b
    move v4, v3

    .line 50
    :goto_c
    if-ge v4, v10, :cond_50

    array-length v2, v0

    if-ne v2, v10, :cond_50

    .line 51
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 52
    aget-object v2, v0, v4

    const-string v6, ","

    invoke-virtual {v2, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v2, v3

    :goto_20
    if-ge v2, v7, :cond_4a

    aget-object v8, v6, v2

    .line 53
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/gen5w/launcher/render/Columns;->of(Ljava/lang/String;)I

    move-result v8

    .line 54
    if-ltz v8, :cond_3f

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3f

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    .line 49
    :cond_42
    const-string v0, "\\|"

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 56
    :cond_4a
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 59
    :cond_50
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v10, :cond_5f

    move-object v0, v1

    :goto_57
    return-object v0

    .line 57
    :cond_58
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_c

    .line 59
    :cond_5f
    const-string v0, "music,map|gauge,clock|ctl1,ctl2"

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_57
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 39
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static prepare(Landroid/content/Context;Ljava/lang/Object;)V
    .registers 12

    .prologue
    const/4 v3, 0x0

    .line 94
    :try_start_1
    invoke-static {}, Lcom/gen5w/launcher/render/Columns;->restore()V

    .line 95
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 96
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "root"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 97
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "children"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 98
    sget-object v1, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    array-length v1, v1

    new-array v6, v1, [Ljava/lang/Object;

    .line 99
    const/4 v5, -0x1

    move v2, v3

    .line 100
    :goto_2e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_6b

    .line 101
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v4, "id"

    invoke-virtual {v1, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    move v4, v3

    move v1, v5

    .line 102
    :goto_4c
    sget-object v5, Lcom/gen5w/launcher/render/Columns;->CARD:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_67

    sget-object v5, Lcom/gen5w/launcher/render/Columns;->CARD:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_64

    .line 103
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v6, v4

    .line 104
    if-gez v1, :cond_64

    move v1, v2

    .line 102
    :cond_64
    add-int/lit8 v4, v4, 0x1

    goto :goto_4c

    .line 100
    :cond_67
    add-int/lit8 v2, v2, 0x1

    move v5, v1

    goto :goto_2e

    .line 107
    :cond_6b
    array-length v2, v6

    move v1, v3

    :goto_6d
    if-ge v1, v2, :cond_77

    aget-object v4, v6, v1

    if-nez v4, :cond_74

    .line 122
    :goto_73
    return-void

    .line 107
    :cond_74
    add-int/lit8 v1, v1, 0x1

    goto :goto_6d

    .line 108
    :cond_77
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 109
    array-length v2, v6

    move v1, v3

    :goto_83
    if-ge v1, v2, :cond_8d

    aget-object v8, v6, v1

    invoke-interface {v7, v8}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_83

    .line 110
    :cond_8d
    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_95
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_a5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_95

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget-object v9, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_be
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_be} :catch_bf

    goto :goto_a5

    .line 117
    :catch_bf
    move-exception v0

    .line 118
    const-string v1, "KmColumns"

    const-string v2, "prepare"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    invoke-static {}, Lcom/gen5w/launcher/render/Columns;->restore()V

    .line 120
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    goto :goto_73

    .line 111
    :cond_d0
    :try_start_d0
    sget-object v1, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e7

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e7
    move v2, v3

    .line 112
    :goto_e8
    sget-object v1, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_107

    add-int v3, v5, v2

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    aget-object v1, v6, v1

    invoke-interface {v7, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_e8

    .line 113
    :cond_107
    sput-object v4, Lcom/gen5w/launcher/render/Columns;->whole:Ljava/util/List;

    .line 114
    sput-object v0, Lcom/gen5w/launcher/render/Columns;->nodes:Ljava/util/List;

    .line 115
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 116
    invoke-interface {v0, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_111
    .catch Ljava/lang/Throwable; {:try_start_d0 .. :try_end_111} :catch_bf

    goto/16 :goto_73
.end method

.method private static put(Landroid/view/ViewGroup;)V
    .registers 16

    .prologue
    .line 156
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 157
    const/4 v2, -0x1

    .line 158
    const/high16 v1, 0x3f800000    # 1.0f

    .line 159
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_28

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/gen5w/launcher/render/ObdPage;

    if-eqz v3, :cond_25

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v1, v1

    const/high16 v3, 0x44f00000    # 1920.0f

    div-float/2addr v1, v3

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    .line 160
    :cond_28
    const/4 v0, 0x0

    :goto_29
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v0, v3, :cond_3b

    .line 161
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 162
    instance-of v4, v3, Lcom/gen5w/launcher/render/FrontPage;

    if-nez v4, :cond_3b

    instance-of v4, v3, Lcom/gen5w/launcher/render/ObdPage;

    if-eqz v4, :cond_7c

    .line 168
    :cond_3b
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_a0

    .line 169
    :cond_4f
    const-string v0, "KmColumns"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " cards, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/gen5w/launcher/render/Columns;->built:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " wanted"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    :goto_7b
    return-void

    .line 163
    :cond_7c
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 164
    if-eqz v4, :cond_96

    iget v6, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v6, v6

    const/high16 v7, 0x43960000    # 300.0f

    mul-float/2addr v7, v1

    cmpg-float v6, v6, v7

    if-ltz v6, :cond_96

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    int-to-float v4, v4

    const/high16 v6, 0x43960000    # 300.0f

    mul-float/2addr v6, v1

    cmpg-float v4, v4, v6

    if-gez v4, :cond_99

    .line 160
    :cond_96
    :goto_96
    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    .line 165
    :cond_99
    if-gez v2, :cond_9c

    move v2, v0

    .line 166
    :cond_9c
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_96

    .line 172
    :cond_a0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 173
    const/4 v0, 0x0

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v0, v0

    const v1, 0x441b8000    # 622.0f

    div-float v7, v0, v1

    .line 174
    invoke-static {v6}, Lcom/gen5w/launcher/render/Columns;->read(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    .line 175
    invoke-static {v6}, Lcom/gen5w/launcher/render/Columns;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "col_at"

    const-string v3, ""

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    .line 176
    const/4 v0, 0x3

    new-array v10, v0, [Lcom/gen5w/launcher/render/Columns$Column;

    .line 177
    const/4 v1, 0x0

    .line 178
    const/4 v0, 0x0

    move v4, v0

    :goto_d3
    const/4 v0, 0x3

    if-ge v4, v0, :cond_1c1

    .line 179
    new-instance v0, Lcom/gen5w/launcher/render/Columns$Column;

    invoke-direct {v0, v6, v4, v7}, Lcom/gen5w/launcher/render/Columns$Column;-><init>(Landroid/content/Context;IF)V

    aput-object v0, v10, v4

    .line 180
    aget-object v0, v10, v4

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v11, 0x441b8000    # 622.0f

    mul-float/2addr v11, v7

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const v12, 0x44184000    # 609.0f

    mul-float/2addr v12, v7

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-direct {v3, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->place:Landroid/widget/FrameLayout$LayoutParams;
    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/Columns$Column;->access$002(Lcom/gen5w/launcher/render/Columns$Column;Landroid/widget/FrameLayout$LayoutParams;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    .line 181
    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v11, 0x441f0000    # 636.0f

    int-to-float v12, v4

    mul-float/2addr v11, v12

    add-float/2addr v3, v11

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 182
    const/high16 v3, 0x426c0000    # 59.0f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 183
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_11a
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_183

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 184
    add-int/lit8 v3, v1, 0x1

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 185
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 186
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v13, 0x441b8000    # 622.0f

    mul-float/2addr v13, v7

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    const v14, 0x44158000    # 598.0f

    mul-float/2addr v14, v7

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    invoke-direct {v1, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 187
    const/high16 v13, 0x40800000    # 4.0f

    mul-float/2addr v13, v7

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    iput v13, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 188
    aget-object v13, v10, v4

    invoke-virtual {v13, v0, v1}, Lcom/gen5w/launcher/render/Columns$Column;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    aget-object v0, v10, v4

    iget-object v0, v0, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    array-length v0, v9

    if-ge v4, v0, :cond_181

    aget-object v0, v9, v4

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    aget-object v1, v1, v12

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_181

    aget-object v0, v10, v4

    aget-object v1, v10, v4

    iget-object v1, v1, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->at:I
    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/Columns$Column;->access$102(Lcom/gen5w/launcher/render/Columns$Column;I)I

    :cond_181
    move v1, v3

    .line 191
    goto :goto_11a

    .line 193
    :cond_183
    sget-boolean v0, Lcom/gen5w/launcher/render/Columns;->fresh:Z

    if-eqz v0, :cond_1b7

    aget-object v0, v10, v4

    iget-object v0, v0, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b7

    aget-object v0, v10, v4

    iget-object v0, v0, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b7

    aget-object v0, v10, v4

    aget-object v3, v10, v4

    iget-object v3, v3, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    const/4 v11, 0x3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    # setter for: Lcom/gen5w/launcher/render/Columns$Column;->at:I
    invoke-static {v0, v3}, Lcom/gen5w/launcher/render/Columns$Column;->access$102(Lcom/gen5w/launcher/render/Columns$Column;I)I

    .line 194
    :cond_1b7
    aget-object v0, v10, v4

    # invokes: Lcom/gen5w/launcher/render/Columns$Column;->stand()V
    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns$Column;->access$200(Lcom/gen5w/launcher/render/Columns$Column;)V

    .line 178
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto/16 :goto_d3

    .line 196
    :cond_1c1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/Columns;->fresh:Z

    .line 197
    const/4 v0, 0x0

    :goto_1c5
    const/4 v1, 0x3

    if-ge v0, v1, :cond_1d8

    aget-object v1, v10, v0

    add-int v3, v2, v0

    aget-object v4, v10, v0

    # getter for: Lcom/gen5w/launcher/render/Columns$Column;->place:Landroid/widget/FrameLayout$LayoutParams;
    invoke-static {v4}, Lcom/gen5w/launcher/render/Columns$Column;->access$000(Lcom/gen5w/launcher/render/Columns$Column;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p0, v1, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1c5

    .line 198
    :cond_1d8
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1dc
    :goto_1dc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, p0, :cond_1dc

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1dc

    .line 199
    :cond_1f4
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 200
    sput-object v10, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 201
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->visible(I)Z

    move-result v0

    if-nez v0, :cond_206

    const/4 v0, 0x1

    :goto_202
    sput-boolean v0, Lcom/gen5w/launcher/render/AnalogClock;->showing:Z

    goto/16 :goto_7b

    :cond_206
    const/4 v0, 0x0

    goto :goto_202
.end method

.method static read(Landroid/content/Context;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .prologue
    .line 64
    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "col_widgets"

    const-string v2, "music,map|gauge,clock|ctl1,ctl2"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static restore()V
    .registers 2

    .prologue
    .line 125
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->nodes:Ljava/util/List;

    if-eqz v0, :cond_10

    .line 126
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->nodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 127
    sget-object v0, Lcom/gen5w/launcher/render/Columns;->nodes:Ljava/util/List;

    sget-object v1, Lcom/gen5w/launcher/render/Columns;->whole:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 129
    :cond_10
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->whole:Ljava/util/List;

    sput-object v0, Lcom/gen5w/launcher/render/Columns;->nodes:Ljava/util/List;

    .line 130
    return-void
.end method

.method static save(Landroid/content/Context;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .prologue
    .line 76
    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "col_widgets"

    invoke-static {p1}, Lcom/gen5w/launcher/render/Columns;->write(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "col_at"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 77
    return-void
.end method

.method static turn(II)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 229
    sget-object v1, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 230
    if-nez v1, :cond_6

    .line 232
    :goto_5
    return v0

    .line 231
    :cond_6
    array-length v2, v1

    :goto_7
    if-ge v0, v2, :cond_2d

    aget-object v3, v1, v0

    iget-object v4, v3, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2a

    invoke-virtual {v3}, Lcom/gen5w/launcher/render/Columns$Column;->shown()I

    move-result v4

    if-ne v4, p1, :cond_2a

    iget-object v4, v3, Lcom/gen5w/launcher/render/Columns$Column;->ids:Ljava/util/List;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/gen5w/launcher/render/Columns$Column;->go(I)V

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 232
    :cond_2d
    const/4 v0, 0x1

    goto :goto_5
.end method

.method private static turned(Landroid/content/Context;)V
    .registers 9

    .prologue
    const/4 v1, 0x0

    .line 242
    sget-object v3, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 243
    if-nez v3, :cond_6

    .line 249
    :goto_5
    return-void

    .line 244
    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 245
    array-length v5, v3

    move v2, v1

    :goto_d
    if-ge v2, v5, :cond_2f

    aget-object v6, v3, v2

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_2c

    const-string v0, ","

    :goto_19
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v7, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    invoke-virtual {v6}, Lcom/gen5w/launcher/render/Columns$Column;->shown()I

    move-result v6

    aget-object v6, v7, v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_d

    :cond_2c
    const-string v0, ""

    goto :goto_19

    .line 246
    :cond_2f
    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "col_at"

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 247
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->visible(I)Z

    move-result v0

    if-nez v0, :cond_52

    const/4 v0, 0x1

    :goto_4c
    sput-boolean v0, Lcom/gen5w/launcher/render/AnalogClock;->showing:Z

    .line 248
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->turned()V

    goto :goto_5

    :cond_52
    move v0, v1

    .line 247
    goto :goto_4c
.end method

.method static usual()Ljava/util/List;
    .registers 1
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
    .line 62
    const-string v0, "music,map|gauge,clock|ctl1,ctl2"

    invoke-static {v0}, Lcom/gen5w/launcher/render/Columns;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static visible(I)Z
    .registers 7

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 210
    sget-object v3, Lcom/gen5w/launcher/render/Columns;->now:[Lcom/gen5w/launcher/render/Columns$Column;

    .line 211
    if-nez v3, :cond_7

    .line 213
    :cond_6
    :goto_6
    return v0

    .line 212
    :cond_7
    array-length v4, v3

    move v2, v1

    :goto_9
    if-ge v2, v4, :cond_16

    aget-object v5, v3, v2

    invoke-virtual {v5}, Lcom/gen5w/launcher/render/Columns$Column;->shown()I

    move-result v5

    if-eq v5, p0, :cond_6

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_16
    move v0, v1

    .line 213
    goto :goto_6
.end method

.method static write(Ljava/util/List;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 67
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move v1, v2

    .line 68
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_4b

    .line 69
    if-lez v1, :cond_14

    const/16 v0, 0x7c

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_14
    move v3, v2

    .line 70
    :goto_15
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v3, v0, :cond_47

    if-lez v3, :cond_44

    const-string v0, ","

    :goto_25
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/gen5w/launcher/render/Columns;->ID:[Ljava/lang/String;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v6, v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_15

    :cond_44
    const-string v0, ""

    goto :goto_25

    .line 68
    :cond_47
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_7

    .line 72
    :cond_4b
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
