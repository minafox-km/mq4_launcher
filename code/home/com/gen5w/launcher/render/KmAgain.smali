.class final Lcom/gen5w/launcher/render/KmAgain;
.super Ljava/lang/Object;
.source "KmAgain.java"

# interfaces
.implements Lcom/gen5w/launcher/render/KmGuide$Music;


# static fields
.field private static final BLUETOOTH:Ljava/lang/String; = "com.daudio.av.app.btaudio.ui"

.field private static final FIX:Ljava/lang/String; = "com.gen5w.launcher.ipc.CarPlayFix"

.field private static final GIVE_UP:J = 0x4e20L

.field private static final SHOWN:J = 0xbb8L

.field private static last:I

.field private static said:Ljava/lang/String;

.field private static shown:Z

.field private static volatile taken:I

.field private static worker:Landroid/os/Handler;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 33
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;

    .line 37
    const/4 v0, -0x1

    sput v0, Lcom/gen5w/launcher/render/KmAgain;->taken:I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_c

    :goto_9
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;

    .line 42
    return-void

    .line 41
    :cond_c
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_9
.end method

.method static synthetic access$000()I
    .registers 1

    .prologue
    .line 25
    sget v0, Lcom/gen5w/launcher/render/KmAgain;->taken:I

    return v0
.end method

.method static synthetic access$100()I
    .registers 1

    .prologue
    .line 25
    sget v0, Lcom/gen5w/launcher/render/KmAgain;->last:I

    return v0
.end method

.method static synthetic access$102(I)I
    .registers 1

    .prologue
    .line 25
    sput p0, Lcom/gen5w/launcher/render/KmAgain;->last:I

    return p0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .registers 1

    .prologue
    .line 25
    sget-object v0, Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .prologue
    .line 25
    sput-object p0, Lcom/gen5w/launcher/render/KmAgain;->said:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/gen5w/launcher/render/KmAgain;I)Ljava/lang/String;
    .registers 3

    .prologue
    .line 25
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/render/KmAgain;->bluetooth(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(I)Ljava/lang/String;
    .registers 2

    .prologue
    .line 25
    invoke-static {p0}, Lcom/gen5w/launcher/render/KmAgain;->carplay(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$500(Lcom/gen5w/launcher/render/KmAgain;)Ljava/lang/String;
    .registers 2

    .prologue
    .line 25
    invoke-direct {p0}, Lcom/gen5w/launcher/render/KmAgain;->top()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$600(Lcom/gen5w/launcher/render/KmAgain;)Landroid/content/Context;
    .registers 2

    .prologue
    .line 25
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$700(Ljava/lang/String;I)Z
    .registers 3

    .prologue
    .line 25
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/KmAgain;->may(Ljava/lang/String;I)Z

    move-result v0

    return v0
.end method

.method static synthetic access$800(Lcom/gen5w/launcher/render/KmAgain;IJJ)V
    .registers 6

    .prologue
    .line 25
    invoke-direct/range {p0 .. p5}, Lcom/gen5w/launcher/render/KmAgain;->home(IJJ)V

    return-void
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .prologue
    .line 25
    sput-boolean p0, Lcom/gen5w/launcher/render/KmAgain;->shown:Z

    return p0
.end method

.method private bluetooth(I)Ljava/lang/String;
    .registers 8

    .prologue
    .line 145
    :try_start_0
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->source()Ljava/lang/String;

    move-result-object v1

    .line 146
    const-string v0, "com.gen5w.launcher.ipc.MediaInfoStore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "isPlayingNow"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 148
    if-nez v0, :cond_3b

    const-string v2, "radio"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3b

    const-string v2, "dab"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3b

    const-string v2, "usb"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 149
    :cond_3b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "no, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_57

    const-string v0, " plays"

    :goto_4e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 169
    :goto_56
    return-object v0

    .line 149
    :cond_57
    const-string v0, ""

    goto :goto_4e

    .line 151
    :cond_5a
    sget-boolean v0, Lcom/gen5w/launcher/render/KmAgain;->shown:Z

    if-eqz v0, :cond_61

    .line 152
    const-string v0, "later: open already"

    goto :goto_56

    .line 154
    :cond_61
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/gen5w/launcher/render/KmAgain;->top()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    .line 155
    const-string v0, "later: another screen"

    goto :goto_56

    .line 157
    :cond_74
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.daudio.av.app.btaudio.ui"

    const-string v3, "com.daudio.av.app.btaudio.ui.MusicActivityNew"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 158
    const-string v1, "sys.km.may"

    invoke-static {v1, p1}, Lcom/gen5w/launcher/render/KmAgain;->may(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_97

    .line 159
    const-string v0, "later: not now"

    goto :goto_56

    .line 162
    :cond_97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "K|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|ok"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/gen5w/launcher/render/KmGuide;->say(Ljava/lang/String;)V

    .line 163
    iget-object v1, p0, Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_b8
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_b8} :catch_cc

    .line 167
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/render/KmAgain;->shown:Z

    .line 168
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x4e20

    add-long/2addr v2, v0

    const-wide/16 v4, 0xbb8

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/render/KmAgain;->home(IJJ)V

    .line 169
    const-string v0, "ok"

    goto :goto_56

    .line 164
    :catch_cc
    move-exception v0

    .line 165
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "later: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_56
.end method

.method private static carplay(I)Ljava/lang/String;
    .registers 7

    .prologue
    .line 103
    :try_start_0
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->source()Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_26

    const-string v1, "carplay"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    .line 105
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    :goto_25
    return-object v0

    .line 107
    :cond_26
    const-string v0, "remote"

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->field(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 108
    if-nez v0, :cond_47

    .line 109
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/gen5w/launcher/render/KmAgain$2;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/KmAgain$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    const-string v0, "later: the CarPlay app is not there yet"

    goto :goto_25

    .line 123
    :cond_47
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "sendCommand"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    const/4 v4, 0x1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_5d
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_5d} :catch_69

    move-result-object v1

    .line 127
    const-string v2, "sys.km.may"

    invoke-static {v2, p0}, Lcom/gen5w/launcher/render/KmAgain;->may(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_7e

    .line 128
    const-string v0, "later: not now"

    goto :goto_25

    .line 124
    :catch_69
    move-exception v0

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "later: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    .line 131
    :cond_7e
    const/4 v2, 0x2

    :try_start_7f
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_94
    .catch Ljava/lang/Throwable; {:try_start_7f .. :try_end_94} :catch_a6

    .line 136
    :try_start_94
    const-string v0, "carplayPlaying"

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmAgain;->field(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_a3
    .catch Ljava/lang/Throwable; {:try_start_94 .. :try_end_a3} :catch_c7

    .line 140
    :goto_a3
    const-string v0, "ok"

    goto :goto_25

    .line 132
    :catch_a6
    move-exception v0

    .line 133
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no, not clear: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_c2

    :goto_b8
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_25

    :cond_c2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    goto :goto_b8

    .line 137
    :catch_c7
    move-exception v0

    .line 138
    const-string v1, "KmAgain"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a3
.end method

.method private static field(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 94
    const-string v0, "com.gen5w.launcher.ipc.CarPlayFix"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 95
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 96
    return-object v0
.end method

.method private home(IJJ)V
    .registers 8

    .prologue
    .line 183
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/KmAgain$3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/gen5w/launcher/render/KmAgain$3;-><init>(Lcom/gen5w/launcher/render/KmAgain;IJ)V

    invoke-virtual {v0, v1, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 204
    return-void
.end method

.method private static may(Ljava/lang/String;I)Z
    .registers 10

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 80
    :try_start_2
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "get"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p0, v4, v5

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 81
    const/16 v3, 0x7c

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 82
    if-lez v3, :cond_4a

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, p1, :cond_4a

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_43} :catch_4c

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_4a

    move v0, v1

    .line 84
    :goto_49
    return v0

    :cond_4a
    move v0, v2

    .line 82
    goto :goto_49

    .line 83
    :catch_4c
    move-exception v0

    move v0, v2

    .line 84
    goto :goto_49
.end method

.method private static source()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    .line 89
    const-string v0, "com.gen5w.launcher.ipc.MediaInfoStore"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentSource"

    new-array v2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 90
    if-nez v0, :cond_1b

    const-string v0, ""

    :goto_1a
    return-object v0

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_1a
.end method

.method private top()Ljava/lang/String;
    .registers 4

    .prologue
    const/4 v2, 0x0

    .line 173
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmAgain;->context:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 174
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v1

    .line 175
    if-eqz v1, :cond_22

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-nez v0, :cond_25

    :cond_22
    const-string v0, ""

    :goto_24
    return-object v0

    :cond_25
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_24
.end method

.method private static declared-synchronized worker()Landroid/os/Handler;
    .registers 3

    .prologue
    .line 46
    const-class v1, Lcom/gen5w/launcher/render/KmAgain;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/render/KmAgain;->worker:Landroid/os/Handler;

    if-nez v0, :cond_1c

    .line 47
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "km-again"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 48
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 49
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/gen5w/launcher/render/KmAgain;->worker:Landroid/os/Handler;

    .line 51
    :cond_1c
    sget-object v0, Lcom/gen5w/launcher/render/KmAgain;->worker:Landroid/os/Handler;
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_20

    monitor-exit v1

    return-object v0

    .line 46
    :catchall_20
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public play(II)V
    .registers 5

    .prologue
    .line 61
    invoke-static {}, Lcom/gen5w/launcher/render/KmAgain;->worker()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gen5w/launcher/render/KmAgain$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/gen5w/launcher/render/KmAgain$1;-><init>(Lcom/gen5w/launcher/render/KmAgain;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 75
    return-void
.end method

.method public taken(I)V
    .registers 2

    .prologue
    .line 56
    sput p1, Lcom/gen5w/launcher/render/KmAgain;->taken:I

    .line 57
    return-void
.end method
