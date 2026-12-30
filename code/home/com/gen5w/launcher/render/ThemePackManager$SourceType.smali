.class public final enum Lcom/gen5w/launcher/render/ThemePackManager$SourceType;
.super Ljava/lang/Enum;
.source "ThemePackManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/ThemePackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SourceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gen5w/launcher/render/ThemePackManager$SourceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

.field public static final enum BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

.field public static final enum INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

.field public static final enum USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

.field public static final enum USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 47
    new-instance v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const-string v1, "BUNDLED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    .line 48
    new-instance v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const-string v1, "INSTALLED"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    .line 49
    new-instance v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const-string v1, "USB"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    .line 50
    new-instance v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const-string v1, "USB_ZIP"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    const/4 v0, 0x4

    .line 46
    new-array v0, v0, [Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    sget-object v1, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->BUNDLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->INSTALLED:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->USB_ZIP:Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->$VALUES:[Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gen5w/launcher/render/ThemePackManager$SourceType;
    .registers 2

    .line 46
    const-class v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    return-object p0
.end method

.method public static values()[Lcom/gen5w/launcher/render/ThemePackManager$SourceType;
    .registers 1

    .line 46
    sget-object v0, Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->$VALUES:[Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    invoke-virtual {v0}, [Lcom/gen5w/launcher/render/ThemePackManager$SourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gen5w/launcher/render/ThemePackManager$SourceType;

    return-object v0
.end method
