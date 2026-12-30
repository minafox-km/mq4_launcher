.class Lcom/gen5w/launcher/ipc/SwitcherClient$4;
.super Ljava/lang/Object;
.source "SwitcherClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysAsync(Ljava/util/Collection;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$wire:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 292
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$4;->val$wire:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 295
    iget-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$4;->val$wire:Ljava/lang/String;

    # invokes: Lcom/gen5w/launcher/ipc/SwitcherClient;->setVehicleKeysWireBlocking(Ljava/lang/String;)Z
    invoke-static {v0}, Lcom/gen5w/launcher/ipc/SwitcherClient;->access$300(Ljava/lang/String;)Z

    return-void
.end method
