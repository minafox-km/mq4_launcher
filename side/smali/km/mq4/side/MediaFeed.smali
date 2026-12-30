.class final Lkm/mq4/side/MediaFeed;
.super Ljava/lang/Object;
.source "MediaFeed.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lkm/mq4/side/MediaFeed$Src;
    }
.end annotation


# static fields
.field static final AA:Ljava/lang/String; = "com.hkmc.gpmaudio.widgetupdate"

.field private static final ALL:[Lkm/mq4/side/MediaFeed$Src;

.field static final BT:Ljava/lang/String; = "com.hkmc.audio.btaudio.widgetupdate"

.field static final CARPLAY:Ljava/lang/String; = "com.hkmc.dipoaudio.widgetupdate"

.field private static final CONN:Landroid/content/ServiceConnection;

.field static final CP_NEXT:I = 0x1

.field static final CP_PLAY_PAUSE:I = 0x3

.field static final CP_PREV:I = 0x2

.field static final DAB:Ljava/lang/String; = "com.hkmc.radio.dab.widgetupdate"

.field private static final LISTENERS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field static final RADIO:Ljava/lang/String; = "com.hkmc.radio.widgetupdate"

.field static final REQUEST:Ljava/lang/String; = "com.hkmc.request.widgetupdate"

.field static final USB:Ljava/lang/String; = "com.hkmc.audio.usb.widgetupdate"

.field private static app:Landroid/content/Context;

.field private static volatile binding:Z

.field private static btArtAt:J

.field private static volatile current:Lkm/mq4/side/MediaFeed$Src;

.field private static main:Landroid/os/Handler;

.field private static volatile pending:I

.field private static refreshAt:J

.field private static volatile remote:Ljava/lang/Object;

.field private static started:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .prologue
    .line 51
    const/4 v0, 0x6

    new-array v0, v0, [Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x0

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "carplay"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "bt"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x2

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "usb"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x3

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "aa"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x4

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "radio"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-instance v2, Lkm/mq4/side/MediaFeed$Src;

    const-string v3, "dab"

    invoke-direct {v2, v3}, Lkm/mq4/side/MediaFeed$Src;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    sput-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    .line 324
    new-instance v0, Lkm/mq4/side/MediaFeed$4;

    invoke-direct {v0}, Lkm/mq4/side/MediaFeed$4;-><init>()V

    sput-object v0, Lkm/mq4/side/MediaFeed;->CONN:Landroid/content/ServiceConnection;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Intent;)V
    .registers 1

    .prologue
    .line 28
    invoke-static {p0}, Lkm/mq4/side/MediaFeed;->handle(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$100()V
    .registers 0

    .prologue
    .line 28
    invoke-static {}, Lkm/mq4/side/MediaFeed;->changed()V

    return-void
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .prologue
    .line 28
    sget-object v0, Lkm/mq4/side/MediaFeed;->main:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$302(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .prologue
    .line 28
    sput-object p0, Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .prologue
    .line 28
    sput-boolean p0, Lkm/mq4/side/MediaFeed;->binding:Z

    return p0
.end method

.method static synthetic access$500()I
    .registers 1

    .prologue
    .line 28
    sget v0, Lkm/mq4/side/MediaFeed;->pending:I

    return v0
.end method

.method static synthetic access$502(I)I
    .registers 1

    .prologue
    .line 28
    sput p0, Lkm/mq4/side/MediaFeed;->pending:I

    return p0
.end method

.method static synthetic access$600(I)V
    .registers 1

    .prologue
    .line 28
    invoke-static {p0}, Lkm/mq4/side/MediaFeed;->send(I)V

    return-void
.end method

.method static askBtArt()V
    .registers 6

    .prologue
    .line 230
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 231
    sget-wide v2, Lkm/mq4/side/MediaFeed;->btArtAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xbb8

    cmp-long v2, v2, v4

    if-gez v2, :cond_f

    .line 261
    :goto_e
    return-void

    .line 232
    :cond_f
    sput-wide v0, Lkm/mq4/side/MediaFeed;->btArtAt:J

    .line 233
    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    .line 234
    const-string v1, "KM|btart"

    new-instance v2, Lkm/mq4/side/MediaFeed$2;

    invoke-direct {v2, v0}, Lkm/mq4/side/MediaFeed$2;-><init>(Lkm/mq4/side/MediaFeed$Src;)V

    invoke-static {v1, v2}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V

    goto :goto_e
.end method

.method private static carplayCmd(I)V
    .registers 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 345
    sget-object v0, Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;

    if-eqz v0, :cond_a

    .line 346
    invoke-static {p0}, Lkm/mq4/side/MediaFeed;->send(I)V

    .line 361
    :cond_9
    :goto_9
    return-void

    .line 349
    :cond_a
    sput p0, Lkm/mq4/side/MediaFeed;->pending:I

    .line 350
    sget-boolean v0, Lkm/mq4/side/MediaFeed;->binding:Z

    if-nez v0, :cond_9

    sget-object v0, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    if-eqz v0, :cond_9

    .line 352
    :try_start_14
    sget-object v0, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.REMOTE_CARPLAY_SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.daudio.app.dipo"

    .line 353
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    sget-object v2, Lkm/mq4/side/MediaFeed;->CONN:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    .line 352
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    sput-boolean v0, Lkm/mq4/side/MediaFeed;->binding:Z
    :try_end_2c
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_2c} :catch_3b

    .line 357
    :goto_2c
    sget-boolean v0, Lkm/mq4/side/MediaFeed;->binding:Z

    if-nez v0, :cond_9

    .line 358
    sput v4, Lkm/mq4/side/MediaFeed;->pending:I

    .line 359
    if-ne p0, v5, :cond_3f

    const-string v0, "KM|key|next"

    :goto_36
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V

    goto :goto_9

    .line 354
    :catch_3b
    move-exception v0

    .line 355
    sput-boolean v4, Lkm/mq4/side/MediaFeed;->binding:Z

    goto :goto_2c

    .line 359
    :cond_3f
    const/4 v0, 0x2

    if-ne p0, v0, :cond_45

    const-string v0, "KM|key|prev"

    goto :goto_36

    :cond_45
    const-string v0, "KM|key|play"

    goto :goto_36
.end method

.method private static changed()V
    .registers 2

    .prologue
    .line 105
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_19

    .line 107
    :try_start_a
    sget-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_15} :catch_1a

    .line 105
    :goto_15
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    .line 111
    :cond_19
    return-void

    .line 108
    :catch_1a
    move-exception v0

    goto :goto_15
.end method

.method static decode([B)Landroid/graphics/Bitmap;
    .registers 6

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 213
    if-eqz p0, :cond_7

    array-length v2, p0

    if-nez v2, :cond_8

    .line 224
    :cond_7
    :goto_7
    return-object v0

    .line 215
    :cond_8
    :try_start_8
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 216
    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 217
    const/4 v3, 0x0

    array-length v4, p0

    invoke-static {p0, v3, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 219
    :goto_15
    iget v3, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    mul-int/lit8 v4, v1, 0x2

    div-int/2addr v3, v4

    const/16 v4, 0x1b8

    if-lt v3, v4, :cond_27

    mul-int/lit8 v1, v1, 0x2

    goto :goto_15

    .line 220
    :cond_27
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 221
    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 222
    const/4 v1, 0x0

    array-length v3, p0

    invoke-static {p0, v1, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_33
    .catch Ljava/lang/Throwable; {:try_start_8 .. :try_end_33} :catch_35

    move-result-object v0

    goto :goto_7

    .line 223
    :catch_35
    move-exception v1

    goto :goto_7
.end method

.method private static handle(Landroid/content/Intent;)V
    .registers 16

    .prologue
    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 147
    invoke-static {p0}, Lkm/mq4/side/KmFrom;->mine(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :goto_15

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->src(Ljava/lang/String;)Lkm/mq4/side/MediaFeed$Src;

    move-result-object v10

    .line 148
    invoke-virtual {p0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v11

    .line 149
    if-eqz v10, :cond_15

    if-nez v11, :cond_16

    .line 201
    :cond_15
    :goto_15
    return-void

    .line 150
    :cond_16
    const-string v0, "radio"

    iget-object v3, v10, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    const-string v0, "dab"

    iget-object v3, v10, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ec

    :cond_2a
    move v0, v2

    .line 151
    :goto_2b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 152
    iget-object v14, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    .line 154
    if-eqz v0, :cond_f8

    .line 155
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "station_name"

    aput-object v3, v0, v1

    const-string v3, "ps_name"

    aput-object v3, v0, v2

    const-string v3, "dab_ps_name"

    aput-object v3, v0, v6

    const-string v3, "broad_name"

    aput-object v3, v0, v7

    const-string v3, "channel_name"

    aput-object v3, v0, v8

    const/4 v3, 0x5

    const-string v4, "mb_channel_name"

    aput-object v4, v0, v3

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 156
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "frq_total"

    aput-object v3, v0, v1

    const-string v3, "frequency"

    aput-object v3, v0, v2

    const-string v3, "freq"

    aput-object v3, v0, v6

    const-string v3, "frq"

    aput-object v3, v0, v7

    const-string v3, "channel_no"

    aput-object v3, v0, v8

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 157
    if-eqz v4, :cond_ef

    iput-object v4, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    .line 159
    :cond_72
    :goto_72
    if-eqz v3, :cond_79

    if-eqz v4, :cond_f5

    move-object v0, v3

    :goto_77
    iput-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->artist:Ljava/lang/String;

    .line 160
    :cond_79
    if-eqz v3, :cond_7d

    iput-object v3, v10, Lkm/mq4/side/MediaFeed$Src;->freq:Ljava/lang/String;

    .line 161
    :cond_7d
    if-nez v4, :cond_85

    if-eqz v3, :cond_85

    const-string v0, ""

    iput-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    .line 162
    :cond_85
    new-array v0, v2, [Ljava/lang/String;

    const-string v3, "radio_sound_off"

    aput-object v3, v0, v1

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    if-eqz v0, :cond_a4

    const-string v3, "1"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a1

    const-string v3, "true"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a2

    :cond_a1
    move v1, v2

    :cond_a2
    iput-boolean v1, v10, Lkm/mq4/side/MediaFeed$Src;->silent:Z

    .line 164
    :cond_a4
    iput-boolean v2, v10, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    .line 165
    const-wide/16 v0, -0x1

    iput-wide v0, v10, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    .line 195
    :cond_aa
    :goto_aa
    iget-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_c8

    iget-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c8

    const-string v0, "bt"

    iget-object v1, v10, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c8

    const-wide/16 v0, 0x0

    sput-wide v0, Lkm/mq4/side/MediaFeed;->btArtAt:J

    .line 196
    :cond_c8
    iput-boolean v2, v10, Lkm/mq4/side/MediaFeed$Src;->known:Z

    .line 197
    iput-wide v12, v10, Lkm/mq4/side/MediaFeed$Src;->at:J

    .line 198
    iget-boolean v0, v10, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-nez v0, :cond_d8

    iget-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-static {v0}, Lkm/mq4/side/KmFrom;->sure(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d8

    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    if-eqz v0, :cond_d8

    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    if-ne v0, v10, :cond_da

    :cond_d8
    sput-object v10, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    .line 199
    :cond_da
    const-string v0, "bt"

    iget-object v1, v10, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e7

    invoke-static {}, Lkm/mq4/side/MediaFeed;->askBtArt()V

    .line 200
    :cond_e7
    invoke-static {}, Lkm/mq4/side/MediaFeed;->changed()V

    goto/16 :goto_15

    :cond_ec
    move v0, v1

    .line 150
    goto/16 :goto_2b

    .line 158
    :cond_ef
    if-eqz v3, :cond_72

    iput-object v3, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    goto/16 :goto_72

    .line 159
    :cond_f5
    const-string v0, ""

    goto :goto_77

    .line 167
    :cond_f8
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v3, "title"

    aput-object v3, v0, v1

    const-string v3, "title_name"

    aput-object v3, v0, v2

    const-string v3, "song_title"

    aput-object v3, v0, v6

    const-string v3, "song_name"

    aput-object v3, v0, v7

    const-string v3, "track_name"

    aput-object v3, v0, v8

    const/4 v3, 0x5

    const-string v4, "filename"

    aput-object v4, v0, v3

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    new-array v3, v6, [Ljava/lang/String;

    const-string v4, "artist"

    aput-object v4, v3, v1

    const-string v4, "artist_name"

    aput-object v4, v3, v2

    invoke-static {v11, v3}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 169
    new-array v4, v6, [Ljava/lang/String;

    const-string v5, "album"

    aput-object v5, v4, v1

    const-string v5, "album_name"

    aput-object v5, v4, v2

    invoke-static {v11, v4}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 170
    if-eqz v0, :cond_138

    iput-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    .line 171
    :cond_138
    if-eqz v3, :cond_13c

    iput-object v3, v10, Lkm/mq4/side/MediaFeed$Src;->artist:Ljava/lang/String;

    .line 172
    :cond_13c
    if-eqz v4, :cond_140

    iput-object v4, v10, Lkm/mq4/side/MediaFeed$Src;->album:Ljava/lang/String;

    .line 173
    :cond_140
    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "playstate"

    aput-object v3, v0, v1

    const-string v3, "play_state"

    aput-object v3, v0, v2

    const-string v3, "playing"

    aput-object v3, v0, v6

    const-string v3, "play"

    aput-object v3, v0, v7

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 174
    if-eqz v0, :cond_17f

    .line 175
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 176
    const-string v3, "-1"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17f

    const-string v3, "1"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17c

    const-string v3, "true"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17c

    const-string v3, "play"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_211

    :cond_17c
    move v0, v2

    :goto_17d
    iput-boolean v0, v10, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    .line 178
    :cond_17f
    new-array v0, v7, [Ljava/lang/String;

    const-string v3, "audio_current_time"

    aput-object v3, v0, v1

    const-string v3, "current_time"

    aput-object v3, v0, v2

    const-string v3, "position"

    aput-object v3, v0, v6

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->num(Ljava/lang/String;)J

    move-result-wide v8

    .line 179
    new-array v0, v7, [Ljava/lang/String;

    const-string v3, "audio_total_time"

    aput-object v3, v0, v1

    const-string v3, "total_time"

    aput-object v3, v0, v2

    const-string v3, "duration"

    aput-object v3, v0, v6

    invoke-static {v11, v0}, Lkm/mq4/side/MediaFeed;->str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->num(Ljava/lang/String;)J

    move-result-wide v6

    .line 180
    const-wide/16 v4, 0x0

    cmp-long v0, v6, v4

    if-lez v0, :cond_1bb

    const-wide/32 v4, 0x8ca0

    cmp-long v0, v6, v4

    if-lez v0, :cond_214

    move-wide v4, v6

    :goto_1b9
    iput-wide v4, v10, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    .line 181
    :cond_1bb
    const-wide/16 v4, 0x0

    cmp-long v0, v8, v4

    if-ltz v0, :cond_1e6

    .line 182
    const-wide/32 v4, 0x8ca0

    cmp-long v0, v6, v4

    if-gtz v0, :cond_1de

    const-wide/16 v4, 0x0

    cmp-long v0, v6, v4

    if-gtz v0, :cond_218

    iget-wide v4, v10, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    const-wide/32 v6, 0x8ca0

    cmp-long v0, v4, v6

    if-lez v0, :cond_218

    const-wide/32 v4, 0x8ca0

    cmp-long v0, v8, v4

    if-lez v0, :cond_218

    :cond_1de
    move v0, v2

    .line 183
    :goto_1df
    if-eqz v0, :cond_21a

    move-wide v4, v8

    :goto_1e2
    iput-wide v4, v10, Lkm/mq4/side/MediaFeed$Src;->posMs:J

    .line 184
    iput-wide v12, v10, Lkm/mq4/side/MediaFeed$Src;->posAt:J

    .line 186
    :cond_1e6
    const-string v0, "valid_media"

    invoke-virtual {v11, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1fb

    const-string v0, "valid_media"

    invoke-virtual {v11, v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1fb

    .line 187
    iput-boolean v1, v10, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    .line 188
    const/4 v0, 0x0

    iput-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->art:Landroid/graphics/Bitmap;

    .line 190
    :cond_1fb
    const-string v0, "artwork_raw_image"

    invoke-virtual {v11, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_aa

    .line 191
    const-string v0, "artwork_raw_image"

    invoke-virtual {v11, v0}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    move-result-object v0

    .line 192
    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->decode([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v10, Lkm/mq4/side/MediaFeed$Src;->art:Landroid/graphics/Bitmap;

    goto/16 :goto_aa

    :cond_211
    move v0, v1

    .line 176
    goto/16 :goto_17d

    .line 180
    :cond_214
    const-wide/16 v4, 0x3e8

    mul-long/2addr v4, v6

    goto :goto_1b9

    :cond_218
    move v0, v1

    .line 182
    goto :goto_1df

    .line 183
    :cond_21a
    const-wide/16 v4, 0x3e8

    mul-long/2addr v4, v8

    goto :goto_1e2
.end method

.method static listen(Ljava/lang/Runnable;)V
    .registers 2

    .prologue
    .line 97
    sget-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    :cond_d
    return-void
.end method

.method static next()V
    .registers 2

    .prologue
    .line 291
    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    .line 292
    if-eqz v0, :cond_13

    const-string v1, "carplay"

    iget-object v0, v0, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->carplayCmd(I)V

    .line 294
    :goto_12
    return-void

    .line 293
    :cond_13
    const-string v0, "KM|key|next"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V

    goto :goto_12
.end method

.method static now()Lkm/mq4/side/MediaFeed$Src;
    .registers 1

    .prologue
    .line 114
    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    return-object v0
.end method

.method private static num(Ljava/lang/String;)J
    .registers 4

    .prologue
    const-wide/16 v0, -0x1

    .line 138
    if-nez p0, :cond_5

    .line 142
    :goto_4
    return-wide v0

    .line 140
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    :try_end_c
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_c} :catch_f

    move-result-wide v0

    double-to-long v0, v0

    goto :goto_4

    .line 141
    :catch_f
    move-exception v2

    goto :goto_4
.end method

.method static play()V
    .registers 1

    .prologue
    .line 281
    const/4 v0, 0x3

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->carplayCmd(I)V

    .line 282
    return-void
.end method

.method static playPause()V
    .registers 5

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 297
    sget-object v2, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    .line 298
    if-eqz v2, :cond_26

    const-string v3, "carplay"

    iget-object v4, v2, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 299
    iget-boolean v3, v2, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-nez v3, :cond_24

    :goto_14
    iput-boolean v0, v2, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, v2, Lkm/mq4/side/MediaFeed$Src;->posAt:J

    .line 301
    invoke-static {}, Lkm/mq4/side/MediaFeed;->changed()V

    .line 302
    const/4 v0, 0x3

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->carplayCmd(I)V

    .line 318
    :goto_23
    return-void

    :cond_24
    move v0, v1

    .line 299
    goto :goto_14

    .line 305
    :cond_26
    if-eqz v2, :cond_52

    const-string v3, "radio"

    iget-object v4, v2, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    const-string v3, "dab"

    iget-object v4, v2, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_52

    .line 306
    :cond_3c
    iget-boolean v3, v2, Lkm/mq4/side/MediaFeed$Src;->silent:Z

    if-nez v3, :cond_50

    :goto_40
    iput-boolean v0, v2, Lkm/mq4/side/MediaFeed$Src;->silent:Z

    .line 307
    invoke-static {}, Lkm/mq4/side/MediaFeed;->changed()V

    .line 308
    new-instance v0, Lkm/mq4/side/MediaFeed$3;

    const-string v1, "km-mute"

    invoke-direct {v0, v1}, Lkm/mq4/side/MediaFeed$3;-><init>(Ljava/lang/String;)V

    .line 310
    invoke-virtual {v0}, Lkm/mq4/side/MediaFeed$3;->start()V

    goto :goto_23

    :cond_50
    move v0, v1

    .line 306
    goto :goto_40

    .line 313
    :cond_52
    if-eqz v2, :cond_5d

    .line 314
    iget-boolean v3, v2, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-nez v3, :cond_64

    :goto_58
    iput-boolean v0, v2, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    .line 315
    invoke-static {}, Lkm/mq4/side/MediaFeed;->changed()V

    .line 317
    :cond_5d
    const-string v0, "KM|key|play"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V

    goto :goto_23

    :cond_64
    move v0, v1

    .line 314
    goto :goto_58
.end method

.method static position(Lkm/mq4/side/MediaFeed$Src;)J
    .registers 9

    .prologue
    const-wide/16 v6, 0x0

    .line 205
    if-eqz p0, :cond_a

    iget-wide v0, p0, Lkm/mq4/side/MediaFeed$Src;->posMs:J

    cmp-long v0, v0, v6

    if-gez v0, :cond_d

    :cond_a
    const-wide/16 v0, -0x1

    .line 209
    :cond_c
    :goto_c
    return-wide v0

    .line 206
    :cond_d
    iget-wide v0, p0, Lkm/mq4/side/MediaFeed$Src;->posMs:J

    .line 207
    iget-boolean v2, p0, Lkm/mq4/side/MediaFeed$Src;->playing:Z

    if-eqz v2, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lkm/mq4/side/MediaFeed$Src;->posAt:J

    sub-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 208
    :cond_1b
    iget-wide v2, p0, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    cmp-long v2, v2, v6

    if-lez v2, :cond_c

    iget-wide v2, p0, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    cmp-long v2, v0, v2

    if-lez v2, :cond_c

    iget-wide v0, p0, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    goto :goto_c
.end method

.method static prev()V
    .registers 2

    .prologue
    .line 285
    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    .line 286
    if-eqz v0, :cond_13

    const-string v1, "carplay"

    iget-object v0, v0, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x2

    invoke-static {v0}, Lkm/mq4/side/MediaFeed;->carplayCmd(I)V

    .line 288
    :goto_12
    return-void

    .line 287
    :cond_13
    const-string v0, "KM|key|prev"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkm/mq4/side/KmDaemon;->send(Ljava/lang/String;Lkm/mq4/side/KmDaemon$Answer;)V

    goto :goto_12
.end method

.method static refresh()V
    .registers 6

    .prologue
    .line 87
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 88
    sget-object v2, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    if-eqz v2, :cond_12

    sget-wide v2, Lkm/mq4/side/MediaFeed;->refreshAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v2, v2, v4

    if-gez v2, :cond_13

    .line 94
    :cond_12
    :goto_12
    return-void

    .line 89
    :cond_13
    sput-wide v0, Lkm/mq4/side/MediaFeed;->refreshAt:J

    .line 91
    :try_start_15
    sget-object v0, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.hkmc.request.widgetupdate"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_21} :catch_22

    goto :goto_12

    .line 92
    :catch_22
    move-exception v0

    goto :goto_12
.end method

.method private static send(I)V
    .registers 4

    .prologue
    .line 364
    sget-object v0, Lkm/mq4/side/MediaFeed;->remote:Ljava/lang/Object;

    .line 365
    if-nez v0, :cond_5

    .line 375
    :goto_4
    return-void

    .line 366
    :cond_5
    new-instance v1, Lkm/mq4/side/MediaFeed$5;

    const-string v2, "km-cp-cmd"

    invoke-direct {v1, v2, v0, p0}, Lkm/mq4/side/MediaFeed$5;-><init>(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 374
    invoke-virtual {v1}, Lkm/mq4/side/MediaFeed$5;->start()V

    goto :goto_4
.end method

.method static source()Ljava/lang/String;
    .registers 1

    .prologue
    .line 275
    sget-object v0, Lkm/mq4/side/MediaFeed;->current:Lkm/mq4/side/MediaFeed$Src;

    .line 276
    if-nez v0, :cond_7

    const-string v0, ""

    :goto_6
    return-object v0

    :cond_7
    iget-object v0, v0, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    goto :goto_6
.end method

.method private static src(Ljava/lang/String;)Lkm/mq4/side/MediaFeed$Src;
    .registers 3

    .prologue
    .line 118
    const-string v0, "com.hkmc.dipoaudio.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 124
    :goto_d
    return-object v0

    .line 119
    :cond_e
    const-string v0, "com.hkmc.audio.btaudio.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    goto :goto_d

    .line 120
    :cond_1c
    const-string v0, "com.hkmc.audio.usb.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    goto :goto_d

    .line 121
    :cond_2a
    const-string v0, "com.hkmc.gpmaudio.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    goto :goto_d

    .line 122
    :cond_38
    const-string v0, "com.hkmc.radio.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    goto :goto_d

    .line 123
    :cond_46
    const-string v0, "com.hkmc.radio.dab.widgetupdate"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    sget-object v0, Lkm/mq4/side/MediaFeed;->ALL:[Lkm/mq4/side/MediaFeed$Src;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    goto :goto_d

    .line 124
    :cond_54
    const/4 v0, 0x0

    goto :goto_d
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 7

    .prologue
    .line 63
    const-class v1, Lkm/mq4/side/MediaFeed;

    monitor-enter v1

    :try_start_3
    sget-boolean v0, Lkm/mq4/side/MediaFeed;->started:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_51

    if-eqz v0, :cond_9

    .line 83
    :goto_7
    monitor-exit v1

    return-void

    .line 64
    :cond_9
    const/4 v0, 0x1

    :try_start_a
    sput-boolean v0, Lkm/mq4/side/MediaFeed;->started:Z

    .line 65
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    .line 66
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lkm/mq4/side/MediaFeed;->main:Landroid/os/Handler;

    .line 67
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 68
    const-string v2, "com.hkmc.dipoaudio.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 69
    const-string v2, "com.hkmc.audio.btaudio.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 70
    const-string v2, "com.hkmc.audio.usb.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 71
    const-string v2, "com.hkmc.gpmaudio.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 72
    const-string v2, "com.hkmc.radio.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 73
    const-string v2, "com.hkmc.radio.dab.widgetupdate"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 74
    sget-object v2, Lkm/mq4/side/MediaFeed;->app:Landroid/content/Context;

    new-instance v3, Lkm/mq4/side/MediaFeed$1;

    invoke-direct {v3}, Lkm/mq4/side/MediaFeed$1;-><init>()V

    const/4 v4, 0x0

    sget-object v5, Lkm/mq4/side/MediaFeed;->main:Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 82
    invoke-static {}, Lkm/mq4/side/MediaFeed;->refresh()V
    :try_end_50
    .catchall {:try_start_a .. :try_end_50} :catchall_51

    goto :goto_7

    .line 63
    :catchall_51
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static varargs str(Landroid/os/Bundle;[Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 128
    array-length v2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, v2, :cond_28

    aget-object v0, p1, v1

    .line 129
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 130
    if-nez v0, :cond_11

    .line 128
    :cond_d
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    .line 131
    :cond_11
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    const-string v3, "null"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 134
    :goto_27
    return-object v0

    :cond_28
    const/4 v0, 0x0

    goto :goto_27
.end method

.method static unlisten(Ljava/lang/Runnable;)V
    .registers 2

    .prologue
    .line 101
    sget-object v0, Lkm/mq4/side/MediaFeed;->LISTENERS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 102
    return-void
.end method
