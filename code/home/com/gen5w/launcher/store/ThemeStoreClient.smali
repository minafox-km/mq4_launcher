.class public final Lcom/gen5w/launcher/store/ThemeStoreClient;
.super Ljava/lang/Object;
.source "ThemeStoreClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/store/ThemeStoreClient$CancelFlag;,
        Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;
    }
.end annotation


# static fields
.field private static final CONNECT_TIMEOUT_MS:I = 0x2ee0

.field public static final DEFAULT_BASE_URL:Ljava/lang/String; = "https://market.ioniqthemes.com"

.field public static final MAX_CATALOG_BYTES:I = 0x400000

.field public static final MAX_PACKAGE_BYTES:J = 0x9600000L

.field private static final MAX_REDIRECTS:I = 0x4

.field public static final MAX_THUMBNAIL_BYTES:I = 0x600000

.field private static final READ_TIMEOUT_MS:I = 0x61a8


# instance fields
.field private final baseUrl:Ljava/lang/String;

.field private final enforceHttps:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "https://market.ioniqthemes.com"

    .line 50
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/store/ThemeStoreClient;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1d

    .line 54
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_1d

    .line 56
    :cond_10
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/+$"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1f

    :cond_1d
    :goto_1d
    const-string p1, "https://market.ioniqthemes.com"

    .line 57
    :goto_1f
    iput-object p1, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->baseUrl:Ljava/lang/String;

    .line 58
    invoke-static {p1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->isLoopbackHttp(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->enforceHttps:Z

    .line 59
    iget-boolean v0, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->enforceHttps:Z

    invoke-static {p1, v0}, Lcom/gen5w/launcher/store/ThemeStoreClient;->validateUrlAllowed(Ljava/lang/String;Z)V

    return-void
.end method

.method private static buildQueryString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "?sort=newest"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_31

    .line 351
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "All Categories"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "&category="

    .line 352
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_31
    if-eqz p1, :cond_4f

    .line 354
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4f

    const-string p0, "&q="

    .line 355
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-static {p0, p1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    :cond_4f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_10

    .line 346
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static isLoopbackHttp(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 403
    :try_start_1
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    const-string v1, "http"

    .line 404
    invoke-virtual {p0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    return v0

    .line 407
    :cond_12
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    const-string v1, "127.0.0.1"

    .line 408
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    const-string v1, "localhost"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_24
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_24} :catch_28

    if-eqz p0, :cond_27

    :cond_26
    const/4 v0, 0x1

    :cond_27
    return v0

    :catch_28
    return v0
.end method

.method private static matchesFilter(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_31

    .line 320
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    const-string v1, "All Categories"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_31

    .line 321
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    if-nez v1, :cond_24

    const-string v1, ""

    goto :goto_2a

    :cond_24
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_2a
    invoke-virtual {p1, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_31

    return v0

    :cond_31
    const/4 p1, 0x1

    if-eqz p2, :cond_a5

    .line 325
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a5

    .line 326
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 327
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a4

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    .line 328
    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a4

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    .line 329
    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a4

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    .line 330
    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_a4

    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    .line 331
    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_71

    goto :goto_a4

    .line 334
    :cond_71
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->tags:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_77
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 335
    invoke-static {v2, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_77

    return p1

    .line 337
    :cond_8a
    iget-object p0, p0, Lcom/gen5w/launcher/store/StoreThemeListing;->compatibleVersions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_90
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 338
    invoke-static {v1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->containsIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_90

    return p1

    :cond_a3
    return v0

    :cond_a4
    :goto_a4
    return p1

    :cond_a5
    return p1
.end method

.method private openConnectionWithRedirects(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, p1

    const/4 p1, 0x0

    :goto_3
    const/4 v2, 0x4

    if-gt p1, v2, :cond_7f

    .line 363
    iget-boolean v2, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->enforceHttps:Z

    invoke-static {v1, v2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->validateUrlAllowed(Ljava/lang/String;Z)V

    .line 364
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 365
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v3, 0x2ee0

    .line 366
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v3, 0x61a8

    .line 367
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "Accept"

    const-string v4, "application/json, */*"

    .line 368
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "User-Agent"

    const-string v4, "Gen5WLauncher/0.4.3 (Android 4.4.2; Gen5W)"

    .line 369
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    invoke-static {v2}, Lcom/gen5w/launcher/store/StoreTlsHelper;->configure(Ljava/net/HttpURLConnection;)V

    .line 371
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x12d

    if-eq v3, v4, :cond_4e

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_4e

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_4e

    const/16 v4, 0x133

    if-eq v3, v4, :cond_4e

    const/16 v4, 0x134

    if-ne v3, v4, :cond_4d

    goto :goto_4e

    :cond_4d
    return-object v2

    :cond_4e
    :goto_4e
    const-string v3, "Location"

    .line 376
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 377
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v3, :cond_77

    .line 378
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_64

    goto :goto_77

    .line 381
    :cond_64
    invoke-static {v1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/net/URI;->resolve(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 379
    :cond_77
    :goto_77
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Redirect without Location header"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 386
    :cond_7f
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Too many HTTP redirects"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private parseThemeItem(Lorg/json/JSONObject;)Lcom/gen5w/launcher/store/StoreThemeListing;
    .registers 8

    .line 261
    new-instance v0, Lcom/gen5w/launcher/store/StoreThemeListing;

    invoke-direct {v0}, Lcom/gen5w/launcher/store/StoreThemeListing;-><init>()V

    const-string v1, "id"

    const-string v2, ""

    .line 262
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    const-string v1, "name"

    .line 263
    iget-object v2, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    .line 264
    iget-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string v1, "Untitled Theme"

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->name:Ljava/lang/String;

    :cond_2d
    const-string v1, "author"

    const-string v2, "Community"

    .line 265
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    .line 266
    iget-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_47

    const-string v1, "Community"

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->author:Ljava/lang/String;

    :cond_47
    const-string v1, "version"

    const-string v2, "1.0.0"

    .line 267
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->version:Ljava/lang/String;

    const-string v1, "revision"

    const/4 v2, 0x1

    .line 268
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->revision:I

    const-string v1, "category"

    const-string v3, ""

    .line 269
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->category:Ljava/lang/String;

    const-string v1, "description"

    const-string v3, ""

    .line 270
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->description:Ljava/lang/String;

    const-string v1, "minAppVersion"

    const-string v3, ""

    .line 271
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->minAppVersion:Ljava/lang/String;

    const-string v1, "formatVersion"

    const/4 v3, 0x2

    .line 272
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->formatVersion:I

    const-string v1, "showSystemBar"

    .line 273
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->showSystemBar:Z

    const-string v1, "createdAt"

    const-string v2, ""

    .line 274
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAt:Ljava/lang/String;

    const-string v1, "updatedAt"

    const-string v2, ""

    .line 275
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAt:Ljava/lang/String;

    .line 276
    iget-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAt:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->parseIsoUtcMillis(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->createdAtMs:J

    .line 277
    iget-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAt:Ljava/lang/String;

    invoke-static {v1}, Lcom/gen5w/launcher/store/StoreThemeListing;->parseIsoUtcMillis(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->updatedAtMs:J

    const-string v1, "downloadUrl"

    const-string v2, ""

    .line 278
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->resolveStoreUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloadUrl:Ljava/lang/String;

    const-string v1, "thumbnailUrl"

    const-string v2, ""

    .line 279
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->resolveStoreUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->thumbnailUrl:Ljava/lang/String;

    const-string v1, "fileSizeBytes"

    const-wide/16 v2, 0x0

    .line 280
    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->fileSizeBytes:J

    const-string v1, "sha256"

    const-string v4, ""

    .line 281
    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->sha256:Ljava/lang/String;

    const-string v1, "downloads"

    .line 282
    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloads:J

    const-string v1, "compatibleVersions"

    .line 284
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_139

    const/4 v3, 0x0

    .line 286
    :goto_11b
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_139

    const-string v4, ""

    .line 287
    invoke-virtual {v1, v3, v4}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 288
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_136

    iget-object v5, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->compatibleVersions:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_136
    add-int/lit8 v3, v3, 0x1

    goto :goto_11b

    :cond_139
    const-string v1, "tags"

    .line 291
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_15f

    .line 293
    :goto_141
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_15f

    const-string v1, ""

    .line 294
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 295
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15c

    iget-object v3, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->tags:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15c
    add-int/lit8 v2, v2, 0x1

    goto :goto_141

    .line 298
    :cond_15f
    iget-object p1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->id:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_171

    iget-object p1, v0, Lcom/gen5w/launcher/store/StoreThemeListing;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_171

    const/4 p1, 0x0

    return-object p1

    :cond_171
    return-object v0
.end method

.method private static readBoundedBytes(Ljava/io/InputStream;I)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 423
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 424
    new-array v1, v1, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 427
    :goto_b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_34

    add-int/2addr v3, v4

    if-le v3, p1, :cond_30

    .line 430
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Response exceeds "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " byte safety limit."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 432
    :cond_30
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b

    .line 434
    :cond_34
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_3c

    .line 436
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_3c
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 437
    throw p1
.end method

.method private static readBoundedText(Ljava/io/InputStream;I)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 418
    :cond_5
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->readBoundedBytes(Ljava/io/InputStream;I)[B

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v0
.end method

.method private static toHexLower([B)Ljava/lang/String;
    .registers 7

    .line 441
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    const-string v1, "0123456789abcdef"

    .line 442
    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    const/4 v2, 0x0

    .line 443
    :goto_c
    array-length v3, p0

    if-ge v2, v3, :cond_26

    .line 444
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    mul-int/lit8 v4, v2, 0x2

    ushr-int/lit8 v5, v3, 0x4

    .line 445
    aget-char v5, v1, v5

    aput-char v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    and-int/lit8 v3, v3, 0xf

    .line 446
    aget-char v3, v1, v3

    aput-char v3, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 448
    :cond_26
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method private static validateUrlAllowed(Ljava/lang/String;Z)V
    .registers 4

    .line 390
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 391
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d

    const-string v0, ""

    goto :goto_17

    :cond_d
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_17
    const-string v1, "https"

    .line 392
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    return-void

    :cond_20
    if-nez p1, :cond_31

    const-string p1, "http"

    .line 395
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    invoke-static {p0}, Lcom/gen5w/launcher/store/ThemeStoreClient;->isLoopbackHttp(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_31

    return-void

    .line 398
    :cond_31
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Blocked non-HTTPS store URL: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public downloadPackageStreamed(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;Lcom/gen5w/launcher/store/ThemeStoreClient$CancelFlag;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    .line 189
    invoke-virtual/range {p0 .. p1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->resolveStoreUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 190
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_16

    .line 191
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Missing theme download URL."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_16
    if-nez v1, :cond_20

    .line 194
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Missing destination file."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 196
    :cond_20
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_3a

    .line 197
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3a

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_3a

    .line 198
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Cannot create download cache folder."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 200
    :cond_3a
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_43

    .line 201
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    :cond_43
    move-object/from16 v4, p0

    .line 205
    invoke-direct {v4, v3}, Lcom/gen5w/launcher/store/ThemeStoreClient;->openConnectionWithRedirects(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v3

    .line 207
    :try_start_49
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    const/16 v6, 0xc8

    if-lt v5, v6, :cond_117

    const/16 v6, 0x12c

    if-lt v5, v6, :cond_57

    goto/16 :goto_117

    .line 211
    :cond_57
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v5

    int-to-long v5, v5

    const-wide/32 v7, 0x9600000

    cmp-long v9, v5, v7

    if-lez v9, :cond_6b

    .line 213
    new-instance v2, Ljava/io/IOException;

    const-string v5, "Theme package exceeds 150 MB safety cap."

    invoke-direct {v2, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_6b
    const-string v9, "SHA-256"

    .line 215
    invoke-static {v9}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v9

    .line 216
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    .line 217
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7a
    .catchall {:try_start_49 .. :try_end_7a} :catchall_131

    const v12, 0x8000

    .line 219
    :try_start_7d
    new-array v12, v12, [B

    const-wide/16 v13, 0x0

    if-eqz v2, :cond_86

    .line 223
    invoke-interface {v2, v13, v14, v5, v6}, Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;->onProgress(JJ)V

    .line 225
    :cond_86
    :goto_86
    invoke-virtual {v10, v12}, Ljava/io/InputStream;->read([B)I

    move-result v15

    if-lez v15, :cond_cc

    if-eqz p5, :cond_9c

    .line 226
    invoke-interface/range {p5 .. p5}, Lcom/gen5w/launcher/store/ThemeStoreClient$CancelFlag;->isCancelled()Z

    move-result v16

    if-eqz v16, :cond_9c

    .line 227
    new-instance v2, Ljava/io/IOException;

    const-string v5, "Download cancelled."

    invoke-direct {v2, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_9c
    .catchall {:try_start_7d .. :try_end_9c} :catchall_10d

    :cond_9c
    move-object/from16 v17, v3

    int-to-long v3, v15

    move-wide/from16 v18, v5

    add-long v5, v13, v3

    cmp-long v3, v5, v7

    if-lez v3, :cond_b4

    .line 231
    :try_start_a7
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Downloaded archive exceeds 150 MB safety limit."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_af
    move-exception v0

    move-object v3, v0

    move-object/from16 v2, v17

    goto :goto_110

    :cond_b4
    const/4 v3, 0x0

    .line 233
    invoke-virtual {v9, v12, v3, v15}, Ljava/security/MessageDigest;->update([BII)V

    .line 234
    invoke-virtual {v11, v12, v3, v15}, Ljava/io/FileOutputStream;->write([BII)V

    if-eqz v2, :cond_c3

    move-wide/from16 v3, v18

    .line 236
    invoke-interface {v2, v5, v6, v3, v4}, Lcom/gen5w/launcher/store/ThemeStoreClient$ProgressListener;->onProgress(JJ)V
    :try_end_c2
    .catchall {:try_start_a7 .. :try_end_c2} :catchall_af

    goto :goto_c5

    :cond_c3
    move-wide/from16 v3, v18

    :goto_c5
    move-wide v13, v5

    move-wide v5, v3

    move-object/from16 v3, v17

    move-object/from16 v4, p0

    goto :goto_86

    :cond_cc
    move-object/from16 v17, v3

    .line 239
    :try_start_ce
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->flush()V
    :try_end_d1
    .catchall {:try_start_ce .. :try_end_d1} :catchall_109

    .line 241
    :try_start_d1
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_d1 .. :try_end_d4} :catch_da
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    goto :goto_da

    :catchall_d5
    move-exception v0

    move-object v3, v0

    move-object/from16 v2, v17

    goto :goto_134

    .line 242
    :catch_da
    :goto_da
    :try_start_da
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_dd
    .catch Ljava/io/IOException; {:try_start_da .. :try_end_dd} :catch_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_d5

    :catch_dd
    if-eqz p3, :cond_103

    .line 245
    :try_start_df
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_103

    .line 246
    invoke-virtual {v9}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    invoke-static {v3}, Lcom/gen5w/launcher/store/ThemeStoreClient;->toHexLower([B)Ljava/lang/String;

    move-result-object v3

    .line 247
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_103

    .line 248
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Downloaded file failed SHA-256 checksum verification."

    invoke-direct {v2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_103
    .catchall {:try_start_df .. :try_end_103} :catchall_d5

    :cond_103
    move-object/from16 v2, v17

    .line 253
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :catchall_109
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_10f

    :catchall_10d
    move-exception v0

    move-object v2, v3

    :goto_10f
    move-object v3, v0

    .line 241
    :goto_110
    :try_start_110
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_113
    .catch Ljava/io/IOException; {:try_start_110 .. :try_end_113} :catch_113
    .catchall {:try_start_110 .. :try_end_113} :catchall_12f

    .line 242
    :catch_113
    :try_start_113
    invoke-virtual {v11}, Ljava/io/FileOutputStream;->close()V
    :try_end_116
    .catch Ljava/io/IOException; {:try_start_113 .. :try_end_116} :catch_116
    .catchall {:try_start_113 .. :try_end_116} :catchall_12f

    .line 243
    :catch_116
    :try_start_116
    throw v3

    :cond_117
    :goto_117
    move-object v2, v3

    .line 209
    new-instance v3, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Download failed with HTTP "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_12f
    .catchall {:try_start_116 .. :try_end_12f} :catchall_12f

    :catchall_12f
    move-exception v0

    goto :goto_133

    :catchall_131
    move-exception v0

    move-object v2, v3

    :goto_133
    move-object v3, v0

    .line 253
    :goto_134
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 254
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_140

    .line 255
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 257
    :cond_140
    throw v3
.end method

.method public downloadThumbnailBytes(Ljava/lang/String;I)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    invoke-virtual {p0, p1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->resolveStoreUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 p1, 0x0

    return-object p1

    :cond_c
    if-lez p2, :cond_f

    goto :goto_11

    :cond_f
    const/high16 p2, 0x600000

    .line 171
    :goto_11
    invoke-direct {p0, p1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->openConnectionWithRedirects(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    .line 173
    :try_start_15
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_2e

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_22

    goto :goto_2e

    .line 177
    :cond_22
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->readBoundedBytes(Ljava/io/InputStream;I)[B

    move-result-object p2
    :try_end_2a
    .catchall {:try_start_15 .. :try_end_2a} :catchall_45

    .line 179
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p2

    .line 175
    :cond_2e
    :goto_2e
    :try_start_2e
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Thumbnail HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_45
    .catchall {:try_start_2e .. :try_end_45} :catchall_45

    :catchall_45
    move-exception p2

    .line 179
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 180
    throw p2
.end method

.method public fetchCatalog(Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;
    .registers 12

    .line 68
    :try_start_0
    invoke-static {p1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->buildQueryString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->baseUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/api/v1/themes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->openConnectionWithRedirects(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 70
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0x194

    if-ne v2, v3, :cond_47

    .line 72
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->baseUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gen5w/launcher/store/ThemeStoreClient;->openConnectionWithRedirects(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 74
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_47
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_47} :catch_ae

    :cond_47
    const/16 v0, 0xc8

    if-lt v2, v0, :cond_67

    const/16 v0, 0x12c

    if-lt v2, v0, :cond_50

    goto :goto_67

    .line 88
    :cond_50
    :try_start_50
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/high16 v2, 0x400000

    invoke-static {v0, v2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->readBoundedText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object v0
    :try_end_5a
    .catchall {:try_start_50 .. :try_end_5a} :catchall_62

    .line 90
    :try_start_5a
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 92
    invoke-virtual {p0, v0, p1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->parseCatalogResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    move-result-object p1

    return-object p1

    :catchall_62
    move-exception p1

    .line 90
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 91
    throw p1

    .line 77
    :cond_67
    :goto_67
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    const/16 p2, 0x800

    invoke-static {p1, p2}, Lcom/gen5w/launcher/store/ThemeStoreClient;->readBoundedText(Ljava/io/InputStream;I)Ljava/lang/String;

    move-result-object p1

    .line 78
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 79
    new-instance p2, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    const/4 v4, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Store server returned HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8d

    const-string p1, ""

    goto :goto_9e

    :cond_8d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_9e
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p2

    invoke-direct/range {v3 .. v8}, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    :try_end_ad
    .catch Ljava/lang/Throwable; {:try_start_5a .. :try_end_ad} :catch_ae

    return-object p2

    :catch_ae
    move-exception p1

    .line 94
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_c2

    .line 95
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c0

    goto :goto_c2

    :cond_c0
    :goto_c0
    move-object v2, p2

    goto :goto_cb

    .line 96
    :cond_c2
    :goto_c2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    goto :goto_c0

    .line 98
    :goto_cb
    new-instance p1, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    const/4 v1, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p1

    invoke-direct/range {v0 .. v5}, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method

.method public getBaseUrl()Ljava/lang/String;
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->baseUrl:Ljava/lang/String;

    return-object v0
.end method

.method public parseCatalogResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_df

    .line 104
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    goto/16 :goto_df

    .line 107
    :cond_12
    new-instance v2, Lorg/json/JSONTokener;

    invoke-direct {v2, v1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    .line 108
    instance-of v2, v1, Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    move-object v2, v1

    check-cast v2, Lorg/json/JSONObject;

    goto :goto_25

    :cond_24
    move-object v2, v3

    .line 110
    :goto_25
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const-string v4, ""

    const/4 v5, 0x0

    if-eqz v2, :cond_97

    const-string v1, "generatedAt"

    const-string v4, ""

    .line 114
    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "categories"

    .line 115
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_67

    .line 117
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v7, 0x0

    .line 118
    :goto_45
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v7, v9, :cond_67

    const-string v9, ""

    .line 119
    invoke-virtual {v4, v7, v9}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 120
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_64

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_64

    .line 121
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_64
    add-int/lit8 v7, v7, 0x1

    goto :goto_45

    :cond_67
    const-string v4, "themes"

    .line 125
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_77

    const-string v3, "themes"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    :goto_75
    move-object v3, v2

    goto :goto_95

    :cond_77
    const-string v4, "items"

    .line 126
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_86

    const-string v3, "items"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_75

    :cond_86
    const-string v4, "data"

    .line 127
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_95

    const-string v3, "data"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_75

    :cond_95
    :goto_95
    move-object v7, v1

    goto :goto_9f

    .line 128
    :cond_97
    instance-of v2, v1, Lorg/json/JSONArray;

    if-eqz v2, :cond_9e

    .line 129
    move-object v3, v1

    check-cast v3, Lorg/json/JSONArray;

    :cond_9e
    move-object v7, v4

    .line 132
    :goto_9f
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_cd

    .line 134
    :goto_a6
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v5, v1, :cond_cd

    .line 135
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_b7

    :cond_b2
    move-object/from16 v2, p2

    move-object/from16 v4, p3

    goto :goto_ca

    .line 137
    :cond_b7
    invoke-direct {v0, v1}, Lcom/gen5w/launcher/store/ThemeStoreClient;->parseThemeItem(Lorg/json/JSONObject;)Lcom/gen5w/launcher/store/StoreThemeListing;

    move-result-object v1

    if-eqz v1, :cond_b2

    move-object/from16 v2, p2

    move-object/from16 v4, p3

    .line 138
    invoke-static {v1, v2, v4}, Lcom/gen5w/launcher/store/ThemeStoreClient;->matchesFilter(Lcom/gen5w/launcher/store/StoreThemeListing;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_ca

    .line 139
    invoke-interface {v9, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ca
    :goto_ca
    add-int/lit8 v5, v5, 0x1

    goto :goto_a6

    .line 144
    :cond_cd
    new-instance v1, Lcom/gen5w/launcher/store/ThemeStoreClient$1;

    invoke-direct {v1, v0}, Lcom/gen5w/launcher/store/ThemeStoreClient$1;-><init>(Lcom/gen5w/launcher/store/ThemeStoreClient;)V

    invoke-static {v9, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 162
    new-instance v1, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    const/4 v5, 0x1

    const-string v6, ""

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v1

    .line 105
    :cond_df
    :goto_df
    new-instance v1, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;

    const/4 v11, 0x0

    const-string v12, "Store returned an empty catalog response."

    const-string v13, ""

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v10, v1

    invoke-direct/range {v10 .. v15}, Lcom/gen5w/launcher/store/StoreThemeListing$CatalogResult;-><init>(ZLjava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-object v1
.end method

.method public resolveStoreUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_45

    .line 305
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_45

    .line 308
    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 310
    :try_start_11
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p1

    .line 311
    invoke-virtual {p1}, Ljava/net/URI;->isAbsolute()Z

    move-result v0

    if-eqz v0, :cond_20

    :goto_1b
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3c

    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->baseUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/URI;->resolve(Ljava/net/URI;)Ljava/net/URI;

    move-result-object p1

    goto :goto_1b

    .line 312
    :goto_3c
    iget-boolean v0, p0, Lcom/gen5w/launcher/store/ThemeStoreClient;->enforceHttps:Z

    invoke-static {p1, v0}, Lcom/gen5w/launcher/store/ThemeStoreClient;->validateUrlAllowed(Ljava/lang/String;Z)V
    :try_end_41
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_41} :catch_42

    return-object p1

    :catch_42
    const-string p1, ""

    return-object p1

    :cond_45
    :goto_45
    const-string p1, ""

    return-object p1
.end method
