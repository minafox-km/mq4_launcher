.class Lcom/gen5w/launcher/svc/KmMark$1;
.super Ljava/lang/Thread;
.source "KmMark.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmMark;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 55
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 60
    :try_start_0
    new-instance v0, Landroid/net/LocalServerSocket;

    const-string v1, "km.names"

    invoke-direct {v0, v1}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_7} :catch_24

    .line 67
    :goto_7
    :try_start_7
    invoke-virtual {v0}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    move-result-object v1

    .line 68
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Credentials;->getPid()I

    move-result v2

    .line 69
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->ours(I)Z
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmMark;->access$000(I)Z

    move-result v3

    if-nez v3, :cond_3c

    .line 70
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_1c} :catch_1d

    goto :goto_7

    .line 81
    :catch_1d
    move-exception v1

    .line 82
    const-wide/16 v2, 0x1f4

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_7

    .line 61
    :catch_24
    move-exception v0

    .line 62
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "socket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmMark;->note(Ljava/lang/String;)V

    .line 63
    return-void

    .line 73
    :cond_3c
    :try_start_3c
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->owner:I
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$100()I

    move-result v3

    if-eq v2, v3, :cond_45

    .line 74
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->free()V

    .line 76
    :cond_45
    # setter for: Lcom/gen5w/launcher/svc/KmMark;->owner:I
    invoke-static {v2}, Lcom/gen5w/launcher/svc/KmMark;->access$102(I)I

    .line 77
    # getter for: Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmMark;->access$200()Landroid/net/LocalSocket;

    move-result-object v2

    .line 78
    # setter for: Lcom/gen5w/launcher/svc/KmMark;->now:Landroid/net/LocalSocket;
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmMark;->access$202(Landroid/net/LocalSocket;)Landroid/net/LocalSocket;

    .line 79
    invoke-static {v2}, Lcom/gen5w/launcher/svc/HomeSwitcher;->closeSocketQuietly(Landroid/net/LocalSocket;)V

    .line 80
    # invokes: Lcom/gen5w/launcher/svc/KmMark;->hold(Landroid/net/LocalSocket;)V
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmMark;->access$300(Landroid/net/LocalSocket;)V
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_3c .. :try_end_55} :catch_1d

    goto :goto_7
.end method
