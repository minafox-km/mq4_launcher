.class public final Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;
.super Ljava/lang/Object;
.source "AppCatalogOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/AppCatalogOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OverrideEntry"
.end annotation


# instance fields
.field public customLabel:Ljava/lang/String;

.field public hasHiddenOverride:Z

.field public hidden:Z

.field public iconOverride:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 60
    iput-object v0, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->customLabel:Ljava/lang/String;

    const-string v0, ""

    .line 61
    iput-object v0, p0, Lcom/gen5w/launcher/action/AppCatalogOverrides$OverrideEntry;->iconOverride:Ljava/lang/String;

    return-void
.end method
