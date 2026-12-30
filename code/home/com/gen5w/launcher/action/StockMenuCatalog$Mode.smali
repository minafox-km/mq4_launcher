.class public final enum Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;
.super Ljava/lang/Enum;
.source "StockMenuCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/StockMenuCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

.field public static final enum ACTIVITY:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

.field public static final enum BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

.field public static final enum CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

.field public static final enum SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 27
    new-instance v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v1, "ACTIVITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->ACTIVITY:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    .line 28
    new-instance v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v1, "BROADCAST"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    .line 29
    new-instance v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v1, "SERVICE"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    .line 30
    new-instance v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const-string v1, "CLIMATE_SMART"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    const/4 v0, 0x4

    .line 26
    new-array v0, v0, [Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->ACTIVITY:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->BROADCAST:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->SERVICE:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->CLIMATE_SMART:Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    aput-object v1, v0, v5

    sput-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->$VALUES:[Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;
    .registers 2

    .line 26
    const-class v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    return-object p0
.end method

.method public static values()[Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;
    .registers 1

    .line 26
    sget-object v0, Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->$VALUES:[Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    invoke-virtual {v0}, [Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gen5w/launcher/action/StockMenuCatalog$Mode;

    return-object v0
.end method
