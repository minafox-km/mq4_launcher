.class public final Lcom/gen5w/launcher/store/StoreThemeListing;
.super Ljava/lang/Object;
.source "StoreThemeListing.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;
    }
.end annotation


# instance fields
.field public author:Ljava/lang/String;

.field public category:Ljava/lang/String;

.field public final compatibleVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public createdAt:Ljava/lang/String;

.field public createdAtMs:J

.field public description:Ljava/lang/String;

.field public downloadUrl:Ljava/lang/String;

.field public downloads:J

.field public fileSizeBytes:J

.field public formatVersion:I

.field public id:Ljava/lang/String;

.field public minAppVersion:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public revision:I

.field public sha256:Ljava/lang/String;

.field public showSystemBar:Z

.field public final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public thumbnailUrl:Ljava/lang/String;

.field public updatedAt:Ljava/lang/String;

.field public updatedAtMs:J

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 16
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    const-string v0, ""

    .line 17
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    const-string v0, ""

    .line 18
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    const-string v0, "1.0.0"

    .line 19
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    const/4 v0, 0x1

    .line 20
    iput v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    const-string v1, ""

    .line 21
    iput-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    const-string v1, ""

    .line 22
    iput-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    const-string v1, ""

    .line 23
    iput-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    .line 24
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->compatibleVersions:Ljava/util/List;

    const/4 v1, 0x2

    .line 25
    iput v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->formatVersion:I

    .line 26
    iput-boolean v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->showSystemBar:Z

    const-string v0, ""

    .line 27
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAt:Ljava/lang/String;

    const-string v0, ""

    .line 28
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAt:Ljava/lang/String;

    const-string v0, ""

    .line 29
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloadUrl:Ljava/lang/String;

    const-string v0, ""

    .line 30
    iput-object v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->thumbnailUrl:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 31
    iput-wide v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    const-string v2, ""

    .line 32
    iput-object v2, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->sha256:Ljava/lang/String;

    .line 33
    iput-wide v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloads:J

    .line 34
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->tags:Ljava/util/List;

    .line 36
    iput-wide v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    .line 37
    iput-wide v0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    return-void
.end method

.method public static compareVersions(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 84
    invoke-static {p0}, Lcom/gen5w/launcher/store/StoreThemeListing;->parseVersionParts(Ljava/lang/String;)[I

    move-result-object p0

    .line 85
    invoke-static {p1}, Lcom/gen5w/launcher/store/StoreThemeListing;->parseVersionParts(Ljava/lang/String;)[I

    move-result-object p1

    .line 86
    array-length v0, p0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v0, :cond_2b

    .line 88
    array-length v3, p0

    if-ge v2, v3, :cond_18

    aget v3, p0, v2

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    .line 89
    :goto_19
    array-length v4, p1

    if-ge v2, v4, :cond_1f

    aget v4, p1, v2

    goto :goto_20

    :cond_1f
    const/4 v4, 0x0

    :goto_20
    if-eq v3, v4, :cond_28

    if-ge v3, v4, :cond_26

    const/4 p0, -0x1

    goto :goto_27

    :cond_26
    const/4 p0, 0x1

    :goto_27
    return p0

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_2b
    return v1
.end method

.method public static formatByteSize(J)Ljava/lang/String;
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const-string p0, "Unknown"

    return-object p0

    :cond_9
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_21

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " B"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    const-wide/32 v0, 0x100000

    cmp-long v2, p0, v0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez v2, :cond_3f

    .line 173
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.1f KB"

    new-array v1, v1, [Ljava/lang/Object;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v1, v0

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 175
    :cond_3f
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "%.1f MB"

    new-array v1, v1, [Ljava/lang/Object;

    long-to-double p0, p0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v1, v0

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatShortDate(JLjava/lang/String;)Ljava/lang/String;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-lez v2, :cond_19

    .line 156
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "MMM d, yyyy"

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {p2, v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 157
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p2, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    if-eqz p2, :cond_29

    .line 159
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0xa

    if-lt p0, p1, :cond_29

    const/4 p0, 0x0

    .line 160
    invoke-virtual {p2, p0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_29
    const-string p0, "-"

    return-object p0
.end method

.method public static parseIsoUtcMillis(Ljava/lang/String;)J
    .registers 10

    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 122
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 123
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_10

    return-wide v0

    :cond_10
    const-string v2, "Z"

    .line 126
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_23

    .line 127
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_23
    const/16 v2, 0x2b

    .line 129
    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/16 v4, 0xa

    if-le v2, v4, :cond_31

    .line 131
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_31
    const-string v2, "yyyy-MM-dd\'T\'HH:mm:ss.SSS"

    const-string v4, "yyyy-MM-dd\'T\'HH:mm:ss"

    const-string v5, "yyyy-MM-dd HH:mm:ss"

    const-string v6, "yyyy-MM-dd"

    .line 133
    filled-new-array {v2, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "UTC"

    .line 139
    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    .line 140
    array-length v5, v2

    :goto_44
    if-ge v3, v5, :cond_60

    aget-object v6, v2, v3

    .line 142
    :try_start_48
    new-instance v7, Ljava/text/SimpleDateFormat;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v7, v6, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 143
    invoke-virtual {v7, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 144
    invoke-virtual {v7, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    if-eqz v6, :cond_5d

    .line 146
    invoke-virtual {v6}, Ljava/util/Date;->getTime()J

    move-result-wide v6
    :try_end_5c
    .catch Ljava/text/ParseException; {:try_start_48 .. :try_end_5c} :catch_5d

    return-wide v6

    :catch_5d
    :cond_5d
    add-int/lit8 v3, v3, 0x1

    goto :goto_44

    :cond_60
    return-wide v0
.end method

.method private static parseVersionParts(Ljava/lang/String;)[I
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_5c

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_5c

    .line 101
    :cond_f
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, "v"

    .line 102
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_23

    const-string v2, "V"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 103
    :cond_23
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_27
    const/16 v0, 0x2d

    .line 105
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_33

    .line 107
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_33
    const-string v0, "\\."

    .line 109
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 110
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v2, 0x0

    .line 111
    :goto_3d
    array-length v3, p0

    if-ge v2, v3, :cond_5b

    .line 112
    aget-object v3, p0, v2

    const-string v4, "[^0-9]"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 113
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_52

    const/4 v3, 0x0

    goto :goto_56

    :cond_52
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :goto_56
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    :cond_5b
    return-object v0

    .line 99
    :cond_5c
    :goto_5c
    new-array p0, v0, [I

    aput v1, p0, v1

    return-object p0
.end method


# virtual methods
.method public isCompatibleWith(Ljava/lang/String;)Z
    .registers 7

    const/4 v0, 0x1

    if-eqz p1, :cond_76

    .line 57
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_76

    .line 60
    :cond_e
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    if-nez v1, :cond_15

    const-string v1, ""

    goto :goto_1b

    :cond_15
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 61
    :goto_1b
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_29

    invoke-static {p1, v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_29

    return v3

    .line 64
    :cond_29
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->compatibleVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_32

    return v0

    .line 67
    :cond_32
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->compatibleVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_38
    :goto_38
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_75

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_47

    goto :goto_38

    .line 69
    :cond_47
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 70
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_52

    goto :goto_38

    :cond_52
    const-string v4, "+"

    .line 71
    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6e

    .line 72
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 73
    invoke-static {p1, v2}, Lcom/gen5w/launcher/store/StoreThemeListing;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_38

    return v0

    .line 76
    :cond_6e
    invoke-static {p1, v2}, Lcom/gen5w/launcher/store/StoreThemeListing;->compareVersions(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_38

    return v0

    :cond_75
    return v3

    :cond_76
    :goto_76
    return v0
.end method
