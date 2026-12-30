.class final Lkm/mq4/side/MapCard;
.super Landroid/widget/FrameLayout;
.source "MapCard.java"

# interfaces
.implements Lkm/mq4/side/Deck$Page;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/MapCard$Cover;
    }
.end annotation


# static fields
.field private static final DESC:Ljava/lang/String; = "com.mnsoft.navi.IInterfaceService"

.field private static final KEY:Ljava/lang/String; = "music_page"

.field private static final MAIN:Landroid/os/Handler;

.field private static final RAD:F = 20.0f

.field private static final TAG:Ljava/lang/String; = "KmMap"

.field private static final VERSION:I = 0x1

.field private static final WAIT:J = 0x1770L

.field private static final WAY:[Ljava/lang/String;

.field private static worker:Landroid/os/Handler;


# instance fields
.field private active:Z

.field private final again:Ljava/lang/Runnable;

.field private attached:Z

.field private bound:Z

.field private final box:Landroid/graphics/RectF;

.field private final check:Ljava/lang/Runnable;

.field private final cover:Lkm/mq4/side/MapCard$Cover;

.field private final edge:Landroid/graphics/Paint;

.field private flat:Z

.field private frames:I

.field private handedAt:J

.field private final later:Ljava/lang/Runnable;

.field private left:I

.field private final link:Landroid/content/ServiceConnection;

.field private live:Z

.field private lookedAt:J

.field private volatile navi:Landroid/os/IBinder;

.field private own:Lkm/mq4/side/FlatMap;

.field private final round:Landroid/graphics/Path;

.field private rounds:I

.field private surface:Landroid/view/Surface;

.field private view:Landroid/view/TextureView;

.field private wanted:Z

.field private way:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 39
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\ud648 \ud654\uba74 \ubc29\uc2dd"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\ubd84\ud560 \ud654\uba74 \ubc29\uc2dd"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\ubd84\ud560 \ud654\uba74 \ubc29\uc2dd 2"

    aput-object v2, v0, v1

    sput-object v0, Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;

    .line 45
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v4, -0x1

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 62
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 48
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->round:Landroid/graphics/Path;

    .line 49
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->box:Landroid/graphics/RectF;

    .line 50
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->edge:Landroid/graphics/Paint;

    .line 95
    new-instance v0, Lkm/mq4/side/MapCard$1;

    invoke-direct {v0, p0}, Lkm/mq4/side/MapCard$1;-><init>(Lkm/mq4/side/MapCard;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    .line 160
    new-instance v0, Lkm/mq4/side/MapCard$4;

    invoke-direct {v0, p0}, Lkm/mq4/side/MapCard$4;-><init>(Lkm/mq4/side/MapCard;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->link:Landroid/content/ServiceConnection;

    .line 217
    new-instance v0, Lkm/mq4/side/MapCard$5;

    invoke-direct {v0, p0}, Lkm/mq4/side/MapCard$5;-><init>(Lkm/mq4/side/MapCard;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->again:Ljava/lang/Runnable;

    .line 370
    new-instance v0, Lkm/mq4/side/MapCard$11;

    invoke-direct {v0, p0}, Lkm/mq4/side/MapCard$11;-><init>(Lkm/mq4/side/MapCard;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    .line 63
    iget-object v0, p0, Lkm/mq4/side/MapCard;->edge:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 64
    iget-object v0, p0, Lkm/mq4/side/MapCard;->edge:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 65
    new-instance v0, Lkm/mq4/side/MapCard$Cover;

    invoke-direct {v0, p1}, Lkm/mq4/side/MapCard$Cover;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    .line 66
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lkm/mq4/side/MapCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "map_kind"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_a4

    move v0, v1

    :goto_63
    iput-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    .line 68
    sget-object v0, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    if-nez v0, :cond_7e

    .line 69
    new-instance v0, Landroid/os/HandlerThread;

    const-string v3, "km-map"

    invoke-direct {v0, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 71
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v3, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    .line 73
    :cond_7e
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 74
    const-string v3, "map_version"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_a3

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "map_version"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_way"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_bad"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    :cond_a3
    return-void

    :cond_a4
    move v0, v2

    .line 67
    goto :goto_63
.end method

.method static synthetic access$000(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->sync()V

    return-void
.end method

.method static synthetic access$100(Lkm/mq4/side/MapCard;)Landroid/content/ServiceConnection;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lkm/mq4/side/MapCard;->link:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method static synthetic access$1000()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 37
    sget-object v0, Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1100(Lkm/mq4/side/MapCard;)I
    .registers 2

    .prologue
    .line 37
    iget v0, p0, Lkm/mq4/side/MapCard;->way:I

    return v0
.end method

.method static synthetic access$1200(Lkm/mq4/side/MapCard;)Landroid/content/SharedPreferences;
    .registers 2

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1300(Lkm/mq4/side/MapCard;)Z
    .registers 2

    .prologue
    .line 37
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->live:Z

    return v0
.end method

.method static synthetic access$1302(Lkm/mq4/side/MapCard;Z)Z
    .registers 2

    .prologue
    .line 37
    iput-boolean p1, p0, Lkm/mq4/side/MapCard;->live:Z

    return p1
.end method

.method static synthetic access$1400(Lkm/mq4/side/MapCard;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1500(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->drop()V

    return-void
.end method

.method static synthetic access$1600(Lkm/mq4/side/MapCard;)Z
    .registers 2

    .prologue
    .line 37
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    return v0
.end method

.method static synthetic access$1700(Lkm/mq4/side/MapCard;)Lkm/mq4/side/MapCard$Cover;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    return-object v0
.end method

.method static synthetic access$1800(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->next()V

    return-void
.end method

.method static synthetic access$1900(Lkm/mq4/side/MapCard;)I
    .registers 2

    .prologue
    .line 37
    iget v0, p0, Lkm/mq4/side/MapCard;->left:I

    return v0
.end method

.method static synthetic access$1902(Lkm/mq4/side/MapCard;I)I
    .registers 2

    .prologue
    .line 37
    iput p1, p0, Lkm/mq4/side/MapCard;->left:I

    return p1
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 37
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2000(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->step()V

    return-void
.end method

.method static synthetic access$2100(Lkm/mq4/side/MapCard;Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .prologue
    .line 37
    invoke-direct {p0, p1, p2, p3}, Lkm/mq4/side/MapCard;->hand(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method static synthetic access$2200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 37
    sget-object v0, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2300(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->frame()V

    return-void
.end method

.method static synthetic access$2400(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 37
    invoke-direct {p0, p1, p2}, Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->look()V

    return-void
.end method

.method static synthetic access$2600(Lkm/mq4/side/MapCard;)I
    .registers 2

    .prologue
    .line 37
    iget v0, p0, Lkm/mq4/side/MapCard;->frames:I

    return v0
.end method

.method static synthetic access$300(Lkm/mq4/side/MapCard;Z)V
    .registers 2

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lkm/mq4/side/MapCard;->kind(Z)V

    return-void
.end method

.method static synthetic access$400(Lkm/mq4/side/MapCard;)Landroid/os/IBinder;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    return-object v0
.end method

.method static synthetic access$402(Lkm/mq4/side/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 2

    .prologue
    .line 37
    iput-object p1, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    return-object p1
.end method

.method static synthetic access$500(Lkm/mq4/side/MapCard;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lkm/mq4/side/MapCard;)Z
    .registers 2

    .prologue
    .line 37
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->active:Z

    return v0
.end method

.method static synthetic access$700(Lkm/mq4/side/MapCard;)Landroid/view/TextureView;
    .registers 2

    .prologue
    .line 37
    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    return-object v0
.end method

.method static synthetic access$800(Lkm/mq4/side/MapCard;)V
    .registers 1

    .prologue
    .line 37
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->surfaceView()V

    return-void
.end method

.method static synthetic access$900(Lkm/mq4/side/MapCard;)J
    .registers 3

    .prologue
    .line 37
    iget-wide v0, p0, Lkm/mq4/side/MapCard;->handedAt:J

    return-wide v0
.end method

.method private begin()V
    .registers 6

    .prologue
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lkm/mq4/side/KmStock;->card(Landroid/view/View;Z)V

    const/4 v4, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 185
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-eqz v0, :cond_2b

    .line 186
    iget-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    if-nez v0, :cond_1e

    new-instance v0, Lkm/mq4/side/FlatMap;

    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lkm/mq4/side/FlatMap;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3, v1}, Lkm/mq4/side/MapCard;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 187
    :cond_1e
    iget-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    invoke-virtual {v0, v4}, Lkm/mq4/side/FlatMap;->run(Z)V

    .line 188
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lkm/mq4/side/MapCard$Cover;->setVisibility(I)V

    .line 215
    :cond_2a
    :goto_2a
    return-void

    .line 191
    :cond_2b
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 192
    # KM: the split screen's map when names are wanted and the navigation draws it
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lkm/mq4/side/KmNames;->way(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lkm/mq4/side/MapCard;->way:I

    .line 193
    sget-object v1, Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Lkm/mq4/side/MapCard;->left:I

    .line 194
    iput v3, p0, Lkm/mq4/side/MapCard;->rounds:I

    .line 195
    :goto_3e
    iget v1, p0, Lkm/mq4/side/MapCard;->left:I

    if-lez v1, :cond_53

    const-string v1, "map_bad"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    shl-int v2, v4, v2

    and-int/2addr v1, v2

    if-eqz v1, :cond_53

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->step()V

    goto :goto_3e

    .line 196
    :cond_53
    iget v0, p0, Lkm/mq4/side/MapCard;->left:I

    if-nez v0, :cond_5d

    .line 197
    const-string v0, "\uc774 \ucc28\uc5d0\uc11c\ub294 \uc9c0\ub3c4\ub97c \uac00\uc838\uc62c \uc218 \uc5c6\uc5b4\uc694"

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->fail(Ljava/lang/String;)V

    goto :goto_2a

    .line 200
    :cond_5d
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    const-string v1, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lkm/mq4/side/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_6e

    .line 202
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->surfaceView()V

    goto :goto_2a

    .line 205
    :cond_6e
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->bound:Z

    if-nez v0, :cond_2a

    .line 207
    :try_start_72
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.mnsoft.navi"

    const-string v3, "com.mnsoft.navi.InterfaceService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 208
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lkm/mq4/side/MapCard;->link:Landroid/content/ServiceConnection;

    const/4 v3, 0x5

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lkm/mq4/side/MapCard;->bound:Z

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bind "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lkm/mq4/side/MapCard;->bound:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    .line 210
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->bound:Z

    if-nez v0, :cond_2a

    const-string v0, "\uc21c\uc815 \ub0b4\ube44\uc5d0 \uc5f0\uacb0\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694"

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->fail(Ljava/lang/String;)V
    :try_end_b6
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_b6} :catch_b8

    goto/16 :goto_2a

    .line 211
    :catch_b8
    move-exception v0

    .line 212
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bind: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    .line 213
    instance-of v0, v0, Ljava/lang/SecurityException;

    if-eqz v0, :cond_da

    const-string v0, "\uc21c\uc815 \ub0b4\ube44\uac00 \uc5f0\uacb0\uc744 \ud5c8\uc6a9\ud558\uc9c0 \uc54a\uc544\uc694"

    :goto_d5
    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->fail(Ljava/lang/String;)V

    goto/16 :goto_2a

    :cond_da
    const-string v0, "\uc21c\uc815 \ub0b4\ube44\uc5d0 \uc5f0\uacb0\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694"

    goto :goto_d5
.end method

.method private blank()Z
    .registers 11

    .prologue
    const/4 v8, 0x1

    const/4 v9, 0x0

    .line 354
    :try_start_2
    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    const/16 v1, 0x18

    const/16 v2, 0x18

    invoke-virtual {v0, v1, v2}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 355
    const/16 v1, 0x240

    new-array v1, v1, [I

    .line 356
    const/4 v2, 0x0

    const/16 v3, 0x18

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x18

    const/16 v7, 0x18

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 357
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 358
    const/16 v3, 0xff

    .line 359
    array-length v4, v1

    move v0, v9

    move v2, v9

    :goto_24
    if-ge v0, v4, :cond_43

    aget v5, v1, v0

    .line 360
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x2

    .line 361
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 362
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3f} :catch_4d

    move-result v2

    .line 359
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 364
    :cond_43
    sub-int v0, v2, v3

    const/16 v1, 0xc

    if-ge v0, v1, :cond_4b

    move v0, v8

    .line 366
    :goto_4a
    return v0

    :cond_4b
    move v0, v9

    .line 364
    goto :goto_4a

    .line 365
    :catch_4d
    move-exception v0

    move v0, v8

    .line 366
    goto :goto_4a
.end method

.method private varargs call(I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 383
    iget-object v2, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    .line 384
    if-nez v2, :cond_8

    const-string v0, "-"

    .line 399
    :goto_7
    return-object v0

    .line 385
    :cond_8
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 387
    :try_start_10
    const-string v1, "com.mnsoft.navi.IInterfaceService"

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 388
    array-length v5, p2

    move v1, v0

    :goto_17
    if-ge v1, v5, :cond_74

    aget-object v0, p2, v1

    .line 389
    instance-of v6, v0, Landroid/view/Surface;

    if-eqz v6, :cond_2d

    .line 390
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 391
    check-cast v0, Landroid/view/Surface;

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 388
    :goto_29
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17

    .line 392
    :cond_2d
    instance-of v6, v0, Ljava/lang/String;

    if-eqz v6, :cond_62

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_36} :catch_37
    .catchall {:try_start_10 .. :try_end_36} :catchall_6c

    goto :goto_29

    .line 398
    :catch_37
    move-exception v0

    .line 399
    :try_start_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_5a
    .catchall {:try_start_38 .. :try_end_5a} :catchall_6c

    move-result-object v0

    .line 401
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 402
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_7

    .line 393
    :cond_62
    :try_start_62
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeInt(I)V
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_62 .. :try_end_6b} :catch_37
    .catchall {:try_start_62 .. :try_end_6b} :catchall_6c

    goto :goto_29

    .line 401
    :catchall_6c
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 402
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 403
    throw v0

    .line 395
    :cond_74
    const/4 v0, 0x0

    :try_start_75
    invoke-interface {v2, p1, v3, v4, v0}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    if-nez v0, :cond_84

    const-string v0, "unknown"
    :try_end_7d
    .catch Ljava/lang/Throwable; {:try_start_75 .. :try_end_7d} :catch_37
    .catchall {:try_start_75 .. :try_end_7d} :catchall_6c

    .line 401
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 402
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_7

    .line 396
    :cond_84
    :try_start_84
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 397
    invoke-virtual {v4}, Landroid/os/Parcel;->dataAvail()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_9e

    invoke-virtual {v4}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    :try_end_95
    .catch Ljava/lang/Throwable; {:try_start_84 .. :try_end_95} :catch_37
    .catchall {:try_start_84 .. :try_end_95} :catchall_6c

    move-result-object v0

    .line 401
    :goto_96
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 402
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto/16 :goto_7

    .line 397
    :cond_9e
    :try_start_9e
    const-string v0, "ok"
    :try_end_a0
    .catch Ljava/lang/Throwable; {:try_start_9e .. :try_end_a0} :catch_37
    .catchall {:try_start_9e .. :try_end_a0} :catchall_6c

    goto :goto_96
.end method

.method private drop()V
    .registers 7

    .prologue
    const/4 v2, 0x0

    .line 313
    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    .line 314
    iget-object v1, p0, Lkm/mq4/side/MapCard;->surface:Landroid/view/Surface;

    .line 315
    iput-object v2, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    .line 316
    iput-object v2, p0, Lkm/mq4/side/MapCard;->surface:Landroid/view/Surface;

    .line 317
    if-nez v0, :cond_c

    .line 329
    :goto_b
    return-void

    .line 318
    :cond_c
    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    .line 319
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 320
    if-eqz v1, :cond_22

    sget-object v4, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    new-instance v5, Lkm/mq4/side/MapCard$8;

    invoke-direct {v5, p0, v2, v3, v1}, Lkm/mq4/side/MapCard$8;-><init>(Lkm/mq4/side/MapCard;ILjava/lang/String;Landroid/view/Surface;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 326
    :cond_22
    sget-object v1, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v2, Lkm/mq4/side/MapCard$9;

    invoke-direct {v2, p0, v0}, Lkm/mq4/side/MapCard$9;-><init>(Lkm/mq4/side/MapCard;Landroid/view/TextureView;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b
.end method

.method private end()V
    .registers 4

    .prologue
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lkm/mq4/side/KmStock;->card(Landroid/view/View;Z)V

    const/4 v2, 0x0

    .line 250
    iget-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    if-eqz v0, :cond_f

    .line 251
    iget-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    invoke-virtual {v0, v2}, Lkm/mq4/side/FlatMap;->run(Z)V

    .line 252
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-eqz v0, :cond_f

    .line 261
    :goto_e
    return-void

    .line 254
    :cond_f
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 255
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->again:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 256
    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->live:Z

    if-eqz v0, :cond_30

    .line 257
    :try_start_25
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lkm/mq4/side/MapCard$Cover;->last(Landroid/graphics/Bitmap;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_30} :catch_39

    .line 259
    :cond_30
    :goto_30
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->drop()V

    .line 260
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    invoke-virtual {v0, v2}, Lkm/mq4/side/MapCard$Cover;->setVisibility(I)V

    goto :goto_e

    .line 257
    :catch_39
    move-exception v0

    goto :goto_30
.end method

.method private fail(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no map: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    .line 245
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 246
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    const-string v1, "\ub20c\ub7ec\uc11c \ub0b4\ube44\uac8c\uc774\uc158 \uc5f4\uae30"

    invoke-virtual {v0, p1, v1}, Lkm/mq4/side/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    return-void
.end method

.method private frame()V
    .registers 7

    .prologue
    .line 332
    iget v0, p0, Lkm/mq4/side/MapCard;->frames:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lkm/mq4/side/MapCard;->frames:I

    .line 333
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 334
    iget-boolean v2, p0, Lkm/mq4/side/MapCard;->live:Z

    if-nez v2, :cond_1d

    iget v2, p0, Lkm/mq4/side/MapCard;->frames:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1d

    iget-wide v2, p0, Lkm/mq4/side/MapCard;->lookedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_1e

    .line 339
    :cond_1d
    :goto_1d
    return-void

    .line 335
    :cond_1e
    iput-wide v0, p0, Lkm/mq4/side/MapCard;->lookedAt:J

    .line 336
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v1, Lkm/mq4/side/MapCard$10;

    invoke-direct {v1, p0}, Lkm/mq4/side/MapCard$10;-><init>(Lkm/mq4/side/MapCard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1d
.end method

.method private hand(Landroid/graphics/SurfaceTexture;II)V
    .registers 14

    .prologue
    .line 295
    iget v5, p0, Lkm/mq4/side/MapCard;->way:I

    invoke-static {v5}, Lkm/mq4/side/KmNames;->size(I)V

    # KM: the way in blue, painted over on the way to the card
    invoke-static {p0, p1, p2, p3}, Lkm/mq4/side/KmPaint;->open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;

    move-result-object v5

    iput-object v5, p0, Lkm/mq4/side/MapCard;->surface:Landroid/view/Surface;

    .line 296
    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    .line 297
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 298
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lkm/mq4/side/MapCard;->handedAt:J

    .line 299
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 300
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    const-wide/16 v8, 0x1770

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 301
    sget-object v7, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    new-instance v0, Lkm/mq4/side/MapCard$7;

    move-object v1, p0

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v6}, Lkm/mq4/side/MapCard$7;-><init>(Lkm/mq4/side/MapCard;IIILandroid/view/Surface;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 309
    return-void
.end method

.method private kind(Z)V
    .registers 6

    .prologue
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_kind"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, p1, :cond_same

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_same
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->refresh()V

    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/KmPaint;->heard(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :km_same

    invoke-static {p0}, Lkm/mq4/side/MapCard;->anew(Landroid/view/View;)V

    :km_same

    return-void
.end method

# KM: the card gives the navigation's map back and takes it anew
.method static anew(Landroid/view/View;)V
    .registers 2

    if-eqz p0, :km_done

    check-cast p0, Lkm/mq4/side/MapCard;

    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->active:Z

    if-eqz v0, :km_done

    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-nez v0, :km_done

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->end()V

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->aim()V

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->begin()V

    :km_done
    return-void
.end method

.method private refresh()V
    .registers 3

    .prologue
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/KmStock;->two(Landroid/content/Context;)Z

    move-result v0

    iget-boolean v1, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-eq v0, v1, :cond_done

    if-eqz v0, :cond_navi

    const-string v1, "2D map"

    :goto_note
    invoke-direct {p0, v1}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    iget-boolean v1, p0, Lkm/mq4/side/MapCard;->active:Z

    if-eqz v1, :cond_idle

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->end()V

    :cond_idle
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->aim()V

    iget-boolean v1, p0, Lkm/mq4/side/MapCard;->active:Z

    if-eqz v1, :cond_done

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->begin()V

    :cond_done
    return-void

    :cond_navi
    const-string v1, "navigation\'s map"

    goto :goto_note
.end method

.method private aim()V
    .registers 3

    .prologue
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/KmStock;->two(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-nez v0, :cond_done

    iget-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    if-eqz v0, :cond_done

    invoke-virtual {p0, v0}, Lkm/mq4/side/MapCard;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lkm/mq4/side/MapCard;->own:Lkm/mq4/side/FlatMap;

    :cond_done
    return-void
.end method

.method static guided(Landroid/view/View;)V
    .registers 1

    .prologue
    check-cast p0, Lkm/mq4/side/MapCard;

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->refresh()V

    return-void
.end method

.method private look()V
    .registers 7

    .prologue
    .line 342
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->live:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->blank()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 349
    :cond_e
    :goto_e
    return-void

    .line 343
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 344
    const/4 v2, 0x1

    iput-boolean v2, p0, Lkm/mq4/side/MapCard;->live:Z

    .line 345
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "map after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lkm/mq4/side/MapCard;->handedAt:J

    sub-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;

    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    .line 346
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_way"

    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 347
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 348
    iget-object v0, p0, Lkm/mq4/side/MapCard;->cover:Lkm/mq4/side/MapCard$Cover;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lkm/mq4/side/MapCard$Cover;->setVisibility(I)V

    goto :goto_e
.end method

.method private next()V
    .registers 5

    .prologue
    .line 233
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->step()V

    .line 234
    :goto_3
    iget v0, p0, Lkm/mq4/side/MapCard;->left:I

    if-lez v0, :cond_1d

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_bad"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    iget v2, p0, Lkm/mq4/side/MapCard;->way:I

    shl-int/2addr v1, v2

    and-int/2addr v0, v1

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->step()V

    goto :goto_3

    .line 235
    :cond_1d
    iget v0, p0, Lkm/mq4/side/MapCard;->left:I

    if-gtz v0, :cond_39

    .line 236
    const-string v0, "\uc9c0\ub3c4\uac00 \ub098\uc624\uc9c0 \uc54a\uc544\uc694"

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->fail(Ljava/lang/String;)V

    .line 237
    iget v0, p0, Lkm/mq4/side/MapCard;->rounds:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lkm/mq4/side/MapCard;->rounds:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_38

    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->again:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 241
    :cond_38
    :goto_38
    return-void

    .line 240
    :cond_39
    iget-object v0, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_38

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->surfaceView()V

    goto :goto_38
.end method

.method private note(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 408
    const-string v0, "KmMap"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    sget-object v0, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    new-instance v1, Lkm/mq4/side/MapCard$12;

    invoke-direct {v1, p0, p1}, Lkm/mq4/side/MapCard$12;-><init>(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 419
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 78
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_side"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private step()V
    .registers 3

    .prologue
    .line 227
    iget v0, p0, Lkm/mq4/side/MapCard;->way:I

    invoke-static {v0}, Lkm/mq4/side/KmNames;->failed(I)V

    iget v0, p0, Lkm/mq4/side/MapCard;->way:I

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Lkm/mq4/side/MapCard;->WAY:[Ljava/lang/String;

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lkm/mq4/side/MapCard;->way:I

    .line 228
    iget v0, p0, Lkm/mq4/side/MapCard;->left:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lkm/mq4/side/MapCard;->left:I

    .line 229
    return-void
.end method

.method private surfaceView()V
    .registers 5

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 265
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getWidth()I

    move-result v0

    if-gtz v0, :cond_11

    .line 292
    :cond_10
    :goto_10
    return-void

    .line 266
    :cond_11
    iput-boolean v2, p0, Lkm/mq4/side/MapCard;->live:Z

    .line 267
    iput v2, p0, Lkm/mq4/side/MapCard;->frames:I

    .line 268
    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 269
    new-instance v1, Lkm/mq4/side/MapCard$6;

    invoke-direct {v1, p0, v0}, Lkm/mq4/side/MapCard$6;-><init>(Lkm/mq4/side/MapCard;Landroid/view/TextureView;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 290
    iput-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    .line 291
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2, v1}, Lkm/mq4/side/MapCard;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_10
.end method

.method private sync()V
    .registers 4

    .prologue
    const/4 v1, 0x1

    .line 125
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->attached:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->wanted:Z

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_15

    move v0, v1

    .line 126
    :goto_10
    iget-boolean v2, p0, Lkm/mq4/side/MapCard;->active:Z

    if-ne v0, v2, :cond_17

    .line 143
    :goto_14
    return-void

    .line 125
    :cond_15
    const/4 v0, 0x0

    goto :goto_10

    .line 127
    :cond_17
    iput-boolean v0, p0, Lkm/mq4/side/MapCard;->active:Z

    .line 128
    if-nez v0, :cond_1f

    .line 129
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->end()V

    goto :goto_14

    .line 132
    :cond_1f
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->aim()V

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->begin()V

    .line 133
    new-instance v0, Lkm/mq4/side/MapCard$3;

    const-string v2, "km-map-kind"

    invoke-direct {v0, p0, v2}, Lkm/mq4/side/MapCard$3;-><init>(Lkm/mq4/side/MapCard;Ljava/lang/String;)V

    .line 141
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 142
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_14
.end method


# virtual methods
.method public active(Z)V
    .registers 6

    .prologue
    .line 84
    iput-boolean p1, p0, Lkm/mq4/side/MapCard;->wanted:Z

    .line 85
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 86
    if-eqz p1, :cond_15

    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 87
    :goto_14
    return-void

    .line 86
    :cond_15
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->sync()V

    goto :goto_14
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .prologue
    const/high16 v2, 0x41980000    # 19.0f

    .line 447
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 448
    iget-object v0, p0, Lkm/mq4/side/MapCard;->round:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 449
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->flat:Z

    if-nez v0, :km_flat

    invoke-static {p1, p0}, Lkm/mq4/side/KmStock;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    :km_flat

    .line 450
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 451
    iget-object v1, p0, Lkm/mq4/side/MapCard;->edge:Landroid/graphics/Paint;

    invoke-static {}, Lkm/mq4/side/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_26

    const v0, -0x2a241f

    :goto_1b
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 452
    iget-object v0, p0, Lkm/mq4/side/MapCard;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 453
    return-void

    .line 451
    :cond_26
    const v0, -0xcbc5be

    goto :goto_1b
.end method

.method protected onAttachedToWindow()V
    .registers 5

    .prologue
    .line 90
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 91
    const/4 v0, 0x1

    iput-boolean v0, p0, Lkm/mq4/side/MapCard;->attached:Z

    .line 92
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 93
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 100
    iput-boolean v2, p0, Lkm/mq4/side/MapCard;->attached:Z

    .line 101
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 102
    invoke-direct {p0}, Lkm/mq4/side/MapCard;->sync()V

    .line 103
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->bound:Z

    if-eqz v0, :cond_25

    .line 104
    iput-boolean v2, p0, Lkm/mq4/side/MapCard;->bound:Z

    .line 105
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 106
    sget-object v1, Lkm/mq4/side/MapCard;->worker:Landroid/os/Handler;

    new-instance v2, Lkm/mq4/side/MapCard$2;

    invoke-direct {v2, p0, v0}, Lkm/mq4/side/MapCard$2;-><init>(Lkm/mq4/side/MapCard;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 116
    :cond_25
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 117
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 11

    .prologue
    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 436
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 437
    iget-object v0, p0, Lkm/mq4/side/MapCard;->box:Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 438
    iget-object v0, p0, Lkm/mq4/side/MapCard;->round:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 439
    iget-object v0, p0, Lkm/mq4/side/MapCard;->round:Landroid/graphics/Path;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->box:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v5, v5, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 440
    iget-object v0, p0, Lkm/mq4/side/MapCard;->box:Landroid/graphics/RectF;

    invoke-virtual {v0, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 441
    iget-boolean v0, p0, Lkm/mq4/side/MapCard;->active:Z

    if-eqz v0, :cond_38

    iget-object v0, p0, Lkm/mq4/side/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lkm/mq4/side/MapCard;->view:Landroid/view/TextureView;

    if-nez v0, :cond_38

    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v1, Lkm/mq4/side/MapCard$13;

    invoke-direct {v1, p0}, Lkm/mq4/side/MapCard$13;-><init>(Lkm/mq4/side/MapCard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 444
    :cond_38
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v5, 0x1

    .line 422
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v5, :cond_28

    .line 424
    :try_start_7
    invoke-virtual {p0}, Lkm/mq4/side/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "com.mnsoft.navi"

    const-string v4, "com.mnsoft.navi.NaviApp"

    invoke-direct {v2, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x30000000

    .line 425
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    .line 424
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_28} :catch_29

    .line 430
    :cond_28
    :goto_28
    return v5

    .line 426
    :catch_29
    move-exception v0

    .line 427
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "open: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lkm/mq4/side/MapCard;->note(Ljava/lang/String;)V

    goto :goto_28
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 6

    .prologue
    .line 120
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 121
    if-eqz p1, :cond_9

    invoke-direct {p0}, Lkm/mq4/side/MapCard;->sync()V

    .line 122
    :goto_8
    return-void

    .line 121
    :cond_9
    sget-object v0, Lkm/mq4/side/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lkm/mq4/side/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8
.end method

.method static ask(Lkm/mq4/side/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    invoke-direct {p0, p1, p2}, Lkm/mq4/side/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
