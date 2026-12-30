.class Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;
.super Landroid/os/Binder;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureBcmListenerRegistered()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)V
    .registers 4

    .prologue
    .line 1577
    iput-object p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 1579
    const/4 v0, 0x0

    const-string v1, "com.hkmc.bcm.IBCMListener"

    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1580
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v2, 0x1

    .line 1584
    const v0, 0x5f4e5446

    if-ne p1, v0, :cond_e

    .line 1585
    if-eqz p3, :cond_d

    const-string v0, "com.hkmc.bcm.IBCMListener"

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1607
    :cond_d
    :goto_d
    return v2

    .line 1589
    :cond_e
    :try_start_e
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmDigitalKey:I
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$300(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I

    move-result v0

    if-eq p1, v0, :cond_1e

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txBcmModemInfo:I
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$400(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I

    move-result v0

    if-ne p1, v0, :cond_49

    .line 1590
    :cond_1e
    const-string v0, "com.hkmc.bcm.IBCMListener"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1591
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1592
    and-int/lit8 v1, p4, 0x1

    if-nez v1, :cond_d

    if-eqz p3, :cond_d

    .line 1593
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1594
    if-ltz v0, :cond_47

    const/high16 v1, 0x10000

    if-gt v0, v1, :cond_47

    new-array v0, v0, [B

    :goto_38
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeByteArray([B)V
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_e .. :try_end_3b} :catch_3c

    goto :goto_d

    .line 1602
    :catch_3c
    move-exception v0

    .line 1604
    :cond_3d
    :goto_3d
    and-int/lit8 v0, p4, 0x1

    if-nez v0, :cond_d

    if-eqz p3, :cond_d

    .line 1605
    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->answerSafeReply(Landroid/os/Parcel;Landroid/os/Parcel;)V
    invoke-static {p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$700(Landroid/os/Parcel;Landroid/os/Parcel;)V

    goto :goto_d

    .line 1594
    :cond_47
    const/4 v0, 0x0

    goto :goto_38

    .line 1598
    :cond_49
    :try_start_49
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->isHandledBcmCode(I)Z
    invoke-static {v0, p1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$500(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1599
    const-string v0, "com.hkmc.bcm.IBCMListener"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1600
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$2;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->handleBcmCallback(ILandroid/os/Parcel;)V
    invoke-static {v0, p1, p2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$600(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;ILandroid/os/Parcel;)V
    :try_end_5b
    .catch Ljava/lang/Throwable; {:try_start_49 .. :try_end_5b} :catch_3c

    goto :goto_3d
.end method
