.class public final Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;
.super Ljava/lang/Object;
.source "StockMenuCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/StockMenuCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "StockItem"
.end annotation


# instance fields
.field public final action:Ljava/lang/String;

.field public final category:Ljava/lang/String;

.field public final cls:Ljava/lang/String;

.field public final extraKey:Ljava/lang/String;

.field public final extraType:Ljava/lang/String;

.field public final extraVal:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

.field public final pkg:Ljava/lang/String;

.field public final smaliRef:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->id:Ljava/lang/String;

    .line 50
    iput-object p2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->category:Ljava/lang/String;

    .line 51
    iput-object p3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->title:Ljava/lang/String;

    .line 52
    iput-object p4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->smaliRef:Ljava/lang/String;

    .line 53
    iput-object p5, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    .line 54
    iput-object p6, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    .line 55
    iput-object p7, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    .line 56
    iput-object p8, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    .line 57
    iput-object p9, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    .line 58
    iput-object p10, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraType:Ljava/lang/String;

    .line 59
    iput-object p11, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    return-void
.end method

.method private applyExtra(Landroid/content/Intent;)V
    .registers 5

    .line 198
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraType:Ljava/lang/String;

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog;->applyIntentExtra(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public describeTarget()Ljava/lang/String;
    .registers 4

    .line 63
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_9

    const-string v0, "NewClimateControl -> InteriorClimateNew -> InteriorClimate -> REQUEST_CLIMATE"

    return-object v0

    .line 66
    :cond_9
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_3f

    .line 67
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    .line 68
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3e

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3e
    return-object v0

    .line 73
    :cond_3f
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_65

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_65

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_67

    :cond_65
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    .line 74
    :goto_67
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_86

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_88

    :cond_86
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    .line 75
    :goto_88
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ae

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ae

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 78
    :cond_ae
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_db

    .line 79
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_db
    return-object v0
.end method

.method public isTargetAvailable(Landroid/content/pm/PackageManager;)Z
    .registers 8

    .line 120
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1b

    .line 121
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    :cond_1a
    :goto_1a
    return v2

    .line 123
    :cond_1b
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_28

    .line 124
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 126
    :cond_28
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_31

    return v3

    .line 129
    :cond_31
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 130
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 132
    :cond_40
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_60

    :cond_5e
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    .line 133
    :goto_60
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v4, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v1, v4, :cond_88

    .line 134
    new-instance v1, Landroid/content/Intent;

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 135
    new-instance v4, Landroid/content/ComponentName;

    iget-object v5, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-direct {v4, v5, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 136
    invoke-virtual {p1, v1, v3}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    if-nez v0, :cond_87

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_86

    goto :goto_87

    :cond_86
    const/4 v2, 0x0

    :cond_87
    :goto_87
    return v2

    .line 139
    :cond_88
    :try_start_88
    new-instance v1, Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-direct {v1, v4, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1, v3}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_92
    .catch Ljava/lang/Throwable; {:try_start_88 .. :try_end_92} :catch_93

    return v2

    :catch_93
    return v3
.end method

.method public resolveAvailability(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .registers 7

    .line 85
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_1f

    .line 86
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const-string p1, "BCAST"

    return-object p1

    .line 89
    :cond_11
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const-string p1, "PKG+BCAST"

    goto :goto_1e

    :cond_1c
    const-string p1, "PKG MISSING"

    :goto_1e
    return-object p1

    .line 91
    :cond_1f
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_33

    .line 92
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_30

    const-string p1, "INSTALLED"

    goto :goto_32

    :cond_30
    const-string p1, "MISSING"

    :goto_32
    return-object p1

    .line 94
    :cond_33
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e0

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e0

    .line 95
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_50

    const-string v1, "android.intent.action.MAIN"

    goto :goto_52

    :cond_50
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    :goto_52
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 96
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_73

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_75

    :cond_73
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    .line 97
    :goto_75
    new-instance v2, Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 98
    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v3, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_9d

    .line 99
    invoke-virtual {p1, v0, v4}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    if-eqz v0, :cond_8f

    const-string p1, "SVC OK"

    return-object p1

    .line 101
    :cond_8f
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9a

    const-string p1, "PKG OK"

    goto :goto_9c

    :cond_9a
    const-string p1, "MISSING"

    :goto_9c
    return-object p1

    .line 103
    :cond_9d
    invoke-virtual {p1, v0, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c5

    .line 104
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c5

    .line 105
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz p1, :cond_c2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ResolveInfo;

    iget-object p1, p1, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-boolean p1, p1, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz p1, :cond_c2

    const-string p1, "EXPORTED"

    goto :goto_c4

    :cond_c2
    const-string p1, "PRIVATE"

    :goto_c4
    return-object p1

    .line 110
    :cond_c5
    :try_start_c5
    new-instance v0, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v4}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    const-string v0, "NO EXPORT"
    :try_end_d1
    .catch Ljava/lang/Throwable; {:try_start_c5 .. :try_end_d1} :catch_d2

    return-object v0

    .line 113
    :catch_d2
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_dd

    const-string p1, "NO ACT"

    goto :goto_df

    :cond_dd
    const-string p1, "MISSING"

    :goto_df
    return-object p1

    :cond_e0
    const-string p1, "UNKNOWN"

    return-object p1
.end method

.method public triggerViaApp(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_12

    .line 149
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->launchClimate(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_f

    const-string p1, "OK: climate fallback chain invoked"

    goto :goto_11

    :cond_f
    const-string p1, "ERR: climate chain returned false"

    :goto_11
    return-object p1

    .line 152
    :cond_12
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_50

    .line 153
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 154
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 155
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    :cond_31
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->applyExtra(Landroid/content/Intent;)V

    .line 157
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 158
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OK: broadcast sent ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 160
    :cond_50
    iget-object v0, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v0, v1, :cond_c9

    .line 161
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 162
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_68

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    :cond_68
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a2

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a2

    .line 164
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_9c

    :cond_9a
    iget-object v3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    :goto_9c
    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 166
    :cond_a2
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->applyExtra(Landroid/content/Intent;)V

    .line 167
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_c6

    .line 169
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OK: service started ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_c8

    :cond_c6
    const-string p1, "ERR: startService returned null (not found or denied)"

    :goto_c8
    return-object p1

    .line 172
    :cond_c9
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d6

    const-string v1, "android.intent.action.MAIN"

    goto :goto_d8

    :cond_d6
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    :goto_d8
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 173
    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_115

    iget-object v1, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_115

    .line 174
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_10f

    :cond_10d
    iget-object v3, p0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    :goto_10f
    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :cond_115
    const/high16 v1, 0x14000000

    .line 176
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 177
    invoke-direct {p0, v0}, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->applyExtra(Landroid/content/Intent;)V

    .line 178
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string p1, "OK: activity started"
    :try_end_122
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_122} :catch_123

    return-object p1

    :catch_123
    move-exception p1

    .line 181
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 182
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_158

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_146

    goto :goto_158

    :cond_146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_15a

    :cond_158
    :goto_158
    const-string p1, ""

    :goto_15a
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public triggerViaRoot(Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V
    .registers 20

    move-object/from16 v0, p0

    .line 188
    iget-object v1, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v2, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v1, v2, :cond_1c

    const-string v3, "bcast"

    .line 189
    iget-object v4, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v5, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    iget-object v6, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    iget-object v7, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    iget-object v8, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraType:Ljava/lang/String;

    iget-object v9, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    move-object/from16 v10, p1

    invoke-static/range {v3 .. v10}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    goto :goto_4b

    .line 190
    :cond_1c
    iget-object v1, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->mode:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v2, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    if-ne v1, v2, :cond_36

    const-string v3, "service"

    .line 191
    iget-object v4, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v5, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    iget-object v6, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    iget-object v7, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    iget-object v8, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraType:Ljava/lang/String;

    iget-object v9, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    move-object/from16 v10, p1

    invoke-static/range {v3 .. v10}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    goto :goto_4b

    :cond_36
    const-string v10, "start"

    .line 193
    iget-object v11, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->pkg:Ljava/lang/String;

    iget-object v12, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->cls:Ljava/lang/String;

    iget-object v13, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->action:Ljava/lang/String;

    iget-object v14, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraKey:Ljava/lang/String;

    iget-object v15, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraType:Ljava/lang/String;

    iget-object v1, v0, Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;->extraVal:Ljava/lang/String;

    move-object/from16 v16, v1

    move-object/from16 v17, p1

    invoke-static/range {v10 .. v17}, Lcom/gen5w/launcher/ipc/SwitcherClient;->runRootAmAsync(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gen5w/launcher/ipc/SwitcherClient$SimpleCallback;)V

    :goto_4b
    return-void
.end method
