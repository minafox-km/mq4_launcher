.class public final Lcom/gen5w/launcher/ipc/SwitcherClient$Status;
.super Ljava/lang/Object;
.source "SwitcherClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Status"
.end annotation


# instance fields
.field public activeHome:Ljava/lang/String;

.field public appPid:I

.field public appVersionCode:I

.field public appVersionName:Ljava/lang/String;

.field public crashesIn60s:I

.field public deadmanRemainingSec:J

.field public graceRemainingSec:J

.field public healthConfirmRemainingSec:J

.field public homeEnabled:Z

.field public isCustomHome:Z

.field public lastError:Ljava/lang/String;

.field public lastEvent:Ljava/lang/String;

.field public message:Ljava/lang/String;

.field public ok:Z

.field public rawJson:Ljava/lang/String;

.field public serviceReachable:Z

.field public strikes:I

.field public trippedReason:Ljava/lang/String;

.field public usbSignal:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->serviceReachable:Z

    .line 42
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->ok:Z

    const-string v1, "Service unreachable"

    .line 43
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->message:Ljava/lang/String;

    const-string v1, "unknown"

    .line 44
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->activeHome:Ljava/lang/String;

    .line 45
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->isCustomHome:Z

    .line 46
    iput-boolean v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->homeEnabled:Z

    .line 47
    iput v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->strikes:I

    const-string v1, ""

    .line 48
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->trippedReason:Ljava/lang/String;

    const-string v1, ""

    .line 49
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastEvent:Ljava/lang/String;

    const-string v1, ""

    .line 50
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->lastError:Ljava/lang/String;

    const-string v1, "NONE"

    .line 51
    iput-object v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->usbSignal:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 52
    iput-wide v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->graceRemainingSec:J

    .line 53
    iput-wide v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->deadmanRemainingSec:J

    .line 54
    iput-wide v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->healthConfirmRemainingSec:J

    const/4 v1, -0x1

    .line 55
    iput v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appPid:I

    .line 56
    iput v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->crashesIn60s:I

    .line 57
    iput v1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionCode:I

    const-string v0, ""

    .line 58
    iput-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->appVersionName:Ljava/lang/String;

    const-string v0, ""

    .line 59
    iput-object v0, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$Status;->rawJson:Ljava/lang/String;

    return-void
.end method
