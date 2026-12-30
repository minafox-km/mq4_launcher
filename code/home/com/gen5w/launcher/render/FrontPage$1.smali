.class Lcom/gen5w/launcher/render/FrontPage$1;
.super Ljava/lang/Thread;
.source "FrontPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/FrontPage;->read(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/render/FrontPage;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/render/FrontPage;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 178
    iput-object p1, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .prologue
    const/4 v1, 0x0

    .line 180
    move-object v0, v1

    .line 181
    :goto_2
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/Thread;

    move-result-object v2

    if-ne v2, p0, :cond_35

    .line 182
    invoke-static {}, Lcom/gen5w/launcher/render/Playing;->read()Lcom/gen5w/launcher/render/Playing;

    move-result-object v4

    .line 183
    invoke-virtual {v4}, Lcom/gen5w/launcher/render/Playing;->picture()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36

    const/4 v0, 0x1

    move v3, v0

    .line 184
    :goto_1a
    if-eqz v3, :cond_39

    iget-object v0, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v2, 0xd7

    invoke-virtual {v4, v0, v2}, Lcom/gen5w/launcher/render/Playing;->cover(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v2, v0

    .line 185
    :goto_29
    invoke-virtual {v4}, Lcom/gen5w/launcher/render/Playing;->picture()Ljava/lang/String;

    move-result-object v0

    .line 186
    iget-object v5, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->reader:Ljava/lang/Thread;
    invoke-static {v5}, Lcom/gen5w/launcher/render/FrontPage;->access$000(Lcom/gen5w/launcher/render/FrontPage;)Ljava/lang/Thread;

    move-result-object v5

    if-eq v5, p0, :cond_3b

    .line 205
    :cond_35
    return-void

    .line 183
    :cond_36
    const/4 v0, 0x0

    move v3, v0

    goto :goto_1a

    :cond_39
    move-object v2, v1

    .line 184
    goto :goto_29

    .line 187
    :cond_3b
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lcom/gen5w/launcher/render/FrontPage$1$1;

    invoke-direct {v6, p0, v4, v3, v2}, Lcom/gen5w/launcher/render/FrontPage$1$1;-><init>(Lcom/gen5w/launcher/render/FrontPage$1;Lcom/gen5w/launcher/render/Playing;ZLandroid/graphics/Bitmap;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 198
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {v2}, Lcom/gen5w/launcher/render/FrontPage;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->seen:Z
    invoke-static {v3}, Lcom/gen5w/launcher/render/FrontPage;->access$600(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v3

    invoke-static {v2, v3}, Lcom/gen5w/launcher/render/MusicSource;->watch(Landroid/content/Context;Z)V

    .line 200
    :try_start_5b
    iget-object v2, p0, Lcom/gen5w/launcher/render/FrontPage$1;->this$0:Lcom/gen5w/launcher/render/FrontPage;

    # getter for: Lcom/gen5w/launcher/render/FrontPage;->seen:Z
    invoke-static {v2}, Lcom/gen5w/launcher/render/FrontPage;->access$600(Lcom/gen5w/launcher/render/FrontPage;)Z

    move-result v2

    if-eqz v2, :cond_6b

    const-wide/16 v2, 0x1f4

    :goto_65
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_68
    .catch Ljava/lang/InterruptedException; {:try_start_5b .. :try_end_68} :catch_69

    goto :goto_2

    .line 201
    :catch_69
    move-exception v2

    goto :goto_2

    .line 200
    :cond_6b
    const-wide/16 v2, 0xbb8

    goto :goto_65
.end method
