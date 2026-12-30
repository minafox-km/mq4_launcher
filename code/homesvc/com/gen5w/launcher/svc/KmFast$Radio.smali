.class final Lcom/gen5w/launcher/svc/KmFast$Radio;
.super Ljava/lang/Object;
.source "KmFast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmFast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Radio"
.end annotation


# instance fields
.field private adapter:Landroid/bluetooth/BluetoothAdapter;

.field private looper:Z

.field private raw:Ljava/lang/Object;

.field private told:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->told:Ljava/lang/String;

    return-void
.end method

.method private manager()Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 178
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->raw:Ljava/lang/Object;

    if-nez v0, :cond_41

    .line 179
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getService"

    new-array v2, v6, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    const-string v2, "bluetooth_manager"

    aput-object v2, v1, v5

    invoke-virtual {v0, v7, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 180
    if-eqz v0, :cond_41

    .line 181
    const-string v1, "android.bluetooth.IBluetoothManager$Stub"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "asInterface"

    new-array v3, v6, [Ljava/lang/Class;

    const-class v4, Landroid/os/IBinder;

    aput-object v4, v3, v5

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v6, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-virtual {v1, v7, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->raw:Ljava/lang/Object;

    .line 184
    :cond_41
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->raw:Ljava/lang/Object;

    return-object v0
.end method

.method private say(Ljava/lang/String;)V
    .registers 3

    .prologue
    .line 171
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->told:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 172
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->told:Ljava/lang/String;

    .line 173
    # invokes: Lcom/gen5w/launcher/svc/KmFast;->note(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/gen5w/launcher/svc/KmFast;->access$200(Ljava/lang/String;)V

    .line 175
    :cond_d
    return-void
.end method


# virtual methods
.method enable()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 227
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_c

    .line 228
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    move-result v0

    .line 230
    :goto_b
    return v0

    :cond_c
    const-string v0, "android.bluetooth.IBluetoothManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "enable"

    invoke-static {v0, v1, v2}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->manager()Ljava/lang/Object;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_b
.end method

.method how()Ljava/lang/String;
    .registers 2

    .prologue
    .line 223
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_7

    const-string v0, " (manager)"

    :goto_6
    return-object v0

    :cond_7
    const-string v0, ""

    goto :goto_6
.end method

.method phone()Z
    .registers 5

    .prologue
    const/4 v1, 0x0

    .line 235
    :try_start_1
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_24

    const-class v0, Landroid/bluetooth/BluetoothAdapter;

    const-string v2, "getConnectionState"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1e} :catch_26

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_24

    const/4 v0, 0x1

    .line 237
    :goto_23
    return v0

    :cond_24
    move v0, v1

    .line 235
    goto :goto_23

    .line 236
    :catch_26
    move-exception v0

    move v0, v1

    .line 237
    goto :goto_23
.end method

.method state()I
    .registers 7

    .prologue
    const/16 v2, 0xa

    const/4 v1, -0x1

    .line 189
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->looper:Z

    if-nez v0, :cond_d

    .line 190
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->looper:Z

    .line 192
    :try_start_a
    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V
    :try_end_d
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_d} :catch_26

    .line 201
    :cond_d
    :goto_d
    :try_start_d
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_17

    .line 202
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    .line 204
    :cond_17
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_47

    .line 205
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getState()I
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_d .. :try_end_20} :catch_71

    move-result v0

    .line 206
    if-ge v0, v2, :cond_24

    move v0, v1

    :cond_24
    move v1, v0

    .line 218
    :cond_25
    :goto_25
    return v1

    .line 193
    :catch_26
    move-exception v0

    .line 194
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "looper: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->say(Ljava/lang/String;)V

    .line 195
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_d

    .line 196
    invoke-static {}, Landroid/os/Looper;->prepare()V

    goto :goto_d

    .line 208
    :cond_47
    :try_start_47
    const-string v0, "no adapter"

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->say(Ljava/lang/String;)V
    :try_end_4c
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_4c} :catch_71

    .line 214
    :goto_4c
    :try_start_4c
    invoke-direct {p0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->manager()Ljava/lang/Object;

    move-result-object v0

    .line 215
    if-eqz v0, :cond_25

    const-string v3, "android.bluetooth.IBluetoothManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "isEnabled"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_6b
    .catch Ljava/lang/Throwable; {:try_start_4c .. :try_end_6b} :catch_92

    move-result v0

    if-eqz v0, :cond_90

    const/16 v1, 0xc

    goto :goto_25

    .line 209
    :catch_71
    move-exception v0

    .line 210
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/gen5w/launcher/svc/KmFast$Radio;->adapter:Landroid/bluetooth/BluetoothAdapter;

    .line 211
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adapter: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->why(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->say(Ljava/lang/String;)V

    goto :goto_4c

    :cond_90
    move v1, v2

    .line 215
    goto :goto_25

    .line 216
    :catch_92
    move-exception v0

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "manager: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->why(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/svc/KmFast$Radio;->say(Ljava/lang/String;)V

    goto/16 :goto_25
.end method
