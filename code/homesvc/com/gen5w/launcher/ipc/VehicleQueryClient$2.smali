.class Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;
.super Ljava/lang/Object;
.source "VehicleQueryClient.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/VehicleQueryClient;->query(Ljava/util/Collection;)Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;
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
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

.field final synthetic val$anyOk:[Z

.field final synthetic val$chunk:Ljava/util/List;

.field final synthetic val$errNote:Ljava/lang/StringBuilder;

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$merged:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/ipc/VehicleQueryClient;Ljava/util/List;Ljava/lang/Object;Ljava/util/Map;[ZLjava/lang/StringBuilder;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 151
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->this$0:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    iput-object p2, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$chunk:Ljava/util/List;

    iput-object p3, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$lock:Ljava/lang/Object;

    iput-object p4, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$merged:Ljava/util/Map;

    iput-object p5, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$anyOk:[Z

    iput-object p6, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$errNote:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 151
    invoke-virtual {p0}, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->call()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method public call()Ljava/lang/Void;
    .registers 6

    .prologue
    .line 154
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 155
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 156
    iget-object v2, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->this$0:Lcom/gen5w/launcher/ipc/VehicleQueryClient;

    iget-object v3, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$chunk:Ljava/util/List;

    # invokes: Lcom/gen5w/launcher/ipc/VehicleQueryClient;->queryChunkWithIsolation(Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z
    invoke-static {v2, v3, v0, v1}, Lcom/gen5w/launcher/ipc/VehicleQueryClient;->access$000(Lcom/gen5w/launcher/ipc/VehicleQueryClient;Ljava/util/List;Ljava/util/Map;Ljava/lang/StringBuilder;)Z

    move-result v2

    .line 157
    iget-object v3, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$lock:Ljava/lang/Object;

    monitor-enter v3

    .line 158
    :try_start_15
    iget-object v4, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$merged:Ljava/util/Map;

    invoke-interface {v4, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 159
    if-eqz v2, :cond_28

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    .line 160
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$anyOk:[Z

    const/4 v2, 0x0

    const/4 v4, 0x1

    aput-boolean v4, v0, v2

    .line 162
    :cond_28
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_4c

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$errNote:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v2, 0xa0

    if-ge v0, v2, :cond_4c

    .line 163
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$errNote:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_47

    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$errNote:Ljava/lang/StringBuilder;

    const-string v2, "; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    :cond_47
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$2;->val$errNote:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 166
    :cond_4c
    monitor-exit v3

    .line 167
    const/4 v0, 0x0

    return-object v0

    .line 166
    :catchall_4f
    move-exception v0

    monitor-exit v3
    :try_end_51
    .catchall {:try_start_15 .. :try_end_51} :catchall_4f

    throw v0
.end method
