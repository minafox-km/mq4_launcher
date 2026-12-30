.class public final Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;
.super Ljava/lang/Object;
.source "AppLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/AppLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DrawerSections"
.end annotation


# instance fields
.field public final allApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final hiddenCount:I

.field public final stockAndHmgApi:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;",
            "Ljava/util/List<",
            "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
            ">;I)V"
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->stockAndHmgApi:Ljava/util/List;

    .line 117
    iput-object p2, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->allApps:Ljava/util/List;

    .line 118
    iput p3, p0, Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;->hiddenCount:I

    return-void
.end method
