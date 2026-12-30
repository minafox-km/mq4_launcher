.class Lcom/gen5w/launcher/render/StatusLine$1;
.super Landroid/telephony/PhoneStateListener;
.source "StatusLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/render/StatusLine;->radio(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 183
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 4

    .prologue
    .line 189
    if-eqz p1, :cond_b

    sget v0, Lcom/gen5w/launcher/render/StatusLine;->bars:I

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/StatusLine;->modem(II)V

    .line 190
    :cond_b
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 4

    .prologue
    .line 185
    if-eqz p1, :cond_b

    invoke-static {p1}, Lcom/gen5w/launcher/render/StatusLine;->levelOf(Ljava/lang/Object;)I

    move-result v0

    sget v1, Lcom/gen5w/launcher/render/StatusLine;->service:I

    invoke-static {v0, v1}, Lcom/gen5w/launcher/render/StatusLine;->modem(II)V

    .line 186
    :cond_b
    return-void
.end method
