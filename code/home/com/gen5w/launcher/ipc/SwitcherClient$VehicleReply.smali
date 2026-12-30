.class public final Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;
.super Ljava/lang/Object;
.source "SwitcherClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VehicleReply"
.end annotation


# instance fields
.field public final code:I

.field public final error:Ljava/lang/String;

.field public final ok:Z

.field public final values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ZILjava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-boolean p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->ok:Z

    .line 70
    iput p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->code:I

    if-nez p3, :cond_b

    const-string p3, ""

    .line 71
    :cond_b
    iput-object p3, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->error:Ljava/lang/String;

    .line 72
    iput-object p4, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$VehicleReply;->values:Ljava/util/Map;

    return-void
.end method
