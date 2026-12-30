.class public final Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;
.super Ljava/lang/Object;
.source "AppCatalogOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/AppCatalogOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CuratedMeta"
.end annotation


# instance fields
.field public final category:Ljava/lang/String;

.field public final defaultHidden:Z

.field public final primaryName:Ljava/lang/String;

.field public final suggestions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final svgPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->primaryName:Ljava/lang/String;

    if-nez p2, :cond_d

    .line 49
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_11

    .line 50
    :cond_d
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :goto_11
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->suggestions:Ljava/util/List;

    .line 51
    iput-object p3, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->svgPath:Ljava/lang/String;

    .line 52
    iput-object p4, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->category:Ljava/lang/String;

    .line 53
    iput-boolean p5, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$CuratedMeta;->defaultHidden:Z

    return-void
.end method
