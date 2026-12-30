.class public final enum Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;
.super Ljava/lang/Enum;
.source "AnimatedMediaLayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/AnimatedMediaLayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

.field public static final enum FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

.field public static final enum GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

.field public static final enum NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

.field public static final enum VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    .line 44
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 45
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const-string v1, "FRAMES"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 46
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const-string v1, "GIF"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    .line 47
    new-instance v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const-string v1, "VIDEO"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    const/4 v0, 0x4

    .line 43
    new-array v0, v0, [Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->NONE:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    aput-object v1, v0, v2

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->FRAMES:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    aput-object v1, v0, v3

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->GIF:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    aput-object v1, v0, v4

    sget-object v1, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->VIDEO:Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    aput-object v1, v0, v5

    sput-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->$VALUES:[Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 43
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;
    .registers 2

    .line 43
    const-class v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    return-object p0
.end method

.method public static values()[Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;
    .registers 1

    .line 43
    sget-object v0, Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->$VALUES:[Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    invoke-virtual {v0}, [Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/gen5w/launcher/render/AnimatedMediaLayer$Kind;

    return-object v0
.end method
