.class public final Lcom/gen5w/launcher/model/ShortcutSlots$Option;
.super Ljava/lang/Object;
.source "ShortcutSlots.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/model/ShortcutSlots;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Option"
.end annotation


# instance fields
.field public final id:Ljava/lang/String;

.field public final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/gen5w/launcher/model/ShortcutSlots$Option;->id:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/gen5w/launcher/model/ShortcutSlots$Option;->title:Ljava/lang/String;

    return-void
.end method
