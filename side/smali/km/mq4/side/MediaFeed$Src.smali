.class final Lkm/mq4/side/MediaFeed$Src;
.super Ljava/lang/Object;
.source "MediaFeed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lkm/mq4/side/MediaFeed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Src"
.end annotation


# instance fields
.field album:Ljava/lang/String;

.field art:Landroid/graphics/Bitmap;

.field artPath:Ljava/lang/String;

.field artist:Ljava/lang/String;

.field at:J

.field durMs:J

.field freq:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field known:Z

.field playing:Z

.field posAt:J

.field posMs:J

.field silent:Z

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 6

    .prologue
    const-wide/16 v2, -0x1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MediaFeed$Src;->title:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MediaFeed$Src;->artist:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MediaFeed$Src;->album:Ljava/lang/String;

    .line 40
    iput-wide v2, p0, Lkm/mq4/side/MediaFeed$Src;->posMs:J

    iput-wide v2, p0, Lkm/mq4/side/MediaFeed$Src;->durMs:J

    .line 43
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MediaFeed$Src;->artPath:Ljava/lang/String;

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lkm/mq4/side/MediaFeed$Src;->freq:Ljava/lang/String;

    .line 48
    iput-object p1, p0, Lkm/mq4/side/MediaFeed$Src;->id:Ljava/lang/String;

    return-void
.end method
