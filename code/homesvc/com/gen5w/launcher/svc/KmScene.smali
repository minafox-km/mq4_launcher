.class final Lcom/gen5w/launcher/svc/KmScene;
.super Ljava/lang/Object;
.source "KmScene.java"


# static fields
.field private static final CLIENTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Landroid/net/LocalSocket;",
            ">;"
        }
    .end annotation
.end field

.field private static final LINE:Ljava/util/regex/Pattern;

.field private static final OPEN:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap",
            "<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEEN:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final SOCKET:Ljava/lang/String; = "gen5w_launcher_scene"

.field private static owner:Ljava/lang/String;

.field private static top:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 20
    const-string v0, "^./ExFW\\s*\\(\\s*(\\d+)\\).*updateSceneChangeInfo: type\\((\\d)\\), screen\\(1\\), appID\\(\\d+\\), scene\\((\\w*)\\) index\\((\\d+)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->LINE:Ljava/util/regex/Pattern;

    .line 21
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    .line 22
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->SEEN:Ljava/util/Set;

    .line 24
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->owner:Ljava/lang/String;

    .line 25
    const-string v0, ""

    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method static synthetic access$000()Ljava/util/List;
    .registers 1

    .prologue
    .line 18
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$100(Landroid/net/LocalSocket;Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 18
    invoke-static {p0, p1}, Lcom/gen5w/launcher/svc/KmScene;->send(Landroid/net/LocalSocket;Ljava/lang/String;)V

    return-void
.end method

.method static line(Ljava/lang/String;)Z
    .registers 5

    .prologue
    const/4 v1, 0x1

    .line 66
    const-string v0, "/ExFW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v1, :cond_b

    .line 67
    const/4 v0, 0x0

    .line 75
    :goto_a
    return v0

    .line 69
    :cond_b
    const-string v0, "updateSceneChangeInfo"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-static {p0}, Lcom/gen5w/launcher/svc/KmScene;->read(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 70
    invoke-static {}, Lcom/gen5w/launcher/svc/KmScene;->top()Ljava/lang/String;

    move-result-object v2

    .line 71
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/LocalSocket;

    .line 72
    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/KmScene;->send(Landroid/net/LocalSocket;Ljava/lang/String;)V

    goto :goto_23

    :cond_33
    move v0, v1

    .line 75
    goto :goto_a
.end method

.method private static declared-synchronized read(Ljava/lang/String;)Z
    .registers 11

    .prologue
    const/4 v9, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 80
    const-class v3, Lcom/gen5w/launcher/svc/KmScene;

    monitor-enter v3

    :try_start_6
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_bc

    move-result v4

    if-nez v4, :cond_14

    .line 99
    :goto_12
    monitor-exit v3

    return v2

    .line 84
    :cond_14
    :try_start_14
    sget-object v4, Lcom/gen5w/launcher/svc/KmScene;->owner:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    .line 85
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    sput-object v4, Lcom/gen5w/launcher/svc/KmScene;->owner:Ljava/lang/String;

    .line 86
    sget-object v4, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    invoke-virtual {v4}, Ljava/util/TreeMap;->clear()V

    .line 88
    :cond_2d
    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 89
    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 90
    sget-object v6, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Ljava/util/TreeMap;->tailMap(Ljava/lang/Object;Z)Ljava/util/NavigableMap;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/NavigableMap;->clear()V

    .line 91
    if-eq v4, v9, :cond_5d

    .line 92
    sget-object v4, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x3

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_5d
    sget-object v4, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    .line 95
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ad

    const-string v0, ""

    :goto_69
    sput-object v0, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    .line 96
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a1

    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->SEEN:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/16 v5, 0x50

    if-ge v0, v5, :cond_a1

    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->SEEN:Ljava/util/Set;

    sget-object v5, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 97
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[scene] "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 99
    :cond_a1
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ba

    move v0, v1

    :goto_aa
    move v2, v0

    goto/16 :goto_12

    .line 95
    :cond_ad
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->OPEN:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->lastEntry()Ljava/util/Map$Entry;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_b9
    .catchall {:try_start_14 .. :try_end_b9} :catchall_bc

    goto :goto_69

    :cond_ba
    move v0, v2

    .line 99
    goto :goto_aa

    .line 80
    :catchall_bc
    move-exception v0

    monitor-exit v3

    throw v0
.end method

.method private static send(Landroid/net/LocalSocket;Ljava/lang/String;)V
    .registers 5

    .prologue
    .line 104
    :try_start_0
    invoke-virtual {p0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_26
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_26} :catch_27

    .line 109
    :goto_26
    return-void

    .line 105
    :catch_27
    move-exception v0

    .line 106
    sget-object v0, Lcom/gen5w/launcher/svc/KmScene;->CLIENTS:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 107
    invoke-static {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    goto :goto_26
.end method

.method static start()V
    .registers 2

    .prologue
    .line 31
    new-instance v0, Lcom/gen5w/launcher/svc/KmScene$1;

    const-string v1, "km-scene"

    invoke-direct {v0, v1}, Lcom/gen5w/launcher/svc/KmScene$1;-><init>(Ljava/lang/String;)V

    .line 56
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 58
    return-void
.end method

.method static declared-synchronized top()Ljava/lang/String;
    .registers 2

    .prologue
    .line 61
    const-class v0, Lcom/gen5w/launcher/svc/KmScene;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/gen5w/launcher/svc/KmScene;->top:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method
