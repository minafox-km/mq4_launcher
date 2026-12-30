.class public final Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;
.super Ljava/lang/Object;
.source "SafeThemeZipExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/SafeThemeZipExtractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ExtractResult"
.end annotation


# instance fields
.field public final fileCount:I

.field public final pack:Lcom/gen5w/launcher/model/ThemePack;

.field public final totalBytes:J


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/model/ThemePack;IJ)V
    .registers 5

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;->pack:Lcom/gen5w/launcher/model/ThemePack;

    .line 72
    iput p2, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;->fileCount:I

    .line 73
    iput-wide p3, p0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;->totalBytes:J

    return-void
.end method
