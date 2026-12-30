.class public final Lkm/mq4/side/svc/KmExtra;
.super Ljava/lang/Object;
.source "KmExtra.java"


# static fields
.field static final HOME:Ljava/io/File;

.field private static eqAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .prologue
    .line 62
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/shared_prefs/km_center_ring.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lkm/mq4/side/svc/KmExtra;->HOME:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .prologue
    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static btArt()Ljava/lang/String;
    .registers 10

    .prologue
    const/4 v3, 0x0

    .line 107
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/local/tmp"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 108
    const/4 v0, 0x0

    .line 109
    if-eqz v4, :cond_43

    .line 110
    array-length v5, v4

    move v2, v3

    :goto_11
    if-ge v2, v5, :cond_43

    aget-object v1, v4, v2

    .line 111
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 112
    const-string v7, "gen5w-btart-"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2f

    const-string v7, ".jpg"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2f

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_33

    .line 110
    :cond_2f
    :goto_2f
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_11

    .line 113
    :cond_33
    if-eqz v0, :cond_41

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_2f

    :cond_41
    move-object v0, v1

    goto :goto_2f

    .line 116
    :cond_43
    if-nez v0, :cond_48

    const-string v0, ""

    .line 118
    :goto_47
    return-object v0

    .line 117
    :cond_48
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v3}, Ljava/io/File;->setReadable(ZZ)Z

    .line 118
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_47
.end method

.method static eqKeep()Z
    .registers 10

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 122
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 123
    const-class v2, Lkm/mq4/side/svc/KmExtra;

    monitor-enter v2

    .line 124
    :try_start_9
    sget-wide v6, Lkm/mq4/side/svc/KmExtra;->eqAt:J

    sub-long v6, v4, v6

    const-wide/16 v8, 0x384

    cmp-long v3, v6, v8

    if-gez v3, :cond_15

    monitor-exit v2

    .line 152
    :cond_14
    :goto_14
    return v0

    .line 125
    :cond_15
    sput-wide v4, Lkm/mq4/side/svc/KmExtra;->eqAt:J

    .line 126
    monitor-exit v2
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_31

    .line 128
    :try_start_18
    new-instance v3, Ljava/io/File;

    const-string v2, "/data/eqengine/share/cp_eq.bin"

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-virtual {v3}, Ljava/io/File;->length()J
    :try_end_28
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_28} :catch_74

    move-result-wide v6

    const-wide/16 v8, 0x1000

    cmp-long v2, v6, v8

    if-lez v2, :cond_34

    :cond_2f
    move v0, v1

    goto :goto_14

    .line 126
    :catchall_31
    move-exception v0

    :try_start_32
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw v0

    .line 130
    :cond_34
    :try_start_34
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v2, v6

    new-array v6, v2, [B

    .line 131
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_40
    .catch Ljava/lang/Throwable; {:try_start_34 .. :try_end_40} :catch_74

    move v2, v1

    .line 134
    :goto_41
    :try_start_41
    array-length v8, v6

    if-ge v2, v8, :cond_4e

    array-length v8, v6

    sub-int/2addr v8, v2

    invoke-virtual {v7, v6, v2, v8}, Ljava/io/FileInputStream;->read([BII)I

    move-result v8

    if-lez v8, :cond_4e

    add-int/2addr v2, v8

    goto :goto_41

    .line 135
    :cond_4e
    array-length v8, v6
    :try_end_4f
    .catchall {:try_start_41 .. :try_end_4f} :catchall_6f

    if-eq v2, v8, :cond_56

    .line 137
    :try_start_51
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    move v0, v1

    .line 135
    goto :goto_14

    .line 137
    :cond_56
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 139
    array-length v2, v6

    const/16 v7, 0x18

    if-lt v2, v7, :cond_6d

    array-length v2, v6

    rem-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_6d

    const/4 v2, 0x0

    invoke-static {v6, v2}, Lkm/mq4/side/svc/KmExtra;->getInt([BI)I

    move-result v2

    const v7, 0x31455043

    if-eq v2, v7, :cond_77

    :cond_6d
    move v0, v1

    goto :goto_14

    .line 137
    :catchall_6f
    move-exception v0

    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 138
    throw v0

    .line 151
    :catch_74
    move-exception v0

    move v0, v1

    .line 152
    goto :goto_14

    .line 140
    :cond_77
    const/16 v2, 0x10

    invoke-static {v6, v2}, Lkm/mq4/side/svc/KmExtra;->getInt([BI)I

    move-result v2

    long-to-int v7, v4

    sub-int/2addr v2, v7

    const/16 v7, 0x5dc

    if-gt v2, v7, :cond_14

    .line 141
    const/16 v0, 0x10

    const-wide/16 v8, 0xbb8

    add-long/2addr v4, v8

    long-to-int v2, v4

    invoke-static {v6, v0, v2}, Lkm/mq4/side/svc/KmExtra;->putInt([BII)V

    .line 142
    new-instance v0, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v4, "cp_eq.bin.kmside"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 143
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9c
    .catch Ljava/lang/Throwable; {:try_start_51 .. :try_end_9c} :catch_74

    .line 145
    :try_start_9c
    invoke-virtual {v2, v6}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_9f
    .catchall {:try_start_9c .. :try_end_9f} :catchall_ad

    .line 147
    :try_start_9f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 149
    const/4 v2, 0x1

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4}, Ljava/io/File;->setReadable(ZZ)Z

    .line 150
    invoke-virtual {v0, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    goto/16 :goto_14

    .line 147
    :catchall_ad
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 148
    throw v0
    :try_end_b2
    .catch Ljava/lang/Throwable; {:try_start_9f .. :try_end_b2} :catch_74
.end method

.method static getInt([BI)I
    .registers 4

    .prologue
    .line 157
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x3

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    return v0
.end method

.method public static handle(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 8

    .prologue
    const/4 v6, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 31
    if-eqz p0, :cond_d

    const-string v0, "KM|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    :cond_d
    const/4 v0, 0x0

    .line 59
    :goto_e
    return-object v0

    .line 32
    :cond_f
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 34
    :try_start_14
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\\|"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 35
    array-length v3, v4

    if-le v3, v1, :cond_59

    const/4 v3, 0x1

    aget-object v3, v4, v3

    .line 36
    :goto_24
    const-string v5, "key"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6d

    array-length v5, v4

    if-le v5, v6, :cond_6d

    .line 37
    const-string v1, "next"

    const/4 v2, 0x2

    aget-object v2, v4, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    const/16 v1, 0xe1

    .line 38
    :goto_3c
    const-string v2, "ok"

    invoke-static {v1}, Lkm/mq4/side/svc/KmExtra;->tap(I)Z

    move-result v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_45
    .catch Ljava/lang/Throwable; {:try_start_14 .. :try_end_45} :catch_46

    goto :goto_e

    .line 52
    :catch_46
    move-exception v1

    .line 54
    :try_start_47
    const-string v2, "ok"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 55
    const-string v2, "message"

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_56
    .catch Ljava/lang/Throwable; {:try_start_47 .. :try_end_56} :catch_57

    goto :goto_e

    .line 56
    :catch_57
    move-exception v1

    goto :goto_e

    .line 35
    :cond_59
    :try_start_59
    const-string v3, ""

    goto :goto_24

    .line 37
    :cond_5c
    const-string v1, "prev"

    const/4 v2, 0x2

    aget-object v2, v4, v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6a

    const/16 v1, 0xe2

    goto :goto_3c

    :cond_6a
    const/16 v1, 0x55

    goto :goto_3c

    .line 39
    :cond_6d
    const-string v4, "btart"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_85

    .line 40
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 41
    const-string v1, "message"

    invoke-static {}, Lkm/mq4/side/svc/KmExtra;->btArt()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_e

    .line 42
    :cond_85
    const-string v4, "eqlive"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_98

    .line 43
    const-string v1, "ok"

    invoke-static {}, Lkm/mq4/side/svc/KmExtra;->eqKeep()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto/16 :goto_e

    .line 44
    :cond_98
    const-string v4, "mapkind"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    .line 45
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/data/com.gen5w.launcher/files/km_share.xml"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lkm/mq4/side/svc/KmExtra;->mapKind(Ljava/io/File;)I

    move-result v3

    if-gez v3, :km_kind

    sget-object v3, Lkm/mq4/side/svc/KmExtra;->HOME:Ljava/io/File;

    invoke-static {v3}, Lkm/mq4/side/svc/KmExtra;->mapKind(Ljava/io/File;)I

    move-result v3

    :km_kind

    .line 46
    const-string v4, "ok"

    if-ltz v3, :cond_b4

    :goto_aa
    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 47
    const-string v1, "kind"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "zoom"

    invoke-static {}, Lkm/mq4/side/svc/KmNear;->zoom()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto/16 :goto_e

    :cond_b4
    move v1, v2

    .line 46
    goto :goto_aa

    .line 49
    :cond_b6
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 50
    const-string v1, "message"

    const-string v2, "unknown"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_c3
    .catch Ljava/lang/Throwable; {:try_start_59 .. :try_end_c3} :catch_46

    goto/16 :goto_e
.end method

.method static mapKind(Ljava/io/File;)I
    .registers 9

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    .line 66
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v6, 0xf4240

    cmp-long v3, v4, v6

    if-lez v3, :cond_16

    :cond_14
    move v0, v2

    .line 81
    :cond_15
    :goto_15
    return v0

    .line 68
    :cond_16
    :try_start_16
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v3, v4

    new-array v4, v3, [B

    .line 69
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_22
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_22} :catch_4a

    move v3, v1

    .line 72
    :goto_23
    :try_start_23
    array-length v6, v4

    if-ge v3, v6, :cond_30

    array-length v6, v4

    sub-int/2addr v6, v3

    invoke-virtual {v5, v4, v3, v6}, Ljava/io/FileInputStream;->read([BII)I
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_45

    move-result v6

    if-lez v6, :cond_30

    add-int/2addr v3, v6

    goto :goto_23

    .line 74
    :cond_30
    :try_start_30
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 76
    new-instance v5, Ljava/lang/String;

    const/4 v6, 0x0

    const-string v7, "UTF-8"

    invoke-direct {v5, v4, v6, v3, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 77
    const-string v3, "</map>"

    invoke-virtual {v5, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4d

    move v0, v2

    goto :goto_15

    .line 74
    :catchall_45
    move-exception v0

    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 75
    throw v0

    .line 80
    :catch_4a
    move-exception v0

    move v0, v2

    .line 81
    goto :goto_15

    .line 78
    :cond_4d
    const-string v3, "<int name=\"map_kind\" value=\"(-?\\d+)\""

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 79
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_6a

    const-string v4, "1"

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_67
    .catch Ljava/lang/Throwable; {:try_start_30 .. :try_end_67} :catch_4a

    move-result v2

    if-nez v2, :cond_15

    :cond_6a
    move v0, v1

    goto :goto_15
.end method

.method static putInt([BII)V
    .registers 5

    .prologue
    .line 161
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    .line 162
    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 163
    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 164
    add-int/lit8 v0, p1, 0x3

    shr-int/lit8 v1, p2, 0x18

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 165
    return-void
.end method

.method static tap(I)Z
    .registers 22

    .prologue
    .line 87
    :try_start_0
    const-string v2, "android.hardware.input.InputManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 88
    const-string v3, "getInstance"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v20

    .line 89
    const-string v3, "injectInputEvent"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Landroid/view/InputEvent;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 90
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 91
    new-instance v3, Landroid/view/KeyEvent;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x101

    move-wide v6, v4

    move/from16 v9, p0

    invoke-direct/range {v3 .. v15}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 92
    new-instance v7, Landroid/view/KeyEvent;

    const-wide/16 v8, 0x32

    add-long v10, v4, v8

    const/4 v12, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, -0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x101

    move-wide v8, v4

    move/from16 v13, p0

    invoke-direct/range {v7 .. v19}, Landroid/view/KeyEvent;-><init>(JJIIIIIIII)V

    .line 93
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const/4 v3, 0x1

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    move-object/from16 v0, v20

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 94
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v7, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    move-object/from16 v0, v20

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    :try_end_88
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_88} :catch_8f

    move-result v2

    .line 95
    if-eqz v3, :cond_90

    if-eqz v2, :cond_90

    const/4 v2, 0x1

    .line 102
    :goto_8e
    return v2

    .line 96
    :catch_8f
    move-exception v2

    .line 99
    :cond_90
    :try_start_90
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, "input"

    aput-object v5, v3, v4

    const/4 v4, 0x1

    const-string v5, "keyevent"

    aput-object v5, v3, v4

    const/4 v4, 0x2

    invoke-static/range {p0 .. p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 100
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I
    :try_end_af
    .catch Ljava/lang/Throwable; {:try_start_90 .. :try_end_af} :catch_b6

    move-result v2

    if-nez v2, :cond_b4

    const/4 v2, 0x1

    goto :goto_8e

    :cond_b4
    const/4 v2, 0x0

    goto :goto_8e

    .line 101
    :catch_b6
    move-exception v2

    .line 102
    const/4 v2, 0x0

    goto :goto_8e
.end method
