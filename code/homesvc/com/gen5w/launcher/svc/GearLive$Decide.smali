.class final Lcom/gen5w/launcher/svc/GearLive$Decide;
.super Ljava/lang/Object;
.source "GearLive.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/GearLive;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Decide"
.end annotation


# static fields
.field private static final EVENT:Ljava/util/regex/Pattern;

.field private static final LEVER:Ljava/util/regex/Pattern;


# instance fields
.field private doubt:J

.field event:I

.field lever:I

.field private leverAt:J

.field news:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 187
    const-string v0, "(?:\\bH?TCU_GearSlct\\w*|\\bHDCT_GearSel\\w*):+ ?data = (-?\\d+)|\\bmGearSl\\w* = (-?\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive$Decide;->LEVER:Ljava/util/regex/Pattern;

    .line 188
    const-string v0, "(?:onGearStatus::gear = |Gear status changed to : \\w*\\(0x)([0-9a-fA-F]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/GearLive$Decide;->EVENT:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .prologue
    const/4 v0, -0x1

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    return-void
.end method

.method static of(I)I
    .registers 3

    .prologue
    const/4 v0, 0x1

    .line 201
    if-nez p0, :cond_5

    const/4 v0, 0x0

    :cond_4
    :goto_4
    return v0

    :cond_5
    const/4 v1, 0x7

    if-eq p0, v1, :cond_4

    const/4 v1, 0x6

    if-ne p0, v1, :cond_d

    const/4 v0, 0x2

    goto :goto_4

    :cond_d
    if-lt p0, v0, :cond_12

    const/4 v0, 0x5

    if-le p0, v0, :cond_16

    :cond_12
    const/16 v0, 0x8

    if-ne p0, v0, :cond_18

    :cond_16
    const/4 v0, 0x3

    goto :goto_4

    :cond_18
    const/4 v0, -0x1

    goto :goto_4
.end method


# virtual methods
.method clear()V
    .registers 3

    .prologue
    .line 194
    const/4 v0, -0x1

    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    iput v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    .line 195
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->doubt:J

    iput-wide v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->leverAt:J

    .line 196
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    .line 197
    return-void
.end method

.method fresh(J)Z
    .registers 8

    .prologue
    .line 204
    iget-wide v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->leverAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1c

    iget-wide v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->leverAt:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x320

    cmp-long v0, v0, v2

    if-gez v0, :cond_1c

    iget v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    invoke-static {v0}, Lcom/gen5w/launcher/svc/GearLive$Decide;->of(I)I

    move-result v0

    if-ltz v0, :cond_1c

    const/4 v0, 0x1

    :goto_1b
    return v0

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1b
.end method

.method line(Ljava/lang/String;J)Z
    .registers 8

    .prologue
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 209
    :try_start_2
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive$Decide;->LEVER:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 210
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_38

    .line 211
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_21

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    :goto_1a
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 212
    if-gez v2, :cond_27

    .line 230
    :cond_20
    :goto_20
    return v0

    .line 211
    :cond_21
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1a

    .line 213
    :cond_27
    iget v3, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    if-eq v2, v3, :cond_36

    .line 214
    :goto_2b
    iput v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    .line 215
    iput-wide p2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->leverAt:J

    .line 216
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    or-int/2addr v2, v1

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    move v0, v1

    .line 217
    goto :goto_20

    :cond_36
    move v1, v0

    .line 213
    goto :goto_2b

    .line 219
    :cond_38
    sget-object v2, Lcom/gen5w/launcher/svc/GearLive$Decide;->EVENT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 220
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_20

    .line 221
    const-string v3, "(0x"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_64

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    .line 222
    :goto_57
    iget v3, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    if-eq v2, v3, :cond_6e

    .line 223
    :goto_5b
    iput v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    .line 224
    iget-boolean v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    or-int/2addr v2, v1

    iput-boolean v2, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->news:Z

    move v0, v1

    .line 225
    goto :goto_20

    .line 221
    :cond_64
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_6c
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6c} :catch_70

    move-result v2

    goto :goto_57

    :cond_6e
    move v1, v0

    .line 222
    goto :goto_5b

    .line 227
    :catch_70
    move-exception v1

    goto :goto_20
.end method

.method step(JLjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;)I
    .registers 15

    .prologue
    const-wide/16 v6, 0x0

    const/4 v2, 0x0

    const/4 v0, -0x1

    const/4 v3, 0x1

    .line 235
    invoke-virtual {p0, p1, p2}, Lcom/gen5w/launcher/svc/GearLive$Decide;->fresh(J)Z

    move-result v1

    if-eqz v1, :cond_44

    iget v1, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->lever:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/GearLive$Decide;->of(I)I

    move-result v1

    .line 236
    :goto_11
    if-ltz v1, :cond_4a

    if-eqz p3, :cond_4a

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_21

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_4a

    :cond_21
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_46

    move v5, v3

    :goto_28
    if-nez v1, :cond_48

    move v4, v3

    :goto_2b
    if-eq v5, v4, :cond_4a

    .line 237
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->doubt:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_35

    iput-wide p1, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->doubt:J

    .line 238
    :cond_35
    iget-wide v4, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->doubt:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x5dc

    cmp-long v4, v4, v6

    if-lez v4, :cond_40

    move v1, v0

    .line 242
    :cond_40
    :goto_40
    if-ltz v1, :cond_4d

    move v0, v1

    .line 247
    :cond_43
    :goto_43
    return v0

    :cond_44
    move v1, v0

    .line 235
    goto :goto_11

    :cond_46
    move v5, v2

    .line 236
    goto :goto_28

    :cond_48
    move v4, v2

    goto :goto_2b

    .line 240
    :cond_4a
    iput-wide v6, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->doubt:J

    goto :goto_40

    .line 243
    :cond_4d
    if-eqz p3, :cond_57

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_57

    move v0, v2

    goto :goto_43

    .line 244
    :cond_57
    if-eqz p5, :cond_61

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_61

    const/4 v0, 0x2

    goto :goto_43

    .line 245
    :cond_61
    if-eqz p3, :cond_78

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_78

    iget v1, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    invoke-static {v1}, Lcom/gen5w/launcher/svc/GearLive$Decide;->of(I)I

    move-result v1

    if-lez v1, :cond_78

    iget v0, p0, Lcom/gen5w/launcher/svc/GearLive$Decide;->event:I

    invoke-static {v0}, Lcom/gen5w/launcher/svc/GearLive$Decide;->of(I)I

    move-result v0

    goto :goto_43

    .line 246
    :cond_78
    if-eqz p4, :cond_82

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v3, :cond_82

    move v0, v3

    goto :goto_43

    .line 247
    :cond_82
    if-eqz p3, :cond_43

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_43

    const/4 v0, 0x3

    goto :goto_43
.end method
