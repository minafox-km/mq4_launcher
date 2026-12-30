.class Lcom/gen5w/launcher/svc/KmBta$2;
.super Ljava/lang/Thread;
.source "KmBta.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmBta;->tend()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 154
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 160
    :goto_2
    const-class v4, Lcom/gen5w/launcher/svc/KmBta;

    monitor-enter v4

    .line 161
    :try_start_5
    # invokes: Lcom/gen5w/launcher/svc/KmBta;->hinder()Ljava/lang/String;
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$300()Ljava/lang/String;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_f

    .line 163
    const/4 v3, 0x2

    invoke-static {v3}, Lcom/gen5w/launcher/svc/KmRoad;->noMusic(I)V

    .line 165
    :cond_f
    if-nez v0, :cond_2e

    const/4 v3, 0x2

    # invokes: Lcom/gen5w/launcher/svc/KmBta;->until()J
    invoke-static {}, Lcom/gen5w/launcher/svc/KmBta;->access$400()J

    move-result-wide v6

    invoke-static {v3, v6, v7}, Lcom/gen5w/launcher/svc/KmRoad;->musicStill(IJ)Z

    move-result v3

    if-eqz v3, :cond_2e

    move v3, v1

    .line 166
    :goto_1d
    if-nez v0, :cond_30

    move v0, v1

    :goto_20
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmRoad;->musicBack(Z)Z

    move-result v0

    .line 167
    if-nez v3, :cond_32

    if-nez v0, :cond_32

    .line 168
    const/4 v0, 0x0

    # setter for: Lcom/gen5w/launcher/svc/KmBta;->tends:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmBta;->access$802(Ljava/lang/Thread;)Ljava/lang/Thread;

    .line 169
    monitor-exit v4

    return-void

    :cond_2e
    move v3, v2

    .line 165
    goto :goto_1d

    :cond_30
    move v0, v2

    .line 166
    goto :goto_20

    .line 171
    :cond_32
    monitor-exit v4
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_39

    .line 172
    const-wide/16 v4, 0xfa

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_2

    .line 171
    :catchall_39
    move-exception v0

    :try_start_3a
    monitor-exit v4
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw v0
.end method
