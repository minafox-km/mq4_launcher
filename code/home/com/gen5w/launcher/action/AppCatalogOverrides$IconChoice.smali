.class public final Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;
.super Ljava/lang/Object;
.source "AppCatalogOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/AppCatalogOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "IconChoice"
.end annotation


# instance fields
.field public final label:Ljava/lang/String;

.field public final svgPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->svgPath:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->label:Ljava/lang/String;

    return-void
.end method
