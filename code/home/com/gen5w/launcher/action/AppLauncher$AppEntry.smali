.class public final Lcom/gen5w/launcher/action/AppLauncher$AppEntry;
.super Ljava/lang/Object;
.source "AppLauncher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/action/AppLauncher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppEntry"
.end annotation


# instance fields
.field public final badgeText:Ljava/lang/String;

.field public final className:Ljava/lang/String;

.field public final customLabel:Ljava/lang/String;

.field public final defaultLabel:Ljava/lang/String;

.field public final entryKey:Ljava/lang/String;

.field public final hidden:Z

.field public final icon:Landroid/graphics/drawable/Drawable;

.field public final iconOverride:Ljava/lang/String;

.field public final isHmgApi:Z

.field public final isOemPreset:Z

.field public final label:Ljava/lang/String;

.field public final nameSuggestions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final packageName:Ljava/lang/String;

.field public final resolvedSvgPath:Ljava/lang/String;

.field public final stockItem:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

.field public final subtitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZLjava/lang/String;Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;Ljava/lang/String;Ljava/lang/String;ZLjava/util/List;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            "ZZ",
            "Ljava/lang/String;",
            "Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p16

    .line 88
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_b

    const-string v2, ""

    goto :goto_c

    :cond_b
    move-object v2, p1

    .line 89
    :goto_c
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->entryKey:Ljava/lang/String;

    if-nez p2, :cond_13

    const-string v2, ""

    goto :goto_14

    :cond_13
    move-object v2, p2

    .line 90
    :goto_14
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    if-nez p3, :cond_1b

    .line 91
    iget-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->label:Ljava/lang/String;

    goto :goto_1c

    :cond_1b
    move-object v2, p3

    :goto_1c
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->defaultLabel:Ljava/lang/String;

    if-nez p4, :cond_23

    const-string v2, ""

    goto :goto_24

    :cond_23
    move-object v2, p4

    .line 92
    :goto_24
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->customLabel:Ljava/lang/String;

    if-nez p5, :cond_2a

    move-object v2, p6

    goto :goto_2b

    :cond_2a
    move-object v2, p5

    .line 93
    :goto_2b
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->subtitle:Ljava/lang/String;

    if-nez p6, :cond_32

    const-string v2, ""

    goto :goto_33

    :cond_32
    move-object v2, p6

    .line 94
    :goto_33
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->packageName:Ljava/lang/String;

    if-nez p7, :cond_3a

    const-string v2, ""

    goto :goto_3b

    :cond_3a
    move-object v2, p7

    .line 95
    :goto_3b
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->className:Ljava/lang/String;

    move-object v2, p8

    .line 96
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->icon:Landroid/graphics/drawable/Drawable;

    move v2, p9

    .line 97
    iput-boolean v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isOemPreset:Z

    move v2, p10

    .line 98
    iput-boolean v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->isHmgApi:Z

    if-nez p11, :cond_4b

    const-string v2, ""

    goto :goto_4c

    :cond_4b
    move-object v2, p11

    .line 99
    :goto_4c
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->badgeText:Ljava/lang/String;

    move-object v2, p12

    .line 100
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->stockItem:Lcom/gen5w/launcher/action/StockMenuCatalog$StockItem;

    if-nez p13, :cond_56

    const-string v2, ""

    goto :goto_58

    :cond_56
    move-object/from16 v2, p13

    .line 101
    :goto_58
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->iconOverride:Ljava/lang/String;

    if-nez p14, :cond_5f

    const-string v2, ""

    goto :goto_61

    :cond_5f
    move-object/from16 v2, p14

    .line 102
    :goto_61
    iput-object v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->resolvedSvgPath:Ljava/lang/String;

    move/from16 v2, p15

    .line 103
    iput-boolean v2, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->hidden:Z

    if-nez v1, :cond_6e

    .line 105
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    goto :goto_77

    .line 106
    :cond_6e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    :goto_77
    iput-object v1, v0, Lcom/gen5w/launcher/action/AppLauncher$AppEntry;->nameSuggestions:Ljava/util/List;

    return-void
.end method
