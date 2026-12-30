.class final Lcom/gen5w/launcher/render/StatusLine;
.super Landroid/view/View;
.source "StatusLine.java"


# static fields
.field private static final ALL:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/StatusLine;",
            ">;"
        }
    .end annotation
.end field

.field private static final AMBER:I = -0x46dc4

.field private static final BATTERY:I = 0x4

.field static final CELL:F = 50.0f

.field private static final GREEN:I = -0xcb3885

.field static final H:F = 56.0f

.field private static final HF:Ljava/lang/String; = "com.broadcom.bt.hfdevice.profile.action."

.field private static final KEEP:J = 0x1b7740L

.field static final LEVEL:Ljava/lang/String; = "com.broadcom.bt.hfdevice.profile.action.MOBIS_BT_BATTERY_LEVEL"

.field static final LINK:Ljava/lang/String; = "com.broadcom.bt.hfdevice.profile.action.CONNECTION_STATE_CHANGED"

.field private static final NET:I = 0x2

.field private static final NONE:I = 0x0

.field private static final OBD:I = 0x1

.field private static final PHONE:I = 0x3

.field private static final SIGNAL:I = 0x5

.field private static final TAG:Ljava/lang/String; = "KmStatus"

.field static final W:F = 250.0f

.field static final WPC:Ljava/lang/String; = "com.mobis.intent.action.WPC_STATUS_CHANGED"

.field static final WPC_X:Ljava/lang/String; = "com.mobis.intent.extra.WPC_STATUS"

.field static volatile bars:I

.field static volatile charger:I

.field private static ear:Landroid/content/BroadcastReceiver;

.field static volatile hands:Z

.field static volatile level:I

.field static volatile lostAt:J

.field static volatile net:I

.field static volatile obd:I

.field private static radio:Landroid/telephony/PhoneStateListener;

.field static volatile service:I


# instance fields
.field private final at:[F

.field private down:F

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final r:Landroid/graphics/RectF;

.field private volatile reader:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    const/4 v0, -0x1

    .line 50
    sput v0, Lcom/gen5w/launcher/render/StatusLine;->level:I

    .line 51
    sput v0, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    sput v0, Lcom/gen5w/launcher/render/StatusLine;->service:I

    .line 54
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/StatusLine;->ALL:Lcom/gen5w/launcher/render/Live;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 56
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    .line 57
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    .line 58
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    .line 59
    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_2c

    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    .line 62
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/gen5w/launcher/render/StatusLine;->down:F

    .line 66
    sget-object v0, Lcom/gen5w/launcher/render/StatusLine;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 67
    return-void

    .line 59
    nop

    :array_2c
    .array-data 4
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
        -0x40800000    # -1.0f
    .end array-data
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 40
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->before()V

    return-void
.end method

.method static synthetic access$100(Lcom/gen5w/launcher/render/StatusLine;)Ljava/lang/Thread;
    .registers 2

    .prologue
    .line 40
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .prologue
    .line 40
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->routes()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private battery(Landroid/graphics/Canvas;II)V
    .registers 15

    .prologue
    const/high16 v10, 0x40b00000    # 5.5f

    const v9, 0x4084cccd    # 4.15f

    const v8, 0x3f99999a    # 1.2f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v6, 0x1

    .line 321
    if-ne p3, v6, :cond_7e

    invoke-static {p2}, Lcom/gen5w/launcher/render/StatusLine;->pale(I)I

    move-result v0

    .line 322
    :goto_11
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 323
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const v2, 0x404ccccd    # 3.2f

    const v3, 0x41033333    # 8.2f

    const v4, 0x41eb3333    # 29.4f

    const v5, 0x41de6666    # 27.8f

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 324
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 325
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 326
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const v1, 0x41fccccd    # 31.6f

    const/high16 v2, 0x41600000    # 14.0f

    const/high16 v3, 0x42080000    # 34.0f

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 327
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v8, v8, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 328
    if-lez p3, :cond_8a

    .line 329
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->charging()Z

    move-result v0

    if-eqz v0, :cond_80

    const v0, -0xcb3885

    .line 330
    :goto_4f
    if-ne p3, v6, :cond_55

    invoke-static {v0}, Lcom/gen5w/launcher/render/StatusLine;->pale(I)I

    move-result v0

    :cond_55
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 331
    const/4 v0, 0x0

    :goto_59
    sget v1, Lcom/gen5w/launcher/render/StatusLine;->level:I

    if-ge v0, v1, :cond_8a

    .line 332
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const v2, 0x40c9999a    # 6.3f

    int-to-float v3, v0

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    const v3, 0x41366666    # 11.4f

    const v4, 0x411b3333    # 9.7f

    int-to-float v5, v0

    mul-float/2addr v5, v9

    add-float/2addr v4, v5

    const v5, 0x41c4cccd    # 24.6f

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 333
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v7, v7, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 331
    add-int/lit8 v0, v0, 0x1

    goto :goto_59

    :cond_7e
    move v0, p2

    .line 321
    goto :goto_11

    .line 329
    :cond_80
    sget v0, Lcom/gen5w/launcher/render/StatusLine;->level:I

    if-gt v0, v6, :cond_88

    const v0, -0x46dc4

    goto :goto_4f

    :cond_88
    move v0, p2

    goto :goto_4f

    .line 336
    :cond_8a
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->charging()Z

    move-result v0

    if-nez v0, :cond_91

    .line 341
    :goto_90
    return-void

    .line 337
    :cond_91
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 338
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_ac

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->path([F)V

    .line 339
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 340
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_90

    .line 338
    nop

    :array_ac
    .array-data 4
        0x41926666    # 18.3f
        0x411ccccd    # 9.8f
        0x41366666    # 11.4f
        0x419b3333    # 19.4f
        0x4179999a    # 15.6f
        0x419b3333    # 19.4f
        0x4164cccd    # 14.3f
        0x41d1999a    # 26.2f
        0x41a9999a    # 21.2f
        0x4184cccd    # 16.6f
        0x41880000    # 17.0f
        0x4184cccd    # 16.6f
    .end array-data
.end method

.method private static before()V
    .registers 5

    .prologue
    .line 152
    :try_start_0
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    .line 153
    if-eqz v0, :cond_26

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-class v2, Landroid/bluetooth/BluetoothAdapter;

    const-string v3, "getConnectionState"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/StatusLine;->hands:Z
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 157
    :cond_26
    :goto_26
    return-void

    .line 154
    :catch_27
    move-exception v0

    .line 155
    const-string v1, "KmStatus"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bluetooth: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26
.end method

.method private static c(I)I
    .registers 3

    .prologue
    .line 318
    const v0, 0xffffff

    and-int/2addr v0, p0

    const/high16 v1, 0x48000000    # 131072.0f

    or-int/2addr v0, v1

    return v0
.end method

.method private car(Landroid/graphics/Canvas;IZ)V
    .registers 13

    .prologue
    const v8, 0x40d33333    # 6.6f

    const v7, 0x404ccccd    # 3.2f

    const v6, 0x41d1999a    # 26.2f

    const v5, 0x40c66666    # 6.2f

    const/high16 v4, 0x41840000    # 16.5f

    .line 377
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 378
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 379
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v8, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 380
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x4119999a    # 9.6f

    const v2, 0x4109999a    # 8.6f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 381
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41266666    # 10.4f

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v1, v5, v2, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 382
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41b80000    # 23.0f

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 383
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41cccccd    # 25.6f

    const v2, 0x41d33333    # 26.4f

    const v3, 0x4109999a    # 8.6f

    invoke-virtual {v0, v1, v5, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 384
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41eb3333    # 29.4f

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 385
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v8, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 386
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41eb3333    # 29.4f

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 387
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x42033333    # 32.8f

    const v2, 0x42033333    # 32.8f

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 388
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x42033333    # 32.8f

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 389
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 390
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v7, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 391
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v4, v8, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 392
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 393
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x40eccccd    # 7.4f

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 394
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x40eccccd    # 7.4f

    const v2, 0x41ee6666    # 29.8f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 395
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41e4cccd    # 28.6f

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 396
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const v1, 0x41e4cccd    # 28.6f

    const v2, 0x41ee6666    # 29.8f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 397
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 398
    if-eqz p3, :cond_b7

    const p2, -0xcb3885

    :cond_b7
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 399
    const v0, 0x4119999a    # 9.6f

    const v1, 0x41ab3333    # 21.4f

    const v2, 0x3ff33333    # 1.9f

    iget-object v3, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 400
    const v0, 0x41d33333    # 26.4f

    const v1, 0x41ab3333    # 21.4f

    const v2, 0x3ff33333    # 1.9f

    iget-object v3, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 401
    return-void
.end method

.method static charging()Z
    .registers 2

    .prologue
    .line 91
    sget v0, Lcom/gen5w/launcher/render/StatusLine;->charger:I

    if-lez v0, :cond_c

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->charger:I

    const/16 v1, 0xf

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method private full(I)V
    .registers 4

    .prologue
    .line 294
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 296
    return-void
.end method

.method static heard(Landroid/content/Intent;J)V
    .registers 8

    .prologue
    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, -0x1

    .line 72
    if-nez p0, :cond_1a

    const/4 v0, 0x0

    .line 73
    :goto_6
    const-string v1, "com.broadcom.bt.hfdevice.profile.action.MOBIS_BT_BATTERY_LEVEL"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 74
    const-string v0, "LEVEL"

    invoke-virtual {p0, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 75
    if-ltz v0, :cond_19

    const/4 v1, 0x5

    if-le v0, v1, :cond_1f

    .line 89
    :cond_19
    return-void

    .line 72
    :cond_1a
    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 76
    :cond_1f
    sput v0, Lcom/gen5w/launcher/render/StatusLine;->level:I

    .line 77
    sput-boolean v4, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    .line 88
    :cond_23
    :goto_23
    sget-object v0, Lcom/gen5w/launcher/render/StatusLine;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/StatusLine;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/StatusLine;->postInvalidate()V

    goto :goto_2d

    .line 78
    :cond_3d
    const-string v1, "com.broadcom.bt.hfdevice.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 79
    const-string v0, "android.bluetooth.profile.extra.STATE"

    invoke-virtual {p0, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 80
    const/4 v1, 0x2

    if-ne v0, v1, :cond_51

    sput-boolean v4, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    goto :goto_23

    .line 81
    :cond_51
    if-nez v0, :cond_23

    sget-boolean v0, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    if-eqz v0, :cond_23

    .line 82
    sput-boolean v3, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    .line 83
    sput-wide p1, Lcom/gen5w/launcher/render/StatusLine;->lostAt:J

    goto :goto_23

    .line 85
    :cond_5c
    const-string v1, "com.mobis.intent.action.WPC_STATUS_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 86
    const-string v0, "com.mobis.intent.extra.WPC_STATUS"

    invoke-virtual {p0, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/render/StatusLine;->charger:I

    goto :goto_23
.end method

.method static known(IJ)I
    .registers 10

    .prologue
    const/4 v0, 0x0

    .line 95
    sget v1, Lcom/gen5w/launcher/render/StatusLine;->level:I

    if-gez v1, :cond_6

    .line 97
    :cond_5
    :goto_5
    return v0

    .line 96
    :cond_6
    sget-boolean v1, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    if-eqz v1, :cond_c

    const/4 v0, 0x2

    goto :goto_5

    .line 97
    :cond_c
    if-lez p0, :cond_5

    sget-wide v2, Lcom/gen5w/launcher/render/StatusLine;->lostAt:J

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_5

    sget-wide v2, Lcom/gen5w/launcher/render/StatusLine;->lostAt:J

    sub-long v2, p1, v2

    const-wide/32 v4, 0x1b7740

    cmp-long v1, v2, v4

    if-gez v1, :cond_5

    const/4 v0, 0x1

    goto :goto_5
.end method

.method static levelOf(Ljava/lang/Object;)I
    .registers 6

    .prologue
    .line 164
    const/4 v1, 0x0

    const/4 v2, 0x4

    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "getLevel"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I
    :try_end_23
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_23} :catch_25

    move-result v0

    .line 167
    :goto_24
    return v0

    .line 165
    :catch_25
    move-exception v0

    .line 166
    const-string v1, "KmStatus"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "level: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    const/4 v0, -0x1

    goto :goto_24
.end method

.method private line(I)V
    .registers 4

    .prologue
    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 287
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    const v1, 0x4019999a    # 2.4f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 288
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 289
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 290
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 291
    return-void
.end method

.method private static declared-synchronized listen(Landroid/content/Context;)V
    .registers 6

    .prologue
    .line 201
    const-class v1, Lcom/gen5w/launcher/render/StatusLine;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/StatusLine;->ear:Landroid/content/BroadcastReceiver;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_43

    if-eqz v0, :cond_9

    .line 214
    :goto_7
    monitor-exit v1

    return-void

    .line 202
    :cond_9
    :try_start_9
    new-instance v0, Lcom/gen5w/launcher/render/StatusLine$2;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/StatusLine$2;-><init>()V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_43

    .line 206
    :try_start_e
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.broadcom.bt.hfdevice.profile.action.MOBIS_BT_BATTERY_LEVEL"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 207
    const-string v3, "com.broadcom.bt.hfdevice.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 208
    const-string v3, "com.mobis.intent.action.WPC_STATUS_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 209
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 210
    sput-object v0, Lcom/gen5w/launcher/render/StatusLine;->ear:Landroid/content/BroadcastReceiver;
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_28} :catch_29
    .catchall {:try_start_e .. :try_end_28} :catchall_43

    goto :goto_7

    .line 211
    :catch_29
    move-exception v0

    .line 212
    :try_start_2a
    const-string v2, "KmStatus"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "listen: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_42
    .catchall {:try_start_2a .. :try_end_42} :catchall_43

    goto :goto_7

    .line 201
    :catchall_43
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static modem(II)V
    .registers 4

    .prologue
    .line 172
    sget v0, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    if-ne p0, v0, :cond_9

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->service:I

    if-ne p1, v0, :cond_9

    .line 176
    :cond_8
    return-void

    .line 173
    :cond_9
    sput p0, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    .line 174
    sput p1, Lcom/gen5w/launcher/render/StatusLine;->service:I

    .line 175
    sget-object v0, Lcom/gen5w/launcher/render/StatusLine;->ALL:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_17
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/StatusLine;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/StatusLine;->postInvalidate()V

    goto :goto_17
.end method

.method static netOf(Ljava/lang/String;)I
    .registers 7

    .prologue
    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v0, 0x0

    .line 121
    if-nez p0, :cond_7

    .line 125
    :cond_6
    :goto_6
    return v0

    .line 122
    :cond_7
    const-string v4, "wlan"

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_11

    move v0, v1

    goto :goto_6

    .line 123
    :cond_11
    const-string v4, "bnep"

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_21

    const-string v4, "bt"

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_23

    :cond_21
    move v0, v3

    goto :goto_6

    .line 124
    :cond_23
    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "usb"

    aput-object v5, v4, v0

    const-string v5, "rndis"

    aput-object v5, v4, v1

    const-string v1, "ncm"

    aput-object v1, v4, v3

    const-string v1, "eth"

    aput-object v1, v4, v2

    array-length v3, v4

    move v1, v0

    :goto_38
    if-ge v1, v3, :cond_6

    aget-object v5, v4, v1

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_44

    move v0, v2

    goto :goto_6

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_38
.end method

.method static obdOf(Ljava/util/Map;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 129
    if-eqz p0, :cond_11

    const-string v0, "1"

    const-string v2, "parked"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_11
    move v0, v1

    .line 131
    :goto_12
    return v0

    .line 130
    :cond_13
    const-string v0, "obd"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 131
    const-string v2, "on"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    const-string v2, "paused"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    :cond_2b
    const/4 v0, 0x1

    goto :goto_12

    :cond_2d
    const-string v2, "nocar"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3d

    const-string v2, "sleep"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    :cond_3d
    const/4 v0, 0x2

    goto :goto_12

    :cond_3f
    move v0, v1

    goto :goto_12
.end method

.method private static pale(I)I
    .registers 3

    .prologue
    .line 283
    const v0, 0xffffff

    and-int/2addr v0, p0

    const/high16 v1, 0x70000000

    or-int/2addr v0, v1

    return v0
.end method

.method private varargs path([F)V
    .registers 6

    .prologue
    .line 299
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 300
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 301
    const/4 v0, 0x2

    :goto_11
    array-length v1, p1

    if-ge v0, v1, :cond_22

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    aget v2, p1, v0

    add-int/lit8 v3, v0, 0x1

    aget v3, p1, v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_11

    .line 302
    :cond_22
    return-void
.end method

.method private static radio(Landroid/content/Context;)V
    .registers 5

    .prologue
    .line 179
    sget-object v0, Lcom/gen5w/launcher/render/StatusLine;->radio:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_5

    .line 197
    :cond_4
    :goto_4
    return-void

    .line 181
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 182
    if-eqz v0, :cond_4

    .line 183
    new-instance v1, Lcom/gen5w/launcher/render/StatusLine$1;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/StatusLine$1;-><init>()V

    .line 192
    const/16 v2, 0x101

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 193
    sput-object v1, Lcom/gen5w/launcher/render/StatusLine;->radio:Landroid/telephony/PhoneStateListener;
    :try_end_1f
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_1f} :catch_20

    goto :goto_4

    .line 194
    :catch_20
    move-exception v0

    .line 195
    const-string v1, "KmStatus"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "modem: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4
.end method

.method private declared-synchronized read(Z)V
    .registers 4

    .prologue
    .line 233
    monitor-enter p0

    if-nez p1, :cond_8

    .line 234
    const/4 v0, 0x0

    :try_start_4
    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_21

    .line 255
    :cond_6
    :goto_6
    monitor-exit p0

    return-void

    .line 237
    :cond_8
    :try_start_8
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;

    if-nez v0, :cond_6

    .line 238
    new-instance v0, Lcom/gen5w/launcher/render/StatusLine$3;

    const-string v1, "km-status"

    invoke-direct {v0, p0, v1}, Lcom/gen5w/launcher/render/StatusLine$3;-><init>(Lcom/gen5w/launcher/render/StatusLine;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;

    .line 253
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 254
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_20
    .catchall {:try_start_8 .. :try_end_20} :catchall_21

    goto :goto_6

    .line 233
    :catchall_21
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static route(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .prologue
    const/4 v9, 0x6

    const/4 v3, 0x0

    .line 102
    const/4 v2, 0x0

    .line 104
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v4, v3

    move v0, v3

    :goto_c
    if-ge v4, v6, :cond_42

    aget-object v1, v5, v4

    .line 105
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v7, "\\s+"

    invoke-virtual {v1, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 106
    array-length v1, v7

    const/4 v8, 0x2

    if-lt v1, v8, :cond_29

    const-string v1, "00000000"

    const/4 v8, 0x1

    aget-object v8, v7, v8

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    .line 104
    :cond_29
    :goto_29
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_c

    .line 109
    :cond_2d
    :try_start_2d
    array-length v1, v7

    if-le v1, v9, :cond_43

    const/4 v1, 0x6

    aget-object v1, v7, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_36
    .catch Ljava/lang/NumberFormatException; {:try_start_2d .. :try_end_36} :catch_3f

    move-result v1

    .line 113
    :goto_37
    if-eqz v2, :cond_3b

    if-ge v1, v0, :cond_29

    .line 114
    :cond_3b
    aget-object v2, v7, v3

    move v0, v1

    .line 115
    goto :goto_29

    .line 110
    :catch_3f
    move-exception v1

    move v1, v3

    goto :goto_37

    .line 117
    :cond_42
    return-object v2

    :cond_43
    move v1, v3

    goto :goto_37
.end method

.method private static routes()Ljava/lang/String;
    .registers 4

    .prologue
    .line 135
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 137
    :try_start_5
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    const-string v3, "/proc/net/route"

    invoke-direct {v0, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_11
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_11} :catch_26

    .line 139
    :goto_11
    :try_start_11
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_21

    goto :goto_11

    .line 141
    :catchall_21
    move-exception v0

    :try_start_22
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 142
    throw v0
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_22 .. :try_end_26} :catch_26

    .line 143
    :catch_26
    move-exception v0

    .line 146
    :goto_27
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 141
    :cond_2c
    :try_start_2c
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_2f
    .catch Ljava/lang/Throwable; {:try_start_2c .. :try_end_2f} :catch_26

    goto :goto_27
.end method

.method private screen(Landroid/graphics/Canvas;IZ)V
    .registers 11

    .prologue
    const v2, 0x41f26666    # 30.3f

    const/high16 v6, 0x40a00000    # 5.0f

    .line 345
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 346
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const v1, 0x404ccccd    # 3.2f

    const v3, 0x40b66666    # 5.7f

    const v4, 0x42033333    # 32.8f

    const v5, 0x41c9999a    # 25.2f

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 347
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v6, v6, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 348
    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v3, 0x41c00000    # 24.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    move-object v0, p1

    move v4, v2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 349
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 350
    if-eqz p3, :cond_46

    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_52

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->path([F)V

    .line 352
    :goto_39
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 353
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 354
    return-void

    .line 351
    :cond_46
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_62

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->path([F)V

    goto :goto_39

    .line 350
    nop

    :array_52
    .array-data 4
        0x4169999a    # 14.6f
        0x41266666    # 10.4f
        0x41b80000    # 23.0f
        0x41773333    # 15.45f
        0x4169999a    # 14.6f
        0x41a40000    # 20.5f
    .end array-data

    .line 351
    :array_62
    .array-data 4
        0x41900000    # 18.0f
        0x4119999a    # 9.6f
        0x41b80000    # 23.0f
        0x41a80000    # 21.0f
        0x41900000    # 18.0f
        0x41933333    # 18.4f
        0x41500000    # 13.0f
        0x41a80000    # 21.0f
    .end array-data
.end method

.method private signal(Landroid/graphics/Canvas;I)V
    .registers 15

    .prologue
    const/high16 v3, 0x41500000    # 13.0f

    const v11, 0x40eccccd    # 7.4f

    const v2, 0x40d33333    # 6.6f

    const/high16 v1, 0x40a00000    # 5.0f

    const v10, 0x3fb33333    # 1.4f

    .line 306
    sget v0, Lcom/gen5w/launcher/render/StatusLine;->service:I

    if-lez v0, :cond_49

    const/4 v0, 0x1

    .line 307
    :goto_12
    const/4 v4, 0x0

    move v5, v4

    :goto_14
    const/4 v4, 0x4

    if-ge v5, v4, :cond_50

    .line 308
    if-nez v0, :cond_4b

    sget v4, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    if-ge v5, v4, :cond_4b

    move v4, p2

    :goto_1e
    invoke-direct {p0, v4}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 309
    iget-object v4, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const v6, 0x40866666    # 4.2f

    int-to-float v7, v5

    mul-float/2addr v7, v11

    add-float/2addr v6, v7

    const v7, 0x41b33333    # 22.4f

    int-to-float v8, v5

    const v9, 0x40a66666    # 5.2f

    mul-float/2addr v8, v9

    sub-float/2addr v7, v8

    const v8, 0x4119999a    # 9.6f

    int-to-float v9, v5

    mul-float/2addr v9, v11

    add-float/2addr v8, v9

    const v9, 0x41eb3333    # 29.4f

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 310
    iget-object v4, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v10, v10, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 307
    add-int/lit8 v4, v5, 0x1

    move v5, v4

    goto :goto_14

    .line 306
    :cond_49
    const/4 v0, 0x0

    goto :goto_12

    .line 308
    :cond_4b
    invoke-static {p2}, Lcom/gen5w/launcher/render/StatusLine;->c(I)I

    move-result v4

    goto :goto_1e

    .line 312
    :cond_50
    if-nez v0, :cond_53

    .line 316
    :goto_52
    return-void

    .line 313
    :cond_53
    const v0, -0x46dc4

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 314
    const v4, 0x4169999a    # 14.6f

    iget-object v5, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 315
    const v8, 0x4169999a    # 14.6f

    iget-object v9, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    move-object v4, p1

    move v5, v3

    move v6, v2

    move v7, v1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_52
.end method

.method private tooth(Landroid/graphics/Canvas;I)V
    .registers 5

    .prologue
    .line 357
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 358
    const/16 v0, 0xc

    new-array v0, v0, [F

    fill-array-data v0, :array_16

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->path([F)V

    .line 359
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 360
    return-void

    .line 358
    nop

    :array_16
    .array-data 4
        0x41266666    # 10.4f
        0x413ccccd    # 11.8f
        0x41c9999a    # 25.2f
        0x41c1999a    # 24.2f
        0x41900000    # 18.0f
        0x41f66666    # 30.8f
        0x41900000    # 18.0f
        0x40a66666    # 5.2f
        0x41c9999a    # 25.2f
        0x413ccccd    # 11.8f
        0x41266666    # 10.4f
        0x41c1999a    # 24.2f
    .end array-data
.end method

.method private waves(Landroid/graphics/Canvas;II)V
    .registers 13

    .prologue
    const/high16 v8, 0x41e00000    # 28.0f

    const/high16 v7, 0x41900000    # 18.0f

    .line 363
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->line(I)V

    .line 364
    const v0, 0x40eccccd    # 7.4f

    move v6, v0

    :goto_b
    const/high16 v0, 0x41b00000    # 22.0f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_31

    .line 365
    iget-object v0, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    sub-float v1, v7, v6

    sub-float v2, v8, v6

    add-float v3, v7, v6

    add-float v4, v8, v6

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 366
    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->r:Landroid/graphics/RectF;

    const/high16 v2, 0x43610000    # 225.0f

    const/high16 v3, 0x42b40000    # 90.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 364
    const v0, 0x40dccccd    # 6.9f

    add-float/2addr v0, v6

    move v6, v0

    goto :goto_b

    .line 368
    :cond_31
    invoke-direct {p0, p2}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 369
    const v0, 0x41e1999a    # 28.2f

    const/high16 v1, 0x40200000    # 2.5f

    iget-object v2, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v7, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 370
    const/4 v0, 0x1

    if-ne p3, v0, :cond_42

    .line 373
    :goto_41
    return-void

    .line 371
    :cond_42
    const/4 v0, 0x2

    if-ne p3, v0, :cond_5a

    const v0, -0xc74208

    :goto_48
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->full(I)V

    .line 372
    const v0, 0x41f4cccd    # 30.6f

    const v1, 0x41dccccd    # 27.6f

    const v2, 0x404ccccd    # 3.2f

    iget-object v3, p0, Lcom/gen5w/launcher/render/StatusLine;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_41

    .line 371
    :cond_5a
    const v0, -0xcb3885

    goto :goto_48
.end method

.method static words(IIJ)Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v2, 0x2

    const/4 v4, 0x1

    .line 412
    if-ne p0, v4, :cond_e

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    if-ne v0, v4, :cond_b

    const-string v0, "OBD \uc5f0\uacb0\ub428"

    .line 418
    :goto_a
    return-object v0

    .line 412
    :cond_b
    const-string v0, "OBD \uc5b4\ub311\ud130\ub294 \uc5f0\uacb0\ub410\uc9c0\ub9cc \ucc28\uc5d0\uc11c \uac12\uc774 \uc624\uc9c0 \uc54a\uc544\uc694"

    goto :goto_a

    .line 413
    :cond_e
    if-ne p0, v2, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ud734\ub300\ud3f0 \uc778\ud130\ub137 \uc5f0\uacb0\ub428 ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->net:I

    if-ne v0, v4, :cond_30

    const-string v0, "Wi-Fi"

    :goto_21
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_30
    sget v0, Lcom/gen5w/launcher/render/StatusLine;->net:I

    if-ne v0, v2, :cond_37

    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \ud14c\ub354\ub9c1"

    goto :goto_21

    :cond_37
    const-string v0, "\ucf00\uc774\ube14"

    goto :goto_21

    .line 414
    :cond_3a
    const/4 v0, 0x3

    if-ne p0, v0, :cond_4a

    if-ne p1, v4, :cond_42

    const-string v0, "\uce74\ud50c\ub808\uc774 \uc5f0\uacb0\ub428"

    goto :goto_a

    :cond_42
    if-ne p1, v2, :cond_47

    const-string v0, "\uc548\ub4dc\ub85c\uc774\ub4dc \uc624\ud1a0 \uc5f0\uacb0\ub428"

    goto :goto_a

    :cond_47
    const-string v0, "\ube14\ub8e8\ud22c\uc2a4 \uc5f0\uacb0\ub428"

    goto :goto_a

    .line 415
    :cond_4a
    const/4 v0, 0x5

    if-ne p0, v0, :cond_8a

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->service:I

    if-lez v0, :cond_54

    const-string v0, "\ucc28\ub7c9 \ud1b5\uc2e0\ub9dd\uc5d0 \uc5f0\uacb0\ub418\uc9c0 \uc54a\uc558\uc5b4\uc694"

    goto :goto_a

    :cond_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\ucc28\ub7c9 \ud1b5\uc2e0\ub9dd \uc5f0\uacb0\ub428"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    if-ltz v0, :cond_87

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u00b7 \uc2e0\ud638 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/4\uce78"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_7e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_87
    const-string v0, ""

    goto :goto_7e

    .line 416
    :cond_8a
    const/4 v0, 0x4

    if-eq p0, v0, :cond_90

    const/4 v0, 0x0

    goto/16 :goto_a

    .line 417
    :cond_90
    invoke-static {p1, p2, p3}, Lcom/gen5w/launcher/render/StatusLine;->known(IJ)I

    move-result v0

    .line 418
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v0, :cond_cc

    const-string v0, "\ud734\ub300\ud3f0 \ubc30\ud130\ub9ac \uac12 \uc5c6\uc74c"

    :goto_9d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 419
    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->charging()Z

    move-result v0

    if-eqz v0, :cond_f3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u00b7 \ubb34\uc120\ucda9\uc804 \uc911 (\uc0c1\ud0dc "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/gen5w/launcher/render/StatusLine;->charger:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_a

    .line 418
    :cond_cc
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\ud734\ub300\ud3f0 \ubc30\ud130\ub9ac "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/gen5w/launcher/render/StatusLine;->level:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/5\uce78"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-ne v0, v4, :cond_f0

    const-string v0, " (\uce74\ud50c\ub808\uc774 \uc5f0\uacb0 \uc804 \uac12)"

    :goto_e7
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9d

    :cond_f0
    const-string v0, ""

    goto :goto_e7

    .line 419
    :cond_f3
    const-string v0, ""

    goto :goto_c2
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .registers 2

    .prologue
    .line 217
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 218
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/StatusLine;->listen(Landroid/content/Context;)V

    .line 219
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/StatusLine;->radio(Landroid/content/Context;)V

    .line 220
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .prologue
    .line 223
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->read(Z)V

    .line 224
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 225
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .prologue
    const/4 v12, 0x2

    const/high16 v4, 0x437a0000    # 250.0f

    const/4 v7, 0x5

    const/4 v3, 0x0

    const/4 v2, 0x1

    .line 260
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getWidth()I

    move-result v0

    if-gtz v0, :cond_d

    .line 281
    :goto_c
    return-void

    .line 261
    :cond_d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 262
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v4

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v5, 0x42600000    # 56.0f

    div-float/2addr v1, v5

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 263
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v0

    if-eqz v0, :cond_7c

    const v0, -0xe1dad3

    :goto_2a
    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->linked()I

    move-result v8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static {v8, v10, v11}, Lcom/gen5w/launcher/render/StatusLine;->known(IJ)I

    move-result v9

    .line 264
    const/4 v1, 0x6

    new-array v10, v1, [Z

    aput-boolean v3, v10, v3

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    if-lez v1, :cond_80

    move v1, v2

    :goto_40
    aput-boolean v1, v10, v2

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->net:I

    if-lez v1, :cond_82

    move v1, v2

    :goto_47
    aput-boolean v1, v10, v12

    const/4 v5, 0x3

    if-gtz v8, :cond_50

    sget-boolean v1, Lcom/gen5w/launcher/render/StatusLine;->hands:Z

    if-eqz v1, :cond_84

    :cond_50
    move v1, v2

    :goto_51
    aput-boolean v1, v10, v5

    const/4 v5, 0x4

    if-gtz v9, :cond_5c

    invoke-static {}, Lcom/gen5w/launcher/render/StatusLine;->charging()Z

    move-result v1

    if-eqz v1, :cond_86

    :cond_5c
    move v1, v2

    :goto_5d
    aput-boolean v1, v10, v5

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->service:I

    if-gez v1, :cond_67

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    if-ltz v1, :cond_88

    :cond_67
    move v1, v2

    :goto_68
    aput-boolean v1, v10, v7

    move v6, v7

    move v1, v4

    .line 266
    :goto_6c
    if-lt v6, v2, :cond_dc

    .line 267
    iget-object v4, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    const/high16 v5, -0x40800000    # -1.0f

    aput v5, v4, v6

    .line 268
    aget-boolean v4, v10, v6

    if-nez v4, :cond_8a

    .line 266
    :goto_78
    add-int/lit8 v4, v6, -0x1

    move v6, v4

    goto :goto_6c

    .line 263
    :cond_7c
    const v0, -0xe0a07

    goto :goto_2a

    :cond_80
    move v1, v3

    .line 264
    goto :goto_40

    :cond_82
    move v1, v3

    goto :goto_47

    :cond_84
    move v1, v3

    goto :goto_51

    :cond_86
    move v1, v3

    goto :goto_5d

    :cond_88
    move v1, v3

    goto :goto_68

    .line 269
    :cond_8a
    iget-object v4, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    const/high16 v5, 0x42480000    # 50.0f

    sub-float v5, v1, v5

    aput v5, v4, v6

    .line 270
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 271
    const/high16 v1, 0x40e00000    # 7.0f

    add-float/2addr v1, v5

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {p1, v1, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 272
    if-ne v6, v7, :cond_a7

    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/StatusLine;->signal(Landroid/graphics/Canvas;I)V

    .line 278
    :goto_a2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    move v1, v5

    goto :goto_78

    .line 273
    :cond_a7
    const/4 v1, 0x4

    if-ne v6, v1, :cond_ae

    invoke-direct {p0, p1, v0, v9}, Lcom/gen5w/launcher/render/StatusLine;->battery(Landroid/graphics/Canvas;II)V

    goto :goto_a2

    .line 274
    :cond_ae
    if-ne v6, v12, :cond_b6

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->net:I

    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/StatusLine;->waves(Landroid/graphics/Canvas;II)V

    goto :goto_a2

    .line 275
    :cond_b6
    if-ne v6, v2, :cond_cd

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    if-ne v1, v2, :cond_c6

    move v1, v0

    :goto_bd
    sget v4, Lcom/gen5w/launcher/render/StatusLine;->obd:I

    if-ne v4, v2, :cond_cb

    move v4, v2

    :goto_c2
    invoke-direct {p0, p1, v1, v4}, Lcom/gen5w/launcher/render/StatusLine;->car(Landroid/graphics/Canvas;IZ)V

    goto :goto_a2

    :cond_c6
    invoke-static {v0}, Lcom/gen5w/launcher/render/StatusLine;->pale(I)I

    move-result v1

    goto :goto_bd

    :cond_cb
    move v4, v3

    goto :goto_c2

    .line 276
    :cond_cd
    if-lez v8, :cond_d8

    if-ne v8, v2, :cond_d6

    move v1, v2

    :goto_d2
    invoke-direct {p0, p1, v0, v1}, Lcom/gen5w/launcher/render/StatusLine;->screen(Landroid/graphics/Canvas;IZ)V

    goto :goto_a2

    :cond_d6
    move v1, v3

    goto :goto_d2

    .line 277
    :cond_d8
    invoke-direct {p0, p1, v0}, Lcom/gen5w/launcher/render/StatusLine;->tooth(Landroid/graphics/Canvas;I)V

    goto :goto_a2

    .line 280
    :cond_dc
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_c
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x1

    .line 423
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/high16 v3, 0x437a0000    # 250.0f

    mul-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getWidth()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 424
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-nez v3, :cond_24

    .line 425
    iput v2, p0, Lcom/gen5w/launcher/render/StatusLine;->down:F

    .line 426
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/StatusLine;->sign(F)I

    move-result v2

    if-eqz v2, :cond_22

    .line 433
    :cond_21
    :goto_21
    return v0

    :cond_22
    move v0, v1

    .line 426
    goto :goto_21

    .line 428
    :cond_24
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    if-ne v3, v0, :cond_5a

    iget v3, p0, Lcom/gen5w/launcher/render/StatusLine;->down:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5a

    iget v3, p0, Lcom/gen5w/launcher/render/StatusLine;->down:F

    invoke-virtual {p0, v3}, Lcom/gen5w/launcher/render/StatusLine;->sign(F)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/StatusLine;->sign(F)I

    move-result v4

    if-ne v3, v4, :cond_5a

    .line 429
    invoke-virtual {p0, v2}, Lcom/gen5w/launcher/render/StatusLine;->sign(F)I

    move-result v2

    invoke-static {}, Lcom/gen5w/launcher/render/MusicSource;->linked()I

    move-result v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/gen5w/launcher/render/StatusLine;->words(IIJ)Ljava/lang/String;

    move-result-object v2

    .line 430
    if-eqz v2, :cond_5a

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/StatusLine;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 432
    :cond_5a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_21

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/gen5w/launcher/render/StatusLine;->down:F

    goto :goto_21
.end method

.method protected onWindowVisibilityChanged(I)V
    .registers 3

    .prologue
    .line 228
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 229
    if-nez p1, :cond_a

    const/4 v0, 0x1

    :goto_6
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/render/StatusLine;->read(Z)V

    .line 230
    return-void

    .line 229
    :cond_a
    const/4 v0, 0x0

    goto :goto_6
.end method

.method sign(F)I
    .registers 5

    .prologue
    .line 407
    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x5

    if-gt v0, v1, :cond_24

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    aget v1, v1, v0

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_21

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    aget v1, v1, v0

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_21

    iget-object v1, p0, Lcom/gen5w/launcher/render/StatusLine;->at:[F

    aget v1, v1, v0

    const/high16 v2, 0x42480000    # 50.0f

    add-float/2addr v1, v2

    cmpg-float v1, p1, v1

    if-gez v1, :cond_21

    .line 408
    :goto_20
    return v0

    .line 407
    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 408
    :cond_24
    const/4 v0, 0x0

    goto :goto_20
.end method
