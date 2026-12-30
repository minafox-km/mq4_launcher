.class final Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;
.super Ljava/lang/Object;
.source "ThemedSettingsLabOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/ThemedSettingsLabOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PalettePreset"
.end annotation


# instance fields
.field final accent:I

.field final bgColor:I

.field final cardBorder:I

.field final cardFill:I

.field final name:Ljava/lang/String;

.field final radiusPx:I

.field final subColor:I

.field final titleColor:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIIIII)V
    .registers 9

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->name:Ljava/lang/String;

    .line 84
    iput p2, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->bgColor:I

    .line 85
    iput p3, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardFill:I

    .line 86
    iput p4, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->cardBorder:I

    .line 87
    iput p5, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->accent:I

    .line 88
    iput p6, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->titleColor:I

    .line 89
    iput p7, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->subColor:I

    .line 90
    iput p8, p0, Lcom/gen5w/launcher/ThemedSettingsLabOverlay$PalettePreset;->radiusPx:I

    return-void
.end method
