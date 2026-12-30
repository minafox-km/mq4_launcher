.class final Lkm/mq4/side/HomeCar;
.super Ljava/lang/Object;
.source "HomeCar.java"


# static fields
.field static final HOME:Ljava/lang/String; = "gen5w_launcher_ctl"

.field static final SIDE:Ljava/lang/String; = "km_mq4_side_ctl"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static command(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .prologue
    .line 65
    :try_start_0
    const-string v0, "gen5w_launcher_ctl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CAR_CMD|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xfa0

    invoke-static {v0, v1, v2}, Lkm/mq4/side/HomeCar;->request(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 66
    if-nez v0, :cond_2a

    const-string v0, "\uc751\ub2f5 \uc5c6\uc74c"

    .line 69
    :goto_29
    return-object v0

    .line 67
    :cond_2a
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_35

    const/4 v0, 0x0

    goto :goto_29

    :cond_35
    const-string v0, "\uc774 \ucc28\uc5d0\uc11c \uc548 \ub3fc\uc694"
    :try_end_37
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_37} :catch_38

    goto :goto_29

    .line 68
    :catch_38
    move-exception v0

    .line 69
    const-string v0, "\ud648\ub7f0\ucc98 \uc11c\ube44\uc2a4\uc5d0 \uc5f0\uacb0\ud560 \uc218 \uc5c6\uc5b4\uc694"

    goto :goto_29
.end method

.method static mapKind()I
    .registers 4

    .prologue
    const/4 v0, -0x1

    .line 76
    :try_start_1
    const-string v1, "km_mq4_side_ctl"

    const-string v2, "KM|mapkind"

    const/16 v3, 0x5dc

    invoke-static {v1, v2, v3}, Lkm/mq4/side/HomeCar;->request(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    .line 77
    if-eqz v1, :cond_1d

    const-string v2, "ok"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string v2, "zoom"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lkm/mq4/side/KmZoom;->told(I)V

    const-string v2, "kind"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I
    :try_end_1c
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1c} :catch_1e

    move-result v0

    .line 79
    :cond_1d
    :goto_1d
    return v0

    .line 78
    :catch_1e
    move-exception v1

    goto :goto_1d
.end method

.method static request(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 29
    new-instance v1, Landroid/net/LocalSocket;

    invoke-direct {v1}, Landroid/net/LocalSocket;-><init>()V

    .line 31
    :try_start_5
    new-instance v0, Landroid/net/LocalSocketAddress;

    sget-object v2, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v0, p0, v2}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v1, v0}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 32
    invoke-virtual {v1, p2}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 33
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 34
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 35
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 36
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "UTF-8"

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 37
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 38
    if-eqz v2, :cond_51

    invoke-virtual {v2}, Ljava/lang/String;->length()I
    :try_end_4e
    .catchall {:try_start_5 .. :try_end_4e} :catchall_5c

    move-result v0

    if-nez v0, :cond_56

    :cond_51
    const/4 v0, 0x0

    .line 40
    :goto_52
    :try_start_52
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_55
    .catch Ljava/lang/Throwable; {:try_start_52 .. :try_end_55} :catch_61

    .line 38
    :goto_55
    return-object v0

    :cond_56
    :try_start_56
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5c

    goto :goto_52

    .line 40
    :catchall_5c
    move-exception v0

    :try_start_5d
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_60
    .catch Ljava/lang/Throwable; {:try_start_5d .. :try_end_60} :catch_63

    .line 41
    :goto_60
    throw v0

    .line 40
    :catch_61
    move-exception v1

    goto :goto_55

    :catch_63
    move-exception v1

    goto :goto_60
.end method

.method static vehicle(Ljava/lang/String;I)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 47
    :try_start_1
    const-string v0, "VEHICLE"

    invoke-static {p0, v0, p1}, Lkm/mq4/side/HomeCar;->request(Ljava/lang/String;Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 48
    if-nez v0, :cond_e

    move-object v3, v1

    .line 49
    :goto_a
    if-nez v3, :cond_16

    move-object v0, v1

    .line 58
    :goto_d
    return-object v0

    .line 48
    :cond_e
    const-string v2, "values"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object v3, v0

    goto :goto_a

    .line 50
    :cond_16
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 51
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    .line 52
    :goto_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_38

    .line 53
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 54
    const-string v5, ""

    invoke-virtual {v3, v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_34} :catch_35

    goto :goto_1f

    .line 57
    :catch_35
    move-exception v0

    move-object v0, v1

    .line 58
    goto :goto_d

    :cond_38
    move-object v0, v2

    .line 56
    goto :goto_d
.end method
