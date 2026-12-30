.class final Lcom/gen5w/launcher/svc/KmWifi;
.super Ljava/lang/Object;
.source "KmWifi.java"


# static fields
.field private static final DIPO:Ljava/lang/String; = "com.daudio.app.dipo"

.field private static final OFF:I = 0xb

.field private static final ON:I = 0xd

.field static final PATIENCE:I = 0x4e20

.field private static asked:Z

.field private static guest:Z

.field private static on:Z

.field private static patient:Z

.field private static raw:Ljava/lang/Object;

.field private static set:Z


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method private static varargs call(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 87
    sget-object v0, Lcom/gen5w/launcher/svc/KmWifi;->raw:Ljava/lang/Object;

    if-nez v0, :cond_3f

    .line 88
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

    const-string v2, "wifi"

    aput-object v2, v1, v5

    invoke-virtual {v0, v7, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 89
    const-string v1, "android.net.wifi.IWifiManager$Stub"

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

    sput-object v0, Lcom/gen5w/launcher/svc/KmWifi;->raw:Ljava/lang/Object;

    .line 91
    :cond_3f
    const-string v0, "android.net.wifi.IWifiManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    array-length v1, p1

    invoke-static {v0, p0, v1}, Lcom/gen5w/launcher/svc/KmFast;->find(Ljava/lang/Class;Ljava/lang/String;I)Ljava/lang/reflect/Method;

    move-result-object v0

    sget-object v1, Lcom/gen5w/launcher/svc/KmWifi;->raw:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method static guest(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 97
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x400

    invoke-direct {v1, v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_c} :catch_45

    .line 99
    :cond_c
    :try_start_c
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3b

    .line 100
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, " +"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 101
    array-length v2, v0

    const/4 v3, 0x6

    if-lt v2, v3, :cond_c

    const/4 v2, 0x5

    aget-object v2, v0, v2

    const-string v3, "wlan0"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x2

    aget-object v0, v0, v2

    const-string v2, "0x0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_33
    .catchall {:try_start_c .. :try_end_33} :catchall_40

    move-result v0

    if-nez v0, :cond_c

    .line 102
    const/4 v0, 0x1

    .line 106
    :try_start_37
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 111
    :goto_3a
    return v0

    .line 106
    :cond_3b
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 111
    :goto_3e
    const/4 v0, 0x0

    goto :goto_3a

    .line 106
    :catchall_40
    move-exception v0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 107
    throw v0
    :try_end_45
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_45} :catch_45

    .line 108
    :catch_45
    move-exception v0

    goto :goto_3e
.end method

.method static parts(ILjava/lang/String;)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<[J>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 146
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 147
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/maps"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 149
    const/4 v2, 0x0

    .line 150
    :try_start_29
    const-string v0, ""

    .line 151
    :goto_2b
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c7

    .line 152
    const/16 v1, 0x2f

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 153
    if-gez v1, :cond_62

    const-string v1, ""

    .line 154
    :goto_3b
    const-string v6, " +"

    const/4 v7, 0x6

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 155
    const/4 v6, 0x0

    aget-object v6, v5, v6

    const/16 v7, 0x2d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 156
    const/16 v7, 0x8

    if-gt v6, v7, :cond_60

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_60

    const/4 v7, 0x1

    aget-object v7, v5, v7

    const-string v8, "r"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_67

    .line 157
    :cond_60
    const/4 v2, 0x0

    .line 158
    goto :goto_2b

    .line 153
    :cond_62
    invoke-virtual {v5, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3b

    .line 160
    :cond_67
    const/4 v7, 0x0

    aget-object v7, v5, v7

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v8

    .line 161
    const/4 v7, 0x0

    aget-object v7, v5, v7

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    .line 162
    const/4 v10, 0x2

    aget-object v5, v5, v10

    const/16 v10, 0x10

    invoke-static {v5, v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v10

    .line 163
    if-eqz v2, :cond_ae

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ae

    const/4 v5, 0x1

    aget-wide v12, v2, v5

    cmp-long v5, v8, v12

    if-nez v5, :cond_ae

    const/4 v5, 0x0

    aget-wide v12, v2, v5

    sub-long v12, v8, v12

    cmp-long v5, v10, v12

    if-nez v5, :cond_ae

    .line 164
    const/4 v1, 0x1

    aput-wide v6, v2, v1
    :try_end_a8
    .catchall {:try_start_29 .. :try_end_a8} :catchall_a9

    goto :goto_2b

    .line 174
    :catchall_a9
    move-exception v0

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 175
    throw v0

    .line 165
    :cond_ae
    const-wide/16 v12, 0x0

    cmp-long v2, v10, v12

    if-nez v2, :cond_c3

    .line 166
    const/4 v0, 0x2

    :try_start_b5
    new-array v2, v0, [J

    const/4 v0, 0x0

    aput-wide v8, v2, v0

    const/4 v0, 0x1

    aput-wide v6, v2, v0

    .line 168
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c0
    .catchall {:try_start_b5 .. :try_end_c0} :catchall_a9

    move-object v0, v1

    goto/16 :goto_2b

    .line 170
    :cond_c3
    const/4 v1, 0x0

    move-object v2, v1

    goto/16 :goto_2b

    .line 174
    :cond_c7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    .line 176
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_d1
    if-ltz v1, :cond_f4

    .line 177
    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v2, 0x1

    aget-wide v4, v0, v2

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v2, 0x0

    aget-wide v6, v0, v2

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x800000

    cmp-long v0, v4, v6

    if-lez v0, :cond_f0

    .line 178
    invoke-interface {v3, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 176
    :cond_f0
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_d1

    .line 181
    :cond_f4
    return-object v3
.end method

.method static patience(II)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v0, 0x0

    .line 116
    if-gtz p0, :cond_4

    .line 138
    :cond_3
    :goto_3
    return-object v0

    .line 120
    :cond_4
    const-string v1, "HKMC_DiPO"

    invoke-static {p0, v1}, Lcom/gen5w/launcher/svc/KmWifi;->parts(ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    .line 121
    new-instance v2, Ljava/io/RandomAccessFile;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/proc/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/mem"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "rw"

    invoke-direct {v2, v3, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    :try_start_3a
    invoke-static {v2, v0}, Lcom/gen5w/launcher/svc/KmWifi;->read(Ljava/io/RandomAccessFile;[J)[B

    move-result-object v3

    .line 124
    array-length v4, v3

    invoke-static {v3, v4}, Lcom/gen5w/launcher/svc/KmWifi;->place([BI)I

    move-result v3

    .line 125
    if-gez v3, :cond_62

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "not this program ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_5d
    .catchall {:try_start_3a .. :try_end_5d} :catchall_9c

    move-result-object v0

    .line 135
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_e

    .line 130
    :cond_62
    const/4 v1, 0x0

    :try_start_63
    aget-wide v4, v0, v1

    int-to-long v6, v3

    add-long/2addr v4, v6

    invoke-virtual {v2, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 131
    const/4 v1, 0x2

    new-array v1, v1, [B

    const/4 v4, 0x0

    int-to-byte v5, p1

    aput-byte v5, v1, v4

    const/4 v4, 0x1

    shr-int/lit8 v5, p1, 0x8

    int-to-byte v5, v5

    aput-byte v5, v1, v4

    invoke-virtual {v2, v1}, Ljava/io/RandomAccessFile;->write([B)V

    .line 132
    const/4 v1, 0x0

    aget-wide v0, v0, v1

    int-to-long v4, v3

    add-long/2addr v0, v4

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 133
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    and-int/lit16 v1, p1, 0xff

    if-ne v0, v1, :cond_99

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    shr-int/lit8 v1, p1, 0x8

    if-ne v0, v1, :cond_99

    const-string v0, ""
    :try_end_94
    .catchall {:try_start_63 .. :try_end_94} :catchall_9c

    .line 135
    :goto_94
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    goto/16 :goto_3

    .line 133
    :cond_99
    :try_start_99
    const-string v0, "not taken"
    :try_end_9b
    .catchall {:try_start_99 .. :try_end_9b} :catchall_9c

    goto :goto_94

    .line 135
    :catchall_9c
    move-exception v0

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 136
    throw v0
.end method

.method static place([BI)I
    .registers 8

    .prologue
    const/16 v5, 0x70

    const/16 v4, 0x40

    .line 201
    const/4 v0, -0x1

    .line 202
    const/4 v1, 0x0

    :goto_6
    add-int/lit8 v2, v1, 0x16

    if-gt v2, p1, :cond_73

    .line 203
    aget-byte v2, p0, v1

    const/16 v3, 0x22

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x1

    aget-byte v2, p0, v2

    if-nez v2, :cond_70

    add-int/lit8 v2, v1, 0x4

    aget-byte v2, p0, v2

    if-ne v2, v5, :cond_70

    add-int/lit8 v2, v1, 0x5

    aget-byte v2, p0, v2

    const/16 v3, 0x20

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x8

    aget-byte v2, p0, v2

    if-ne v2, v4, :cond_70

    add-int/lit8 v2, v1, 0x9

    aget-byte v2, p0, v2

    if-nez v2, :cond_70

    add-int/lit8 v2, v1, 0xa

    aget-byte v2, p0, v2

    const/16 v3, 0x16

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0xb

    aget-byte v2, p0, v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0xe

    aget-byte v2, p0, v2

    if-ne v2, v5, :cond_70

    add-int/lit8 v2, v1, 0xf

    aget-byte v2, p0, v2

    const/16 v3, 0x30

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x12

    aget-byte v2, p0, v2

    const/16 v3, 0x10

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x13

    aget-byte v2, p0, v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x14

    aget-byte v2, p0, v2

    const/16 v3, 0xe

    if-ne v2, v3, :cond_70

    add-int/lit8 v2, v1, 0x15

    aget-byte v2, p0, v2

    if-nez v2, :cond_70

    .line 205
    if-ltz v0, :cond_6e

    .line 206
    const/4 v0, -0x2

    .line 211
    :cond_6d
    :goto_6d
    return v0

    .line 208
    :cond_6e
    add-int/lit8 v0, v1, 0xc

    .line 202
    :cond_70
    add-int/lit8 v1, v1, 0x2

    goto :goto_6

    .line 211
    :cond_73
    if-ltz v0, :cond_6d

    aget-byte v1, p0, v0

    if-ne v1, v4, :cond_81

    add-int/lit8 v1, v0, 0x1

    aget-byte v1, p0, v1

    const/16 v2, 0x1f

    if-eq v1, v2, :cond_6d

    :cond_81
    const/4 v0, -0x3

    goto :goto_6d
.end method

.method static read(Ljava/io/RandomAccessFile;[J)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 186
    const/4 v0, 0x1

    aget-wide v2, p1, v0

    aget-wide v4, p1, v1

    sub-long/2addr v2, v4

    long-to-int v0, v2

    new-array v0, v0, [B

    .line 187
    aget-wide v2, p1, v1

    invoke-virtual {p0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 190
    :goto_f
    :try_start_f
    array-length v2, v0

    if-ge v1, v2, :cond_23

    const/high16 v2, 0x10000

    array-length v3, v0

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/RandomAccessFile;->read([BII)I
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_1d} :catch_22

    move-result v2

    if-lez v2, :cond_23

    .line 191
    add-int/2addr v1, v2

    goto :goto_f

    .line 193
    :catch_22
    move-exception v2

    .line 196
    :cond_23
    array-length v2, v0

    if-ne v1, v2, :cond_27

    :goto_26
    return-object v0

    :cond_27
    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    goto :goto_26
.end method

.method private static state()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 83
    const-string v0, "getWifiApEnabledState"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/gen5w/launcher/svc/KmWifi;->call(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method static step()Ljava/lang/String;
    .registers 9

    .prologue
    const/4 v2, 0x0

    const/4 v8, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 37
    const-string v0, ""

    .line 38
    sget-boolean v1, Lcom/gen5w/launcher/svc/KmWifi;->set:Z

    if-nez v1, :cond_15d

    .line 40
    :try_start_a
    const-string v1, "com.daudio.app.dipo"

    invoke-static {v1}, Lcom/gen5w/launcher/svc/KmFast;->pid(Ljava/lang/String;)I

    move-result v1

    const/16 v5, 0x4e20

    invoke-static {v1, v5}, Lcom/gen5w/launcher/svc/KmWifi;->patience(II)Ljava/lang/String;

    move-result-object v1

    .line 41
    if-eqz v1, :cond_43

    .line 42
    const/4 v5, 0x1

    sput-boolean v5, Lcom/gen5w/launcher/svc/KmWifi;->set:Z

    .line 43
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_ea

    move v5, v3

    :goto_22
    sput-boolean v5, Lcom/gen5w/launcher/svc/KmWifi;->patient:Z

    .line 44
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", patience "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_3b

    const-string v1, "20 s"

    :cond_3b
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_42
    .catch Ljava/lang/Throwable; {:try_start_a .. :try_end_42} :catch_ed

    move-result-object v0

    :cond_43
    move-object v1, v0

    .line 52
    :goto_44
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->set:Z

    if-eqz v0, :cond_93

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->asked:Z

    if-nez v0, :cond_93

    .line 53
    sput-boolean v3, Lcom/gen5w/launcher/svc/KmWifi;->asked:Z

    .line 55
    :try_start_4e
    invoke-static {}, Lcom/gen5w/launcher/svc/KmWifi;->state()I

    move-result v5

    .line 56
    const-string v0, "getPersistedWifiApEnabled"

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v0, v6}, Lcom/gen5w/launcher/svc/KmWifi;->call(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 57
    sget-boolean v6, Lcom/gen5w/launcher/svc/KmWifi;->patient:Z

    if-eqz v6, :cond_10a

    const/16 v6, 0xb

    if-ne v5, v6, :cond_10a

    if-eqz v0, :cond_10a

    .line 58
    const-string v0, "setWifiApEnabledForConnectivity"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    const/4 v7, 0x0

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v0, v5}, Lcom/gen5w/launcher/svc/KmWifi;->call(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", asked for"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_91
    .catch Ljava/lang/Throwable; {:try_start_4e .. :try_end_91} :catch_12e

    move-result-object v0

    :goto_92
    move-object v1, v0

    .line 67
    :cond_93
    :goto_93
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->asked:Z

    if-eqz v0, :cond_bd

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->on:Z

    if-nez v0, :cond_bd

    .line 69
    :try_start_9b
    invoke-static {}, Lcom/gen5w/launcher/svc/KmWifi;->state()I

    move-result v0

    const/16 v5, 0xd

    if-ne v0, v5, :cond_14c

    move v0, v3

    :goto_a4
    sput-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->on:Z

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->on:Z

    if-eqz v0, :cond_14f

    const-string v0, ", on"

    :goto_b5
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_bc
    .catch Ljava/lang/Throwable; {:try_start_9b .. :try_end_bc} :catch_153

    move-result-object v1

    .line 75
    :cond_bd
    :goto_bd
    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->on:Z

    if-eqz v0, :cond_e2

    sget-boolean v0, Lcom/gen5w/launcher/svc/KmWifi;->guest:Z

    if-nez v0, :cond_e2

    const-string v0, "/proc/net/arp"

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmWifi;->guest(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e2

    .line 76
    sput-boolean v3, Lcom/gen5w/launcher/svc/KmWifi;->guest:Z

    .line 77
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", the phone is there"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 79
    :cond_e2
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_158

    move-object v0, v2

    :goto_e9
    return-object v0

    :cond_ea
    move v5, v4

    .line 43
    goto/16 :goto_22

    .line 46
    :catch_ed
    move-exception v1

    .line 47
    sput-boolean v3, Lcom/gen5w/launcher/svc/KmWifi;->set:Z

    .line 48
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", patience: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto/16 :goto_44

    .line 61
    :cond_10a
    :try_start_10a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", left, state "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v0, :cond_12b

    const-string v0, ""

    :goto_121
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_92

    :cond_12b
    const-string v0, ", not wanted by the car"
    :try_end_12d
    .catch Ljava/lang/Throwable; {:try_start_10a .. :try_end_12d} :catch_12e

    goto :goto_121

    .line 63
    :catch_12e
    move-exception v0

    .line 64
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmFast;->why(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_93

    :cond_14c
    move v0, v4

    .line 69
    goto/16 :goto_a4

    .line 70
    :cond_14f
    :try_start_14f
    const-string v0, ""
    :try_end_151
    .catch Ljava/lang/Throwable; {:try_start_14f .. :try_end_151} :catch_153

    goto/16 :goto_b5

    .line 71
    :catch_153
    move-exception v0

    .line 72
    sput-boolean v3, Lcom/gen5w/launcher/svc/KmWifi;->on:Z

    goto/16 :goto_bd

    .line 79
    :cond_158
    invoke-virtual {v1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_e9

    :cond_15d
    move-object v1, v0

    goto/16 :goto_44
.end method
