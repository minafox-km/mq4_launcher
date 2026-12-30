.class final Lcom/gen5w/launcher/svc/SwitcherStateStore$State;
.super Ljava/lang/Object;
.source "SwitcherStateStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/SwitcherStateStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field homeEnabled:Z

.field lastEvent:Ljava/lang/String;

.field schemaVersion:I

.field strikes:I

.field trippedReason:Ljava/lang/String;

.field userChoseStock:Z


# direct methods
.method constructor <init>()V
    .registers 2

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    const/4 v0, 0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->schemaVersion:I

    .line 20
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->trippedReason:Ljava/lang/String;

    .line 21
    const-string v0, "initialized"

    iput-object v0, p0, Lcom/gen5w/launcher/svc/SwitcherStateStore$State;->lastEvent:Ljava/lang/String;

    return-void
.end method
