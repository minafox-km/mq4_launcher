.class Lcom/gen5w/launcher/svc/KmOut$1;
.super Ljava/lang/Thread;
.source "KmOut.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/KmOut;-><init>(Landroid/net/LocalSocket;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/KmOut;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/KmOut;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 23
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmOut$1;->this$0:Lcom/gen5w/launcher/svc/KmOut;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .prologue
    .line 27
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut$1;->this$0:Lcom/gen5w/launcher/svc/KmOut;

    # getter for: Lcom/gen5w/launcher/svc/KmOut;->socket:Landroid/net/LocalSocket;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmOut;->access$000(Lcom/gen5w/launcher/svc/KmOut;)Landroid/net/LocalSocket;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 28
    :goto_a
    iget-object v1, p0, Lcom/gen5w/launcher/svc/KmOut$1;->this$0:Lcom/gen5w/launcher/svc/KmOut;

    # invokes: Lcom/gen5w/launcher/svc/KmOut;->next()[B
    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmOut;->access$100(Lcom/gen5w/launcher/svc/KmOut;)[B

    move-result-object v1

    if-eqz v1, :cond_17

    .line 29
    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_a

    .line 31
    :catch_16
    move-exception v0

    .line 34
    :cond_17
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmOut$1;->this$0:Lcom/gen5w/launcher/svc/KmOut;

    invoke-virtual {v0}, Lcom/gen5w/launcher/svc/KmOut;->end()V

    .line 35
    return-void
.end method
