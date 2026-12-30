.class final Lcom/gen5w/launcher/svc/KmPhone;
.super Ljava/lang/Object;
.source "KmPhone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmPhone$Small;,
        Lcom/gen5w/launcher/svc/KmPhone$Guard;
    }
.end annotation


# static fields
.field static final AFTER:J = 0x1388L

.field private static final CLIENTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/gen5w/launcher/svc/KmOut;",
            ">;"
        }
    .end annotation
.end field

.field static final GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

.field private static final REVERSE:Lcom/gen5w/launcher/svc/GearLive$Getter;

.field private static final SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

.field static final SOCKET:Ljava/lang/String; = "gen5w_launcher_call"

.field private static volatile guarding:Z

.field private static hushing:Z

.field private static inject:Ljava/lang/reflect/Method;

.field private static input:Ljava/lang/Object;

.field private static on:Z

.field private static phase:I

.field private static quietTo:J

.field private static volatile wanted:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .prologue
    .line 27
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    .line 28
    new-instance v0, Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    .line 29
    new-instance v0, Lcom/gen5w/launcher/svc/GearLive$Getter;

    const-string v1, "com.hkmc.micom.pgs"

    const-string v2, "isReverseStatus"

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/svc/GearLive$Getter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone;->REVERSE:Lcom/gen5w/launcher/svc/GearLive$Getter;

    .line 109
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->on:Z

    .line 158
    new-instance v0, Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmPhone$Guard;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .prologue
    .line 25
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 2

    .prologue
    .line 25
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/KmPhone;->listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V

    return-void
.end method

.method static synthetic access$500()Lcom/gen5w/launcher/svc/KmPhone$Small;
    .registers 1

    .prologue
    .line 25
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    return-object v0
.end method

.method static synthetic access$600(Ljava/lang/String;)V
    .registers 1

    .prologue
    .line 25
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700()J
    .registers 2

    .prologue
    .line 25
    sget-wide v0, Lcom/gen5w/launcher/svc/KmPhone;->quietTo:J

    return-wide v0
.end method

.method static synthetic access$802(Z)Z
    .registers 1

    .prologue
    .line 25
    sput-boolean p0, Lcom/gen5w/launcher/svc/KmPhone;->hushing:Z

    return p0
.end method

.method static goesBack()Z
    .registers 1

    .prologue
    .line 231
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->shown()Z

    move-result v0

    if-eqz v0, :cond_1c

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->opened()Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->reversing()Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method static guard(JLcom/gen5w/launcher/svc/KmCall$Top;)V
    .registers 5

    .prologue
    .line 152
    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    if-eqz v0, :cond_29

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->calling()Z

    move-result v0

    if-nez v0, :cond_29

    const/4 v0, 0x1

    :goto_13
    invoke-virtual {v1, p0, p1, v0, p2}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->due(JZLcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->reversing()Z

    move-result v0

    if-nez v0, :cond_28

    .line 154
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->first()Z

    move-result v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->hold(Z)V

    .line 156
    :cond_28
    return-void

    .line 152
    :cond_29
    const/4 v0, 0x0

    goto :goto_13
.end method

.method private static hold()V
    .registers 1

    .prologue
    .line 256
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->hold(Z)V

    .line 257
    return-void
.end method

.method private static hold(Z)V
    .registers 7

    .prologue
    .line 260
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 261
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.mobis.user_profile.intent.action.CHECK_RUN_FRS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.daudio.app.dipo"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x10000000

    .line 262
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    .line 261
    invoke-static {v2}, Lcom/gen5w/launcher/svc/MediaLogTail;->sendBroadcast(Landroid/content/Intent;)Z

    move-result v2

    .line 263
    if-nez p0, :cond_1f

    if-nez v2, :cond_4b

    .line 264
    :cond_1f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "screen kept: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long v0, v4, v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 266
    :cond_4b
    return-void
.end method

.method static hurry()Z
    .registers 1

    .prologue
    .line 239
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->busy()Z

    move-result v0

    return v0
.end method

.method private static key(I)V
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 372
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->input:Ljava/lang/Object;

    if-nez v0, :cond_32

    .line 373
    const-string v0, "android.hardware.input.InputManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 374
    const-string v1, "injectInputEvent"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Landroid/view/InputEvent;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/gen5w/launcher/svc/KmPhone;->inject:Ljava/lang/reflect/Method;

    .line 375
    const-string v1, "getInstance"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmPhone;->input:Ljava/lang/Object;

    .line 377
    :cond_32
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 378
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->inject:Ljava/lang/reflect/Method;

    sget-object v14, Lcom/gen5w/launcher/svc/KmPhone;->input:Ljava/lang/Object;

    const/4 v1, 0x2

    new-array v15, v1, [Ljava/lang/Object;

    const/16 v16, 0x0

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x101

    move-wide v4, v2

    move/from16 v7, p0

    invoke-direct/range {v1 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    aput-object v1, v15, v16

    const/4 v1, 0x1

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v15, v1

    invoke-virtual {v0, v14, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    const-wide/16 v0, 0x8c

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 380
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->inject:Ljava/lang/reflect/Method;

    sget-object v14, Lcom/gen5w/launcher/svc/KmPhone;->input:Ljava/lang/Object;

    const/4 v1, 0x2

    new-array v15, v1, [Ljava/lang/Object;

    const/16 v16, 0x0

    new-instance v1, Landroid/view/KeyEvent;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v6, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x101

    move/from16 v7, p0

    invoke-direct/range {v1 .. v13}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    aput-object v1, v15, v16

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v15, v1

    invoke-virtual {v0, v14, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    return-void
.end method

.method static line(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 134
    const-string v0, "onModeChanged() prev "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 135
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->alive(J)V

    .line 136
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->session()V

    .line 138
    :cond_14
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->line(Ljava/lang/String;)Z

    move-result v0

    .line 139
    if-eqz v0, :cond_2f

    sget-boolean v1, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    if-eqz v1, :cond_2f

    sget-boolean v1, Lcom/gen5w/launcher/svc/KmCall;->clear:Z

    if-eqz v1, :cond_2f

    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/KmPhone$Small;->early()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 141
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->hold()V

    .line 143
    :cond_2f
    return v0
.end method

.method private static listen(Landroid/net/LocalSocket;Lcom/gen5w/launcher/svc/KmOut;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 83
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v0, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/16 v3, 0x100

    invoke-direct {v2, v0, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 84
    :cond_13
    :goto_13
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_74

    .line 85
    const-string v0, "on"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "guard"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "off"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 86
    :cond_31
    const-string v0, "guard"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    .line 87
    const-string v0, "off"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_89

    const/4 v0, 0x1

    :goto_42
    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "small window: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V
    :try_end_5a
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_5a} :catch_5b

    goto :goto_13

    .line 99
    :catch_5b
    move-exception v0

    .line 100
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[phone] client: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 102
    :cond_74
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 103
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 104
    sput-boolean v1, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    sput-boolean v1, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    .line 106
    :cond_85
    invoke-virtual {p1}, Lcom/gen5w/launcher/svc/KmOut;->close()V

    .line 107
    return-void

    :cond_89
    move v0, v1

    .line 87
    goto :goto_42

    .line 89
    :cond_8b
    :try_start_8b
    const-string v0, "take"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9b

    const-string v0, "drop"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b6

    .line 90
    :cond_9b
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->shown()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 91
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 92
    const-string v0, "take"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    const/4 v0, 0x5

    :goto_af
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->key(I)V

    goto/16 :goto_13

    :cond_b4
    const/4 v0, 0x6

    goto :goto_af

    .line 94
    :cond_b6
    const-string v0, "big"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 96
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->large()V
    :try_end_c3
    .catch Ljava/lang/Throwable; {:try_start_8b .. :try_end_c3} :catch_5b

    goto/16 :goto_13
.end method

.method private static note(Ljava/lang/String;)V
    .registers 6

    .prologue
    .line 235
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[phone] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss.SSS "

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 236
    return-void
.end method

.method static quiet(J)V
    .registers 10

    .prologue
    const/4 v6, 0x1

    .line 322
    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    monitor-enter v1

    .line 323
    :try_start_4
    sget-wide v2, Lcom/gen5w/launcher/svc/KmPhone;->quietTo:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    add-long/2addr v4, p0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sput-wide v2, Lcom/gen5w/launcher/svc/KmPhone;->quietTo:J

    .line 324
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->hushing:Z

    if-eqz v0, :cond_17

    .line 325
    monitor-exit v1

    .line 361
    :goto_16
    return-void

    .line 327
    :cond_17
    const/4 v0, 0x1

    sput-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->hushing:Z

    .line 328
    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_29

    .line 329
    new-instance v0, Lcom/gen5w/launcher/svc/KmPhone$3;

    const-string v1, "km-phone-quiet"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmPhone$3;-><init>(Ljava/lang/String;)V

    .line 359
    invoke-virtual {v0, v6}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 360
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_16

    .line 328
    :catchall_29
    move-exception v0

    :try_start_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw v0
.end method

.method private static reversing()Z
    .registers 2

    .prologue
    const/4 v0, 0x1

    .line 247
    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->REVERSE:Lcom/gen5w/launcher/svc/GearLive$Getter;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask()Ljava/lang/Integer;

    move-result-object v1

    .line 248
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_10

    :goto_f
    return v0

    :cond_10
    const/4 v0, 0x0

    goto :goto_f
.end method

.method private static send(Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 364
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/svc/KmOut;

    .line 365
    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/svc/KmOut;->say(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 366
    sget-object v2, Lcom/gen5w/launcher/svc/KmPhone;->CLIENTS:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_6

    .line 369
    :cond_1e
    return-void
.end method

.method static soon()Z
    .registers 1

    .prologue
    .line 243
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->hurry()Z

    move-result v0

    return v0
.end method

.method static sound(Ljava/lang/String;)I
    .registers 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v0, -0x1

    .line 113
    const-string v3, "cur mainAudio : "

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 114
    if-ltz v3, :cond_1e

    .line 115
    sget-boolean v2, Lcom/gen5w/launcher/svc/KmPhone;->on:Z

    if-nez v2, :cond_10

    .line 129
    :cond_f
    :goto_f
    return v0

    .line 115
    :cond_10
    const-string v0, "1"

    add-int/lit8 v2, v3, 0x10

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x2

    goto :goto_f

    :cond_1c
    move v0, v1

    goto :goto_f

    .line 118
    :cond_1e
    const-string v3, "onPowerStatusChanged() accStatus = "

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 119
    if-ltz v3, :cond_f

    .line 120
    add-int/lit8 v3, v3, 0x23

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 121
    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 122
    sput-boolean v1, Lcom/gen5w/launcher/svc/KmPhone;->on:Z

    goto :goto_f

    .line 123
    :cond_3b
    const-string v1, "2"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "6"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "7"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5b

    const-string v1, "255"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 124
    :cond_5b
    sput-boolean v2, Lcom/gen5w/launcher/svc/KmPhone;->on:Z

    move v0, v2

    .line 125
    goto :goto_f
.end method

.method static start()V
    .registers 2

    .prologue
    .line 45
    new-instance v0, Lcom/gen5w/launcher/svc/KmPhone$1;

    const-string v1, "km-phone-server"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmPhone$1;-><init>(Ljava/lang/String;)V

    .line 77
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 78
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 79
    return-void
.end method

.method static step(JLcom/gen5w/launcher/svc/KmCall$Top;Lcom/gen5w/launcher/svc/KmCall$Top;)Z
    .registers 16

    .prologue
    .line 270
    if-eqz p2, :cond_135

    iget-object v0, p2, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v1, "com.daudio.app.dipo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_135

    const/4 v4, 0x1

    .line 271
    :goto_d
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-object v9, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    .line 272
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-boolean v10, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    .line 273
    if-nez p3, :cond_19

    if-eqz v10, :cond_138

    :cond_19
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->reversing()Z

    move-result v0

    if-nez v0, :cond_27

    if-eqz p2, :cond_138

    invoke-static {p2}, Lcom/gen5w/launcher/svc/KmCall$Rule;->camera(Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-eqz v0, :cond_138

    :cond_27
    const/4 v7, 0x1

    .line 274
    :goto_28
    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    if-eqz v0, :cond_13b

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->on()Z

    move-result v0

    if-eqz v0, :cond_13b

    const/4 v0, 0x1

    :goto_37
    iput-boolean v0, v1, Lcom/gen5w/launcher/svc/KmPhone$Small;->guarded:Z

    .line 275
    sget-object v1, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    if-eqz p3, :cond_13e

    const/4 v5, 0x1

    :goto_3e
    sget-boolean v6, Lcom/gen5w/launcher/svc/KmPhone;->wanted:Z

    if-nez p2, :cond_141

    const/4 v8, 0x0

    :goto_43
    move-wide v2, p0

    invoke-virtual/range {v1 .. v8}, Lcom/gen5w/launcher/svc/KmPhone$Small;->step(JZZZZLjava/lang/String;)I

    move-result v1

    .line 276
    const/4 v0, 0x1

    if-ne v1, v0, :cond_4e

    .line 277
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->hold()V

    .line 279
    :cond_4e
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    if-eqz v0, :cond_89

    if-nez v10, :cond_89

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "call, before it: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    if-eqz v0, :cond_158

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->GUARD:Lcom/gen5w/launcher/svc/KmPhone$Guard;

    invoke-virtual {v0, p0, p1}, Lcom/gen5w/launcher/svc/KmPhone$Guard;->said(J)Ljava/lang/String;

    move-result-object v0

    :goto_6b
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    # getter for: Lcom/gen5w/launcher/svc/KmPhone$Small;->own:Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->access$200(Lcom/gen5w/launcher/svc/KmPhone$Small;)Z

    move-result v0

    if-eqz v0, :cond_15c

    const-string v0, ", own call"

    :goto_79
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 281
    const-string v0, "ask\n"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V

    .line 283
    :cond_89
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    # getter for: Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->access$300(Lcom/gen5w/launcher/svc/KmPhone$Small;)I

    move-result v0

    sget v2, Lcom/gen5w/launcher/svc/KmPhone;->phase:I

    if-eq v0, v2, :cond_bb

    .line 284
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    # getter for: Lcom/gen5w/launcher/svc/KmPhone$Small;->phase:I
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone$Small;->access$300(Lcom/gen5w/launcher/svc/KmPhone$Small;)I

    move-result v0

    sput v0, Lcom/gen5w/launcher/svc/KmPhone;->phase:I

    .line 285
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "step "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Lcom/gen5w/launcher/svc/KmPhone;->phase:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v4, :cond_160

    const-string v0, ", CarPlay in front"

    :goto_b0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 287
    :cond_bb
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_107

    .line 288
    const-wide/16 v2, 0xbb8

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/KmPhone;->quiet(J)V

    .line 289
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    const-string v3, "talk"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_164

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "talk|"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    # getter for: Lcom/gen5w/launcher/svc/KmPhone$Small;->voiceAt:J
    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmPhone$Small;->access$400(Lcom/gen5w/launcher/svc/KmPhone$Small;)J

    move-result-wide v4

    sub-long v4, p0, v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_f6
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V

    .line 291
    :cond_107
    const/4 v0, 0x3

    if-ne v1, v0, :cond_118

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmPhone;->guarding:Z

    if-nez v0, :cond_118

    .line 292
    const-string v0, "screen given back"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 293
    const-string v0, "free\n"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V

    .line 295
    :cond_118
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    if-eqz v0, :cond_169

    if-nez v10, :cond_169

    .line 296
    new-instance v0, Lcom/gen5w/launcher/svc/KmPhone$2;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmPhone$2;-><init>()V

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCaller;->follow(Lcom/gen5w/launcher/svc/KmCaller$Told;)V

    .line 311
    :cond_128
    :goto_128
    const/4 v0, 0x2

    if-ne v1, v0, :cond_130

    .line 312
    const-string v0, "CarPlay did not step back, sent away"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->note(Ljava/lang/String;)V

    .line 314
    :cond_130
    const/4 v0, 0x2

    if-ne v1, v0, :cond_17f

    const/4 v0, 0x1

    :goto_134
    return v0

    .line 270
    :cond_135
    const/4 v4, 0x0

    goto/16 :goto_d

    .line 273
    :cond_138
    const/4 v7, 0x0

    goto/16 :goto_28

    .line 274
    :cond_13b
    const/4 v0, 0x0

    goto/16 :goto_37

    .line 275
    :cond_13e
    const/4 v5, 0x0

    goto/16 :goto_3e

    :cond_141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p2, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p2, Lcom/gen5w/launcher/svc/KmCall$Top;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto/16 :goto_43

    .line 280
    :cond_158
    const-string v0, "from the ring on only"

    goto/16 :goto_6b

    :cond_15c
    const-string v0, ""

    goto/16 :goto_79

    .line 285
    :cond_160
    const-string v0, ""

    goto/16 :goto_b0

    .line 289
    :cond_164
    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->told:Ljava/lang/String;

    goto :goto_f6

    .line 305
    :cond_169
    if-eqz v10, :cond_128

    sget-object v0, Lcom/gen5w/launcher/svc/KmPhone;->SMALL:Lcom/gen5w/launcher/svc/KmPhone$Small;

    iget-boolean v0, v0, Lcom/gen5w/launcher/svc/KmPhone$Small;->asking:Z

    if-nez v0, :cond_128

    .line 306
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCaller;->stop()V

    .line 308
    const-wide/16 v2, 0x1388

    invoke-static {v2, v3}, Lcom/gen5w/launcher/svc/KmPhone;->quiet(J)V

    .line 309
    const-string v0, "over\n"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmPhone;->send(Ljava/lang/String;)V

    goto :goto_128

    .line 314
    :cond_17f
    const/4 v0, 0x0

    goto :goto_134
.end method
