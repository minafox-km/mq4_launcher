.class Lcom/gen5w/launcher/action/AppLauncher$11;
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


# direct methods
.method constructor <init>()V
    .registers 1

    .line 853
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    .registers 5

    .line 856
    # invokes: Lcom/gen5w/launcher/action/AppLauncher;->topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    invoke-static {p1}, Lcom/gen5w/launcher/action/AppLauncher;->access$000(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result v0

    .line 857
    # invokes: Lcom/gen5w/launcher/action/AppLauncher;->topRank(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I
    invoke-static {p2}, Lcom/gen5w/launcher/action/AppLauncher;->access$000(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result v1

    if-eq v0, v1, :cond_c

    sub-int/2addr v0, v1

    return v0

    .line 859
    :cond_c
    iget-object p1, p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    iget-object p2, p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 853
    check-cast p1, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    check-cast p2, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/action/AppLauncher$11;->compare(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)I

    move-result p1

    return p1
.end method
