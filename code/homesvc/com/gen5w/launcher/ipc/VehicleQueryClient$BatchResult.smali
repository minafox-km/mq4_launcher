.class public final Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;
.super Ljava/lang/Object;
.source "VehicleQueryClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/VehicleQueryClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BatchResult"
.end annotation


# instance fields
.field public final anySuccess:Z

.field public final errorNote:Ljava/lang/String;

.field public final values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->values:Ljava/util/Map;

    .line 76
    iput-boolean p2, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->anySuccess:Z

    .line 77
    iput-object p3, p0, Lcom/gen5w/launcher/ipc/VehicleQueryClient$BatchResult;->errorNote:Ljava/lang/String;

    .line 78
    return-void
.end method
