.class public final Lcom/gen5w/launcher/render/MapCard;
.super Landroid/widget/FrameLayout;
.source "MapCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/MapCard$Cover;
    }
.end annotation


# static fields
.field private static final CARDS:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/MapCard;",
            ">;"
        }
    .end annotation
.end field

.field private static final DESC:Ljava/lang/String; = "com.mnsoft.navi.IInterfaceService"

.field private static final MAIN:Landroid/os/Handler;

.field private static final OLD:Ljava/lang/String; = "music_page"

.field private static final RAD:F = 20.0f

.field private static final TAG:Ljava/lang/String; = "KmMap"

.field private static final VERSION:I = 0x1

.field private static final WAIT:J = 0x1770L

.field private static final WAY:[Ljava/lang/String;

.field private static front:Z

.field private static holder:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/gen5w/launcher/render/MapCard;",
            ">;"
        }
    .end annotation
.end field

.field private static final later:Ljava/lang/Runnable;

.field private static worker:Landroid/os/Handler;


# instance fields
.field private active:Z

.field private final again:Ljava/lang/Runnable;

.field private attached:Z

.field private bound:Z

.field private final box:Landroid/graphics/RectF;

.field private final check:Ljava/lang/Runnable;

.field private final cover:Lcom/gen5w/launcher/render/MapCard$Cover;

.field private final edge:Landroid/graphics/Paint;

.field private flat:Z

.field private frames:I

.field private handedAt:J

.field private left:I

.field private final link:Landroid/content/ServiceConnection;

.field private live:Z

.field private lookedAt:J

.field private volatile navi:Landroid/os/IBinder;

.field private own:Lcom/gen5w/launcher/render/FlatMap;

.field private final round:Landroid/graphics/Path;

.field private rounds:I

.field private surface:Landroid/view/Surface;

.field private view:Landroid/view/TextureView;

.field private way:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    const/4 v3, 0x1

    .line 43
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\ud648 \ud654\uba74 \ubc29\uc2dd"

    aput-object v2, v0, v1

    const-string v1, "\ubd84\ud560 \ud654\uba74 \ubc29\uc2dd"

    aput-object v1, v0, v3


    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;

    .line 48
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    .line 49
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->holder:Ljava/lang/ref/WeakReference;

    .line 50
    sput-boolean v3, Lcom/gen5w/launcher/render/MapCard;->front:Z

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    .line 138
    new-instance v0, Lcom/gen5w/launcher/render/MapCard$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .prologue
    const/4 v4, -0x1

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 109
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->round:Landroid/graphics/Path;

    .line 99
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->box:Landroid/graphics/RectF;

    .line 100
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->edge:Landroid/graphics/Paint;

    .line 207
    new-instance v0, Lcom/gen5w/launcher/render/MapCard$3;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/MapCard$3;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->link:Landroid/content/ServiceConnection;

    .line 268
    new-instance v0, Lcom/gen5w/launcher/render/MapCard$4;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/MapCard$4;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->again:Ljava/lang/Runnable;

    .line 421
    new-instance v0, Lcom/gen5w/launcher/render/MapCard$10;

    invoke-direct {v0, p0}, Lcom/gen5w/launcher/render/MapCard$10;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    .line 110
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->edge:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 111
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->edge:Landroid/graphics/Paint;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 112
    new-instance v0, Lcom/gen5w/launcher/render/MapCard$Cover;

    invoke-direct {v0, p1}, Lcom/gen5w/launcher/render/MapCard$Cover;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    .line 113
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3}, Lcom/gen5w/launcher/render/MapCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "map_kind"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_9d

    move v0, v1

    :goto_5c
    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    .line 115
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    if-nez v0, :cond_77

    .line 116
    new-instance v0, Landroid/os/HandlerThread;

    const-string v3, "km-map"

    invoke-direct {v0, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 117
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 118
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v3, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    .line 120
    :cond_77
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 121
    const-string v3, "map_version"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq v2, v1, :cond_9c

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

    .line 122
    :cond_9c
    return-void

    :cond_9d
    move v0, v2

    .line 114
    goto :goto_5c
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 41
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/MapCard;)Landroid/content/ServiceConnection;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->link:Landroid/content/ServiceConnection;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/gen5w/launcher/render/MapCard;)I
    .registers 2

    .prologue
    .line 41
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    return v0
.end method

.method static synthetic access$1100(Lcom/gen5w/launcher/render/MapCard;)Landroid/content/SharedPreferences;
    .registers 2

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1200(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 2

    .prologue
    .line 41
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/gen5w/launcher/render/MapCard;Z)Z
    .registers 2

    .prologue
    .line 41
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/gen5w/launcher/render/MapCard;)Ljava/lang/Runnable;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->drop()V

    return-void
.end method

.method static synthetic access$1500(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 2

    .prologue
    .line 41
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    return v0
.end method

.method static synthetic access$1600(Lcom/gen5w/launcher/render/MapCard;)Lcom/gen5w/launcher/render/MapCard$Cover;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->next()V

    return-void
.end method

.method static synthetic access$1800(Lcom/gen5w/launcher/render/MapCard;)I
    .registers 2

    .prologue
    .line 41
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    return v0
.end method

.method static synthetic access$1802(Lcom/gen5w/launcher/render/MapCard;I)I
    .registers 2

    .prologue
    .line 41
    iput p1, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    return p1
.end method

.method static synthetic access$1900(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->step()V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 41
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/gen5w/launcher/render/MapCard;Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .prologue
    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/MapCard;->hand(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method static synthetic access$2100()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 41
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->frame()V

    return-void
.end method

.method static synthetic access$2300(Lcom/gen5w/launcher/render/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    .prologue
    .line 41
    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2400(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->look()V

    return-void
.end method

.method static synthetic access$2500(Lcom/gen5w/launcher/render/MapCard;)I
    .registers 2

    .prologue
    .line 41
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->frames:I

    return v0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/MapCard;)Landroid/os/IBinder;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    return-object v0
.end method

.method static synthetic access$302(Lcom/gen5w/launcher/render/MapCard;Landroid/os/IBinder;)Landroid/os/IBinder;
    .registers 2

    .prologue
    .line 41
    iput-object p1, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    return-object p1
.end method

.method static synthetic access$400(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 41
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 2

    .prologue
    .line 41
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    return v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/MapCard;)Landroid/view/TextureView;
    .registers 2

    .prologue
    .line 41
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    return-object v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/MapCard;)V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->surfaceView()V

    return-void
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/render/MapCard;)J
    .registers 3

    .prologue
    .line 41
    iget-wide v0, p0, Lcom/gen5w/launcher/render/MapCard;->handedAt:J

    return-wide v0
.end method

.method static synthetic access$900()[Ljava/lang/String;
    .registers 1

    .prologue
    .line 41
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;

    return-object v0
.end method

.method static alive()Z
    .registers 2

    .prologue
    .line 70
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/MapCard;->attached:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    .line 71
    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method private begin()V
    .registers 6

    .prologue
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmStock;->card(Landroid/view/View;Z)V

    const/4 v4, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 236
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-eqz v0, :cond_2b

    .line 237
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    if-nez v0, :cond_1e

    new-instance v0, Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/FlatMap;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v3, v1}, Lcom/gen5w/launcher/render/MapCard;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 238
    :cond_1e
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {v0, v4}, Lcom/gen5w/launcher/render/FlatMap;->run(Z)V

    .line 239
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/MapCard$Cover;->setVisibility(I)V

    .line 266
    :cond_2a
    :goto_2a
    return-void

    .line 242
    :cond_2b
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 243
    # KM: the split screen's map when names are wanted and the navigation draws it
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmNames;->way(Landroid/content/Context;)I

    move-result v1

    iput v1, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    .line 244
    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;

    array-length v1, v1

    iput v1, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    .line 245
    iput v3, p0, Lcom/gen5w/launcher/render/MapCard;->rounds:I

    .line 246
    :goto_3e
    iget v1, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    if-lez v1, :cond_53

    const-string v1, "map_bad"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    shl-int v2, v4, v2

    and-int/2addr v1, v2

    if-eqz v1, :cond_53

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->step()V

    goto :goto_3e

    .line 247
    :cond_53
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    if-nez v0, :cond_5d

    .line 248
    const-string v0, "\uc774 \ucc28\uc5d0\uc11c\ub294 \uc9c0\ub3c4\ub97c \uac00\uc838\uc62c \uc218 \uc5c6\uc5b4\uc694"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->fail(Ljava/lang/String;)V

    goto :goto_2a

    .line 251
    :cond_5d
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    const-string v1, "\uc9c0\ub3c4\ub97c \ubd88\ub7ec\uc624\ub294 \uc911"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/render/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_6e

    .line 253
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->surfaceView()V

    goto :goto_2a

    .line 256
    :cond_6e
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    if-nez v0, :cond_2a

    .line 258
    :try_start_72
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.mnsoft.navi"

    const-string v3, "com.mnsoft.navi.InterfaceService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    .line 259
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/render/MapCard;->link:Landroid/content/ServiceConnection;

    const/4 v3, 0x5

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bind "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    .line 261
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    if-nez v0, :cond_2a

    const-string v0, "\uc21c\uc815 \ub0b4\ube44\uc5d0 \uc5f0\uacb0\ud558\uc9c0 \ubabb\ud588\uc5b4\uc694"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->fail(Ljava/lang/String;)V
    :try_end_b6
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_b6} :catch_b8

    goto/16 :goto_2a

    .line 262
    :catch_b8
    move-exception v0

    .line 263
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bind: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    .line 264
    instance-of v0, v0, Ljava/lang/SecurityException;

    if-eqz v0, :cond_da

    const-string v0, "\uc21c\uc815 \ub0b4\ube44\uac00 \uc5f0\uacb0\uc744 \ud5c8\uc6a9\ud558\uc9c0 \uc54a\uc544\uc694"

    :goto_d5
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->fail(Ljava/lang/String;)V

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

    .line 405
    :try_start_2
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    const/16 v1, 0x18

    const/16 v2, 0x18

    invoke-virtual {v0, v1, v2}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 406
    const/16 v1, 0x240

    new-array v1, v1, [I

    .line 407
    const/4 v2, 0x0

    const/16 v3, 0x18

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x18

    const/16 v7, 0x18

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 408
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 409
    const/16 v3, 0xff

    .line 410
    array-length v4, v1

    move v0, v9

    move v2, v9

    :goto_24
    if-ge v0, v4, :cond_43

    aget v5, v1, v0

    .line 411
    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    mul-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    and-int/lit16 v5, v5, 0xff

    add-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x2

    .line 412
    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 413
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I
    :try_end_3f
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_3f} :catch_4d

    move-result v2

    .line 410
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 415
    :cond_43
    sub-int v0, v2, v3

    const/16 v1, 0xc

    if-ge v0, v1, :cond_4b

    move v0, v8

    .line 417
    :goto_4a
    return v0

    :cond_4b
    move v0, v9

    .line 415
    goto :goto_4a

    .line 416
    :catch_4d
    move-exception v0

    move v0, v8

    .line 417
    goto :goto_4a
.end method

.method private varargs call(I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 434
    iget-object v2, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    .line 435
    if-nez v2, :cond_8

    const-string v0, "-"

    .line 450
    :goto_7
    return-object v0

    .line 436
    :cond_8
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v4

    .line 438
    :try_start_10
    const-string v1, "com.mnsoft.navi.IInterfaceService"

    invoke-virtual {v3, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 439
    array-length v5, p2

    move v1, v0

    :goto_17
    if-ge v1, v5, :cond_74

    aget-object v0, p2, v1

    .line 440
    instance-of v6, v0, Landroid/view/Surface;

    if-eqz v6, :cond_2d

    .line 441
    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Landroid/os/Parcel;->writeInt(I)V

    .line 442
    check-cast v0, Landroid/view/Surface;

    const/4 v6, 0x0

    invoke-virtual {v0, v3, v6}, Landroid/view/Surface;->writeToParcel(Landroid/os/Parcel;I)V

    .line 439
    :goto_29
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_17

    .line 443
    :cond_2d
    instance-of v6, v0, Ljava/lang/String;

    if-eqz v6, :cond_62

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    :try_end_36
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_36} :catch_37
    .catchall {:try_start_10 .. :try_end_36} :catchall_6c

    goto :goto_29

    .line 449
    :catch_37
    move-exception v0

    .line 450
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

    .line 452
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 453
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_7

    .line 444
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

    .line 452
    :catchall_6c
    move-exception v0

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 453
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 454
    throw v0

    .line 446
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

    .line 452
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 453
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto :goto_7

    .line 447
    :cond_84
    :try_start_84
    invoke-virtual {v4}, Landroid/os/Parcel;->readException()V

    .line 448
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

    .line 452
    :goto_96
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 453
    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    goto/16 :goto_7

    .line 448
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

    .line 364
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    .line 365
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->surface:Landroid/view/Surface;

    .line 366
    iput-object v2, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    .line 367
    iput-object v2, p0, Lcom/gen5w/launcher/render/MapCard;->surface:Landroid/view/Surface;

    .line 368
    if-nez v0, :cond_c

    .line 380
    :goto_b
    return-void

    .line 369
    :cond_c
    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    .line 370
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 371
    if-eqz v1, :cond_22

    sget-object v4, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    new-instance v5, Lcom/gen5w/launcher/render/MapCard$7;

    invoke-direct {v5, p0, v2, v3, v1}, Lcom/gen5w/launcher/render/MapCard$7;-><init>(Lcom/gen5w/launcher/render/MapCard;ILjava/lang/String;Landroid/view/Surface;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    :cond_22
    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/gen5w/launcher/render/MapCard$8;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/render/MapCard$8;-><init>(Lcom/gen5w/launcher/render/MapCard;Landroid/view/TextureView;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b
.end method

.method private end()V
    .registers 4

    .prologue
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/KmStock;->card(Landroid/view/View;Z)V

    const/4 v2, 0x0

    .line 301
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    if-eqz v0, :cond_f

    .line 302
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/render/FlatMap;->run(Z)V

    .line 303
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-eqz v0, :cond_f

    .line 312
    :goto_e
    return-void

    .line 305
    :cond_f
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 306
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->again:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 307
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    if-eqz v0, :cond_30

    .line 308
    :try_start_25
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/MapCard$Cover;->last(Landroid/graphics/Bitmap;)V
    :try_end_30
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_30} :catch_39

    .line 310
    :cond_30
    :goto_30
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->drop()V

    .line 311
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    invoke-virtual {v0, v2}, Lcom/gen5w/launcher/render/MapCard$Cover;->setVisibility(I)V

    goto :goto_e

    .line 308
    :catch_39
    move-exception v0

    goto :goto_30
.end method

.method private fail(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 295
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no map: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    .line 296
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 297
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    const-string v1, "\ub20c\ub7ec\uc11c \ub0b4\ube44\uac8c\uc774\uc158 \uc5f4\uae30"

    invoke-virtual {v0, p1, v1}, Lcom/gen5w/launcher/render/MapCard$Cover;->say(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    return-void
.end method

.method private frame()V
    .registers 7

    .prologue
    .line 383
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->frames:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/render/MapCard;->frames:I

    .line 384
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 385
    iget-boolean v2, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    if-nez v2, :cond_1d

    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->frames:I

    const/4 v3, 0x2

    if-lt v2, v3, :cond_1d

    iget-wide v2, p0, Lcom/gen5w/launcher/render/MapCard;->lookedAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x12c

    cmp-long v2, v2, v4

    if-gez v2, :cond_1e

    .line 390
    :cond_1d
    :goto_1d
    return-void

    .line 386
    :cond_1e
    iput-wide v0, p0, Lcom/gen5w/launcher/render/MapCard;->lookedAt:J

    .line 387
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$9;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/MapCard$9;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1d
.end method

.method private hand(Landroid/graphics/SurfaceTexture;II)V
    .registers 14

    .prologue
    .line 346
    iget v5, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    invoke-static {v5}, Lcom/gen5w/launcher/render/KmNames;->size(I)V

    # KM: the way in blue, painted over on the way to the card
    invoke-static {p0, p1, p2, p3}, Lcom/gen5w/launcher/render/KmPaint;->open(Landroid/view/View;Landroid/graphics/SurfaceTexture;II)Landroid/view/Surface;

    move-result-object v5

    iput-object v5, p0, Lcom/gen5w/launcher/render/MapCard;->surface:Landroid/view/Surface;

    .line 347
    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    .line 348
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 349
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/gen5w/launcher/render/MapCard;->handedAt:J

    .line 350
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 351
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    const-wide/16 v8, 0x1770

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 352
    sget-object v7, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    new-instance v0, Lcom/gen5w/launcher/render/MapCard$6;

    move-object v1, p0

    move v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v6}, Lcom/gen5w/launcher/render/MapCard$6;-><init>(Lcom/gen5w/launcher/render/MapCard;IIILandroid/view/Surface;Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 360
    return-void
.end method

.method public static hostPause()V
    .registers 1

    .prologue
    invoke-static {}, Lcom/gen5w/launcher/render/KmHush;->passing()Z

    move-result v0

    if-eqz v0, :km_go

    return-void

    :km_go
    .line 56
    const/4 v0, 0x0

    sput-boolean v0, Lcom/gen5w/launcher/render/MapCard;->front:Z

    .line 57
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->away()V

    .line 58
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    .line 59
    invoke-static {}, Lcom/gen5w/launcher/render/DockPull;->away()V

    .line 60
    return-void
.end method

.method public static hostResume()V
    .registers 4

    .prologue
    invoke-static {}, Lcom/gen5w/launcher/render/KmHush;->passing()Z

    move-result v0

    if-eqz v0, :km_go

    sget-boolean v0, Lcom/gen5w/launcher/render/MapCard;->front:Z

    if-eqz v0, :km_go

    return-void

    :km_go
    .line 63
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/MapCard;->front:Z

    .line 64
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->home()V

    .line 65
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 66
    return-void
.end method

.method static inFront()Z
    .registers 1

    .prologue
    .line 94
    sget-boolean v0, Lcom/gen5w/launcher/render/MapCard;->front:Z

    return v0
.end method

.method static kind(Landroid/content/Context;Z)V
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 88
    const-string v1, "km_center_ring"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "map_kind"

    if-eqz p1, :cond_10

    const/4 v0, 0x1

    :cond_10
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0}, Lcom/gen5w/launcher/render/KmShare;->map(Landroid/content/Context;)V

    .line 89
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    .line 90
    return-void
.end method

.method private look()V
    .registers 7

    .prologue
    .line 393
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->blank()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 400
    :cond_e
    :goto_e
    return-void

    .line 394
    :cond_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 395
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    .line 396
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "map after "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Lcom/gen5w/launcher/render/MapCard;->handedAt:J

    sub-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms, "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;

    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    .line 397
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "map_way"

    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 398
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->check:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 399
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->cover:Lcom/gen5w/launcher/render/MapCard$Cover;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/render/MapCard$Cover;->setVisibility(I)V

    goto :goto_e
.end method

.method private next()V
    .registers 5

    .prologue
    .line 284
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->step()V

    .line 285
    :goto_3
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    if-lez v0, :cond_1d

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "map_bad"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    iget v2, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    shl-int/2addr v1, v2

    and-int/2addr v0, v1

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->step()V

    goto :goto_3

    .line 286
    :cond_1d
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    if-gtz v0, :cond_39

    .line 287
    const-string v0, "\uc9c0\ub3c4\uac00 \ub098\uc624\uc9c0 \uc54a\uc544\uc694"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->fail(Ljava/lang/String;)V

    .line 288
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->rounds:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/gen5w/launcher/render/MapCard;->rounds:I

    const/4 v1, 0x6

    if-ge v0, v1, :cond_38

    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->again:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 292
    :cond_38
    :goto_38
    return-void

    .line 291
    :cond_39
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_38

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->surfaceView()V

    goto :goto_38
.end method

.method private note(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 459
    const-string v0, "KmMap"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$11;

    invoke-direct {v1, p0, p1}, Lcom/gen5w/launcher/render/MapCard$11;-><init>(Lcom/gen5w/launcher/render/MapCard;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 470
    return-void
.end method

.method static pageTurned()V
    .registers 4

    .prologue
    .line 76
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 77
    return-void
.end method

.method private plain(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 3

    .prologue
    .line 180
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmStock;->two(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_c

    if-eq p0, p1, :cond_e

    :cond_c
    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 4

    .prologue
    .line 125
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "km_center_ring"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private rest()V
    .registers 2

    .prologue
    .line 188
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    if-nez v0, :cond_5

    .line 191
    :goto_4
    return-void

    .line 189
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    .line 190
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->end()V

    goto :goto_4
.end method

.method private step()V
    .registers 3

    .prologue
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmNames;->failed(I)V

    .line 278
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    add-int/lit8 v0, v0, 0x1

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->WAY:[Ljava/lang/String;

    array-length v1, v1

    rem-int/2addr v0, v1

    iput v0, p0, Lcom/gen5w/launcher/render/MapCard;->way:I

    .line 279
    iget v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/render/MapCard;->left:I

    .line 280
    return-void
.end method

.method private surfaceView()V
    .registers 5

    .prologue
    const/4 v3, -0x1

    const/4 v2, 0x0

    .line 316
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getWidth()I

    move-result v0

    if-gtz v0, :cond_11

    .line 343
    :cond_10
    :goto_10
    return-void

    .line 317
    :cond_11
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    .line 318
    iput v2, p0, Lcom/gen5w/launcher/render/MapCard;->frames:I

    .line 319
    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 320
    new-instance v1, Lcom/gen5w/launcher/render/MapCard$5;

    invoke-direct {v1, p0, v0}, Lcom/gen5w/launcher/render/MapCard$5;-><init>(Lcom/gen5w/launcher/render/MapCard;Landroid/view/TextureView;)V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 341
    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    .line 342
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v2, v1}, Lcom/gen5w/launcher/render/MapCard;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_10
.end method

.method private static sync()V
    .registers 6

    .prologue
    # KM: while the cards are moved into a screen made anew (KmMode)
    sget-boolean v0, Lcom/gen5w/launcher/render/KmMode;->busy:Z

    if-eqz v0, :km_free

    return-void

    :km_free
    .line 171
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v2

    .line 172
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->holder:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    .line 173
    if-eqz v0, :cond_17

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->wanted()Z

    move-result v1

    if-nez v1, :cond_17

    const/4 v0, 0x0

    .line 174
    :cond_17
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v1, v0

    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    if-nez v1, :cond_7a

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->wanted()Z

    move-result v4

    if-eqz v4, :cond_7a

    :goto_30
    move-object v1, v0

    goto :goto_1c

    .line 175
    :cond_32
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/gen5w/launcher/render/MapCard;->holder:Ljava/lang/ref/WeakReference;

    .line 176
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3d
    :goto_3d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->wanted()Z

    move-result v4

    if-eqz v4, :cond_57

    iget-boolean v4, v0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/MapCard;->plain(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v5

    if-eq v4, v5, :cond_3d

    :cond_57
    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->rest()V

    goto :goto_3d

    .line 177
    :cond_5b
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5f
    :goto_5f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_79

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->wanted()Z

    move-result v3

    if-eqz v3, :cond_5f

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/render/MapCard;->plain(Lcom/gen5w/launcher/render/MapCard;)Z

    move-result v3

    invoke-direct {v0, v3}, Lcom/gen5w/launcher/render/MapCard;->wake(Z)V

    goto :goto_5f

    .line 178
    :cond_79
    return-void

    :cond_7a
    move-object v0, v1

    goto :goto_30
.end method

# KM: every card gives the map back and takes it anew
.method static anew(Landroid/view/View;)V
    .registers 3

    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :km_more
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :km_all

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/MapCard;->rest()V

    goto :km_more

    :km_all
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->turned()V

    return-void
.end method

.method static turned()V
    .registers 4

    .prologue
    .line 81
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 82
    return-void
.end method

.method static two(Landroid/content/Context;)Z
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 85
    const-string v2, "km_center_ring"

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "map_kind"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v0, :cond_11

    :goto_10
    return v0

    :cond_11
    move v0, v1

    goto :goto_10
.end method

.method private wake(Z)V
    .registers 3

    .prologue
    .line 194
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    if-eqz v0, :cond_5

    .line 203
    :goto_4
    return-void

    .line 195
    :cond_5
    if-nez p1, :cond_13

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    if-eqz v0, :cond_13

    .line 196
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->removeView(Landroid/view/View;)V

    .line 197
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->own:Lcom/gen5w/launcher/render/FlatMap;

    .line 199
    :cond_13
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-eq p1, v0, :cond_1e

    if-eqz p1, :cond_27

    const-string v0, "2D map"

    :goto_1b
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/MapCard;->note(Ljava/lang/String;)V

    .line 200
    :cond_1e
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    .line 201
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    .line 202
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->begin()V

    goto :goto_4

    .line 199
    :cond_27
    const-string v0, "navigation\'s map"

    goto :goto_1b
.end method

.method private wanted()Z
    .registers 2

    .prologue
    .line 183
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->attached:Z

    if-eqz v0, :cond_20

    sget-boolean v0, Lcom/gen5w/launcher/render/MapCard;->front:Z

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_20

    invoke-static {p0}, Lcom/gen5w/launcher/render/Columns;->holds(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    if-nez v0, :cond_1e

    .line 184
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->atHome()Z

    move-result v0

    if-eqz v0, :cond_20

    :cond_1e
    const/4 v0, 0x1

    .line 183
    :goto_1f
    return v0

    .line 184
    :cond_20
    const/4 v0, 0x0

    goto :goto_1f
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .prologue
    const/high16 v2, 0x41980000    # 19.0f

    .line 486
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 487
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->round:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 488
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-nez v0, :km_flat

    invoke-static {p1, p0}, Lcom/gen5w/launcher/render/KmStock;->draw(Landroid/graphics/Canvas;Landroid/view/View;)V

    :km_flat

    .line 489
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 490
    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->edge:Landroid/graphics/Paint;

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_26

    const v0, -0x2a241f

    :goto_1b
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 491
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->box:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->edge:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 492
    return-void

    .line 490
    :cond_26
    const v0, -0xcbc5be

    goto :goto_1b
.end method

.method protected onAttachedToWindow()V
    .registers 5

    .prologue
    .line 131
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 132
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->attached:Z

    .line 133
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 134
    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "music_page"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-direct {p0}, Lcom/gen5w/launcher/render/MapCard;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "music_page"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 135
    :cond_28
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 136
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 4

    .prologue
    const/4 v1, 0x0

    .line 143
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/MapCard;->attached:Z

    .line 144
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    .line 145
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    if-eqz v0, :cond_1e

    .line 146
    iput-boolean v1, p0, Lcom/gen5w/launcher/render/MapCard;->bound:Z

    .line 147
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/MapCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 148
    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->worker:Landroid/os/Handler;

    new-instance v2, Lcom/gen5w/launcher/render/MapCard$2;

    invoke-direct {v2, p0, v0}, Lcom/gen5w/launcher/render/MapCard$2;-><init>(Lcom/gen5w/launcher/render/MapCard;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 158
    :cond_1e
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 159
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 11

    .prologue
    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 475
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 476
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->box:Landroid/graphics/RectF;

    int-to-float v1, p1

    int-to-float v2, p2

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 477
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->round:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 478
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->round:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/MapCard;->box:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v5, v5, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 479
    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->box:Landroid/graphics/RectF;

    invoke-virtual {v0, v4, v4}, Landroid/graphics/RectF;->inset(FF)V

    .line 480
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->navi:Landroid/os/IBinder;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lcom/gen5w/launcher/render/MapCard;->view:Landroid/view/TextureView;

    if-nez v0, :cond_38

    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/MapCard$12;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/MapCard$12;-><init>(Lcom/gen5w/launcher/render/MapCard;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 483
    :cond_38
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 6

    .prologue
    .line 162
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 163
    if-eqz p1, :cond_9

    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    .line 164
    :goto_8
    return-void

    .line 163
    :cond_9
    sget-object v0, Lcom/gen5w/launcher/render/MapCard;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/gen5w/launcher/render/MapCard;->later:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8
.end method

.method static guided(Landroid/view/View;)V
    .registers 1

    .prologue
    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->sync()V

    return-void
.end method

.method static ask(Lcom/gen5w/launcher/render/MapCard;I[Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/gen5w/launcher/render/MapCard;->call(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static shows(Lcom/gen5w/launcher/render/MapCard;)Z
    .registers 2

    # KM: a map is running on this card
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->active:Z

    if-eqz v0, :km_no

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->flat:Z

    if-nez v0, :km_yes

    iget-boolean v0, p0, Lcom/gen5w/launcher/render/MapCard;->live:Z

    if-nez v0, :km_yes

    :km_no
    const/4 v0, 0x0

    return v0

    :km_yes
    const/4 v0, 0x1

    return v0
.end method
