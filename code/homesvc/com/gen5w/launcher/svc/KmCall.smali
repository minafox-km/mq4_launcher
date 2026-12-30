.class final Lcom/gen5w/launcher/svc/KmCall;
.super Ljava/lang/Object;
.source "KmCall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/svc/KmCall$Rule;,
        Lcom/gen5w/launcher/svc/KmCall$Top;
    }
.end annotation


# static fields
.field private static final BT:Ljava/util/regex/Pattern;

.field private static final CAR:Ljava/util/regex/Pattern;

.field static final CARPLAY:Ljava/lang/String; = "com.daudio.app.dipo"

.field static final HANDSFREE:Ljava/lang/String; = "com.android.incallui"

.field private static final LOCK:Ljava/lang/Object;

.field private static final RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

.field private static am:Ljava/lang/Object;

.field static volatile clear:Z

.field static volatile front:Ljava/lang/String;

.field private static getTasks:Ljava/lang/reflect/Method;

.field private static home:Lcom/gen5w/launcher/svc/KmCall$Top;

.field private static homeAt:J

.field private static move:Ljava/lang/reflect/Method;

.field private static news:Z

.field private static thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 15
    const-string v0, "onModeChanged\\(\\) prev phoneCall : (\\d) cur phoneCall : (\\d)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->CAR:Ljava/util/regex/Pattern;

    .line 16
    const-string v0, "InCallPresenter - (?:Phone switching state: \\w+ -> |Notify \\S+ of state )(\\w+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->BT:Ljava/util/regex/Pattern;

    .line 17
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;

    .line 18
    new-instance v0, Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    .line 175
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->front:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static synthetic access$000()Ljava/lang/Object;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100()Z
    .registers 1

    .prologue
    .line 12
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmCall;->news:Z

    return v0
.end method

.method static synthetic access$102(Z)Z
    .registers 1

    .prologue
    .line 12
    sput-boolean p0, Lcom/gen5w/launcher/svc/KmCall;->news:Z

    return p0
.end method

.method static synthetic access$202(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .prologue
    .line 12
    sput-object p0, Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$500()Ljava/util/regex/Pattern;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->CAR:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static synthetic access$600()Ljava/util/regex/Pattern;
    .registers 1

    .prologue
    .line 12
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->BT:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method private static bring(Lcom/gen5w/launcher/svc/KmCall$Top;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 148
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmCall;->front(Lcom/gen5w/launcher/svc/KmCall$Top;)V

    .line 149
    const-wide/16 v0, 0x1f4

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 150
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->top()Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v0

    .line 151
    if-eqz v0, :cond_18

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    iget-object v0, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    :cond_18
    sget-object v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 152
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;-><init>()V

    sget-object v1, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 154
    :cond_30
    return-void
.end method

.method static calling()Z
    .registers 1

    .prologue
    .line 171
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->calling()Z

    move-result v0

    return v0
.end method

.method static front(Lcom/gen5w/launcher/svc/KmCall$Top;)V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 158
    :try_start_1
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->move:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v3

    .line 159
    array-length v0, v3

    new-array v4, v0, [Ljava/lang/Object;

    move v2, v1

    .line 160
    :goto_b
    array-length v0, v3

    if-ge v2, v0, :cond_26

    .line 161
    aget-object v0, v3, v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v5, :cond_24

    if-nez v2, :cond_22

    iget v0, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    :goto_18
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_1c
    aput-object v0, v4, v2

    .line 160
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_b

    :cond_22
    move v0, v1

    .line 161
    goto :goto_18

    :cond_24
    const/4 v0, 0x0

    goto :goto_1c

    .line 163
    :cond_26
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->move:Ljava/lang/reflect/Method;

    sget-object v1, Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;

    invoke-virtual {v0, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_2d} :catch_2e

    .line 167
    :goto_2d
    return-void

    .line 164
    :catch_2e
    move-exception v0

    .line 165
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[call] move: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_2d
.end method

.method static line(Ljava/lang/String;)Z
    .registers 4

    .prologue
    const/4 v0, 0x1

    .line 65
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmBta;->line(Ljava/lang/String;)V

    .line 66
    const-string v1, "I/CarPlay_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 105
    :cond_c
    :goto_c
    return v0

    .line 70
    :cond_d
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmScene;->line(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 73
    const-string v1, "cur mainAudio : "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_23

    const-string v1, "onPowerStatusChanged() accStatus = "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 74
    :cond_23
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmPhone;->sound(Ljava/lang/String;)I

    move-result v1

    .line 75
    if-ltz v1, :cond_2c

    .line 76
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmPlay;->sound(I)V

    .line 78
    :cond_2c
    const/4 v2, 0x2

    if-ne v1, v2, :cond_c

    .line 79
    invoke-static {}, Lcom/gen5w/launcher/svc/KmFast;->music()V

    goto :goto_c

    .line 83
    :cond_33
    const-string v1, "cur screen : "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v1, "setDisplay surfaceHolder"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v1, "start DipoActivity"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 84
    :cond_4b
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmPhone;->line(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 85
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->wake()V

    goto :goto_c

    .line 89
    :cond_55
    const-string v1, "cur speech : "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_67

    .line 90
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmPhone;->line(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 91
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->wake()V

    goto :goto_c

    .line 95
    :cond_67
    const-string v1, "phoneCall : "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_79

    const-string v1, "InCallPresenter - "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_79

    .line 96
    const/4 v0, 0x0

    goto :goto_c

    .line 98
    :cond_79
    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmPhone;->line(Ljava/lang/String;)Z

    .line 99
    sget-object v1, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-virtual {v1, p0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->line(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 100
    sget-object v1, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-virtual {v1}, Lcom/gen5w/launcher/svc/KmCall$Rule;->calling()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 101
    invoke-static {}, Lcom/gen5w/launcher/svc/KmRoad;->hush()V

    .line 103
    :cond_8f
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->wake()V

    goto/16 :goto_c
.end method

.method static look()J
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 116
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPlay;->step()V

    .line 120
    sget-object v4, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    monitor-enter v4

    .line 121
    :try_start_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 122
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->top()Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v5

    .line 123
    if-eqz v5, :cond_76

    iget-object v0, v5, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v6, "com.daudio.app.dipo"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    iget-object v0, v5, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v6, "com.android.incallui"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_76

    const/4 v0, 0x1

    :goto_26
    sput-boolean v0, Lcom/gen5w/launcher/svc/KmCall;->clear:Z

    .line 124
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-virtual {v0, v2, v3, v5}, Lcom/gen5w/launcher/svc/KmCall$Rule;->step(JLcom/gen5w/launcher/svc/KmCall$Top;)Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v6

    .line 125
    if-nez v6, :cond_7a

    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    # getter for: Lcom/gen5w/launcher/svc/KmCall$Rule;->on:Z
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->access$300(Lcom/gen5w/launcher/svc/KmCall$Rule;)Z

    move-result v0

    if-eqz v0, :cond_78

    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    # getter for: Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->access$400(Lcom/gen5w/launcher/svc/KmCall$Rule;)Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v0

    :goto_3e
    invoke-static {v2, v3, v5, v0}, Lcom/gen5w/launcher/svc/KmPhone;->step(JLcom/gen5w/launcher/svc/KmCall$Top;Lcom/gen5w/launcher/svc/KmCall$Top;)Z

    move-result v0

    if-eqz v0, :cond_7a

    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    # getter for: Lcom/gen5w/launcher/svc/KmCall$Rule;->before:Lcom/gen5w/launcher/svc/KmCall$Top;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall$Rule;->access$400(Lcom/gen5w/launcher/svc/KmCall$Rule;)Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v0

    .line 126
    :goto_4a
    invoke-static {v2, v3, v5}, Lcom/gen5w/launcher/svc/KmPhone;->guard(JLcom/gen5w/launcher/svc/KmCall$Top;)V

    .line 127
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->hurry()Z

    move-result v2

    if-eqz v2, :cond_7c

    const-wide/16 v2, 0x64

    .line 128
    :goto_55
    monitor-exit v4
    :try_end_56
    .catchall {:try_start_7 .. :try_end_56} :catchall_93

    .line 129
    if-eqz v6, :cond_96

    .line 130
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[call] over, back to "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, v6, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 131
    invoke-static {v6}, Lcom/gen5w/launcher/svc/KmCall;->bring(Lcom/gen5w/launcher/svc/KmCall$Top;)V

    .line 144
    :cond_75
    :goto_75
    return-wide v2

    .line 123
    :cond_76
    const/4 v0, 0x0

    goto :goto_26

    :cond_78
    move-object v0, v1

    .line 125
    goto :goto_3e

    :cond_7a
    move-object v0, v1

    goto :goto_4a

    .line 127
    :cond_7c
    :try_start_7c
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->soon()Z

    move-result v2

    if-eqz v2, :cond_85

    const-wide/16 v2, 0xc8

    goto :goto_55

    :cond_85
    sget-object v2, Lcom/gen5w/launcher/svc/KmCall;->RULE:Lcom/gen5w/launcher/svc/KmCall$Rule;

    invoke-virtual {v2}, Lcom/gen5w/launcher/svc/KmCall$Rule;->busy()Z

    move-result v2

    if-eqz v2, :cond_90

    const-wide/16 v2, 0xfa

    goto :goto_55

    :cond_90
    const-wide/16 v2, 0x3e8

    goto :goto_55

    .line 128
    :catchall_93
    move-exception v0

    monitor-exit v4
    :try_end_95
    .catchall {:try_start_7c .. :try_end_95} :catchall_93

    throw v0

    .line 132
    :cond_96
    if-eqz v0, :cond_ce

    .line 133
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[call] small, back to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 134
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCall;->front(Lcom/gen5w/launcher/svc/KmCall$Top;)V

    .line 135
    iget-object v4, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    sget-object v5, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cc

    :goto_c3
    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->home:Lcom/gen5w/launcher/svc/KmCall$Top;

    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/gen5w/launcher/svc/KmCall;->homeAt:J

    goto :goto_75

    :cond_cc
    move-object v0, v1

    .line 135
    goto :goto_c3

    .line 137
    :cond_ce
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->home:Lcom/gen5w/launcher/svc/KmCall$Top;

    if-eqz v0, :cond_75

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/gen5w/launcher/svc/KmCall;->homeAt:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1f4

    cmp-long v0, v4, v6

    if-lez v0, :cond_75

    .line 138
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->top()Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v0

    .line 139
    if-eqz v0, :cond_ff

    iget-object v0, v0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    const-string v4, "com.daudio.app.dipo"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ff

    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->goesBack()Z

    move-result v0

    if-eqz v0, :cond_ff

    .line 140
    new-instance v0, Lcom/gen5w/launcher/svc/PreferredHomeHelper;

    invoke-direct {v0}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;-><init>()V

    sget-object v4, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->CUSTOM_HOME:Landroid/content/ComponentName;

    invoke-virtual {v0, v4}, Lcom/gen5w/launcher/svc/PreferredHomeHelper;->bringHomeToFront(Landroid/content/ComponentName;)Z

    .line 142
    :cond_ff
    sput-object v1, Lcom/gen5w/launcher/svc/KmCall;->home:Lcom/gen5w/launcher/svc/KmCall$Top;

    goto/16 :goto_75
.end method

.method private static look1()Lcom/gen5w/launcher/svc/KmCall$Top;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v3, 0x0

    const/4 v1, 0x0

    .line 189
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;

    if-nez v0, :cond_6d

    .line 190
    const-string v0, "android.app.ActivityManagerNative"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "getDefault"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 191
    const-string v0, "android.app.IActivityManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_26
    if-ge v0, v5, :cond_4a

    aget-object v6, v4, v0

    .line 192
    const-string v7, "getTasks"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b

    .line 193
    sput-object v6, Lcom/gen5w/launcher/svc/KmCall;->getTasks:Ljava/lang/reflect/Method;

    .line 191
    :cond_38
    :goto_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 194
    :cond_3b
    const-string v7, "moveTaskToFront"

    invoke-virtual {v6}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_38

    .line 195
    sput-object v6, Lcom/gen5w/launcher/svc/KmCall;->move:Ljava/lang/reflect/Method;

    goto :goto_38

    .line 198
    :cond_4a
    if-eqz v2, :cond_6a

    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->getTasks:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_6a

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v4, "asBinder"

    new-array v5, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->pingBinder()Z

    move-result v0

    if-nez v0, :cond_6b

    .line 214
    :cond_6a
    :goto_6a
    return-object v3

    .line 201
    :cond_6b
    sput-object v2, Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;

    .line 203
    :cond_6d
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->getTasks:Ljava/lang/reflect/Method;

    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 204
    array-length v0, v4

    new-array v5, v0, [Ljava/lang/Object;

    move v0, v1

    .line 205
    :goto_77
    array-length v2, v4

    if-ge v0, v2, :cond_99

    .line 206
    aget-object v2, v4, v0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v2, v6, :cond_8e

    if-nez v0, :cond_8c

    const/4 v2, 0x1

    :goto_83
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_87
    aput-object v2, v5, v0

    .line 205
    add-int/lit8 v0, v0, 0x1

    goto :goto_77

    :cond_8c
    move v2, v1

    .line 206
    goto :goto_83

    :cond_8e
    aget-object v2, v4, v0

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v2, v6, :cond_97

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_87

    :cond_97
    move-object v2, v3

    goto :goto_87

    .line 208
    :cond_99
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->getTasks:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/gen5w/launcher/svc/KmCall;->am:Ljava/lang/Object;

    invoke-virtual {v0, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 209
    if-eqz v0, :cond_6a

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6a

    .line 212
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    .line 213
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "topActivity"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ComponentName;

    .line 214
    if-eqz v0, :cond_6a

    new-instance v3, Lcom/gen5w/launcher/svc/KmCall$Top;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "id"

    invoke-virtual {v2, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v2, v0}, Lcom/gen5w/launcher/svc/KmCall$Top;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_6a
.end method

.method static declared-synchronized start()V
    .registers 3

    .prologue
    .line 33
    const-class v1, Lcom/gen5w/launcher/svc/KmCall;

    monitor-enter v1

    :try_start_3
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->thread:Ljava/lang/Thread;

    if-nez v0, :cond_21

    .line 34
    invoke-static {}, Lcom/gen5w/launcher/svc/MediaLogTail;->ensureStarted()V

    .line 35
    invoke-static {}, Lcom/gen5w/launcher/svc/KmPhone;->start()V

    .line 36
    new-instance v0, Lcom/gen5w/launcher/svc/KmCall$1;

    const-string v2, "km-call"

    invoke-direct {v0, v2}, Lcom/gen5w/launcher/svc/KmCall$1;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->thread:Ljava/lang/Thread;

    .line 58
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->thread:Ljava/lang/Thread;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 59
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_23

    .line 61
    :cond_21
    monitor-exit v1

    return-void

    .line 33
    :catchall_23
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static top()Lcom/gen5w/launcher/svc/KmCall$Top;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 178
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 180
    :try_start_4
    invoke-static {}, Lcom/gen5w/launcher/svc/KmCall;->look1()Lcom/gen5w/launcher/svc/KmCall$Top;

    move-result-object v1

    .line 181
    if-nez v1, :cond_14

    const-string v0, ""

    :goto_c
    sput-object v0, Lcom/gen5w/launcher/svc/KmCall;->front:Ljava/lang/String;
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_17

    .line 184
    const-string v0, "getTasks"

    invoke-static {v0, v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 182
    return-object v1

    .line 181
    :cond_14
    :try_start_14
    iget-object v0, v1, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_14 .. :try_end_16} :catchall_17

    goto :goto_c

    .line 184
    :catchall_17
    move-exception v0

    const-string v1, "getTasks"

    invoke-static {v1, v2, v3}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    .line 185
    throw v0
.end method

.method private static wake()V
    .registers 2

    .prologue
    .line 109
    sget-object v1, Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 110
    const/4 v0, 0x1

    :try_start_4
    sput-boolean v0, Lcom/gen5w/launcher/svc/KmCall;->news:Z

    .line 111
    sget-object v0, Lcom/gen5w/launcher/svc/KmCall;->LOCK:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 112
    monitor-exit v1

    .line 113
    return-void

    .line 112
    :catchall_d
    move-exception v0

    monitor-exit v1
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_d

    throw v0
.end method
