.class final Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;
.super Ljava/lang/Object;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CommandReply"
.end annotation


# instance fields
.field final message:Ljava/lang/String;

.field final ok:Z


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .registers 3

    .prologue
    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-boolean p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->ok:Z

    .line 86
    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$CommandReply;->message:Ljava/lang/String;

    .line 87
    return-void
.end method
