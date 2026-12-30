.class final Lkm/mq4/side/svc/KmNear;
.super Ljava/lang/Object;
.source "KmNear.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .prologue
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    return-void
.end method

.method static zoom()I
    .registers 2

    .prologue
    .line 14
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/data/com.gen5w.launcher/files/km_share.xml"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lkm/mq4/side/svc/KmNear;->zoom(Ljava/io/File;)I

    move-result v0

    return v0
.end method

.method static zoom(Ljava/io/File;)I
    .registers 8

    .prologue
    const/4 v1, -0x1

    const/4 v0, 0x0

    .line 19
    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0x10000

    cmp-long v2, v2, v4

    if-lez v2, :cond_15

    :cond_13
    move v0, v1

    .line 41
    :cond_14
    :goto_14
    return v0

    .line 22
    :cond_15
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v2, v2

    new-array v3, v2, [B

    .line 24
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_21} :catch_51

    move v2, v0

    .line 26
    :goto_22
    :try_start_22
    array-length v5, v3

    if-ge v2, v5, :cond_2f

    array-length v5, v3

    sub-int/2addr v5, v2

    invoke-virtual {v4, v3, v2, v5}, Ljava/io/FileInputStream;->read([BII)I
    :try_end_2a
    .catchall {:try_start_22 .. :try_end_2a} :catchall_4c

    move-result v5

    if-lez v5, :cond_2f

    .line 27
    add-int/2addr v2, v5

    goto :goto_22

    .line 30
    :cond_2f
    :try_start_2f
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 32
    new-instance v4, Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "UTF-8"

    invoke-direct {v4, v3, v5, v2, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 33
    const-string v2, "name=\"map_zoom\" value=\"([0-2])\""

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 34
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_54

    move v0, v1

    .line 35
    goto :goto_14

    .line 30
    :catchall_4c
    move-exception v0

    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 31
    throw v0

    .line 40
    :catch_51
    move-exception v0

    move v0, v1

    .line 41
    goto :goto_14

    .line 37
    :cond_54
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x30

    const-string v3, "name=\"map_guide\" value=\"0\""

    invoke-virtual {v4, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6a

    const/16 v0, 0xa

    :cond_6a
    add-int/2addr v0, v2

    .line 38
    const-string v2, "name=\"map_paint\" value=\"([0-3])\""

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 39
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_14

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C
    :try_end_84
    .catch Ljava/lang/Throwable; {:try_start_2f .. :try_end_84} :catch_51

    move-result v1

    add-int/lit8 v1, v1, -0x30

    mul-int/lit8 v1, v1, 0x14

    add-int/2addr v0, v1

    goto :goto_14
.end method
