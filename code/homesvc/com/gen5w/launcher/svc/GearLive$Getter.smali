.class final Lcom/gen5w/launcher/svc/GearLive$Getter;
.super Ljava/lang/Object;
.source "GearLive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/GearLive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Getter"
.end annotation


# instance fields
.field private binder:Landroid/os/IBinder;

.field private code:I

.field private iface:Ljava/lang/String;

.field private final method:Ljava/lang/String;

.field private final service:Ljava/lang/String;

.field private triedAt:J


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->code:I

    .line 262
    iput-object p1, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->service:Ljava/lang/String;

    .line 263
    iput-object p2, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->method:Ljava/lang/String;

    .line 264
    return-void
.end method

.method private ready()Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 267
    iget-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->code:I

    if-ltz v0, :cond_15

    move v0, v1

    .line 277
    :goto_14
    return v0

    .line 268
    :cond_15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    .line 269
    iget-wide v6, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->triedAt:J

    const-wide/16 v8, 0x0

    cmp-long v0, v6, v8

    if-eqz v0, :cond_2d

    iget-wide v6, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->triedAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0xbb8

    cmp-long v0, v6, v8

    if-gez v0, :cond_2d

    move v0, v2

    goto :goto_14

    .line 270
    :cond_2d
    iput-wide v4, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->triedAt:J

    .line 271
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v3, "getService"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v2

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->service:Ljava/lang/String;

    aput-object v4, v3, v2

    invoke-virtual {v0, v10, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    iput-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    .line 272
    iget-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    if-nez v0, :cond_55

    move v0, v2

    goto :goto_14

    .line 273
    :cond_55
    iget-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    invoke-interface {v0}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->iface:Ljava/lang/String;

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "$Stub"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "TRANSACTION_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->method:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 275
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 276
    invoke-virtual {v0, v10}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->code:I

    move v0, v1

    .line 277
    goto/16 :goto_14
.end method


# virtual methods
.method private ask0()Ljava/lang/Integer;
    .registers 7

    .prologue
    const/4 v0, 0x0

    .line 281
    .line 283
    :try_start_1
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ready()Z
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_4} :catch_3d
    .catchall {:try_start_1 .. :try_end_4} :catchall_4e

    move-result v1

    if-nez v1, :cond_12

    .line 294
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 295
    :cond_c
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 292
    :cond_11
    :goto_11
    return-object v0

    .line 284
    :cond_12
    :try_start_12
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    :try_end_15
    .catch Ljava/lang/Throwable; {:try_start_12 .. :try_end_15} :catch_3d
    .catchall {:try_start_12 .. :try_end_15} :catchall_4e

    move-result-object v2

    .line 285
    :try_start_16
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    :try_end_19
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_19} :catch_65
    .catchall {:try_start_16 .. :try_end_19} :catchall_5d

    move-result-object v1

    .line 286
    :try_start_1a
    iget-object v3, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->iface:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 287
    iget-object v3, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;

    iget v4, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->code:I

    const/4 v5, 0x0

    invoke-interface {v3, v4, v2, v1, v5}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    .line 288
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 289
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    :try_end_31
    .catch Ljava/lang/Throwable; {:try_start_1a .. :try_end_31} :catch_68
    .catchall {:try_start_1a .. :try_end_31} :catchall_61

    move-result-object v0

    .line 294
    if-eqz v2, :cond_37

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 295
    :cond_37
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_11

    .line 290
    :catch_3d
    move-exception v1

    move-object v1, v0

    move-object v2, v0

    .line 291
    :goto_40
    const/4 v3, 0x0

    :try_start_41
    iput-object v3, p0, Lcom/gen5w/launcher/svc/GearLive$Getter;->binder:Landroid/os/IBinder;
    :try_end_43
    .catchall {:try_start_41 .. :try_end_43} :catchall_61

    .line 294
    if-eqz v2, :cond_48

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 295
    :cond_48
    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    goto :goto_11

    .line 294
    :catchall_4e
    move-exception v1

    move-object v3, v1

    move-object v4, v0

    move-object v2, v0

    :goto_52
    if-eqz v2, :cond_57

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 295
    :cond_57
    if-eqz v4, :cond_5c

    invoke-virtual {v4}, Landroid/os/Parcel;->recycle()V

    .line 296
    :cond_5c
    throw v3

    .line 294
    :catchall_5d
    move-exception v1

    move-object v3, v1

    move-object v4, v0

    goto :goto_52

    :catchall_61
    move-exception v0

    move-object v3, v0

    move-object v4, v1

    goto :goto_52

    .line 290
    :catch_65
    move-exception v1

    move-object v1, v0

    goto :goto_40

    :catch_68
    move-exception v3

    goto :goto_40
.end method


# KM: counted (KmTally)
.method ask()Ljava/lang/Integer;
    .registers 5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-direct {p0}, Lcom/gen5w/launcher/svc/GearLive$Getter;->ask0()Ljava/lang/Integer;

    move-result-object v3

    const-string v2, "gear"

    invoke-static {v2, v0, v1}, Lcom/gen5w/launcher/svc/KmTally;->add(Ljava/lang/String;J)V

    return-object v3
.end method
