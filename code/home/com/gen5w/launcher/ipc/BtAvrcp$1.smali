.class Lcom/gen5w/launcher/ipc/BtAvrcp$1;
.super Ljava/lang/Object;
.source "BtAvrcp.java"

# interfaces
.implements Landroid/bluetooth/BluetoothProfile$ServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/ipc/BtAvrcp;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;)V
    .registers 2

    .line 33
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/BtAvrcp$1;->val$c:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(ILandroid/bluetooth/BluetoothProfile;)V
    .registers 3

    if-eqz p2, :cond_14

    .line 36
    iget-object p1, p0, Lcom/gen5w/launcher/ipc/BtAvrcp$1;->val$c:Ljava/lang/Class;

    invoke-virtual {p1, p2}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 37
    # setter for: Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;
    invoke-static {p2}, Lcom/gen5w/launcher/ipc/BtAvrcp;->access$002(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Gen5WMedia"

    const-string p2, "AVRCP controller connected"

    .line 38
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    return-void
.end method

.method public onServiceDisconnected(I)V
    .registers 2

    const/4 p1, 0x0

    .line 44
    # setter for: Lcom/gen5w/launcher/ipc/BtAvrcp;->controller:Ljava/lang/Object;
    invoke-static {p1}, Lcom/gen5w/launcher/ipc/BtAvrcp;->access$002(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
