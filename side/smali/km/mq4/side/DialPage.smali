.class final Lkm/mq4/side/DialPage;
.super Lkm/mq4/side/Deck;
.source "DialPage.java"

# interfaces
.implements Lkm/mq4/side/CarFeed$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/DialPage$Clock;,
        Lkm/mq4/side/DialPage$Gauge;
    }
.end annotation


# static fields
.field static final CLOCK:I

.field private static final KIND:[I

.field private static last:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lkm/mq4/side/DialPage;",
            ">;"
        }
    .end annotation
.end field

.field private static phase:Ljava/lang/String;


# instance fields
.field private on:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 31
    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_12

    sput-object v0, Lkm/mq4/side/DialPage;->KIND:[I

    .line 32
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lkm/mq4/side/DialPage;->last:Ljava/lang/ref/WeakReference;

    return-void

    .line 31
    nop

    :array_12
    .array-data 4
        -0x1
        0x2
        0x0
        0x1
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v1, 0x1

    const/4 v4, 0x0

    .line 37
    invoke-direct {p0, p1, v4}, Lkm/mq4/side/Deck;-><init>(Landroid/content/Context;Z)V

    .line 38
    new-instance v0, Lkm/mq4/side/DialPage$Clock;

    invoke-direct {v0, p1}, Lkm/mq4/side/DialPage$Clock;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lkm/mq4/side/DialPage;->addView(Landroid/view/View;)V

    move v0, v1

    .line 39
    :goto_e
    sget-object v2, Lkm/mq4/side/DialPage;->KIND:[I

    array-length v2, v2

    if-ge v0, v2, :cond_22

    new-instance v2, Lkm/mq4/side/DialPage$Gauge;

    sget-object v3, Lkm/mq4/side/DialPage;->KIND:[I

    aget v3, v3, v0

    invoke-direct {v2, p1, v3}, Lkm/mq4/side/DialPage$Gauge;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0, v2}, Lkm/mq4/side/DialPage;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    .line 40
    :cond_22
    invoke-direct {p0}, Lkm/mq4/side/DialPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "dial"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0, v4}, Lkm/mq4/side/DialPage;->go(IZ)V

    .line 41
    new-instance v0, Lkm/mq4/side/DialPage$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/DialPage$1;-><init>(Lkm/mq4/side/DialPage;)V

    invoke-virtual {p0, v0}, Lkm/mq4/side/DialPage;->listen(Lkm/mq4/side/Deck$Listener;)V

    .line 49
    return-void
.end method

.method static synthetic access$000(Lkm/mq4/side/DialPage;)Landroid/content/SharedPreferences;
    .registers 2

    .prologue
    .line 29
    invoke-direct {p0}, Lkm/mq4/side/DialPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Lkm/mq4/side/DialPage;)V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Lkm/mq4/side/DialPage;->want()V

    return-void
.end method

.method static picture(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 99
    .line 101
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "km/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1b} :catch_26
    .catchall {:try_start_1 .. :try_end_1b} :catchall_4c

    move-result-object v2

    .line 102
    :try_start_1c
    invoke-static {v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_1c .. :try_end_1f} :catch_5b
    .catchall {:try_start_1c .. :try_end_1f} :catchall_58

    move-result-object v0

    .line 107
    if-eqz v2, :cond_25

    :try_start_22
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_25} :catch_54

    .line 105
    :cond_25
    :goto_25
    return-object v0

    .line 103
    :catch_26
    move-exception v1

    move-object v2, v0

    .line 104
    :goto_28
    :try_start_28
    const-string v3, "KmSide"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ": "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catchall {:try_start_28 .. :try_end_44} :catchall_58

    .line 107
    if-eqz v2, :cond_25

    :try_start_46
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_49
    .catch Ljava/lang/Throwable; {:try_start_46 .. :try_end_49} :catch_4a

    goto :goto_25

    :catch_4a
    move-exception v1

    goto :goto_25

    :catchall_4c
    move-exception v1

    move-object v2, v0

    :goto_4e
    if-eqz v2, :cond_53

    :try_start_50
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_53
    .catch Ljava/lang/Throwable; {:try_start_50 .. :try_end_53} :catch_56

    .line 108
    :cond_53
    :goto_53
    throw v1

    .line 107
    :catch_54
    move-exception v1

    goto :goto_25

    :catch_56
    move-exception v0

    goto :goto_53

    :catchall_58
    move-exception v0

    move-object v1, v0

    goto :goto_4e

    .line 103
    :catch_5b
    move-exception v1

    goto :goto_28
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 52
    invoke-virtual {p0}, Lkm/mq4/side/DialPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_side"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static redraw()V
    .registers 2

    .prologue
    .line 92
    sget-object v0, Lkm/mq4/side/DialPage;->last:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkm/mq4/side/DialPage;

    .line 93
    if-nez v0, :cond_b

    .line 96
    :cond_a
    :goto_a
    return-void

    .line 94
    :cond_b
    invoke-virtual {v0}, Lkm/mq4/side/DialPage;->page()I

    move-result v1

    invoke-virtual {v0, v1}, Lkm/mq4/side/DialPage;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 95
    instance-of v0, v1, Lkm/mq4/side/DialPage$Gauge;

    if-eqz v0, :cond_a

    move-object v0, v1

    check-cast v0, Lkm/mq4/side/DialPage$Gauge;

    invoke-virtual {v0}, Lkm/mq4/side/DialPage$Gauge;->fresh()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V

    goto :goto_a
.end method

.method private want()V
    .registers 3

    .prologue
    .line 62
    iget-boolean v0, p0, Lkm/mq4/side/DialPage;->on:Z

    if-eqz v0, :cond_18

    invoke-virtual {p0}, Lkm/mq4/side/DialPage;->page()I

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lkm/mq4/side/DialPage;->KIND:[I

    invoke-virtual {p0}, Lkm/mq4/side/DialPage;->page()I

    move-result v1

    aget v0, v0, v1

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    :goto_15
    sput-boolean v0, Lkm/mq4/side/CarFeed;->wantRpm:Z

    .line 63
    return-void

    .line 62
    :cond_18
    const/4 v0, 0x0

    goto :goto_15
.end method


# virtual methods
.method active(Z)V
    .registers 2

    .prologue
    .line 56
    invoke-super {p0, p1}, Lkm/mq4/side/Deck;->active(Z)V

    .line 57
    iput-boolean p1, p0, Lkm/mq4/side/DialPage;->on:Z

    .line 58
    invoke-direct {p0}, Lkm/mq4/side/DialPage;->want()V

    .line 59
    return-void
.end method

.method public changed()V
    .registers 4

    .prologue
    .line 82
    const-string v0, "car.phase"

    invoke-static {v0}, Lkm/mq4/side/CarFeed;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 83
    const-string v1, "_0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_16

    const-string v1, "_1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_16
    sget-object v1, Lkm/mq4/side/DialPage;->phase:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 84
    sput-object v0, Lkm/mq4/side/DialPage;->phase:Ljava/lang/String;

    .line 85
    const-string v1, "_0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v0, 0x0

    :goto_29
    invoke-virtual {p0}, Lkm/mq4/side/DialPage;->isShown()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lkm/mq4/side/DialPage;->go(IZ)V

    .line 87
    :cond_30
    invoke-static {}, Lkm/mq4/side/DialPage;->redraw()V

    .line 88
    return-void

    .line 85
    :cond_34
    invoke-direct {p0}, Lkm/mq4/side/DialPage;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "gauge"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_29
.end method

.method gauge()Z
    .registers 2

    .prologue
    .line 66
    invoke-virtual {p0}, Lkm/mq4/side/DialPage;->page()I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 70
    invoke-super {p0}, Lkm/mq4/side/Deck;->onAttachedToWindow()V

    .line 71
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lkm/mq4/side/DialPage;->last:Ljava/lang/ref/WeakReference;

    .line 72
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lkm/mq4/side/CarFeed;->listen(Lkm/mq4/side/CarFeed$Listener;Z)V

    .line 73
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    const/4 v0, 0x0

    .line 76
    invoke-static {p0, v0}, Lkm/mq4/side/CarFeed;->listen(Lkm/mq4/side/CarFeed$Listener;Z)V

    .line 77
    sput-boolean v0, Lkm/mq4/side/CarFeed;->wantRpm:Z

    .line 78
    invoke-super {p0}, Lkm/mq4/side/Deck;->onDetachedFromWindow()V

    .line 79
    return-void
.end method
