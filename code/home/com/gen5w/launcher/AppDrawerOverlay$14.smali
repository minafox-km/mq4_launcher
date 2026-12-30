.class Lcom/gen5w/launcher/AppDrawerOverlay$14;
.super Ljava/lang/Object;
.source "AppDrawerOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gen5w/launcher/AppDrawerOverlay;->openCustomizeModal(Lcom/gen5w/launcher/action/AppLauncher$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

.field final synthetic val$cell:Landroid/widget/LinearLayout;

.field final synthetic val$draftIconMode:[Ljava/lang/String;

.field final synthetic val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;


# direct methods
.method constructor <init>(Lcom/gen5w/launcher/AppDrawerOverlay;Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .registers 5

    .line 654
    iput-object p1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->this$0:Lcom/gen5w/launcher/AppDrawerOverlay;

    iput-object p2, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    iput-object p3, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$draftIconMode:[Ljava/lang/String;

    iput-object p4, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$cell:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 657
    iget-object v0, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$ic:Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;

    iget-object v0, v0, Lcom/gen5w/launcher/action/AppCatalogOverrides$IconChoice;->svgPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$draftIconMode:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 658
    iget-object v1, p0, Lcom/gen5w/launcher/AppDrawerOverlay$14;->val$cell:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_15

    const v2, -0xfc965f

    goto :goto_18

    :cond_15
    const v2, -0xe1d6c5

    :goto_18
    if-eqz v0, :cond_1e

    const v0, -0xc74208

    goto :goto_21

    :cond_1e
    const v0, -0xccbeab

    :goto_21
    const/high16 v3, 0x41200000    # 10.0f

    # invokes: Lcom/gen5w/launcher/AppDrawerOverlay;->applyBox(Landroid/view/View;IIF)V
    invoke-static {v1, v2, v0, v3}, Lcom/gen5w/launcher/AppDrawerOverlay;->access$1000(Landroid/view/View;IIF)V

    return-void
.end method
