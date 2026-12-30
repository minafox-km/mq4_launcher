.class Lcom/gen5w/launcher/render/ObdPage$10;
.super Ljava/lang/Thread;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->feel(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/ObdPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/ObdPage;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1232
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$10;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .prologue
    const/4 v1, 0x0

    .line 1234
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$10;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$3200(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_8d

    .line 1235
    new-instance v2, Landroid/net/LocalSocket;

    invoke-direct {v2}, Landroid/net/LocalSocket;-><init>()V

    .line 1237
    :try_start_e
    new-instance v0, Landroid/net/LocalSocketAddress;

    const-string v3, "gen5w_launcher_gear"

    sget-object v4, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v0, v3, v4}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v2, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 1238
    const/16 v0, 0xbb8

    invoke-virtual {v2, v0}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 1239
    invoke-virtual {v2}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 1240
    :cond_23
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$10;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$3200(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_6c

    invoke-virtual {v3}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_6c

    .line 1241
    const/16 v4, 0xa

    if-eq v0, v4, :cond_23

    .line 1242
    const-string v4, "PRND"

    invoke-virtual {v4, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 1243
    # getter for: Lcom/gen5w/launcher/render/ObdPage;->live:I
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$3300()I

    move-result v0

    if-ne v4, v0, :cond_4b

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->liveAt:J
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->access$3400()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-nez v0, :cond_6a

    :cond_4b
    const/4 v0, 0x1

    .line 1244
    :goto_4c
    # setter for: Lcom/gen5w/launcher/render/ObdPage;->live:I
    invoke-static {v4}, Lcom/gen5w/launcher/render/ObdPage;->access$3302(I)I

    .line 1245
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    # setter for: Lcom/gen5w/launcher/render/ObdPage;->liveAt:J
    invoke-static {v4, v5}, Lcom/gen5w/launcher/render/ObdPage;->access$3402(J)J

    .line 1246
    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$10;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2900(Lcom/gen5w/launcher/render/ObdPage;)[Lcom/gen5w/launcher/render/ObdPage$Card;

    move-result-object v4

    array-length v5, v4

    move v0, v1

    :goto_60
    if-ge v0, v5, :cond_23

    aget-object v6, v4, v0

    invoke-virtual {v6}, Lcom/gen5w/launcher/render/ObdPage$Card;->postInvalidate()V
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_67} :catch_7d
    .catchall {:try_start_e .. :try_end_67} :catchall_84

    add-int/lit8 v0, v0, 0x1

    goto :goto_60

    :cond_6a
    move v0, v1

    .line 1243
    goto :goto_4c

    .line 1251
    :cond_6c
    :try_start_6c
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V
    :try_end_6f
    .catch Ljava/lang/Throwable; {:try_start_6c .. :try_end_6f} :catch_89

    .line 1253
    :goto_6f
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$10;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->feeler:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$3200(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_1

    const-wide/16 v2, 0x5dc

    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_1

    .line 1248
    :catch_7d
    move-exception v0

    .line 1251
    :try_start_7e
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V
    :try_end_81
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_81} :catch_82

    goto :goto_6f

    :catch_82
    move-exception v0

    goto :goto_6f

    :catchall_84
    move-exception v0

    :try_start_85
    invoke-virtual {v2}, Landroid/net/LocalSocket;->close()V
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_85 .. :try_end_88} :catch_8b

    .line 1252
    :goto_88
    throw v0

    .line 1251
    :catch_89
    move-exception v0

    goto :goto_6f

    :catch_8b
    move-exception v1

    goto :goto_88

    .line 1255
    :cond_8d
    return-void
.end method
