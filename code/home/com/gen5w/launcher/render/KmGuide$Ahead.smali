.class final Lcom/gen5w/launcher/render/KmGuide$Ahead;
.super Ljava/lang/Object;
.source "KmGuide.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/render/KmGuide;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Ahead"
.end annotation


# instance fields
.field at:[F

.field route:Z

.field told:J

.field turn:[I

.field until:F


# direct methods
.method constructor <init>()V
    .registers 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static of(Ljava/lang/String;J)Lcom/gen5w/launcher/render/KmGuide$Ahead;
    .registers 12

    .prologue
    const/4 v1, 0x0

    const/4 v5, 0x2

    const/4 v3, 0x1

    const/4 v7, 0x3

    const/4 v2, 0x0

    .line 74
    const-string v0, "\\|"

    const/4 v4, -0x1

    invoke-virtual {p0, v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 75
    array-length v0, v4

    if-lt v0, v7, :cond_17

    aget-object v0, v4, v5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_19

    :cond_17
    move-object v0, v1

    .line 93
    :cond_18
    :goto_18
    return-object v0

    .line 79
    :cond_19
    const/4 v0, 0x2

    :try_start_1a
    aget-object v0, v4, v0

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 80
    new-instance v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/KmGuide$Ahead;-><init>()V

    .line 81
    const/4 v6, 0x1

    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    iput v6, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    .line 82
    array-length v6, v4

    if-le v6, v7, :cond_7b

    const/4 v6, 0x3

    aget-object v4, v4, v6

    const-string v6, "1"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7b

    :goto_3f
    iput-boolean v3, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->route:Z

    .line 83
    iput-wide p1, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->told:J

    .line 84
    array-length v3, v5

    new-array v3, v3, [F

    iput-object v3, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    .line 85
    array-length v3, v5

    new-array v3, v3, [I

    iput-object v3, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    .line 86
    :goto_4d
    array-length v3, v5

    if-ge v2, v3, :cond_18

    .line 87
    aget-object v3, v5, v2

    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 88
    iget-object v4, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    aget-object v6, v5, v2

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    aput v6, v4, v2

    .line 89
    iget-object v4, v0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    aget-object v6, v5, v2

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v6, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v4, v2
    :try_end_78
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_78} :catch_7d

    .line 86
    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    :cond_7b
    move v3, v2

    .line 82
    goto :goto_3f

    .line 92
    :catch_7d
    move-exception v0

    move-object v0, v1

    .line 93
    goto :goto_18
.end method


# virtual methods
.method after(F)Lcom/gen5w/launcher/render/KmGuide$Ahead;
    .registers 6

    .prologue
    .line 61
    new-instance v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;

    invoke-direct {v1}, Lcom/gen5w/launcher/render/KmGuide$Ahead;-><init>()V

    .line 62
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    iput-object v0, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->turn:[I

    .line 63
    iget-wide v2, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->told:J

    iput-wide v2, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->told:J

    .line 64
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->route:Z

    iput-boolean v0, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->route:Z

    .line 65
    iget v0, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    sub-float/2addr v0, p1

    iput v0, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->until:F

    .line 66
    iget-object v0, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    array-length v0, v0

    new-array v0, v0, [F

    iput-object v0, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    .line 67
    const/4 v0, 0x0

    :goto_1e
    iget-object v2, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    array-length v2, v2

    if-ge v0, v2, :cond_2f

    .line 68
    iget-object v2, v1, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    iget-object v3, p0, Lcom/gen5w/launcher/render/KmGuide$Ahead;->at:[F

    aget v3, v3, v0

    sub-float/2addr v3, p1

    aput v3, v2, v0

    .line 67
    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    .line 70
    :cond_2f
    return-object v1
.end method
