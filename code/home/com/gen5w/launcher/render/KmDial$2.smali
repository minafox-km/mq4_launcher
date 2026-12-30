.class Lcom/gen5w/launcher/render/KmDial$2;
.super Ljava/lang/Object;
.source "KmDial.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/KmDial;->tell(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$state:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 123
    iput-object p1, p0, Lcom/gen5w/launcher/render/KmDial$2;->val$state:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .prologue
    .line 126
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmDial$2;->val$state:Ljava/lang/String;

    invoke-static {v0}, Lcom/gen5w/launcher/render/KmDial;->show(Ljava/lang/String;)V

    .line 127
    return-void
.end method
