.class Lcom/gen5w/launcher/render/ObdPage$8;
.super Ljava/lang/Thread;
.source "ObdPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/ObdPage;->read(Z)V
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
    .line 935
    iput-object p1, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .prologue
    const/4 v1, 0x0

    .line 937
    :goto_1
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2600(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_15

    .line 938
    invoke-static {}, Lcom/gen5w/launcher/render/ObdPage;->fetch()Ljava/util/Map;

    move-result-object v2

    .line 939
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->reader:Ljava/lang/Thread;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2600(Lcom/gen5w/launcher/render/ObdPage;)Ljava/lang/Thread;

    move-result-object v0

    if-eq v0, p0, :cond_16

    .line 947
    :cond_15
    return-void

    .line 940
    :cond_16
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    if-eqz v2, :cond_3c

    const/4 v0, 0x1

    :goto_1b
    # setter for: Lcom/gen5w/launcher/render/ObdPage;->reached:Z
    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2702(Lcom/gen5w/launcher/render/ObdPage;Z)Z

    .line 941
    iget-object v3, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    if-nez v2, :cond_3e

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :goto_27
    # setter for: Lcom/gen5w/launcher/render/ObdPage;->data:Ljava/util/Map;
    invoke-static {v3, v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2802(Lcom/gen5w/launcher/render/ObdPage;Ljava/util/Map;)Ljava/util/Map;

    .line 942
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->cards:[Lcom/gen5w/launcher/render/ObdPage$Card;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$2900(Lcom/gen5w/launcher/render/ObdPage;)[Lcom/gen5w/launcher/render/ObdPage$Card;

    move-result-object v3

    array-length v4, v3

    move v0, v1

    :goto_32
    if-ge v0, v4, :cond_40

    aget-object v5, v3, v0

    invoke-virtual {v5}, Lcom/gen5w/launcher/render/ObdPage$Card;->postInvalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    :cond_3c
    move v0, v1

    .line 940
    goto :goto_1b

    :cond_3e
    move-object v0, v2

    .line 941
    goto :goto_27

    .line 943
    :cond_40
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->picker:Lcom/gen5w/launcher/render/ObdPage$Card;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$3000(Lcom/gen5w/launcher/render/ObdPage;)Lcom/gen5w/launcher/render/ObdPage$Card;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->postInvalidate()V

    .line 944
    iget-object v0, p0, Lcom/gen5w/launcher/render/ObdPage$8;->this$0:Lcom/gen5w/launcher/render/ObdPage;

    # getter for: Lcom/gen5w/launcher/render/ObdPage;->checker:Lcom/gen5w/launcher/render/ObdPage$Card;
    invoke-static {v0}, Lcom/gen5w/launcher/render/ObdPage;->access$1200(Lcom/gen5w/launcher/render/ObdPage;)Lcom/gen5w/launcher/render/ObdPage$Card;

    move-result-object v0

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/ObdPage$Card;->postInvalidate()V

    .line 945
    if-nez v2, :cond_5a

    const-wide/16 v2, 0x7d0

    :goto_56
    invoke-static {v2, v3}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_1

    :cond_5a
    const-wide/16 v2, 0x1f4

    goto :goto_56
.end method
