.class final Lcom/gen5w/launcher/render/RadioCard;
.super Landroid/view/View;
.source "RadioCard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/RadioCard$Mute;
    }
.end annotation


# static fields
.field private static final ART:F = 344.0f

.field private static final CARDS:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/RadioCard;",
            ">;"
        }
    .end annotation
.end field

.field private static final H:F = 436.0f

.field private static final LOGOS:Ljava/lang/String; = "01=KBS \ud55c\ubbfc\uc871 \uc81c1\ubc29\uc1a1|Global Korean Network 1;02=KBS \ud55c\ubbfc\uc871 \uc81c2\ubc29\uc1a1|Global Korean Network 2;03=AFN Thunder AM;04=KBS \uc81c1\ub77c\ub514\uc624|KBS 1 Radio;05=KBS \uc81c2\ub77c\ub514\uc624 (Happy FM)|KBS 2 Radio (Happy FM);06=KBS \uc81c3\ub77c\ub514\uc624|KBS 3 Radio;07=KBS 1FM (Classic FM)|KBS 1 FM (Classic FM);08=KBS 2FM (Cool FM)|KBS 2 FM (Cool FM);09=MBC \ud45c\uc900FM|MBC FM;0a=MBC FM4U;0b=EBS FM;0c=SBS \ub7ec\ube0cFM|SBS LOVE FM;0d=SBS \ud30c\uc6ccFM|SBS POWER FM;0e=G1 \ud504\ub808\uc26cFM|G1 FRESH FM;0f=TJB \ud30c\uc6ccFM|TJB POWER FM;10=CJB \uc870\uc774FM|CJB JOY FM;11=KNN \ud30c\uc6ccFM|KNN POWER FM;12=KNN \ub7ec\ube0cFM|KNN LOVE FM;13=ubc \uadf8\ub9b0FM|ubc GREEN FM;14=TBC \ub4dc\ub9bcFM|TBC DREAM FM;15=kbc MyFM|kbc MY FM;16=JTV \ub9e4\uc9c1FM|JTV MAGIC FM;17=JIBS \ub274\ud30c\uc6ccFM|JIBS NEW POWER FM;18=CBS \ud45c\uc900FM|CBS FM;19=CBS \uc74c\uc545FM|CBS Music FM;1a=febc \uadf9\ub3d9\ubc29\uc1a1|febc FarEast;1b=BBS \ubd88\uad50\ubc29\uc1a1|BBS Buddhist;1c=cpbc \ud3c9\ud654\ubc29\uc1a1|cpbc Pyeonghwa;1d=WBS \uc6d0\uc74c\ubc29\uc1a1|WBS Wonum;1e=TBN \uad50\ud1b5\ubc29\uc1a1|TBN Traffic;1f=\uad6d\uc545\ubc29\uc1a1|Gugak FM;20=\uad6d\ubc29FM|Gukbang FM;21=AFN Eagle FM;22=YTN \ub77c\ub514\uc624|YTN Radio;23=TBS FM;24=TBS eFM;25=\uc548\uc0b0\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Ansan FM;26=\uacbd\uc778\ubc29\uc1a1|Gyeongin FM;27=\uc131\ub0a8FM|Seongnam FM;28=\uc11c\ub300\ubb38\ub9c8\uc744\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Seodaemun FM;29=\uc218\uc6d0FM|Suwon FM;2d=\uad00\uc545FM|Gwanak FM;2e=\ub9c8\ud3ecFM|Mapo FM;30=\uc601\uc6d4FM|Yeongwol FM;33=\uc138\uc885FM|Sejong FM;34=\uae08\uac15FM|KumKang FM;36=\ubd80\uc0b0\uc601\uc5b4\ubc29\uc1a1|BeFM;37=\uc5f0\uc81c\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Yeonje FM;38=\ub0a8\ud574FM|Namhae FM;39=SCN \uc131\uc11c\uacf5\ub3d9\uccb4FM|Sungseo Community FM;3a=\uc131\uc8fcFM|Seongju FM;3c=\uc601\uc8fcFM|Yeongju FM;3d=\uae00\ub85c\ubc8c\uad11\uc8fc\ubc29\uc1a1|GGN;3e=\uad11\uc8fcFM|Gwangju FM;3f=GBS\uace0\ub824\ubc29\uc1a1|GBS FM;41=\uc804\uc8fc\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Jeonju FM;42=Arirang Radio;45=OBS \ub77c\ub514\uc624|OBS Radio;"

.field private static final MUTES:Lcom/gen5w/launcher/render/Live;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/gen5w/launcher/render/Live",
            "<",
            "Lcom/gen5w/launcher/render/RadioCard$Mute;",
            ">;"
        }
    .end annotation
.end field

.field private static final PKG:Ljava/lang/String; = "com.hkmc.av.app.radioge"

.field private static final RAD:F = 34.0f

.field private static final TAG:Ljava/lang/String; = "RadioCard"

.field private static final TOP:F = 18.0f

.field private static final W:F = 534.0f

.field private static names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final accent:I

.field private bmp:Landroid/graphics/Bitmap;

.field private digits:Z

.field private frq:F

.field private held:Z

.field private needle:F

.field private on:Z

.field private final p:Landroid/graphics/Paint;

.field private final pic:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private shownKey:Ljava/lang/String;

.field private final txt:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 33
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RadioCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    .line 34
    new-instance v0, Lcom/gen5w/launcher/render/Live;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/Live;-><init>()V

    sput-object v0, Lcom/gen5w/launcher/render/RadioCard;->MUTES:Lcom/gen5w/launcher/render/Live;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;I)V
    .registers 7

    .prologue
    const/4 v3, 0x1

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 187
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 176
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    .line 177
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    .line 178
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    .line 180
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->shownKey:Ljava/lang/String;

    .line 181
    iput v2, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    iput v2, p0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    .line 188
    const/high16 v0, -0x1000000

    or-int/2addr v0, p2

    iput v0, p0, Lcom/gen5w/launcher/render/RadioCard;->accent:I

    .line 189
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 190
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 191
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/RadioCard;->setVisibility(I)V

    .line 192
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0, p0}, Lcom/gen5w/launcher/render/Live;->add(Ljava/lang/Object;)V

    .line 193
    return-void
.end method

.method static synthetic access$000()Lcom/gen5w/launcher/render/Live;
    .registers 1

    .prologue
    .line 30
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->MUTES:Lcom/gen5w/launcher/render/Live;

    return-object v0
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .prologue
    .line 146
    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static logo(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 8

    .prologue
    const/4 v0, 0x0

    .line 250
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    move-object v2, v0

    .line 251
    :goto_8
    if-nez v2, :cond_11

    .line 260
    :cond_a
    :goto_a
    return-object v0

    .line 250
    :cond_b
    invoke-static {p1}, Lcom/gen5w/launcher/render/RadioCard;->logoOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    goto :goto_8

    .line 253
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v3, "com.hkmc.av.app.radioge"

    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v1

    .line 254
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "img_radio_logo_0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    const-string v5, "com.hkmc.av.app.radioge"

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 255
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 256
    const/4 v5, 0x0

    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 257
    if-eqz v3, :cond_a

    invoke-static {v1, v3, v4}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_43
    .catch Ljava/lang/Throwable; {:try_start_11 .. :try_end_43} :catch_45

    move-result-object v0

    goto :goto_a

    .line 258
    :catch_45
    move-exception v1

    .line 259
    const-string v3, "RadioCard"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "logo "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a
.end method

.method static logoOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .prologue
    const/4 v12, 0x4

    const/4 v1, 0x0

    .line 128
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->names:Ljava/util/Map;

    if-nez v0, :cond_47

    .line 129
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 130
    const-string v0, "01=KBS \ud55c\ubbfc\uc871 \uc81c1\ubc29\uc1a1|Global Korean Network 1;02=KBS \ud55c\ubbfc\uc871 \uc81c2\ubc29\uc1a1|Global Korean Network 2;03=AFN Thunder AM;04=KBS \uc81c1\ub77c\ub514\uc624|KBS 1 Radio;05=KBS \uc81c2\ub77c\ub514\uc624 (Happy FM)|KBS 2 Radio (Happy FM);06=KBS \uc81c3\ub77c\ub514\uc624|KBS 3 Radio;07=KBS 1FM (Classic FM)|KBS 1 FM (Classic FM);08=KBS 2FM (Cool FM)|KBS 2 FM (Cool FM);09=MBC \ud45c\uc900FM|MBC FM;0a=MBC FM4U;0b=EBS FM;0c=SBS \ub7ec\ube0cFM|SBS LOVE FM;0d=SBS \ud30c\uc6ccFM|SBS POWER FM;0e=G1 \ud504\ub808\uc26cFM|G1 FRESH FM;0f=TJB \ud30c\uc6ccFM|TJB POWER FM;10=CJB \uc870\uc774FM|CJB JOY FM;11=KNN \ud30c\uc6ccFM|KNN POWER FM;12=KNN \ub7ec\ube0cFM|KNN LOVE FM;13=ubc \uadf8\ub9b0FM|ubc GREEN FM;14=TBC \ub4dc\ub9bcFM|TBC DREAM FM;15=kbc MyFM|kbc MY FM;16=JTV \ub9e4\uc9c1FM|JTV MAGIC FM;17=JIBS \ub274\ud30c\uc6ccFM|JIBS NEW POWER FM;18=CBS \ud45c\uc900FM|CBS FM;19=CBS \uc74c\uc545FM|CBS Music FM;1a=febc \uadf9\ub3d9\ubc29\uc1a1|febc FarEast;1b=BBS \ubd88\uad50\ubc29\uc1a1|BBS Buddhist;1c=cpbc \ud3c9\ud654\ubc29\uc1a1|cpbc Pyeonghwa;1d=WBS \uc6d0\uc74c\ubc29\uc1a1|WBS Wonum;1e=TBN \uad50\ud1b5\ubc29\uc1a1|TBN Traffic;1f=\uad6d\uc545\ubc29\uc1a1|Gugak FM;20=\uad6d\ubc29FM|Gukbang FM;21=AFN Eagle FM;22=YTN \ub77c\ub514\uc624|YTN Radio;23=TBS FM;24=TBS eFM;25=\uc548\uc0b0\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Ansan FM;26=\uacbd\uc778\ubc29\uc1a1|Gyeongin FM;27=\uc131\ub0a8FM|Seongnam FM;28=\uc11c\ub300\ubb38\ub9c8\uc744\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Seodaemun FM;29=\uc218\uc6d0FM|Suwon FM;2d=\uad00\uc545FM|Gwanak FM;2e=\ub9c8\ud3ecFM|Mapo FM;30=\uc601\uc6d4FM|Yeongwol FM;33=\uc138\uc885FM|Sejong FM;34=\uae08\uac15FM|KumKang FM;36=\ubd80\uc0b0\uc601\uc5b4\ubc29\uc1a1|BeFM;37=\uc5f0\uc81c\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Yeonje FM;38=\ub0a8\ud574FM|Namhae FM;39=SCN \uc131\uc11c\uacf5\ub3d9\uccb4FM|Sungseo Community FM;3a=\uc131\uc8fcFM|Seongju FM;3c=\uc601\uc8fcFM|Yeongju FM;3d=\uae00\ub85c\ubc8c\uad11\uc8fc\ubc29\uc1a1|GGN;3e=\uad11\uc8fcFM|Gwangju FM;3f=GBS\uace0\ub824\ubc29\uc1a1|GBS FM;41=\uc804\uc8fc\uacf5\ub3d9\uccb4\ub77c\ub514\uc624|Jeonju FM;42=Arirang Radio;45=OBS \ub77c\ub514\uc624|OBS Radio;"

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v2, v1

    :goto_15
    if-ge v2, v5, :cond_45

    aget-object v6, v4, v2

    .line 131
    const/16 v0, 0x3d

    invoke-virtual {v6, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 132
    if-lez v7, :cond_41

    add-int/lit8 v0, v7, 0x1

    invoke-virtual {v6, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v8, "\\|"

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    move v0, v1

    :goto_2f
    if-ge v0, v9, :cond_41

    aget-object v10, v8, v0

    invoke-static {v10}, Lcom/gen5w/launcher/render/RadioCard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v3, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 130
    :cond_41
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_15

    .line 134
    :cond_45
    sput-object v3, Lcom/gen5w/launcher/render/RadioCard;->names:Ljava/util/Map;

    .line 136
    :cond_47
    invoke-static {p0}, Lcom/gen5w/launcher/render/RadioCard;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->names:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 137
    if-nez v0, :cond_5b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v1, v12, :cond_5c

    .line 142
    :cond_5b
    :goto_5b
    return-object v0

    .line 138
    :cond_5c
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->names:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_66
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_91

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 139
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 140
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8a

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v12, :cond_66

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_66

    :cond_8a
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_5b

    .line 142
    :cond_91
    const/4 v0, 0x0

    goto :goto_5b
.end method

.method static make(Ljava/lang/Object;Ljava/lang/Object;Landroid/content/Context;)Landroid/view/View;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    .line 38
    const-string v0, "km_radio"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 40
    new-instance v0, Lcom/gen5w/launcher/render/RadioCard;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "accentColor"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-direct {v0, p2, v1}, Lcom/gen5w/launcher/render/RadioCard;-><init>(Landroid/content/Context;I)V

    .line 62
    :goto_29
    return-object v0

    .line 42
    :cond_2a
    const-string v0, "km_map"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    new-instance v0, Lcom/gen5w/launcher/render/MapCard;

    invoke-direct {v0, p2}, Lcom/gen5w/launcher/render/MapCard;-><init>(Landroid/content/Context;)V

    goto :goto_29

    .line 43
    :cond_38
    const-string v0, "km_hint"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 45
    new-instance v0, Lcom/gen5w/launcher/render/MusicSource$Hint;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "accentColor"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-direct {v0, p2, v1}, Lcom/gen5w/launcher/render/MusicSource$Hint;-><init>(Landroid/content/Context;I)V

    goto :goto_29

    .line 47
    :cond_62
    const-string v0, "km_hold"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :km_nohold

    new-instance v0, Lcom/gen5w/launcher/render/KmHold;

    invoke-direct {v0, p2}, Lcom/gen5w/launcher/render/KmHold;-><init>(Landroid/content/Context;)V

    goto/16 :goto_29

    :km_nohold
    const-string v0, "km_state"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_70

    new-instance v0, Lcom/gen5w/launcher/render/StatusLine;

    invoke-direct {v0, p2}, Lcom/gen5w/launcher/render/StatusLine;-><init>(Landroid/content/Context;)V

    goto :goto_29

    .line 48
    :cond_70
    const-string v0, "km_obd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    new-instance v0, Lcom/gen5w/launcher/render/ObdPage;

    invoke-direct {v0, p2}, Lcom/gen5w/launcher/render/ObdPage;-><init>(Landroid/content/Context;)V

    goto :goto_29

    .line 49
    :cond_7e
    const-string v0, "km_front"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ba

    .line 50
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 51
    new-instance v1, Lcom/gen5w/launcher/render/FrontPage;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "bitmapAsset"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "accentColor"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    invoke-direct {v1, p2, v0, v2}, Lcom/gen5w/launcher/render/FrontPage;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    move-object v0, v1

    goto/16 :goto_29

    .line 53
    :cond_ba
    const-string v0, "km_edge"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    new-instance v0, Lcom/gen5w/launcher/render/DockPull;

    invoke-direct {v0, p2}, Lcom/gen5w/launcher/render/DockPull;-><init>(Landroid/content/Context;)V

    goto/16 :goto_29

    .line 54
    :cond_c9
    const-string v0, "km_battery"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f4

    .line 55
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 56
    new-instance v0, Lcom/gen5w/launcher/render/BatteryBar;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "accentColor"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-direct {v0, p2, v1}, Lcom/gen5w/launcher/render/BatteryBar;-><init>(Landroid/content/Context;I)V

    goto/16 :goto_29

    .line 58
    :cond_f4
    const-string v0, "km_mute"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11f

    .line 59
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "style"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 60
    new-instance v0, Lcom/gen5w/launcher/render/RadioCard$Mute;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "accentColor"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    invoke-direct {v0, p2, v1}, Lcom/gen5w/launcher/render/RadioCard$Mute;-><init>(Landroid/content/Context;I)V

    goto/16 :goto_29

    .line 62
    :cond_11f
    const/4 v0, 0x0

    goto/16 :goto_29
.end method

.method private number(Landroid/graphics/Canvas;ZF)V
    .registers 16

    .prologue
    .line 314
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    const/high16 v1, 0x43480000    # 200.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_d1

    const/4 v0, 0x1

    move v8, v0

    .line 315
    :goto_a
    const/high16 v0, 0x432c0000    # 172.0f

    add-float v9, p3, v0

    const/high16 v10, 0x433e0000    # 190.0f

    .line 316
    iget-object v11, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const/high16 v1, 0x42c20000    # 97.0f

    sub-float v1, v9, v1

    const/high16 v2, 0x434f0000    # 207.0f

    sub-float v2, v10, v2

    const/high16 v3, 0x42c20000    # 97.0f

    add-float/2addr v3, v9

    const/high16 v4, 0x434f0000    # 207.0f

    add-float/2addr v4, v10

    .line 317
    if-eqz p2, :cond_d5

    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_fa

    :goto_2a
    const/4 v6, 0x3

    new-array v6, v6, [F

    fill-array-data v6, :array_104

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 316
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 319
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x42080000    # 34.0f

    const/high16 v2, 0x42080000    # 34.0f

    iget-object v3, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 320
    if-eqz v8, :cond_dd

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1f"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget v4, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 321
    :goto_59
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v2, 0x42fc0000    # 126.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 322
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 323
    const/high16 v2, 0x43960000    # 300.0f

    cmpl-float v2, v1, v2

    if-lez v2, :cond_76

    iget-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    const v3, 0x4713a800    # 37800.0f

    div-float v1, v3, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 324
    :cond_76
    iget-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_e9

    const v1, -0xe1dad3

    :goto_7d
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 325
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const v2, 0x3eb6c8b4    # 0.357f

    mul-float/2addr v1, v2

    add-float/2addr v1, v10

    iget-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 326
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 327
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_ed

    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->accent:I

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0x60

    if-le v0, v2, :cond_ed

    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->accent:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lcom/gen5w/launcher/render/DayTheme;->map(I)I

    move-result v0

    :goto_ad
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 328
    if-eqz v8, :cond_f0

    const-string v0, "FM"

    :goto_b4
    const/high16 v1, 0x42c80000    # 100.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 329
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    if-eqz p2, :cond_f3

    const v0, -0xb5a99e

    :goto_c2
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 330
    if-eqz v8, :cond_f7

    const-string v0, "MHz"

    :goto_c9
    const/high16 v1, 0x43970000    # 302.0f

    iget-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v9, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 331
    return-void

    .line 314
    :cond_d1
    const/4 v0, 0x0

    move v8, v0

    goto/16 :goto_a

    .line 317
    :cond_d5
    const/4 v5, 0x3

    new-array v5, v5, [I

    fill-array-data v5, :array_10e

    goto/16 :goto_2a

    .line 320
    :cond_dd
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_59

    .line 324
    :cond_e9
    const v1, -0x70504

    goto :goto_7d

    .line 327
    :cond_ed
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->accent:I

    goto :goto_ad

    .line 328
    :cond_f0
    const-string v0, "AM"

    goto :goto_b4

    .line 329
    :cond_f3
    const v0, -0x362e27

    goto :goto_c2

    .line 330
    :cond_f7
    const-string v0, "kHz"

    goto :goto_c9

    .line 317
    :array_fa
    .array-data 4
        -0x1
        -0x1c1611
        -0x2c241d
    .end array-data

    :array_104
    .array-data 4
        0x0
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_10e
    .array-data 4
        -0xc6bdb3
        -0xe5dfd8
        -0xeee9e4
    .end array-data
.end method

.method private own()Landroid/graphics/Bitmap;
    .registers 5

    .prologue
    const/4 v0, 0x0

    .line 265
    .line 267
    :try_start_1
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "packs/mq4/media/radio_none.png"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_e
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_e} :catch_19
    .catchall {:try_start_1 .. :try_end_e} :catchall_23

    move-result-object v1

    .line 268
    :try_start_f
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;
    :try_end_12
    .catch Ljava/lang/Throwable; {:try_start_f .. :try_end_12} :catch_34
    .catchall {:try_start_f .. :try_end_12} :catchall_30

    move-result-object v0

    .line 272
    if-eqz v1, :cond_18

    :try_start_15
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catch Ljava/lang/Throwable; {:try_start_15 .. :try_end_18} :catch_2c

    .line 270
    :cond_18
    :goto_18
    return-object v0

    .line 269
    :catch_19
    move-exception v1

    move-object v1, v0

    .line 272
    :goto_1b
    if-eqz v1, :cond_18

    :try_start_1d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catch Ljava/lang/Throwable; {:try_start_1d .. :try_end_20} :catch_21

    goto :goto_18

    :catch_21
    move-exception v1

    goto :goto_18

    :catchall_23
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_26
    if-eqz v3, :cond_2b

    :try_start_28
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Throwable; {:try_start_28 .. :try_end_2b} :catch_2e

    .line 273
    :cond_2b
    :goto_2b
    throw v2

    .line 272
    :catch_2c
    move-exception v1

    goto :goto_18

    :catch_2e
    move-exception v0

    goto :goto_2b

    :catchall_30
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_26

    .line 269
    :catch_34
    move-exception v2

    goto :goto_1b
.end method

.method private scale(Landroid/graphics/Canvas;Z)V
    .registers 20

    .prologue
    .line 334
    move-object/from16 v0, p0

    iget v1, v0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    move-object/from16 v0, p0

    iget v1, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    const/high16 v3, 0x43480000    # 200.0f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_e5

    const v1, 0x3cf5c28f    # 0.03f

    :goto_1a
    cmpl-float v1, v2, v1

    if-lez v1, :cond_e9

    .line 335
    move-object/from16 v0, p0

    iget v1, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    move-object/from16 v0, p0

    iget v3, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    sub-float/2addr v2, v3

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    move-object/from16 v0, p0

    iput v1, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    .line 336
    invoke-virtual/range {p0 .. p0}, Lcom/gen5w/launcher/render/RadioCard;->postInvalidateOnAnimation()V

    .line 338
    :goto_37
    move-object/from16 v0, p0

    iget v1, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    const/high16 v2, 0x43480000    # 200.0f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_f3

    const/4 v1, 0x1

    move v15, v1

    .line 339
    :goto_43
    if-eqz v15, :cond_f7

    const/high16 v1, 0x42af0000    # 87.5f

    move v14, v1

    :goto_48
    if-eqz v15, :cond_fc

    const/high16 v1, 0x42d80000    # 108.0f

    move v13, v1

    :goto_4d
    const/high16 v1, 0x43ff0000    # 510.0f

    sub-float v2, v13, v14

    div-float v16, v1, v2

    const v3, 0x43c68000    # 397.0f

    .line 340
    if-eqz p2, :cond_102

    const v1, 0x1e252d

    move v12, v1

    :goto_5c
    if-eqz p2, :cond_108

    const v1, 0xdc2626

    move v10, v1

    .line 341
    :goto_62
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 342
    if-eqz v15, :cond_10e

    const/16 v2, 0xaf

    :goto_6f
    if-eqz v15, :cond_112

    const/16 v1, 0xd8

    move v7, v1

    :goto_74
    move v11, v2

    .line 343
    :goto_75
    if-gt v11, v7, :cond_150

    .line 344
    if-eqz v15, :cond_117

    int-to-float v1, v11

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    move v9, v1

    :goto_7e
    const/high16 v1, 0x41400000    # 12.0f

    sub-float v2, v9, v14

    mul-float v2, v2, v16

    add-float/2addr v2, v1

    .line 345
    if-eqz v15, :cond_122

    rem-int/lit8 v1, v11, 0x4

    if-nez v1, :cond_11e

    const/4 v1, 0x1

    move v8, v1

    :goto_8d
    rem-int/lit8 v1, v11, 0x2

    if-nez v1, :cond_12e

    const/4 v1, 0x1

    .line 346
    :goto_92
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_131

    const/high16 v4, 0x40000000    # 2.0f

    :goto_9a
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 347
    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v8, :cond_136

    const/16 v4, 0xd7

    :goto_a5
    shl-int/lit8 v4, v4, 0x18

    or-int/2addr v4, v12

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 348
    if-eqz v8, :cond_140

    const/high16 v1, 0x41880000    # 17.0f

    :goto_af
    add-float v5, v3, v1

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 349
    if-eqz v8, :cond_e1

    if-eqz v15, :cond_14a

    rem-int/lit8 v1, v11, 0x8

    if-nez v1, :cond_e1

    .line 350
    :goto_c3
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    const/high16 v4, -0x5b000000

    or-int/2addr v4, v12

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 351
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x42140000    # 37.0f

    add-float/2addr v4, v3

    move-object/from16 v0, p0

    iget-object v5, v0, Lcom/gen5w/launcher/render/RadioCard;->txt:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 343
    :cond_e1
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_75

    .line 334
    :cond_e5
    const/high16 v1, 0x40000000    # 2.0f

    goto/16 :goto_1a

    .line 337
    :cond_e9
    move-object/from16 v0, p0

    iget v1, v0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    move-object/from16 v0, p0

    iput v1, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    goto/16 :goto_37

    .line 338
    :cond_f3
    const/4 v1, 0x0

    move v15, v1

    goto/16 :goto_43

    .line 339
    :cond_f7
    const/high16 v1, 0x43fa0000    # 500.0f

    move v14, v1

    goto/16 :goto_48

    :cond_fc
    const v1, 0x44ce4000    # 1650.0f

    move v13, v1

    goto/16 :goto_4d

    .line 340
    :cond_102
    const v1, 0xf8fafc

    move v12, v1

    goto/16 :goto_5c

    :cond_108
    const v1, 0xff5a4e

    move v10, v1

    goto/16 :goto_62

    .line 342
    :cond_10e
    const/16 v2, 0xa

    goto/16 :goto_6f

    :cond_112
    const/16 v1, 0x21

    move v7, v1

    goto/16 :goto_74

    .line 344
    :cond_117
    int-to-float v1, v11

    const/high16 v2, 0x42480000    # 50.0f

    mul-float/2addr v1, v2

    move v9, v1

    goto/16 :goto_7e

    .line 345
    :cond_11e
    const/4 v1, 0x0

    move v8, v1

    goto/16 :goto_8d

    :cond_122
    rem-int/lit8 v1, v11, 0x4

    if-nez v1, :cond_12a

    const/4 v1, 0x1

    move v8, v1

    goto/16 :goto_8d

    :cond_12a
    const/4 v1, 0x0

    move v8, v1

    goto/16 :goto_8d

    :cond_12e
    const/4 v1, 0x0

    goto/16 :goto_92

    .line 346
    :cond_131
    const v4, 0x3fa66666    # 1.3f

    goto/16 :goto_9a

    .line 347
    :cond_136
    if-eqz v1, :cond_13c

    const/16 v4, 0x6e

    goto/16 :goto_a5

    :cond_13c
    const/16 v4, 0x3e

    goto/16 :goto_a5

    .line 348
    :cond_140
    if-eqz v1, :cond_146

    const/high16 v1, 0x41300000    # 11.0f

    goto/16 :goto_af

    :cond_146
    const/high16 v1, 0x40c00000    # 6.0f

    goto/16 :goto_af

    .line 349
    :cond_14a
    rem-int/lit8 v1, v11, 0x8

    if-nez v1, :cond_e1

    goto/16 :goto_c3

    .line 354
    :cond_150
    const/high16 v1, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    iget v2, v0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    invoke-static {v13, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v2, v14

    mul-float v2, v2, v16

    add-float v5, v1, v2

    .line 355
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 356
    const/4 v1, 0x4

    :goto_16d
    const/4 v2, 0x1

    if-lt v1, v2, :cond_19f

    .line 357
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const v4, 0x40666666    # 3.6f

    int-to-float v6, v1

    const v7, 0x4059999a    # 3.4f

    mul-float/2addr v6, v7

    add-float/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 358
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v4, 0x18000000

    or-int/2addr v4, v10

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    const/high16 v2, 0x40400000    # 3.0f

    sub-float v6, v3, v2

    const/high16 v2, 0x41900000    # 18.0f

    add-float v8, v3, v2

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 356
    add-int/lit8 v1, v1, -0x1

    goto :goto_16d

    .line 361
    :cond_19f
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const v2, 0x40666666    # 3.6f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 362
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    or-int/2addr v2, v10

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 363
    const/high16 v1, 0x40600000    # 3.5f

    sub-float v6, v3, v1

    const/high16 v1, 0x41940000    # 18.5f

    add-float v8, v3, v1

    move-object/from16 v0, p0

    iget-object v9, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    move v7, v5

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 364
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 365
    return-void
.end method

.method private set(ZLjava/lang/String;FLjava/lang/String;)V
    .registers 13

    .prologue
    const/high16 v7, 0x43480000    # 200.0f

    const/4 v4, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 196
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard;->on:Z

    if-eq p1, v0, :cond_43

    .line 197
    iput-boolean p1, p0, Lcom/gen5w/launcher/render/RadioCard;->on:Z

    .line 198
    if-eqz p1, :cond_3c

    move v0, v1

    :goto_e
    invoke-virtual {p0, v0}, Lcom/gen5w/launcher/render/RadioCard;->setVisibility(I)V

    .line 199
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_3f

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    :goto_1f
    move v5, v1

    .line 200
    :goto_20
    if-eqz v0, :cond_43

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v5, v3, :cond_43

    .line 201
    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 202
    if-eq v6, p0, :cond_38

    instance-of v3, v6, Lcom/gen5w/launcher/render/MusicSource$Hint;

    if-nez v3, :cond_38

    if-eqz p1, :cond_41

    const/4 v3, 0x4

    :goto_35
    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    .line 200
    :cond_38
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_20

    .line 198
    :cond_3c
    const/16 v0, 0x8

    goto :goto_e

    :cond_3f
    move-object v0, v2

    .line 199
    goto :goto_1f

    :cond_41
    move v3, v1

    .line 202
    goto :goto_35

    .line 205
    :cond_43
    if-nez p1, :cond_46

    .line 232
    :cond_45
    :goto_45
    return-void

    .line 206
    :cond_46
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    cmpl-float v0, p3, v0

    if-eqz v0, :cond_80

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_5a

    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_80

    .line 207
    :cond_5a
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_76

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_76

    cmpg-float v0, p3, v7

    if-gez v0, :cond_a3

    move v0, v4

    :goto_6d
    iget v3, p0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    cmpg-float v3, v3, v7

    if-gez v3, :cond_a5

    move v3, v4

    :goto_74
    if-eq v0, v3, :cond_a7

    :cond_76
    move v0, v4

    .line 208
    :goto_77
    iput p3, p0, Lcom/gen5w/launcher/render/RadioCard;->frq:F

    .line 209
    if-eqz v0, :cond_7d

    iput p3, p0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    .line 210
    :cond_7d
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->invalidate()V

    .line 212
    :cond_80
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_a9

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_a9

    .line 213
    :goto_8c
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard;->digits:Z

    if-eq v4, v0, :cond_95

    .line 214
    iput-boolean v4, p0, Lcom/gen5w/launcher/render/RadioCard;->digits:Z

    .line 215
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->invalidate()V

    .line 217
    :cond_95
    if-eqz v4, :cond_ab

    .line 218
    const-string v0, ""

    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->shownKey:Ljava/lang/String;

    .line 219
    iput-object v2, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    .line 220
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_45

    :cond_a3
    move v0, v1

    .line 207
    goto :goto_6d

    :cond_a5
    move v3, v1

    goto :goto_74

    :cond_a7
    move v0, v1

    goto :goto_77

    :cond_a9
    move v4, v1

    .line 212
    goto :goto_8c

    .line 223
    :cond_ab
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 224
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->shownKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    .line 225
    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->shownKey:Ljava/lang/String;

    .line 226
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f4

    invoke-static {p4}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 227
    :goto_d6
    if-nez v0, :cond_e0

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/gen5w/launcher/render/RadioCard;->logo(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 228
    :cond_e0
    if-nez v0, :cond_e6

    invoke-direct {p0}, Lcom/gen5w/launcher/render/RadioCard;->own()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 229
    :cond_e6
    iput-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    .line 230
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    if-nez v0, :cond_f6

    :goto_ec
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 231
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->invalidate()V

    goto/16 :goto_45

    :cond_f4
    move-object v0, v2

    .line 226
    goto :goto_d6

    .line 230
    :cond_f6
    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v2, v0, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    goto :goto_ec
.end method

.method static tune(Ljava/lang/String;)F
    .registers 5

    .prologue
    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 153
    :try_start_2
    const-string v0, "[^0-9.]"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_d} :catch_38

    move-result v0

    .line 157
    const v2, 0x47947000    # 76000.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_3b

    const v2, 0x47d4e400    # 109000.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_3b

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    .line 160
    :cond_1f
    :goto_1f
    const/high16 v2, 0x42980000    # 76.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_2b

    const/high16 v2, 0x42da0000    # 109.0f

    cmpg-float v2, v0, v2

    if-lez v2, :cond_37

    :cond_2b
    const/high16 v2, 0x43fa0000    # 500.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_75

    const/high16 v2, 0x44e10000    # 1800.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_75

    :cond_37
    :goto_37
    return v0

    .line 154
    :catch_38
    move-exception v0

    move v0, v1

    .line 155
    goto :goto_37

    .line 158
    :cond_3b
    const v2, 0x45ed8000    # 7600.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_4d

    const v2, 0x462a5000    # 10900.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_4d

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    goto :goto_1f

    .line 159
    :cond_4d
    const/high16 v2, 0x443e0000    # 760.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_1f

    const v2, 0x44884000    # 1090.0f

    cmpg-float v2, v0, v2

    if-gtz v2, :cond_1f

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "AM"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1f

    const/high16 v2, 0x41100000    # 9.0f

    rem-float v2, v0, v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_1f

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    goto :goto_1f

    :cond_75
    move v0, v1

    .line 160
    goto :goto_37
.end method

.method static tuneText(F)Ljava/lang/String;
    .registers 6

    .prologue
    .line 164
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, ""

    .line 165
    :goto_8
    return-object v0

    :cond_9
    const/high16 v0, 0x43480000    # 200.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_22

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v1, "%.1fMHz"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "kHz"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method

.method static update(ZLjava/lang/String;FZLjava/lang/String;F)V
    .registers 10

    .prologue
    .line 170
    sput-object p4, Lcom/gen5w/launcher/render/Playing;->radioArt:Ljava/lang/String;

    .line 171
    sput p5, Lcom/gen5w/launcher/render/Playing;->radioArtFrq:F

    .line 172
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->MUTES:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/RadioCard$Mute;

    invoke-virtual {v0, p0, p3}, Lcom/gen5w/launcher/render/RadioCard$Mute;->set(ZZ)V

    goto :goto_e

    .line 173
    :cond_1e
    sget-object v0, Lcom/gen5w/launcher/render/RadioCard;->CARDS:Lcom/gen5w/launcher/render/Live;

    invoke-virtual {v0}, Lcom/gen5w/launcher/render/Live;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_28
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gen5w/launcher/render/RadioCard;

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_4d

    sub-float v1, p5, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v3, 0x3d4ccccd    # 0.05f

    cmpg-float v1, v1, v3

    if-gez v1, :cond_4d

    move-object v1, p4

    :goto_49
    invoke-direct {v0, p0, p1, p2, v1}, Lcom/gen5w/launcher/render/RadioCard;->set(ZLjava/lang/String;FLjava/lang/String;)V

    goto :goto_28

    :cond_4d
    const-string v1, ""

    goto :goto_49

    .line 174
    :cond_50
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .prologue
    const/high16 v13, 0x40000000    # 2.0f

    const/high16 v12, 0x3f400000    # 0.75f

    const/high16 v11, 0x43ac0000    # 344.0f

    const/high16 v10, 0x42080000    # 34.0f

    const v9, 0x400ccccd    # 2.2f

    .line 277
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getWidth()I

    move-result v0

    if-gtz v0, :cond_12

    .line 310
    :goto_11
    return-void

    .line 278
    :cond_12
    invoke-static {}, Lcom/gen5w/launcher/render/DayTheme;->isDay()Z

    move-result v2

    .line 279
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 280
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x44058000    # 534.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x43da0000    # 436.0f

    div-float/2addr v1, v3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 281
    const/high16 v3, 0x42be0000    # 95.0f

    .line 282
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 283
    const/4 v0, 0x1

    move v1, v0

    :goto_38
    const/16 v0, 0x8

    if-gt v1, v0, :cond_83

    .line 284
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const v4, 0x40266666    # 2.6f

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 285
    iget-object v4, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_7e

    mul-int/lit8 v0, v1, 0x3

    rsub-int/lit8 v0, v0, 0x1a

    :goto_4c
    shl-int/lit8 v0, v0, 0x18

    const/high16 v5, -0x1000000

    and-int/2addr v0, v5

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 286
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    int-to-float v4, v1

    mul-float/2addr v4, v9

    sub-float v4, v3, v4

    const/high16 v5, 0x41b80000    # 23.0f

    int-to-float v6, v1

    mul-float/2addr v6, v9

    sub-float/2addr v5, v6

    add-float v6, v3, v11

    int-to-float v7, v1

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    const v7, 0x43b78000    # 367.0f

    int-to-float v8, v1

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    .line 287
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    int-to-float v4, v1

    mul-float/2addr v4, v9

    add-float/2addr v4, v10

    int-to-float v5, v1

    mul-float/2addr v5, v9

    add-float/2addr v5, v10

    iget-object v6, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 283
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_38

    .line 285
    :cond_7e
    mul-int/lit8 v0, v1, 0x6

    rsub-int/lit8 v0, v0, 0x34

    goto :goto_4c

    .line 289
    :cond_83
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    const/high16 v1, 0x41900000    # 18.0f

    add-float v4, v3, v11

    const/high16 v5, 0x43b50000    # 362.0f

    invoke-virtual {v0, v3, v1, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 290
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_130

    .line 291
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 292
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v11, v1

    iget-object v4, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v11, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 293
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 294
    iget-object v4, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    sub-float v4, v11, v4

    div-float/2addr v4, v13

    add-float/2addr v3, v4

    const/high16 v4, 0x41900000    # 18.0f

    iget-object v5, p0, Lcom/gen5w/launcher/render/RadioCard;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v1, v5

    sub-float v1, v11, v1

    div-float/2addr v1, v13

    add-float/2addr v1, v4

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 295
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 296
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->pic:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 298
    :cond_dd
    :goto_dd
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard;->held:Z

    if-eqz v0, :cond_fd

    .line 299
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 300
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x33000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 301
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v10, v10, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 302
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 304
    :cond_fd
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    invoke-virtual {v0, v12, v12}, Landroid/graphics/RectF;->inset(FF)V

    .line 305
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 306
    iget-object v1, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    if-eqz v2, :cond_138

    const v0, 0x26203040

    :goto_110
    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 307
    iget-object v0, p0, Lcom/gen5w/launcher/render/RadioCard;->r:Landroid/graphics/RectF;

    const v1, 0x42053333    # 33.3f

    const v3, 0x42053333    # 33.3f

    iget-object v4, p0, Lcom/gen5w/launcher/render/RadioCard;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 308
    iget v0, p0, Lcom/gen5w/launcher/render/RadioCard;->needle:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_12b

    invoke-direct {p0, p1, v2}, Lcom/gen5w/launcher/render/RadioCard;->scale(Landroid/graphics/Canvas;Z)V

    .line 309
    :cond_12b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_11

    .line 297
    :cond_130
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard;->digits:Z

    if-eqz v0, :cond_dd

    invoke-direct {p0, p1, v2, v3}, Lcom/gen5w/launcher/render/RadioCard;->number(Landroid/graphics/Canvas;ZF)V

    goto :goto_dd

    .line 306
    :cond_138
    const v0, 0x24ffffff

    goto :goto_110
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 236
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v3, 0x44058000    # 534.0f

    div-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    div-float/2addr v3, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    div-float v0, v4, v0

    const/high16 v4, 0x42be0000    # 95.0f

    .line 237
    cmpl-float v5, v3, v4

    if-ltz v5, :cond_39

    const/high16 v5, 0x43ac0000    # 344.0f

    add-float/2addr v4, v5

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_39

    const/high16 v3, 0x41900000    # 18.0f

    cmpl-float v3, v0, v3

    if-ltz v3, :cond_39

    const/high16 v3, 0x43b50000    # 362.0f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_39

    move v0, v1

    .line 238
    :goto_30
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    .line 239
    if-nez v3, :cond_3b

    if-nez v0, :cond_3b

    .line 246
    :goto_38
    return v2

    :cond_39
    move v0, v2

    .line 237
    goto :goto_30

    .line 240
    :cond_3b
    if-eqz v0, :cond_47

    if-eqz v3, :cond_46

    iget-boolean v4, p0, Lcom/gen5w/launcher/render/RadioCard;->held:Z

    if-eqz v4, :cond_47

    const/4 v4, 0x2

    if-ne v3, v4, :cond_47

    :cond_46
    move v2, v1

    .line 241
    :cond_47
    if-ne v3, v1, :cond_56

    iget-boolean v3, p0, Lcom/gen5w/launcher/render/RadioCard;->held:Z

    if-eqz v3, :cond_56

    if-eqz v0, :cond_56

    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/render/MusicSource;->open(Landroid/content/Context;)V

    .line 242
    :cond_56
    iget-boolean v0, p0, Lcom/gen5w/launcher/render/RadioCard;->held:Z

    if-eq v2, v0, :cond_5f

    .line 243
    iput-boolean v2, p0, Lcom/gen5w/launcher/render/RadioCard;->held:Z

    .line 244
    invoke-virtual {p0}, Lcom/gen5w/launcher/render/RadioCard;->invalidate()V

    :cond_5f
    move v2, v1

    .line 246
    goto :goto_38
.end method
