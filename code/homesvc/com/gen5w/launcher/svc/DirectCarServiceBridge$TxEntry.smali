.class final Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;
.super Ljava/lang/Object;
.source "DirectCarServiceBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/DirectCarServiceBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TxEntry"
.end annotation


# instance fields
.field final code:I

.field final returnType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput p1, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->code:I

    .line 96
    iput-object p2, p0, Lcom/gen5w/launcher/svc/DirectCarServiceBridge$TxEntry;->returnType:Ljava/lang/Class;

    .line 97
    return-void
.end method
