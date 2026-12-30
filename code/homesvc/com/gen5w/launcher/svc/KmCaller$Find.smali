.class final Lcom/gen5w/launcher/svc/KmCaller$Find;
.super Ljava/lang/Object;
.source "KmCaller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gen5w/launcher/svc/KmCaller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Find"
.end annotation


# static fields
.field private static final NAME:Ljava/util/regex/Pattern;

.field private static final NUMBER:Ljava/util/regex/Pattern;


# instance fields
.field best:Ljava/lang/String;

.field private final from:Ljava/lang/String;

.field sure:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .prologue
    .line 164
    const-string v0, "callerList\\.getName\\(activeUUid\\)\\s*:\\s?(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmCaller$Find;->NAME:Ljava/util/regex/Pattern;

    .line 165
    const-string v0, "analyze PhoneNumber : (.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/svc/KmCaller$Find;->NUMBER:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    .prologue
    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->from:Ljava/lang/String;

    .line 172
    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .prologue
    .line 201
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 202
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_30

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/16 v3, 0x3c

    if-ge v1, v3, :cond_30

    .line 203
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 204
    invoke-static {v1}, Ljava/lang/Character;->getType(C)I

    move-result v3

    .line 205
    const/16 v4, 0xf

    if-eq v3, v4, :cond_28

    const/16 v4, 0x10

    if-eq v3, v4, :cond_28

    const/16 v3, 0x7c

    if-ne v1, v3, :cond_2a

    :cond_28
    const/16 v1, 0x20

    :cond_2a
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 202
    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 207
    :cond_30
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 208
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const-string v0, ""

    :cond_42
    return-object v0
.end method


# virtual methods
.method end()Ljava/lang/String;
    .registers 2

    .prologue
    .line 175
    iget-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->sure:Z

    if-eqz v0, :cond_7

    const-string v0, "name found"

    :goto_6
    return-object v0

    :cond_7
    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->best:Ljava/lang/String;

    if-eqz v0, :cond_e

    const-string v0, "number only"

    goto :goto_6

    :cond_e
    const-string v0, "nothing"

    goto :goto_6
.end method

.method line(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 180
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v4, 0x13

    if-lt v0, v4, :cond_22

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x2d

    if-ne v0, v4, :cond_22

    const/16 v0, 0x12

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->from:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_24

    :cond_22
    move-object v0, v3

    .line 197
    :goto_23
    return-object v0

    .line 183
    :cond_24
    sget-object v0, Lcom/gen5w/launcher/svc/KmCaller$Find;->NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 184
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    .line 185
    if-nez v5, :cond_42

    .line 186
    sget-object v0, Lcom/gen5w/launcher/svc/KmCaller$Find;->NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 187
    iget-object v4, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->best:Ljava/lang/String;

    if-nez v4, :cond_40

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-nez v4, :cond_42

    :cond_40
    move-object v0, v3

    .line 188
    goto :goto_23

    .line 191
    :cond_42
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/gen5w/launcher/svc/KmCaller$Find;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 192
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_58

    iget-object v0, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->best:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    :cond_58
    move-object v0, v3

    .line 193
    goto :goto_23

    .line 195
    :cond_5a
    if-eqz v5, :cond_6b

    const-string v0, "[+0-9 ()\\-]+"

    invoke-virtual {v4, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6b

    move v0, v1

    :goto_65
    iput-boolean v0, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->sure:Z

    .line 196
    iput-object v4, p0, Lcom/gen5w/launcher/svc/KmCaller$Find;->best:Ljava/lang/String;

    move-object v0, v4

    .line 197
    goto :goto_23

    :cond_6b
    move v0, v2

    .line 195
    goto :goto_65
.end method
