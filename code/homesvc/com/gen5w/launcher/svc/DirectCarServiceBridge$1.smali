.class Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;
.super Ljava/lang/Thread;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->vent()Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 1255
    iput-object p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .prologue
    const/4 v3, 0x0

    .line 1257
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNow()V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$000(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_6} :catch_10
    .catchall {:try_start_1 .. :try_end_6} :catchall_31

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1258
    :goto_f
    return-void

    .line 1257
    :catch_10
    move-exception v0

    :try_start_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ventNote(Ljava/lang/String;)V
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$100(Ljava/lang/String;)V
    :try_end_27
    .catchall {:try_start_11 .. :try_end_27} :catchall_31

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_f

    :catchall_31
    move-exception v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$1;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->venting:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-static {v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw v0
.end method
