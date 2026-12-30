.class final Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;
.super Ljava/lang/Object;
.source "ThemedSettingsLabOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EntrySpec"
.end annotation


# instance fields
.field final drawableName:Ljava/lang/String;

.field final fallbackTitle:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final resPkg:Ljava/lang/String;

.field final stockCatalogId:Ljava/lang/String;

.field final stringName:Ljava/lang/String;

.field final targetCls:Ljava/lang/String;

.field final targetPkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->id:Ljava/lang/String;

    .line 61
    iput-object p2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->resPkg:Ljava/lang/String;

    .line 62
    iput-object p3, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->drawableName:Ljava/lang/String;

    .line 63
    iput-object p4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stringName:Ljava/lang/String;

    .line 64
    iput-object p5, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->fallbackTitle:Ljava/lang/String;

    .line 65
    iput-object p6, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->stockCatalogId:Ljava/lang/String;

    .line 66
    iput-object p7, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetPkg:Ljava/lang/String;

    .line 67
    iput-object p8, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$EntrySpec;->targetCls:Ljava/lang/String;

    return-void
.end method
