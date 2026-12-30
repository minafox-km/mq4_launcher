.class final Lcom/gen5w/launcher/render/KmDial;
.super Ljava/lang/Object;
.source "KmDial.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/KmDial$Card;
    }
.end annotation


# static fields
.field static final KEY:Ljava/lang/String; = "call_small"

.field private static final MAIN:Landroid/os/Handler;

.field private static final SOCKET:Ljava/lang/String; = "gen5w_launcher_call"

.field static final TALL:F = 124.0f

.field static final WIDE:F = 520.0f

.field private static answerAt:J

.field private static app:Landroid/content/Context;

.field private static card:Lcom/gen5w/launcher/render/KmDial$Card;

.field private static heard:Ljava/lang/String;

.field private static heardAt:J

.field private static name:Ljava/lang/String;

.field private static reader:Ljava/lang/Thread;

.field private static ringAt:J

.field private static volatile socket:Landroid/net/LocalSocket;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->MAIN:Landroid/os/Handler;

    .line 36
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;

    .line 40
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->heard:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    return-void
.end method

.method static synthetic access$000()V
    .registers 0

    .prologue
    .line 26
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->follow()V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 26
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->say(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .registers 1

    .prologue
    .line 26
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400()J
    .registers 2

    .prologue
    .line 26
    sget-wide v0, Lcom/gen5w/launcher/render/KmDial;->ringAt:J

    return-wide v0
.end method

.method private static add()Z
    .registers 12

    .prologue
    const/4 v7, 0x0

    .line 231
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/view/WindowManager;

    .line 232
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 233
    invoke-interface {v6}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 234
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float v9, v0, v1

    .line 235
    const/4 v0, 0x2

    new-array v10, v0, [I

    fill-array-data v10, :array_8a

    array-length v11, v10

    move v8, v7

    :goto_27
    if-ge v8, v11, :cond_88

    aget v3, v10, v8

    .line 236
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x44020000    # 520.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/high16 v2, 0x42f80000    # 124.0f

    mul-float/2addr v2, v9

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v4, 0x128

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 238
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 239
    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v1, v9

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 240
    const-string v1, "KmDial"

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 241
    new-instance v1, Lcom/gen5w/launcher/render/KmDial$Card;

    sget-object v2, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/gen5w/launcher/render/KmDial$Card;-><init>(Landroid/content/Context;)V

    .line 243
    :try_start_5a
    invoke-interface {v6, v1, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    sput-object v1, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;
    :try_end_5f
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_5f} :catch_61

    .line 245
    const/4 v0, 0x1

    .line 250
    :goto_60
    return v0

    .line 246
    :catch_61
    move-exception v0

    .line 247
    const-string v1, "KmDial"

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

    .line 235
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_27

    :cond_88
    move v0, v7

    .line 250
    goto :goto_60

    .line 235
    :array_8a
    .array-data 4
        0x7d3
        0x7d5
    .end array-data
.end method

.method private static away()V
    .registers 4

    .prologue
    .line 254
    sget-object v1, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    .line 255
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    .line 256
    if-eqz v1, :cond_14

    .line 258
    :try_start_7
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    const-string v2, "window"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_14
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_14} :catch_15

    .line 263
    :cond_14
    :goto_14
    return-void

    .line 259
    :catch_15
    move-exception v0

    .line 260
    const-string v1, "KmDial"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "away: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_14
.end method

.method private static call(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 212
    sput-object p0, Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;

    .line 213
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    if-eqz v0, :cond_b

    .line 214
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/KmDial$Card;->invalidate()V

    .line 216
    :cond_b
    return-void
.end method

.method static called(Ljava/lang/String;J)V
    .registers 8

    .prologue
    .line 220
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_7

    .line 228
    :cond_6
    :goto_6
    return-void

    .line 223
    :cond_7
    sput-object p0, Lcom/gen5w/launcher/render/KmDial;->heard:Ljava/lang/String;

    .line 224
    sput-wide p1, Lcom/gen5w/launcher/render/KmDial;->heardAt:J

    .line 225
    sget-wide v0, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_6

    sget-wide v0, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_6

    .line 226
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->call(Ljava/lang/String;)V

    goto :goto_6
.end method

.method private static follow()V
    .registers 5

    .prologue
    .line 99
    :goto_0
    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 101
    :try_start_5
    new-instance v0, Landroid/net/LocalSocketAddress;

    const-string v2, "gen5w_launcher_call"

    invoke-direct {v0, v2}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 102
    sput-object v1, Lcom/gen5w/launcher/render/KmDial;->socket:Landroid/net/LocalSocket;

    .line 103
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v3}, Lcom/gen5w/launcher/render/KmDial;->mode(Landroid/content/Context;)I

    move-result v3

    invoke-static {v3}, Lcom/gen5w/launcher/render/KmDial;->word(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 104
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v3, 0x100

    invoke-direct {v0, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 105
    :goto_4b
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6e

    .line 106
    invoke-static {v2}, Lcom/gen5w/launcher/render/KmDial;->tell(Ljava/lang/String;)V
    :try_end_54
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_54} :catch_55

    goto :goto_4b

    .line 108
    :catch_55
    move-exception v0

    .line 109
    const-string v2, "KmDial"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    :cond_6e
    const/4 v0, 0x0

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->socket:Landroid/net/LocalSocket;

    .line 113
    :try_start_71
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_74
    .catch Ljava/lang/Throwable; {:try_start_71 .. :try_end_74} :catch_7f

    .line 117
    :goto_74
    const-string v0, "over"

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->tell(Ljava/lang/String;)V

    .line 118
    const-wide/16 v0, 0x1f40

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_0

    .line 114
    :catch_7f
    move-exception v0

    goto :goto_74
.end method

.method static is(Landroid/content/Context;I)Z
    .registers 3

    .prologue
    .line 57
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->mode(Landroid/content/Context;)I

    move-result v0

    if-ne v0, p1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method static mode(Landroid/content/Context;)I
    .registers 4

    .prologue
    .line 48
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "call_small"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static on(Landroid/content/Context;)Z
    .registers 2

    .prologue
    .line 52
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->mode(Landroid/content/Context;)I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .prologue
    .line 65
    const-string v0, "km_center_ring"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static say(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 132
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->socket:Landroid/net/LocalSocket;

    .line 133
    if-nez v0, :cond_5

    .line 148
    :goto_4
    return-void

    .line 136
    :cond_5
    new-instance v1, Lcom/gen5w/launcher/render/KmDial$3;

    const-string v2, "km-dial-say"

    invoke-direct {v1, v2, v0, p0}, Lcom/gen5w/launcher/render/KmDial$3;-><init>(Ljava/lang/String;Landroid/net/LocalSocket;Ljava/lang/String;)V

    .line 146
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 147
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_4
.end method

.method static set(Landroid/content/Context;I)V
    .registers 6

    .prologue
    const/4 v3, 0x1

    .line 69
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->mode(Landroid/content/Context;)I

    move-result v0

    .line 70
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmDial;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "call_small"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    invoke-static {p1}, Lcom/gen5w/launcher/render/KmDial;->word(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmDial;->say(Ljava/lang/String;)V

    .line 72
    if-nez p1, :cond_24

    .line 73
    const-string v1, "end"

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmDial;->show(Ljava/lang/String;)V

    .line 75
    :cond_24
    if-ne v0, v3, :cond_31

    if-eq p1, v3, :cond_31

    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    if-eqz v0, :cond_31

    .line 77
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmHush;->pass(Landroid/content/Context;)V

    .line 79
    :cond_31
    return-void
.end method

.method static show(Ljava/lang/String;)V
    .registers 7

    .prologue
    const/4 v4, 0x5

    const/4 v3, 0x4

    const-wide/16 v0, 0x0

    .line 152
    sget-object v2, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    if-eqz v2, :cond_89

    sget-object v2, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmDial;->on(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_89

    .line 153
    const-string v2, "ask"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    .line 154
    const-string v2, ""

    sput-object v2, Lcom/gen5w/launcher/render/KmDial;->heard:Ljava/lang/String;

    sput-object v2, Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;

    .line 155
    sput-wide v0, Lcom/gen5w/launcher/render/KmDial;->heardAt:J

    sput-wide v0, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/render/KmDial;->ringAt:J

    .line 157
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmName;->ask(Landroid/content/Context;)V

    .line 209
    :cond_2d
    :goto_2d
    return-void

    .line 160
    :cond_2e
    const-string v2, "name|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_40

    .line 161
    sput-wide v0, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    .line 162
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->call(Ljava/lang/String;)V

    goto :goto_2d

    .line 165
    :cond_40
    const-string v2, "num|"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_89

    .line 166
    const/16 v0, 0x7c

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 168
    const/4 v1, 0x4

    :try_start_4f
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/KmDial;->answerAt:J
    :try_end_59
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_59} :catch_6f

    .line 172
    :goto_59
    sget-object v1, Lcom/gen5w/launcher/render/KmDial;->heard:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_77

    sget-wide v2, Lcom/gen5w/launcher/render/KmDial;->heardAt:J

    sget-wide v4, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_77

    .line 173
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->heard:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->call(Ljava/lang/String;)V

    goto :goto_2d

    .line 169
    :catch_6f
    move-exception v1

    .line 170
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/render/KmDial;->answerAt:J

    goto :goto_59

    .line 174
    :cond_77
    sget-object v1, Lcom/gen5w/launcher/render/KmDial;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2d

    .line 175
    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->call(Ljava/lang/String;)V

    goto :goto_2d

    .line 180
    :cond_89
    const-string v2, "free"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9b

    .line 181
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    if-eqz v0, :cond_2d

    .line 182
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmHush;->pass(Landroid/content/Context;)V

    goto :goto_2d

    .line 186
    :cond_9b
    const-string v2, "over"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ac

    sget-object v2, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    if-eqz v2, :cond_ac

    .line 187
    sget-object v2, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v2}, Lcom/gen5w/launcher/render/KmName;->stop(Landroid/content/Context;)V

    .line 189
    :cond_ac
    const-string v2, "ring"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 190
    const-string v3, "dial"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 192
    const-string v4, "talk"

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_cb

    .line 194
    const/4 v4, 0x5

    :try_start_c1
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_c8
    .catch Ljava/lang/RuntimeException; {:try_start_c1 .. :try_end_c8} :catch_fe

    move-result-wide v0

    .line 198
    :goto_c9
    const-string p0, "talk"

    .line 200
    :cond_cb
    if-nez v2, :cond_d7

    if-nez v3, :cond_d7

    const-string v4, "talk"

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e3

    :cond_d7
    sget-object v4, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    if-eqz v4, :cond_e3

    sget-object v4, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    invoke-static {v4}, Lcom/gen5w/launcher/render/KmDial;->on(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_e8

    .line 201
    :cond_e3
    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->away()V

    goto/16 :goto_2d

    .line 204
    :cond_e8
    sget-object v4, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    if-nez v4, :cond_f2

    invoke-static {}, Lcom/gen5w/launcher/render/KmDial;->add()Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 207
    :cond_f2
    sget-object v4, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    # setter for: Lcom/gen5w/launcher/render/KmDial$Card;->own:Z
    invoke-static {v4, v3}, Lcom/gen5w/launcher/render/KmDial$Card;->access$102(Lcom/gen5w/launcher/render/KmDial$Card;Z)Z

    .line 208
    sget-object v3, Lcom/gen5w/launcher/render/KmDial;->card:Lcom/gen5w/launcher/render/KmDial$Card;

    invoke-virtual {v3, v2, v0, v1}, Lcom/gen5w/launcher/render/KmDial$Card;->state(ZJ)V

    goto/16 :goto_2d

    .line 195
    :catch_fe
    move-exception v4

    goto :goto_c9
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 4

    .prologue
    .line 83
    const-class v1, Lcom/gen5w/launcher/render/KmDial;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->reader:Ljava/lang/Thread;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_28

    if-nez v0, :cond_9

    if-nez p0, :cond_b

    .line 95
    :cond_9
    :goto_9
    monitor-exit v1

    return-void

    .line 86
    :cond_b
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_2b

    :goto_11
    sput-object p0, Lcom/gen5w/launcher/render/KmDial;->app:Landroid/content/Context;

    .line 87
    new-instance v0, Lcom/gen5w/launcher/render/KmDial$1;

    const-string v2, "km-dial"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/render/KmDial$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/render/KmDial;->reader:Ljava/lang/Thread;

    .line 93
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->reader:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 94
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->reader:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_27
    .catchall {:try_start_b .. :try_end_27} :catchall_28

    goto :goto_9

    .line 83
    :catchall_28
    move-exception v0

    monitor-exit v1

    throw v0

    .line 86
    :cond_2b
    :try_start_2b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_28

    move-result-object p0

    goto :goto_11
.end method

.method private static tell(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 123
    sget-object v0, Lcom/gen5w/launcher/render/KmDial;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/gen5w/launcher/render/KmDial$2;

    invoke-direct {v1, p0}, Lcom/gen5w/launcher/render/KmDial$2;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 129
    return-void
.end method

.method private static word(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 61
    if-nez p0, :cond_5

    const-string v0, "off"

    :goto_4
    return-object v0

    :cond_5
    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    const-string v0, "on"

    goto :goto_4

    :cond_b
    const-string v0, "guard"

    goto :goto_4
.end method
