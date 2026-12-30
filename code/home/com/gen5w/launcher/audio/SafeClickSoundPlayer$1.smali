.class Lcom/gen5w/launcher/audio/SafeClickSoundPlayer$1;
.super Ljava/lang/Object;
.source "SafeClickSoundPlayer.java"

# interfaces
.implements Landroid/media/SoundPool$OnLoadCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->initSoftSynthSound(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;)V
    .registers 2

    .line 124
    iput-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer$1;->this$0:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadComplete(Landroid/media/SoundPool;II)V
    .registers 4

    .line 127
    iget-object p1, p0, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer$1;->this$0:Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;

    if-nez p3, :cond_6

    const/4 p2, 0x1

    goto :goto_7

    :cond_6
    const/4 p2, 0x0

    :goto_7
    # setter for: Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->softReady:Z
    invoke-static {p1, p2}, Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;->access$002(Lcom/gen5w/launcher/audio/SafeClickSoundPlayer;Z)Z

    return-void
.end method
