.class Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;
.super Landroid/os/Binder;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->ensureDatcListenerRegistered()V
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
    .line 1664
    iput-object p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 1666
    const/4 v0, 0x0

    const-string v1, "com.hkmc.datc.IDATCListener"

    invoke-virtual {p0, v0, v1}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1667
    return-void
.end method


# virtual methods
.method protected onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .prologue
    const/4 v10, -0x1

    const/high16 v1, -0x80000000

    const/high16 v9, 0x41200000    # 10.0f

    const/4 v8, 0x1

    const/4 v2, 0x0

    .line 1671
    const v0, 0x5f4e5446

    if-ne p1, v0, :cond_14

    .line 1672
    if-eqz p3, :cond_13

    const-string v0, "com.hkmc.datc.IDATCListener"

    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1707
    :cond_13
    :goto_13
    return v8

    .line 1676
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->txDatcStatus:I
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$800(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)I

    move-result v0

    if-ne p1, v0, :cond_fd

    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusCreator:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$900(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/Object;

    move-result-object v0

    instance-of v0, v0, Landroid/os/Parcelable$Creator;

    if-eqz v0, :cond_fd

    .line 1677
    const-string v0, "com.hkmc.datc.IDATCListener"

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1678
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_fd

    .line 1679
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusCreator:Ljava/lang/Object;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$900(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable$Creator;

    invoke-interface {v0, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    .line 1680
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientF:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1000(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    .line 1681
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientC:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1100(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v5

    .line 1682
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateC:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1200(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 1683
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateF:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1300(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_92

    .line 1684
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mAmbientStateF:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1300(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v2, v0

    .line 1686
    :cond_92
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mDatcStatusTempUnit:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1400(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_b7

    .line 1687
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # getter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->mDatcStatusTempUnit:Ljava/lang/reflect/Method;
    invoke-static {v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1400(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1688
    if-eq v0, v8, :cond_b2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_b7

    .line 1689
    :cond_b2
    iget-object v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # setter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcStatusTempUnit:I
    invoke-static {v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1502(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I

    .line 1692
    :cond_b7
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # setter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateC:I
    invoke-static {v0, v6}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1602(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I

    .line 1693
    iget-object v0, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    # setter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcAmbientStateF:I
    invoke-static {v0, v2}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1702(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I

    .line 1694
    iget-object v3, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    const/16 v0, 0xff

    if-eq v2, v0, :cond_db

    if-eq v2, v10, :cond_db

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_db

    const/high16 v0, -0x3d900000    # -60.0f

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_db

    const/high16 v0, 0x43200000    # 160.0f

    cmpl-float v0, v4, v0

    if-lez v0, :cond_108

    :cond_db
    move v0, v1

    :goto_dc
    # setter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideF10:I
    invoke-static {v3, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1802(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I

    .line 1697
    iget-object v2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$3;->this$0:Lcom/gen5w/launcher/svc/DirectCarServiceBridge;

    const/16 v0, 0xff

    if-eq v6, v0, :cond_f9

    if-eq v6, v10, :cond_f9

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_f9

    const/high16 v0, -0x3db80000    # -50.0f

    cmpg-float v0, v5, v0

    if-ltz v0, :cond_f9

    const/high16 v0, 0x42820000    # 65.0f

    cmpl-float v0, v5, v0

    if-lez v0, :cond_10f

    :cond_f9
    move v0, v1

    :goto_fa
    # setter for: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->datcOutsideC10:I
    invoke-static {v2, v0}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$1902(Lcom/gen5w/launcher/svc/DirectCarServiceBridge;I)I
    :try_end_fd
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_fd} :catch_116

    .line 1704
    :cond_fd
    :goto_fd
    and-int/lit8 v0, p4, 0x1

    if-nez v0, :cond_13

    if-eqz p3, :cond_13

    .line 1705
    # invokes: Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->answerSafeReply(Landroid/os/Parcel;Landroid/os/Parcel;)V
    invoke-static {p2, p3}, Lcom/gen5w/launcher/svc/DirectCarServiceBridge;->access$700(Landroid/os/Parcel;Landroid/os/Parcel;)V

    goto/16 :goto_13

    .line 1696
    :cond_108
    mul-float v0, v4, v9

    :try_start_10a
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_dc

    .line 1699
    :cond_10f
    mul-float v0, v5, v9

    invoke-static {v0}, Ljava/lang/Math;->round(F)I
    :try_end_114
    .catch Ljava/lang/Throwable; {:try_start_10a .. :try_end_114} :catch_116

    move-result v0

    goto :goto_fa

    .line 1702
    :catch_116
    move-exception v0

    goto :goto_fd
.end method
