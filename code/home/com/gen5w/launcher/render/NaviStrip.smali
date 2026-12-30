.class public final Lcom/gen5w/launcher/render/NaviStrip;
.super Landroid/app/Service;
.source "NaviStrip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/NaviStrip$Strip;
    }
.end annotation


# static fields
.field private static final CLIENT:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

.field static final HIGH:F = 92.0f

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAP:Ljava/lang/String; = "com.mnsoft.navi.NaviApp"

.field private static final NAVI:Ljava/lang/String; = "com.mnsoft.navi"

.field static final PANEL:F = 1280.0f

.field private static final TAG:Ljava/lang/String; = "KmStrip"

.field private static final TYPE_ALERT:I = 0x7d3

.field private static final TYPE_TOAST:I = 0x7d5

.field static final WIDE:F = 520.0f

.field private static app:Landroid/content/Context;

.field private static askedAt:J

.field private static cover:Landroid/graphics/Bitmap;

.field private static coverOf:Ljava/lang/String;

.field private static volatile dismissed:Z

.field private static inside:Z

.field private static volatile launcher:Z

.field private static own:Landroid/content/BroadcastReceiver;

.field private static final round:Ljava/lang/Runnable;

.field private static served:Z

.field private static split:Ljava/lang/Object;

.field private static splitTried:Z

.field private static view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

.field private static withPanel:Z

.field private static worker:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->MAIN:Landroid/os/Handler;

    .line 107
    new-instance v0, Lcom/gen5w/launcher/render/NaviStrip$1;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/NaviStrip$1;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->round:Ljava/lang/Runnable;

    .line 188
    new-instance v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    invoke-direct {v0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->CLIENT:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .prologue
    .line 43
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static synthetic access$000()Z
    .registers 1

    .prologue
    .line 43
    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 43
    sput-boolean p0, Lcom/gen5w/launcher/render/NaviStrip;->inside:Z

    return p0
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .prologue
    .line 43
    sput-boolean p0, Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z

    return p0
.end method

.method static synthetic access$300(Z)V
    .registers 1

    .prologue
    .line 43
    invoke-static {p0}, Lcom/gen5w/launcher/render/NaviStrip;->listen(Z)V

    return-void
.end method

.method static synthetic access$400()J
    .registers 2

    .prologue
    .line 43
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->look()J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$500()V
    .registers 0

    .prologue
    .line 43
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    return-void
.end method

.method static synthetic access$600()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 43
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$700(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V
    .registers 3

    .prologue
    .line 43
    invoke-static {p0, p1, p2}, Lcom/gen5w/launcher/render/NaviStrip;->put(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V

    return-void
.end method

.method static synthetic access$800()V
    .registers 0

    .prologue
    .line 43
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->remove()V

    return-void
.end method

.method private static add(Z)Z
    .registers 16

    .prologue
    const/4 v8, 0x0

    const/high16 v7, 0x44f00000    # 1920.0f

    const/high16 v14, 0x44020000    # 520.0f

    .line 247
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/view/WindowManager;

    .line 248
    new-instance v10, Landroid/util/DisplayMetrics;

    invoke-direct {v10}, Landroid/util/DisplayMetrics;-><init>()V

    .line 249
    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 250
    iget v0, v10, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    div-float v11, v0, v7

    .line 251
    const/4 v0, 0x2

    new-array v12, v0, [I

    fill-array-data v12, :array_9a

    array-length v13, v12

    move v9, v8

    :goto_29
    if-ge v9, v13, :cond_97

    aget v3, v12, v9

    .line 252
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    mul-float v1, v14, v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x42b80000    # 92.0f

    mul-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v4, 0x128

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 255
    const/16 v1, 0x33

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 256
    if-eqz p0, :cond_6e

    const/high16 v1, 0x44a00000    # 1280.0f

    :goto_4a
    sub-float/2addr v1, v14

    mul-float/2addr v1, v11

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 257
    iget v1, v10, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 258
    const-string v1, "KmNaviStrip"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 259
    new-instance v1, Lcom/gen5w/launcher/render/NaviStrip$Strip;

    sget-object v2, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/gen5w/launcher/render/NaviStrip$Strip;-><init>(Landroid/content/Context;)V

    .line 261
    :try_start_65
    invoke-interface {v6, v1, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    sput-object v1, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    .line 263
    sput-boolean p0, Lcom/gen5w/launcher/render/NaviStrip;->withPanel:Z
    :try_end_6c
    .catch Ljava/lang/Throwable; {:try_start_65 .. :try_end_6c} :catch_70

    .line 264
    const/4 v0, 0x1

    .line 269
    :goto_6d
    return v0

    :cond_6e
    move v1, v7

    .line 256
    goto :goto_4a

    .line 265
    :catch_70
    move-exception v0

    .line 266
    const-string v1, "KmStrip"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "window "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    add-int/lit8 v0, v9, 0x1

    move v9, v0

    goto :goto_29

    :cond_97
    move v0, v8

    .line 269
    goto :goto_6d

    .line 251
    nop

    :array_9a
    .array-data 4
        0x7d3
        0x7d5
    .end array-data
.end method

.method static declared-synchronized away()V
    .registers 6

    .prologue
    .line 95
    const-class v1, Lcom/gen5w/launcher/render/NaviStrip;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_4
    sput-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z

    .line 96
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    if-nez v0, :cond_10

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->app()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    .line 97
    :cond_10
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_42

    if-nez v0, :cond_16

    .line 105
    :goto_14
    monitor-exit v1

    return-void

    .line 98
    :cond_16
    :try_start_16
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;

    if-nez v0, :cond_31

    .line 99
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "km-strip"

    const/16 v3, 0xa

    invoke-direct {v0, v2, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 100
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 101
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;

    .line 103
    :cond_31
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;

    sget-object v2, Lcom/gen5w/launcher/render/NaviStrip;->round:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->worker:Landroid/os/Handler;

    sget-object v2, Lcom/gen5w/launcher/render/NaviStrip;->round:Ljava/lang/Runnable;

    const-wide/16 v4, 0xfa

    invoke-virtual {v0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_41
    .catchall {:try_start_16 .. :try_end_41} :catchall_42

    goto :goto_14

    .line 95
    :catchall_42
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static front()Landroid/content/ComponentName;
    .registers 2

    .prologue
    .line 170
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    .line 171
    if-eqz v0, :cond_17

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    :cond_17
    const/4 v0, 0x0

    :goto_18
    return-object v0

    :cond_19
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    goto :goto_18
.end method

.method static home()V
    .registers 4

    .prologue
    .line 81
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z

    .line 82
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    .line 83
    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->served:Z

    if-eqz v0, :cond_b

    .line 91
    :cond_a
    :goto_a
    return-void

    .line 85
    :cond_b
    :try_start_b
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->app()Landroid/content/Context;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_a

    .line 87
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/gen5w/launcher/render/NaviStrip;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1b
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_1b} :catch_1c

    goto :goto_a

    .line 88
    :catch_1c
    move-exception v0

    .line 89
    const-string v1, "KmStrip"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "service: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a
.end method

.method static isMap(Landroid/content/ComponentName;)Z
    .registers 3

    .prologue
    .line 166
    if-eqz p0, :cond_1c

    const-string v0, "com.mnsoft.navi"

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "com.mnsoft.navi.NaviApp"

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method private static listen(Z)V
    .registers 5

    .prologue
    .line 207
    if-eqz p0, :cond_23

    :try_start_2
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_23

    invoke-static {}, Lcom/gen5w/launcher/render/MapCard;->alive()Z

    move-result v0

    if-nez v0, :cond_23

    .line 208
    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->newReceiver()Landroid/content/BroadcastReceiver;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;

    .line 209
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    sget-object v1, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;

    invoke-static {}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->filter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 210
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/ipc/MediaInfoStore;->requestRefresh(Landroid/content/Context;)V

    .line 218
    :cond_22
    :goto_22
    return-void

    .line 211
    :cond_23
    if-nez p0, :cond_22

    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_22

    .line 212
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    sget-object v1, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 213
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->own:Landroid/content/BroadcastReceiver;
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_33} :catch_34

    goto :goto_22

    .line 215
    :catch_34
    move-exception v0

    .line 216
    const-string v1, "KmStrip"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "listen: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22
.end method

.method private static look()J
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-wide/16 v8, 0x2bc

    .line 127
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->front()Landroid/content/ComponentName;

    move-result-object v3

    .line 128
    invoke-static {v3}, Lcom/gen5w/launcher/render/NaviStrip;->isMap(Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_34

    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmTop;->hidden(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_34

    move v0, v1

    .line 129
    :goto_17
    if-eqz v0, :cond_24

    sget-boolean v4, Lcom/gen5w/launcher/render/NaviStrip;->inside:Z

    if-nez v4, :cond_24

    .line 130
    invoke-static {v1}, Lcom/gen5w/launcher/render/NaviStrip;->listen(Z)V

    .line 131
    const-wide/16 v4, 0x0

    sput-wide v4, Lcom/gen5w/launcher/render/NaviStrip;->askedAt:J

    .line 133
    :cond_24
    if-nez v0, :cond_36

    .line 134
    invoke-static {v3}, Lcom/gen5w/launcher/render/NaviStrip;->isMap(Landroid/content/ComponentName;)Z

    move-result v0

    if-nez v0, :cond_2e

    sput-boolean v2, Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z

    .line 135
    :cond_2e
    sput-boolean v2, Lcom/gen5w/launcher/render/NaviStrip;->inside:Z

    .line 136
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    .line 162
    :cond_33
    :goto_33
    return-wide v8

    :cond_34
    move v0, v2

    .line 128
    goto :goto_17

    .line 139
    :cond_36
    sput-boolean v1, Lcom/gen5w/launcher/render/NaviStrip;->inside:Z

    .line 140
    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z

    if-nez v0, :cond_33

    .line 141
    invoke-static {}, Lcom/gen5w/launcher/render/Playing;->read()Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 143
    sget-wide v4, Lcom/gen5w/launcher/render/NaviStrip;->askedAt:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7d0

    cmp-long v1, v4, v6

    if-lez v1, :cond_6b

    const-string v1, "bt"

    iget-object v4, v0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_62

    const-string v1, "radio"

    iget-object v4, v0, Lcom/gen5w/launcher/render/Playing;->source:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    .line 144
    :cond_62
    sput-wide v2, Lcom/gen5w/launcher/render/NaviStrip;->askedAt:J

    .line 145
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->pictures()V

    .line 146
    invoke-static {}, Lcom/gen5w/launcher/render/Playing;->read()Lcom/gen5w/launcher/render/Playing;

    move-result-object v0

    .line 148
    :cond_6b
    iget-object v1, v0, Lcom/gen5w/launcher/render/Playing;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_77

    .line 149
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->take()V

    goto :goto_33

    .line 152
    :cond_77
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Playing;->picture()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/gen5w/launcher/render/NaviStrip;->coverOf:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_93

    .line 153
    sget-object v1, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    const/16 v2, 0x5c

    invoke-virtual {v0, v1, v2}, Lcom/gen5w/launcher/render/Playing;->cover(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/render/NaviStrip;->cover:Landroid/graphics/Bitmap;

    .line 154
    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Playing;->picture()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/render/NaviStrip;->coverOf:Ljava/lang/String;

    .line 157
    :cond_93
    sget-object v1, Lcom/gen5w/launcher/render/NaviStrip;->cover:Landroid/graphics/Bitmap;

    .line 158
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->panel()Z

    move-result v2

    .line 159
    sget-object v3, Lcom/gen5w/launcher/render/NaviStrip;->MAIN:Landroid/os/Handler;

    new-instance v4, Lcom/gen5w/launcher/render/NaviStrip$2;

    invoke-direct {v4, v0, v1, v2}, Lcom/gen5w/launcher/render/NaviStrip$2;-><init>(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_33
.end method

.method private static panel()Z
    .registers 9

    .prologue
    const/4 v8, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 177
    :try_start_3
    sget-boolean v2, Lcom/gen5w/launcher/render/NaviStrip;->splitTried:Z

    if-nez v2, :cond_2d

    .line 178
    const/4 v2, 0x1

    sput-boolean v2, Lcom/gen5w/launcher/render/NaviStrip;->splitTried:Z

    .line 179
    const-string v2, "com.hkmc.split.manager.SplitScreenManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getInstance"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/content/Context;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    sget-object v6, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sput-object v2, Lcom/gen5w/launcher/render/NaviStrip;->split:Ljava/lang/Object;

    .line 181
    :cond_2d
    sget-object v2, Lcom/gen5w/launcher/render/NaviStrip;->split:Ljava/lang/Object;

    if-eqz v2, :cond_5f

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v3, Lcom/gen5w/launcher/render/NaviStrip;->split:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "isSplitScreenOn"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    sget-object v7, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sget-object v4, Lcom/gen5w/launcher/render/NaviStrip;->split:Ljava/lang/Object;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_5b} :catch_61

    move-result v2

    if-eqz v2, :cond_5f

    .line 184
    :goto_5e
    return v0

    :cond_5f
    move v0, v1

    .line 181
    goto :goto_5e

    .line 182
    :catch_61
    move-exception v0

    .line 183
    sput-object v8, Lcom/gen5w/launcher/render/NaviStrip;->split:Ljava/lang/Object;

    move v0, v1

    .line 184
    goto :goto_5e
.end method

.method private static pictures()V
    .registers 4

    .prologue
    .line 193
    :try_start_0
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->CLIENT:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "bt.art"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "radio.art"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "radio.art_frq"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;

    move-result-object v0

    iget-object v1, v0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    .line 194
    if-nez v1, :cond_21

    .line 202
    :goto_20
    return-void

    .line 195
    :cond_21
    const-string v0, "bt.art"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 196
    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_72

    :goto_35
    sput-object v0, Lcom/gen5w/launcher/ipc/CarPlayFix;->btArt:Ljava/lang/String;

    .line 197
    const-string v0, "radio.art"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/Playing;->radioArt:Ljava/lang/String;

    .line 198
    const-string v0, "radio.art_frq"

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/Playing;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/RadioCard;->tune(Ljava/lang/String;)F

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/Playing;->radioArtFrq:F
    :try_end_57
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_57} :catch_58

    goto :goto_20

    .line 199
    :catch_58
    move-exception v0

    .line 200
    const-string v1, "KmStrip"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pictures: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_20

    .line 196
    :cond_72
    :try_start_72
    const-string v0, ""
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_72 .. :try_end_74} :catch_58

    goto :goto_35
.end method

.method private static put(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;Z)V
    .registers 5

    .prologue
    .line 240
    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->dismissed:Z

    if-eqz v0, :cond_9

    .line 244
    :cond_8
    :goto_8
    return-void

    .line 241
    :cond_9
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    if-eqz v0, :cond_1e

    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->withPanel:Z

    if-ne p2, v0, :cond_1b

    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    iget-boolean v0, v0, Lcom/gen5w/launcher/render/NaviStrip$Strip;->day:Z

    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v1

    if-eq v0, v1, :cond_1e

    :cond_1b
    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->remove()V

    .line 242
    :cond_1e
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    if-nez v0, :cond_28

    invoke-static {p2}, Lcom/gen5w/launcher/render/NaviStrip;->add(Z)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 243
    :cond_28
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    invoke-virtual {v0, p0, p1}, Lcom/gen5w/launcher/render/NaviStrip$Strip;->set(Lcom/gen5w/launcher/render/Playing;Landroid/graphics/Bitmap;)V

    goto :goto_8
.end method

.method private static remove()V
    .registers 4

    .prologue
    .line 229
    sget-object v1, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    .line 230
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->view:Lcom/gen5w/launcher/render/NaviStrip$Strip;

    .line 231
    if-nez v1, :cond_8

    .line 237
    :goto_7
    return-void

    .line 233
    :cond_8
    :try_start_8
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_15} :catch_16

    goto :goto_7

    .line 234
    :catch_16
    move-exception v0

    .line 235
    const-string v1, "KmStrip"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "remove: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7
.end method

.method static take()V
    .registers 2

    .prologue
    .line 223
    sget-object v0, Lcom/gen5w/launcher/render/NaviStrip;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/NaviStrip$3;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/NaviStrip$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 226
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    .prologue
    .line 68
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 2

    .prologue
    .line 71
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 72
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->served:Z

    .line 73
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/NaviStrip;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/NaviStrip;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->start(Landroid/content/Context;)V

    .line 74
    sget-boolean v0, Lcom/gen5w/launcher/render/NaviStrip;->launcher:Z

    if-nez v0, :cond_13

    invoke-static {}, Lcom/gen5w/launcher/render/NaviStrip;->away()V

    .line 75
    :cond_13
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 5

    .prologue
    .line 77
    const/4 v0, 0x1

    return v0
.end method
