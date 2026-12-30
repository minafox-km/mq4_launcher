.class public final Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;
.super Ljava/lang/Object;
.source "SwitcherClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ipc/SwitcherClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ModLauncherItem"
.end annotation


# instance fields
.field public final className:Ljava/lang/String;

.field public final iconBytes:[B

.field public final modId:Ljava/lang/String;

.field public final packageName:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V
    .registers 6

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_7

    const-string p1, ""

    .line 84
    :cond_7
    iput-object p1, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->modId:Ljava/lang/String;

    if-nez p2, :cond_d

    const-string p2, ""

    .line 85
    :cond_d
    iput-object p2, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->packageName:Ljava/lang/String;

    if-nez p3, :cond_13

    const-string p3, ""

    .line 86
    :cond_13
    iput-object p3, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->className:Ljava/lang/String;

    if-nez p4, :cond_19

    const-string p4, ""

    .line 87
    :cond_19
    iput-object p4, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->title:Ljava/lang/String;

    .line 88
    iput-object p5, p0, Lcom/gen5w/launcher/ipc/SwitcherClient$ModLauncherItem;->iconBytes:[B

    return-void
.end method
