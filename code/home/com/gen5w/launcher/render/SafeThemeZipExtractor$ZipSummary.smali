.class public final Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;
.super Ljava/lang/Object;
.source "SafeThemeZipExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/SafeThemeZipExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ZipSummary"
.end annotation


# instance fields
.field public author:Ljava/lang/String;

.field public category:Ljava/lang/String;

.field public description:Ljava/lang/String;

.field public error:Ljava/lang/String;

.field public formatVersion:I

.field public id:Ljava/lang/String;

.field public name:Ljava/lang/String;

.field public revision:I

.field public thumbnailBytes:[B

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 78
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    const-string v0, ""

    .line 79
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->name:Ljava/lang/String;

    const-string v0, ""

    .line 80
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->author:Ljava/lang/String;

    const-string v0, ""

    .line 81
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->version:Ljava/lang/String;

    const-string v0, ""

    .line 82
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->category:Ljava/lang/String;

    const-string v0, ""

    .line 83
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->description:Ljava/lang/String;

    const/4 v0, 0x1

    .line 84
    iput v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->revision:I

    const/4 v0, 0x2

    .line 85
    iput v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->formatVersion:I

    const-string v0, ""

    .line 87
    iput-object v0, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;

    return-void
.end method
