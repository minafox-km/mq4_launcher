.class Lcom/gen5w/launcher/render/KmObd$1;
.super Ljava/lang/Thread;
.source "KmObd.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmObd;->set(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$mine:I

.field final synthetic val$on:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ILandroid/content/Context;Z)V
    .registers 5

    .prologue
    .line 76
    iput p2, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$mine:I

    iput-object p3, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$c:Landroid/content/Context;

    iput-boolean p4, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$on:Z

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    .line 80
    const/4 v0, 0x0

    move v2, v0

    :goto_2
    const/16 v0, 0x28

    if-ge v2, v0, :cond_1e

    .line 81
    const-class v1, Lcom/gen5w/launcher/render/KmObd;

    monitor-enter v1

    .line 82
    :try_start_9
    iget v0, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$mine:I

    # getter for: Lcom/gen5w/launcher/render/KmObd;->turn:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmObd;->access$000()I

    move-result v3

    if-ne v0, v3, :cond_1d

    iget-object v0, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$c:Landroid/content/Context;

    # invokes: Lcom/gen5w/launcher/render/KmObd;->file(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmObd;->access$100(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 83
    :cond_1d
    monitor-exit v1

    .line 96
    :cond_1e
    :goto_1e
    return-void

    .line 85
    :cond_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_9 .. :try_end_20} :catchall_4f

    .line 86
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$on:Z

    if-eqz v0, :cond_52

    const-string v0, "enabled"

    :goto_26
    iget-boolean v1, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$on:Z

    if-eqz v1, :cond_55

    const/16 v1, 0x45

    :goto_2c
    # invokes: Lcom/gen5w/launcher/render/KmObd;->tell(I)Ljava/lang/String;
    invoke-static {v1}, Lcom/gen5w/launcher/render/KmObd;->access$200(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 87
    const-class v1, Lcom/gen5w/launcher/render/KmObd;

    monitor-enter v1

    .line 88
    :try_start_39
    iget v0, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$mine:I

    # getter for: Lcom/gen5w/launcher/render/KmObd;->turn:I
    invoke-static {}, Lcom/gen5w/launcher/render/KmObd;->access$000()I

    move-result v2

    if-ne v0, v2, :cond_4a

    .line 89
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmObd$1;->val$c:Landroid/content/Context;

    # invokes: Lcom/gen5w/launcher/render/KmObd;->file(Landroid/content/Context;)Ljava/io/File;
    invoke-static {v0}, Lcom/gen5w/launcher/render/KmObd;->access$100(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 91
    :cond_4a
    monitor-exit v1

    goto :goto_1e

    :catchall_4c
    move-exception v0

    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_39 .. :try_end_4e} :catchall_4c

    throw v0

    .line 85
    :catchall_4f
    move-exception v0

    :try_start_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw v0

    .line 86
    :cond_52
    const-string v0, "disabled"

    goto :goto_26

    :cond_55
    const/16 v1, 0x44

    goto :goto_2c

    .line 94
    :cond_58
    const-wide/16 v0, 0xbb8

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    .line 80
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_2
.end method
