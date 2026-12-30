.class final Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;
.super Ljava/lang/Object;
.source "StoreTlsHelper.java"

# interfaces
.implements Ljavax/net/ssl/X509TrustManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/store/StoreTlsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CompositeX509TrustManager"
.end annotation


# instance fields
.field private final extraTm:Ljavax/net/ssl/X509TrustManager;

.field private final mergedIssuers:[Ljava/security/cert/X509Certificate;

.field private final systemTm:Ljavax/net/ssl/X509TrustManager;


# direct methods
.method constructor <init>(Ljavax/net/ssl/X509TrustManager;Ljavax/net/ssl/X509TrustManager;)V
    .registers 5

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->systemTm:Ljavax/net/ssl/X509TrustManager;

    .line 232
    iput-object p2, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->extraTm:Ljavax/net/ssl/X509TrustManager;

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1f

    .line 234
    invoke-interface {p1}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object v1

    if-eqz v1, :cond_1f

    .line 235
    invoke-interface {p1}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_1f
    if-eqz p2, :cond_32

    .line 237
    invoke-interface {p2}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object p1

    if-eqz p1, :cond_32

    .line 238
    invoke-interface {p2}, Ljavax/net/ssl/X509TrustManager;->getAcceptedIssuers()[Ljava/security/cert/X509Certificate;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 240
    :cond_32
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/security/cert/X509Certificate;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/security/cert/X509Certificate;

    iput-object p1, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->mergedIssuers:[Ljava/security/cert/X509Certificate;

    return-void
.end method


# virtual methods
.method public checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->systemTm:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_a

    .line 246
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->systemTm:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {v0, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    goto :goto_13

    .line 247
    :cond_a
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->extraTm:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_13

    .line 248
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->extraTm:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {v0, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkClientTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V

    :cond_13
    :goto_13
    return-void
.end method

.method public checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->systemTm:Ljavax/net/ssl/X509TrustManager;

    if-eqz v0, :cond_c

    .line 257
    :try_start_4
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->systemTm:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {v0, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/security/cert/CertificateException; {:try_start_4 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 263
    :goto_d
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->extraTm:Ljavax/net/ssl/X509TrustManager;

    if-eqz v1, :cond_47

    .line 265
    :try_start_11
    iget-object v1, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->extraTm:Ljavax/net/ssl/X509TrustManager;

    invoke-interface {v1, p1, p2}, Ljavax/net/ssl/X509TrustManager;->checkServerTrusted([Ljava/security/cert/X509Certificate;Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/security/cert/CertificateException; {:try_start_11 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    if-eqz v0, :cond_46

    .line 269
    new-instance p2, Ljava/security/cert/CertificateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TLS verification failed (system: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-virtual {v0}, Ljava/security/cert/CertificateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "; embedded CAs: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    invoke-virtual {p1}, Ljava/security/cert/CertificateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 273
    :cond_46
    throw p1

    :cond_47
    if-eqz v0, :cond_4a

    .line 277
    throw v0

    .line 279
    :cond_4a
    new-instance p1, Ljava/security/cert/CertificateException;

    const-string p2, "No X509TrustManager available"

    invoke-direct {p1, p2}, Ljava/security/cert/CertificateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAcceptedIssuers()[Ljava/security/cert/X509Certificate;
    .registers 2

    .line 284
    iget-object v0, p0, Lcom/gen5w/launcher/store/StoreTlsHelper$CompositeX509TrustManager;->mergedIssuers:[Ljava/security/cert/X509Certificate;

    return-object v0
.end method
