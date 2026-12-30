.class public final Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;
.super Ljava/lang/Object;
.source "ThemePackManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/ThemePackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PackEntry"
.end annotation


# instance fields
.field public final author:Ljava/lang/String;

.field public final category:Ljava/lang/String;

.field public final description:Ljava/lang/String;

.field public final dir:Ljava/io/File;

.field public final error:Ljava/lang/String;

.field public final formatVersion:I

.field public final id:Ljava/lang/String;

.field public final isActive:Z

.field public final name:Ljava/lang/String;

.field public final revision:I

.field public final sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

.field public final storeId:Ljava/lang/String;

.field public final thumbnailFile:Ljava/io/File;

.field public final version:Ljava/lang/String;

.field public final zipFile:Ljava/io/File;

.field public final zipThumbnailBytes:[B


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILcom/gen5w/launcher/render/ThemePackManager$SourceType;Ljava/io/File;Ljava/io/File;Ljava/io/File;[BZLjava/lang/String;)V
    .registers 20

    move-object v0, p0

    .line 87
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 88
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->id:Ljava/lang/String;

    if-nez p2, :cond_c

    const-string v1, ""

    goto :goto_d

    :cond_c
    move-object v1, p2

    .line 89
    :goto_d
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->storeId:Ljava/lang/String;

    move-object v1, p3

    .line 90
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->name:Ljava/lang/String;

    move-object v1, p4

    .line 91
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->author:Ljava/lang/String;

    move-object v1, p5

    .line 92
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->version:Ljava/lang/String;

    const/4 v1, 0x1

    move v2, p6

    .line 93
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->revision:I

    if-nez p7, :cond_25

    const-string v1, ""

    goto :goto_26

    :cond_25
    move-object v1, p7

    .line 94
    :goto_26
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->category:Ljava/lang/String;

    if-nez p8, :cond_2d

    const-string v1, ""

    goto :goto_2e

    :cond_2d
    move-object v1, p8

    .line 95
    :goto_2e
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->description:Ljava/lang/String;

    move v1, p9

    .line 96
    iput v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->formatVersion:I

    move-object v1, p10

    .line 97
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->sourceType:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    move-object v1, p11

    .line 98
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->dir:Ljava/io/File;

    move-object v1, p12

    .line 99
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipFile:Ljava/io/File;

    move-object/from16 v1, p13

    .line 100
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->thumbnailFile:Ljava/io/File;

    move-object/from16 v1, p14

    .line 101
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->zipThumbnailBytes:[B

    move/from16 v1, p15

    .line 102
    iput-boolean v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->isActive:Z

    if-nez p16, :cond_4d

    const-string v1, ""

    goto :goto_4f

    :cond_4d
    move-object/from16 v1, p16

    .line 103
    :goto_4f
    iput-object v1, v0, Lcom/gen5w/launcher/render/ThemePackManager$PackEntry;->error:Ljava/lang/String;

    return-void
.end method
