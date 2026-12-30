.class Lcom/gen5w/launcher/svc/HomeSwitcher$3;
.super Ljava/lang/Object;
.source "HomeSwitcher.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/HomeSwitcher;->handleCarCmdCommand(Ljava/lang/String;)Lorg/json/JSONObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable",
        "<",
        "Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

.field final synthetic val$carArg:Ljava/lang/String;

.field final synthetic val$carCmd:Ljava/lang/String;

.field final synthetic val$snap:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/HomeSwitcher;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 692
    iput-object p1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    iput-object p2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carCmd:Ljava/lang/String;

    iput-object p3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carArg:Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$snap:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    .registers 5

    .prologue
    .line 696
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->directCar:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$100(Lcom/gen5w/launcher/svc/HomeSwitcher;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    move-result-object v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carCmd:Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carArg:Ljava/lang/String;

    iget-object v3, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$snap:Ljava/util/Map;

    invoke-virtual {v0, v1, v2, v3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->executeCommand(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_1c

    move-result-object v0

    .line 698
    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$800(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carCmd:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 696
    return-object v0

    .line 698
    :catchall_1c
    move-exception v0

    iget-object v1, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->this$0:Lcom/gen5w/launcher/svc/HomeSwitcher;

    # getter for: Lcom/gen5w/launcher/svc/HomeSwitcher;->inFlightCarCmds:Ljava/util/Set;
    invoke-static {v1}, Lcom/gen5w/launcher/svc/HomeSwitcher;->access$800(Lcom/gen5w/launcher/svc/HomeSwitcher;)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->val$carCmd:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 699
    throw v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 692
    invoke-virtual {p0}, Lcom/gen5w/launcher/svc/HomeSwitcher$3;->call()Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;

    move-result-object v0

    return-object v0
.end method
