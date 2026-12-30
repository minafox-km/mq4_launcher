.class final Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;
.super Ljava/lang/Object;
.source "PreferredHomeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/PreferredHomeHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CommandResult"
.end annotation


# instance fields
.field final exitCode:I

.field final output:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .prologue
    .line 196
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 197
    iput p1, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->exitCode:I

    .line 198
    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/gen5w/launcher/svc/PreferredHomeHelper$CommandResult;->output:Ljava/lang/String;

    .line 199
    return-void
.end method
