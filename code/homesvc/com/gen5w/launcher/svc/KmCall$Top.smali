.class final Lcom/gen5w/launcher/svc/KmCall$Top;
.super Ljava/lang/Object;
.source "KmCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Top"
.end annotation


# instance fields
.field final id:I

.field final name:Ljava/lang/String;

.field final pack:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .prologue
    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 223
    iput p1, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->id:I

    .line 224
    iput-object p2, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->pack:Ljava/lang/String;

    .line 225
    iput-object p3, p0, Lcom/gen5w/launcher/svc/KmCall$Top;->name:Ljava/lang/String;

    .line 226
    return-void
.end method
