.class Lcom/gen5w/launcher/action/AppLauncher$10;
.super Ljava/lang/Object;
.source "AppLauncher.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/action/AppLauncher;->loadDrawerSections(Landroid/content/Context;Ljava/util/List;Z)Lcom/gen5w/launcher/action/AppLauncher$DrawerSections;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/gen5w/launcher/action/AppLauncher$AppEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$stockOrigIdx:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .registers 2

    .line 834
    iput-object p1, p0, Lcom/gen5w/launcher/action/AppLauncher$10;->val$stockOrigIdx:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    .registers 5

    .line 837
    # invokes: Lcom/gen5w/launcher/action/AppLauncher;->topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->access$000(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result v0

    .line 838
    # invokes: Lcom/gen5w/launcher/action/AppLauncher;->topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    invoke-static {p2}, Lcom/gen5w/launcher/action/AppLauncher;->access$000(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result v1

    if-eq v0, v1, :cond_c

    sub-int/2addr v0, v1

    return v0

    :cond_c
    const/4 v1, 0x4

    if-ge v0, v1, :cond_18

    .line 840
    iget-object p1, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    iget-object p2, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1

    .line 841
    :cond_18
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$10;->val$stockOrigIdx:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 842
    iget-object v0, p0, Lcom/gen5w/launcher/action/AppLauncher$10;->val$stockOrigIdx:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    const/4 v0, 0x0

    if-nez p1, :cond_2d

    const/4 p1, 0x0

    goto :goto_31

    .line 843
    :cond_2d
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_31
    if-nez p2, :cond_34

    goto :goto_38

    :cond_34
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_38
    sub-int/2addr p1, v0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 834
    check-cast p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    check-cast p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/action/AppLauncher$10;->compare(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result p1

    return p1
.end method
