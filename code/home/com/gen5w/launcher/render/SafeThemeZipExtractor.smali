.class public final Lcom/gen5w/launcher/render/SafeThemeZipExtractor;
.super Ljava/lang/Object;
.source "SafeThemeZipExtractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;,
        Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;
    }
.end annotation


# static fields
.field private static final ALLOWED_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ALLOWED_SUBDIRS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final BLOCKED_EXTENSIONS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MAX_ENTRY_COUNT:I = 0x9c4

.field public static final MAX_SINGLE_FILE_BYTES:J = 0x1900000L

.field private static final MAX_TEXT_ENTRY_BYTES:I = 0x800000

.field public static final MAX_TOTAL_UNCOMPRESSED_BYTES:J = 0x9600000L

.field private static final SIMPLE_DOCTYPE_PATTERN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 40

    .line 52
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "icons"

    const-string v2, "img"

    const-string v3, "media"

    const-string v4, "anim"

    const-string v5, "fonts"

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    .line 53
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->ALLOWED_SUBDIRS:Ljava/util/Set;

    .line 54
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ".svg"

    const-string v2, ".png"

    const-string v3, ".jpg"

    const-string v4, ".jpeg"

    const-string v5, ".webp"

    const-string v6, ".gif"

    const-string v7, ".ttf"

    const-string v8, ".otf"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->ALLOWED_EXTENSIONS:Ljava/util/Set;

    .line 56
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ".exe"

    const-string v2, ".dll"

    const-string v3, ".bat"

    const-string v4, ".cmd"

    const-string v5, ".ps1"

    const-string v6, ".psm1"

    const-string v7, ".sh"

    const-string v8, ".bash"

    const-string v9, ".zsh"

    const-string v10, ".apk"

    const-string v11, ".jar"

    const-string v12, ".dex"

    const-string v13, ".odex"

    const-string v14, ".so"

    const-string v15, ".sys"

    const-string v16, ".msi"

    const-string v17, ".vbs"

    const-string v18, ".vbe"

    const-string v19, ".js"

    const-string v20, ".mjs"

    const-string v21, ".cjs"

    const-string v22, ".ts"

    const-string v23, ".py"

    const-string v24, ".rb"

    const-string v25, ".pl"

    const-string v26, ".php"

    const-string v27, ".html"

    const-string v28, ".htm"

    const-string v29, ".hta"

    const-string v30, ".scr"

    const-string v31, ".com"

    const-string v32, ".pif"

    const-string v33, ".lnk"

    const-string v34, ".reg"

    const-string v35, ".zip"

    const-string v36, ".7z"

    const-string v37, ".rar"

    const-string v38, ".tar"

    const-string v39, ".gz"

    filled-new-array/range {v1 .. v39}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->BLOCKED_EXTENSIONS:Ljava/util/Set;

    const-string v0, "<!DOCTYPE\\b[^>\\[]*>"

    const/4 v1, 0x2

    .line 63
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->SIMPLE_DOCTYPE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_26

    .line 754
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_26

    .line 755
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 756
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 758
    array-length v2, v1

    :goto_17
    if-ge v0, v2, :cond_21

    aget-object v3, v1, v0

    invoke-static {v3}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 761
    :cond_21
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_26
    :goto_26
    return v0
.end method

.method public static extractSafely(Ljava/io/File;Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-eqz v1, :cond_319

    .line 189
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_e

    goto/16 :goto_319

    :cond_e
    if-nez v2, :cond_18

    .line 193
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Destination directory is required."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 196
    :cond_18
    invoke-static/range {p0 .. p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->rejectSymlinksFromCentralDirectory(Ljava/io/File;)V

    .line 198
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_44

    .line 199
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_44

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_44

    .line 200
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot create packs directory: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 202
    :cond_44
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".staging_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 203
    invoke-static {v4}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z

    .line 204
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-nez v5, :cond_85

    .line 205
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create staging directory: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 208
    :cond_85
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    .line 209
    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_a2

    .line 210
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 216
    :cond_a2
    :try_start_a2
    new-instance v9, Ljava/util/zip/ZipFile;

    invoke-direct {v9, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_a7
    .catchall {:try_start_a2 .. :try_end_a7} :catchall_309

    const-wide/16 v10, 0x0

    .line 221
    :try_start_a9
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    .line 223
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v13

    move-wide v6, v10

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    .line 224
    :goto_b6
    invoke-interface {v13}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v16

    if-eqz v16, :cond_264

    .line 225
    invoke-interface {v13}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Ljava/util/zip/ZipEntry;

    .line 226
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 227
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v16

    if-nez v16, :cond_25a

    move-object/from16 v18, v13

    const-string v13, "/"

    invoke-virtual {v15, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_257

    invoke-static {v15}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->shouldIgnoreOsJunk(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_e4

    goto/16 :goto_257

    :cond_e4
    add-int/lit8 v14, v14, 0x1

    const/16 v13, 0x9c4

    if-le v14, v13, :cond_f2

    .line 232
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Archive exceeds max 2500 file entries."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 234
    :cond_f2
    invoke-static {v15}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isUnsafePath(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_10f

    .line 235
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Blocked unsafe archive path: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 237
    :cond_10f
    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_132

    .line 238
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Duplicate archive entry: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_132
    const-string v13, "layout.json"

    .line 241
    invoke-virtual {v13, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_13f

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v19, v12

    goto :goto_16b

    .line 243
    :cond_13f
    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v12

    const-string v12, "/layout.json"

    invoke-virtual {v13, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_16b

    .line 244
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Archive contains multiple themes ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "); only one theme is allowed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 247
    :cond_16b
    :goto_16b
    invoke-static {v15}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validatePathAllowed(Ljava/lang/String;)V

    .line 249
    new-instance v12, Ljava/io/File;

    const/16 v13, 0x2f

    move/from16 v20, v10

    sget-char v10, Ljava/io/File;->separatorChar:C

    invoke-virtual {v15, v13, v10}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v12, v4, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v12}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    .line 251
    invoke-virtual {v10, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_19e

    .line 252
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Blocked path traversal outside staging dir: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 254
    :cond_19e
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v10

    if-eqz v10, :cond_1c7

    .line 255
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v13

    if-nez v13, :cond_1c7

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-result v10

    if-nez v10, :cond_1c7

    .line 256
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot create subdirectory for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 259
    :cond_1c7
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v21

    const-wide/32 v23, 0x1900000

    cmp-long v10, v21, v23

    if-lez v10, :cond_1e9

    .line 261
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " exceeds 25 MB per-file safety cap."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 265
    :cond_1e9
    invoke-static {v15}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isTextVerifiedEntry(Ljava/lang/String;)Z

    move-result v10

    const-wide/32 v21, 0x9600000

    if-eqz v10, :cond_233

    .line 266
    invoke-virtual {v9, v8}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v8

    const/high16 v10, 0x800000

    invoke-static {v8, v10}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object v8

    .line 267
    array-length v10, v8

    move/from16 v25, v14

    int-to-long v13, v10

    add-long v23, v6, v13

    cmp-long v6, v23, v21

    if-lez v6, :cond_20e

    .line 270
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Archive exceeds 150 MB uncompressed safety limit."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 272
    :cond_20e
    invoke-static {v15, v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validateTextOrSvgEntry(Ljava/lang/String;[B)V

    const-string v6, "layout.json"

    .line 273
    invoke-virtual {v6, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_220

    .line 274
    new-instance v11, Ljava/lang/String;

    const-string v6, "UTF-8"

    invoke-direct {v11, v8, v6}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 276
    :cond_220
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_225
    .catchall {:try_start_a9 .. :try_end_225} :catchall_306

    .line 278
    :try_start_225
    invoke-virtual {v6, v8}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_228
    .catchall {:try_start_225 .. :try_end_228} :catchall_22e

    .line 280
    :try_start_228
    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    move-wide/from16 v6, v23

    goto :goto_24d

    :catchall_22e
    move-exception v0

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    .line 281
    throw v0

    :cond_233
    move/from16 v25, v14

    .line 283
    invoke-virtual {v9, v8}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8, v15, v12, v6, v7}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->streamAndVerifyBinaryEntry(Ljava/io/InputStream;Ljava/lang/String;Ljava/io/File;J)J

    move-result-wide v12

    const/4 v8, 0x0

    add-long v14, v6, v12

    cmp-long v6, v14, v21

    if-lez v6, :cond_24c

    .line 286
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Archive exceeds 150 MB uncompressed safety limit."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_24c
    move-wide v6, v14

    :goto_24d
    move-object/from16 v13, v18

    move-object/from16 v12, v19

    move/from16 v10, v20

    move/from16 v14, v25

    goto/16 :goto_b6

    :cond_257
    :goto_257
    move-object/from16 v19, v12

    goto :goto_25e

    :cond_25a
    move-object/from16 v19, v12

    move-object/from16 v18, v13

    :goto_25e
    move-object/from16 v13, v18

    move-object/from16 v12, v19

    goto/16 :goto_b6

    :cond_264
    const/4 v5, 0x1

    if-ne v10, v5, :cond_2fe

    if-nez v11, :cond_26b

    goto/16 :goto_2fe

    .line 294
    :cond_26b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "zip:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v1, v8}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object v1

    .line 296
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_28b
    .catchall {:try_start_228 .. :try_end_28b} :catchall_306

    .line 300
    :try_start_28b
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2be

    .line 301
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ".backup_"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v3, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 302
    invoke-static {v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z

    .line 303
    invoke-virtual {v2, v8}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_2bf

    .line 304
    invoke-static/range {p1 .. p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z

    :cond_2be
    const/4 v8, 0x0

    .line 308
    :cond_2bf
    invoke-virtual {v4, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_2e7

    if-eqz v8, :cond_2d0

    .line 309
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2d0

    .line 310
    invoke-virtual {v8, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 312
    :cond_2d0
    new-instance v1, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed promoting validated theme into "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2e7
    if-eqz v8, :cond_2f2

    .line 314
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2f2

    .line 315
    invoke-static {v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z
    :try_end_2f2
    .catchall {:try_start_28b .. :try_end_2f2} :catchall_309

    .line 318
    :cond_2f2
    :try_start_2f2
    new-instance v2, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;

    invoke-direct {v2, v1, v14, v6, v7}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ExtractResult;-><init>(Lcom/gen5w/launcher/model/ThemePack;IJ)V
    :try_end_2f7
    .catchall {:try_start_2f2 .. :try_end_2f7} :catchall_2f8

    return-object v2

    :catchall_2f8
    move-exception v0

    move-object v1, v0

    const/4 v9, 0x0

    const/16 v17, 0x1

    goto :goto_30e

    .line 292
    :cond_2fe
    :goto_2fe
    :try_start_2fe
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Archive must contain exactly one root layout.json."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_306
    .catchall {:try_start_2fe .. :try_end_306} :catchall_306

    :catchall_306
    move-exception v0

    move-object v1, v0

    goto :goto_30c

    :catchall_309
    move-exception v0

    move-object v1, v0

    const/4 v9, 0x0

    :goto_30c
    const/16 v17, 0x0

    :goto_30e
    if-eqz v9, :cond_313

    .line 321
    :try_start_310
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_313
    .catch Ljava/io/IOException; {:try_start_310 .. :try_end_313} :catch_313

    :catch_313
    :cond_313
    if-nez v17, :cond_318

    .line 324
    invoke-static {v4}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->deleteTree(Ljava/io/File;)Z

    .line 326
    :cond_318
    throw v1

    .line 190
    :cond_319
    :goto_319
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Archive file does not exist."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static hasAsciiPrefix([BLjava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_21

    .line 746
    array-length v1, p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_b

    goto :goto_21

    :cond_b
    const/4 v1, 0x0

    .line 747
    :goto_c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1f

    .line 748
    aget-byte v2, p0, v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    if-eq v2, v3, :cond_1c

    return v0

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_1f
    const/4 p0, 0x1

    return p0

    :cond_21
    :goto_21
    return v0
.end method

.method private static hasBlockedBinarySignature([B)Z
    .registers 4

    const/4 v0, 0x2

    .line 722
    new-array v1, v0, [I

    fill-array-data v1, :array_3e

    invoke-static {p0, v1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result v1

    if-nez v1, :cond_3c

    const/4 v1, 0x4

    new-array v2, v1, [I

    fill-array-data v2, :array_46

    .line 723
    invoke-static {p0, v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result v2

    if-nez v2, :cond_3c

    new-array v0, v0, [I

    fill-array-data v0, :array_52

    .line 724
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result v0

    if-nez v0, :cond_3c

    new-array v0, v1, [I

    fill-array-data v0, :array_5a

    .line 725
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result v0

    if-nez v0, :cond_3c

    new-array v0, v1, [I

    fill-array-data v0, :array_66

    .line 726
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result p0

    if-eqz p0, :cond_3a

    goto :goto_3c

    :cond_3a
    const/4 p0, 0x0

    goto :goto_3d

    :cond_3c
    :goto_3c
    const/4 p0, 0x1

    :goto_3d
    return p0

    :array_3e
    .array-data 4
        0x4d
        0x5a
    .end array-data

    :array_46
    .array-data 4
        0x7f
        0x45
        0x4c
        0x46
    .end array-data

    :array_52
    .array-data 4
        0x23
        0x21
    .end array-data

    :array_5a
    .array-data 4
        0x50
        0x4b
        0x3
        0x4
    .end array-data

    :array_66
    .array-data 4
        0xca
        0xfe
        0xba
        0xbe
    .end array-data
.end method

.method private static hasJpegMagic([B)Z
    .registers 2

    const/4 v0, 0x3

    .line 734
    new-array v0, v0, [I

    fill-array-data v0, :array_c

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result p0

    return p0

    nop

    :array_c
    .array-data 4
        0xff
        0xd8
        0xff
    .end array-data
.end method

.method private static hasPngMagic([B)Z
    .registers 2

    const/16 v0, 0x8

    .line 730
    new-array v0, v0, [I

    fill-array-data v0, :array_c

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result p0

    return p0

    :array_c
    .array-data 4
        0x89
        0x50
        0x4e
        0x47
        0xd
        0xa
        0x1a
        0xa
    .end array-data
.end method

.method private static varargs hasSignature([B[I)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_1a

    .line 738
    array-length v1, p0

    array-length v2, p1

    if-ge v1, v2, :cond_8

    goto :goto_1a

    :cond_8
    const/4 v1, 0x0

    .line 739
    :goto_9
    array-length v2, p1

    if-ge v1, v2, :cond_18

    .line 740
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    aget v3, p1, v1

    if-eq v2, v3, :cond_15

    return v0

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_18
    const/4 p0, 0x1

    return p0

    :cond_1a
    :goto_1a
    return v0
.end method

.method public static inspectSummary(Ljava/io/File;)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;
    .registers 2

    const/4 v0, 0x1

    .line 93
    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSummary(Ljava/io/File;Z)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;

    move-result-object p0

    return-object p0
.end method

.method public static inspectSummary(Ljava/io/File;Z)Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;
    .registers 14

    .line 97
    new-instance v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;

    invoke-direct {v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;-><init>()V

    if-eqz p0, :cond_225

    .line 98
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_225

    .line 102
    :cond_f
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->name:Ljava/lang/String;

    const/4 v1, 0x0

    .line 105
    :try_start_16
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->rejectSymlinksFromCentralDirectory(Ljava/io/File;)V

    .line 106
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1e
    .catch Ljava/lang/Throwable; {:try_start_16 .. :try_end_1e} :catch_203
    .catchall {:try_start_16 .. :try_end_1e} :catchall_200

    .line 112
    :try_start_1e
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    const/4 v4, 0x0

    move-object v6, v1

    move-object v7, v6

    const/4 v5, 0x0

    .line 113
    :cond_26
    :goto_26
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v8

    if-eqz v8, :cond_d4

    .line 114
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/zip/ZipEntry;

    .line 115
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 116
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v10

    if-nez v10, :cond_26

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_26

    invoke-static {v9}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->shouldIgnoreOsJunk(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4f

    goto :goto_26

    :cond_4f
    add-int/lit8 v5, v5, 0x1

    const/16 v10, 0x9c4

    if-le v5, v10, :cond_5f

    const-string p0, "Exceeds max 2500 files"

    .line 121
    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;
    :try_end_59
    .catch Ljava/lang/Throwable; {:try_start_1e .. :try_end_59} :catch_1fd
    .catchall {:try_start_1e .. :try_end_59} :catchall_1fb

    if-eqz v2, :cond_5e

    .line 182
    :try_start_5b
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_5e} :catch_5e

    :catch_5e
    :cond_5e
    return-object v0

    .line 124
    :cond_5f
    :try_start_5f
    invoke-static {v9}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isUnsafePath(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7e

    .line 125
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Unsafe path: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;
    :try_end_78
    .catch Ljava/lang/Throwable; {:try_start_5f .. :try_end_78} :catch_1fd
    .catchall {:try_start_5f .. :try_end_78} :catchall_1fb

    if-eqz v2, :cond_7d

    .line 182
    :try_start_7a
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_7a .. :try_end_7d} :catch_7d

    :catch_7d
    :cond_7d
    return-object v0

    :cond_7e
    :try_start_7e
    const-string v10, "layout.json"

    .line 128
    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8a

    add-int/lit8 v4, v4, 0x1

    move-object v1, v8

    goto :goto_26

    .line 131
    :cond_8a
    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "/layout.json"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_b6

    .line 132
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Contains multiple/nested themes ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;
    :try_end_b0
    .catch Ljava/lang/Throwable; {:try_start_7e .. :try_end_b0} :catch_1fd
    .catchall {:try_start_7e .. :try_end_b0} :catchall_1fb

    if-eqz v2, :cond_b5

    .line 182
    :try_start_b2
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b5
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_b5} :catch_b5

    :catch_b5
    :cond_b5
    return-object v0

    :cond_b6
    :try_start_b6
    const-string v10, "manifest.json"

    .line 134
    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_c1

    move-object v6, v8

    goto/16 :goto_26

    :cond_c1
    const-string v10, "thumbnail.png"

    .line 136
    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_d1

    const-string v10, "thumbnail.jpg"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_26

    :cond_d1
    move-object v7, v8

    goto/16 :goto_26

    :cond_d4
    const/4 v3, 0x1

    if-ne v4, v3, :cond_1f1

    if-nez v1, :cond_db

    goto/16 :goto_1f1

    .line 144
    :cond_db
    invoke-virtual {v2, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    const/high16 v4, 0x800000

    invoke-static {v1, v4}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object v1

    .line 145
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "zip:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    invoke-static {v4, p0, v1}, Lcom/gen5w/launcher/model/ThemePack;->fromJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/gen5w/launcher/model/ThemePack;

    move-result-object p0

    .line 146
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->id:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    .line 147
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->name:Ljava/lang/String;

    .line 148
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->author:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->author:Ljava/lang/String;

    .line 149
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->version:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->version:Ljava/lang/String;

    .line 150
    iget-object v1, p0, Lcom/gen5w/launcher/model/ThemePack;->description:Ljava/lang/String;

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->description:Ljava/lang/String;

    .line 151
    iget p0, p0, Lcom/gen5w/launcher/model/ThemePack;->formatVersion:I

    iput p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->formatVersion:I
    :try_end_11f
    .catch Ljava/lang/Throwable; {:try_start_b6 .. :try_end_11f} :catch_1fd
    .catchall {:try_start_b6 .. :try_end_11f} :catchall_1fb

    if-eqz v6, :cond_1cf

    .line 155
    :try_start_121
    invoke-virtual {v2, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    const/high16 v1, 0x100000

    invoke-static {p0, v1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object p0

    .line 156
    new-instance v1, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, p0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "theme"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1cf

    const-string v1, "id"

    const-string v4, ""

    .line 158
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_155

    const-string v1, "id"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->id:Ljava/lang/String;

    :cond_155
    const-string v1, "name"

    const-string v4, ""

    .line 159
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16b

    const-string v1, "name"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->name:Ljava/lang/String;

    :cond_16b
    const-string v1, "author"

    const-string v4, ""

    .line 160
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_181

    const-string v1, "author"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->author:Ljava/lang/String;

    :cond_181
    const-string v1, "version"

    const-string v4, ""

    .line 161
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_197

    const-string v1, "version"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->version:Ljava/lang/String;

    :cond_197
    const-string v1, "category"

    const-string v4, ""

    .line 162
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1ad

    const-string v1, "category"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->category:Ljava/lang/String;

    :cond_1ad
    const-string v1, "description"

    const-string v4, ""

    .line 163
    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1c3

    const-string v1, "description"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->description:Ljava/lang/String;

    :cond_1c3
    const-string v1, "revision"

    .line 164
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->revision:I
    :try_end_1cf
    .catch Ljava/lang/Throwable; {:try_start_121 .. :try_end_1cf} :catch_1cf
    .catchall {:try_start_121 .. :try_end_1cf} :catchall_1fb

    :catch_1cf
    :cond_1cf
    if-eqz p1, :cond_1eb

    if-eqz v7, :cond_1eb

    .line 171
    :try_start_1d3
    invoke-virtual {v2, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    const/high16 p1, 0x400000

    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object p0

    .line 172
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasPngMagic([B)Z

    move-result p1

    if-nez p1, :cond_1e9

    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasJpegMagic([B)Z

    move-result p1

    if-eqz p1, :cond_1eb

    .line 173
    :cond_1e9
    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->thumbnailBytes:[B
    :try_end_1eb
    .catch Ljava/lang/Throwable; {:try_start_1d3 .. :try_end_1eb} :catch_1eb
    .catchall {:try_start_1d3 .. :try_end_1eb} :catchall_1fb

    :catch_1eb
    :cond_1eb
    if-eqz v2, :cond_21e

    .line 182
    :try_start_1ed
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1f0
    .catch Ljava/io/IOException; {:try_start_1ed .. :try_end_1f0} :catch_21e

    goto :goto_21e

    :cond_1f1
    :goto_1f1
    :try_start_1f1
    const-string p0, "Missing root layout.json"

    .line 141
    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;
    :try_end_1f5
    .catch Ljava/lang/Throwable; {:try_start_1f1 .. :try_end_1f5} :catch_1fd
    .catchall {:try_start_1f1 .. :try_end_1f5} :catchall_1fb

    if-eqz v2, :cond_1fa

    .line 182
    :try_start_1f7
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1fa
    .catch Ljava/io/IOException; {:try_start_1f7 .. :try_end_1fa} :catch_1fa

    :catch_1fa
    :cond_1fa
    return-object v0

    :catchall_1fb
    move-exception p0

    goto :goto_21f

    :catch_1fd
    move-exception p0

    move-object v1, v2

    goto :goto_204

    :catchall_200
    move-exception p0

    move-object v2, v1

    goto :goto_21f

    :catch_203
    move-exception p0

    .line 179
    :goto_204
    :try_start_204
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_213

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    goto :goto_217

    :cond_213
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_217
    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;
    :try_end_219
    .catchall {:try_start_204 .. :try_end_219} :catchall_200

    if-eqz v1, :cond_21e

    .line 182
    :try_start_21b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_21e
    .catch Ljava/io/IOException; {:try_start_21b .. :try_end_21e} :catch_21e

    :catch_21e
    :cond_21e
    :goto_21e
    return-object v0

    :goto_21f
    if-eqz v2, :cond_224

    :try_start_221
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_224
    .catch Ljava/io/IOException; {:try_start_221 .. :try_end_224} :catch_224

    .line 184
    :catch_224
    :cond_224
    throw p0

    :cond_225
    :goto_225
    const-string p0, "ZIP file not found"

    .line 99
    iput-object p0, v0, Lcom/gen5w/launcher/render/SafeThemeZipExtractor$ZipSummary;->error:Ljava/lang/String;

    return-object v0
.end method

.method private static inspectSvgElementRecursive(Ljava/lang/String;Lorg/w3c/dom/Element;)V
    .registers 8

    .line 465
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_b
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v0

    :goto_f
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "script"

    .line 466
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    const-string v1, "foreignobject"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    const-string v1, "iframe"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    const-string v1, "object"

    .line 467
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    const-string v1, "embed"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto/16 :goto_f3

    .line 470
    :cond_3f
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_45
    if-eqz v0, :cond_d6

    .line 471
    invoke-interface {v0}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v3

    if-ge v2, v3, :cond_d6

    .line 472
    invoke-interface {v0, v2}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    .line 473
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5c

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v4

    goto :goto_60

    :cond_5c
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v4

    :goto_60
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "on"

    .line 474
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_88

    .line 475
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG contains event handler attribute "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 477
    :cond_88
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_91

    const-string v3, ""

    goto :goto_9b

    :cond_91
    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_9b
    const-string v5, "javascript:"

    .line 478
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_b7

    const-string v5, "vbscript:"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_b7

    const-string v5, "data:text/html"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b4

    goto :goto_b7

    :cond_b4
    add-int/lit8 v2, v2, 0x1

    goto :goto_45

    .line 479
    :cond_b7
    :goto_b7
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG attribute "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " contains unsafe URI"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 482
    :cond_d6
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p1

    :goto_da
    if-eqz p1, :cond_f2

    .line 483
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    if-ge v1, v0, :cond_f2

    .line 484
    invoke-interface {p1, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    .line 485
    instance-of v2, v0, Lorg/w3c/dom/Element;

    if-eqz v2, :cond_ef

    .line 486
    check-cast v0, Lorg/w3c/dom/Element;

    invoke-static {p0, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSvgElementRecursive(Ljava/lang/String;Lorg/w3c/dom/Element;)V

    :cond_ef
    add-int/lit8 v1, v1, 0x1

    goto :goto_da

    :cond_f2
    return-void

    .line 468
    :cond_f3
    :goto_f3
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG contains disallowed <"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "> element"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static isAllowedAnimFramesJson(Ljava/lang/String;)Z
    .registers 5

    const-string v0, "/"

    .line 533
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 534
    array-length v0, p0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-lt v0, v3, :cond_23

    const-string v0, "anim"

    aget-object v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "frames.json"

    array-length v3, p0

    sub-int/2addr v3, v1

    aget-object p0, p0, v3

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    return v1
.end method

.method private static isTextVerifiedEntry(Ljava/lang/String;)Z
    .registers 2

    .line 330
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "layout.json"

    .line 331
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "manifest.json"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 332
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isAllowedAnimFramesJson(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, ".svg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_25

    goto :goto_27

    :cond_25
    const/4 p0, 0x0

    goto :goto_28

    :cond_27
    :goto_27
    const/4 p0, 0x1

    :goto_28
    return p0
.end method

.method private static isUnsafePath(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_27

    .line 538
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_27

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_27

    const-string v1, ".."

    .line 539
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_27

    const/16 v1, 0x3a

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_27

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_28

    :cond_27
    const/4 v0, 0x1

    :cond_28
    return v0
.end method

.method private static normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_11

    :cond_5
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 543
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_11
    return-object p0
.end method

.method private static readEntryBounded(Ljava/io/InputStream;I)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 704
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 705
    new-array v1, v1, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 708
    :goto_b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_34

    add-int/2addr v3, v4

    if-le v3, p1, :cond_30

    .line 711
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Entry exceeds size cap ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 713
    :cond_30
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b

    .line 715
    :cond_34
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_3c

    .line 717
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1

    :catchall_3c
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 718
    throw p1
.end method

.method public static readZipThumbnailBytes(Ljava/io/File;I)[B
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_7f

    .line 555
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_b

    goto/16 :goto_7f

    .line 560
    :cond_b
    :try_start_b
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_b .. :try_end_10} :catch_7a
    .catchall {:try_start_b .. :try_end_10} :catchall_72

    :try_start_10
    const-string p0, "thumbnail.png"

    .line 561
    invoke-virtual {v1, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    if-nez p0, :cond_1e

    const-string p0, "thumbnail.jpg"

    .line 563
    invoke-virtual {v1, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    :cond_1e
    if-nez p0, :cond_49

    .line 566
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 567
    :cond_24
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 568
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 569
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "thumbnail.png"

    .line 570
    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_48

    const-string v5, "thumbnail.jpg"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_24

    :cond_48
    move-object p0, v3

    :cond_49
    if-eqz p0, :cond_6a

    .line 577
    invoke-virtual {v1, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    if-lez p1, :cond_52

    goto :goto_54

    :cond_52
    const/high16 p1, 0x400000

    :goto_54
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object p0

    .line 578
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasPngMagic([B)Z

    move-result p1

    if-nez p1, :cond_64

    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasJpegMagic([B)Z

    move-result p1
    :try_end_62
    .catch Ljava/lang/Throwable; {:try_start_10 .. :try_end_62} :catch_7b
    .catchall {:try_start_10 .. :try_end_62} :catchall_70

    if-eqz p1, :cond_6a

    :cond_64
    if-eqz v1, :cond_69

    .line 585
    :try_start_66
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_69} :catch_69

    :catch_69
    :cond_69
    return-object p0

    :cond_6a
    if-eqz v1, :cond_7e

    :goto_6c
    :try_start_6c
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_7e

    goto :goto_7e

    :catchall_70
    move-exception p0

    goto :goto_74

    :catchall_72
    move-exception p0

    move-object v1, v0

    :goto_74
    if-eqz v1, :cond_79

    :try_start_76
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_79} :catch_79

    .line 587
    :catch_79
    :cond_79
    throw p0

    :catch_7a
    move-object v1, v0

    :catch_7b
    if-eqz v1, :cond_7e

    goto :goto_6c

    :catch_7e
    :cond_7e
    :goto_7e
    return-object v0

    :cond_7f
    :goto_7f
    return-object v0
.end method

.method private static rejectSymlinksFromCentralDirectory(Ljava/io/File;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 631
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 633
    :try_start_9
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x16

    cmp-long v6, v2, v4

    if-gez v6, :cond_1b

    .line 635
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Invalid or truncated ZIP archive."

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1b
    const-wide/32 v4, 0x10015

    .line 637
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    int-to-long v5, v4

    sub-long v7, v2, v5

    .line 639
    invoke-virtual {v1, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 640
    new-array v4, v4, [B

    .line 641
    invoke-virtual {v1, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 644
    array-length v5, v4

    add-int/lit8 v5, v5, -0x16

    :goto_31
    const/16 v6, 0x4b

    const/16 v7, 0x50

    if-ltz v5, :cond_5f

    .line 645
    aget-byte v8, v4, v5

    if-ne v8, v7, :cond_5c

    add-int/lit8 v8, v5, 0x1

    aget-byte v8, v4, v8

    if-ne v8, v6, :cond_5c

    add-int/lit8 v8, v5, 0x2

    aget-byte v8, v4, v8

    const/4 v9, 0x5

    if-ne v8, v9, :cond_5c

    add-int/lit8 v8, v5, 0x3

    aget-byte v8, v4, v8

    const/4 v9, 0x6

    if-ne v8, v9, :cond_5c

    add-int/lit8 v8, v5, 0x14

    .line 646
    invoke-static {v4, v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u16le([BI)I

    move-result v8

    add-int/lit8 v9, v5, 0x16

    add-int/2addr v9, v8

    .line 647
    array-length v8, v4

    if-ne v9, v8, :cond_5c

    goto :goto_60

    :cond_5c
    add-int/lit8 v5, v5, -0x1

    goto :goto_31

    :cond_5f
    const/4 v5, -0x1

    :goto_60
    if-gez v5, :cond_6a

    .line 654
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Invalid ZIP archive: missing central directory footer."

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_6a
    add-int/lit8 v8, v5, 0xa

    .line 656
    invoke-static {v4, v8}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u16le([BI)I

    move-result v8

    add-int/lit8 v9, v5, 0xc

    .line 657
    invoke-static {v4, v9}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u32le([BI)J

    move-result-wide v9

    const/16 v11, 0x10

    add-int/2addr v5, v11

    .line 658
    invoke-static {v4, v5}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u32le([BI)J

    move-result-wide v4

    const-wide v12, 0xffffffffL

    cmp-long v14, v4, v12

    if-eqz v14, :cond_135

    cmp-long v14, v9, v12

    if-eqz v14, :cond_135

    const v12, 0xffff

    if-ne v8, v12, :cond_91

    goto/16 :goto_135

    :cond_91
    const-wide/32 v12, 0x2000000

    cmp-long v14, v9, v12

    if-gtz v14, :cond_12d

    add-long v12, v4, v9

    cmp-long v14, v12, v2

    if-lez v14, :cond_a0

    goto/16 :goto_12d

    :cond_a0
    long-to-int v2, v9

    .line 665
    new-array v2, v2, [B

    .line 666
    invoke-virtual {v1, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 667
    invoke-virtual {v1, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_ac
    if-ge v4, v8, :cond_129

    add-int/lit8 v9, v5, 0x2e

    .line 670
    array-length v10, v2

    if-gt v9, v10, :cond_129

    .line 671
    aget-byte v10, v2, v5

    if-ne v10, v7, :cond_121

    add-int/lit8 v10, v5, 0x1

    aget-byte v10, v2, v10

    if-ne v10, v6, :cond_121

    add-int/lit8 v10, v5, 0x2

    aget-byte v10, v2, v10

    const/4 v12, 0x1

    if-ne v10, v12, :cond_121

    add-int/lit8 v10, v5, 0x3

    aget-byte v10, v2, v10

    const/4 v12, 0x2

    if-eq v10, v12, :cond_cc

    goto :goto_121

    :cond_cc
    add-int/lit8 v10, v5, 0x1c

    .line 674
    invoke-static {v2, v10}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u16le([BI)I

    move-result v10

    add-int/lit8 v12, v5, 0x1e

    .line 675
    invoke-static {v2, v12}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u16le([BI)I

    move-result v12

    add-int/lit8 v13, v5, 0x20

    .line 676
    invoke-static {v2, v13}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u16le([BI)I

    move-result v13

    add-int/lit8 v14, v5, 0x26

    .line 677
    invoke-static {v2, v14}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->u32le([BI)J

    move-result-wide v14

    ushr-long/2addr v14, v11

    const-wide/32 v16, 0xf000

    and-long v18, v14, v16

    const-wide/32 v14, 0xa000

    cmp-long v16, v18, v14

    if-nez v16, :cond_119

    .line 680
    array-length v4, v2

    sub-int/2addr v4, v9

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 681
    new-instance v4, Ljava/lang/String;

    const-string v5, "UTF-8"

    invoke-direct {v4, v2, v9, v3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 682
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Archive contains blocked symbolic link: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_119
    add-int/lit8 v10, v10, 0x2e

    add-int/2addr v10, v12

    add-int/2addr v10, v13

    add-int/2addr v5, v10

    add-int/lit8 v4, v4, 0x1

    goto :goto_ac

    .line 672
    :cond_121
    :goto_121
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Corrupted ZIP central directory entry header."

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_129
    .catchall {:try_start_9 .. :try_end_129} :catchall_13d

    .line 687
    :cond_129
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-void

    .line 663
    :cond_12d
    :goto_12d
    :try_start_12d
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "Corrupted ZIP central directory bounds."

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 660
    :cond_135
    :goto_135
    new-instance v2, Ljava/lang/SecurityException;

    const-string v3, "ZIP64 archives are not supported for theme bundles."

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_13d
    .catchall {:try_start_12d .. :try_end_13d} :catchall_13d

    :catchall_13d
    move-exception v0

    move-object v2, v0

    .line 687
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 688
    throw v2
.end method

.method private static setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V
    .registers 3

    .line 493
    :try_start_0
    invoke-virtual {p0, p1, p2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method private static shouldIgnoreOsJunk(Ljava/lang/String;)Z
    .registers 4

    .line 547
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    .line 548
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    if-ltz v0, :cond_15

    add-int/2addr v0, v1

    .line 549
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_15
    move-object v0, p0

    :goto_16
    const-string v2, "__macosx/"

    .line 550
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_38

    const-string p0, ".ds_store"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    const-string p0, "thumbs.db"

    .line 551
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    const-string p0, "desktop.ini"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    goto :goto_38

    :cond_37
    const/4 v1, 0x0

    :cond_38
    :goto_38
    return v1
.end method

.method public static shouldSkipJunkFile(Ljava/lang/String;)Z
    .registers 1

    .line 627
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->shouldIgnoreOsJunk(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static streamAndVerifyBinaryEntry(Ljava/io/InputStream;Ljava/lang/String;Ljava/io/File;J)J
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p1

    const/16 v2, 0x10

    .line 356
    new-array v2, v2, [B

    const v3, 0x8000

    .line 358
    new-array v3, v3, [B

    .line 360
    new-instance v4, Ljava/io/FileOutputStream;

    move-object/from16 v5, p2

    invoke-direct {v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move-object/from16 v8, p0

    move-wide v10, v5

    const/4 v9, 0x0

    .line 363
    :goto_19
    :try_start_19
    invoke-virtual {v8, v3}, Ljava/io/InputStream;->read([B)I

    move-result v12

    if-lez v12, :cond_64

    .line 364
    array-length v13, v2

    if-ge v9, v13, :cond_2c

    .line 365
    array-length v13, v2

    sub-int/2addr v13, v9

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 366
    invoke-static {v3, v7, v2, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v13

    :cond_2c
    int-to-long v13, v12

    add-long v15, v10, v13

    const-wide/32 v10, 0x1900000

    cmp-long v13, v15, v10

    if-lez v13, :cond_4d

    .line 371
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " exceeds 25 MB per-file safety cap."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_4d
    const/4 v10, 0x0

    add-long v13, p3, v15

    const-wide/32 v17, 0x9600000

    cmp-long v19, v13, v17

    if-lez v19, :cond_5f

    .line 374
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Archive exceeds 150 MB uncompressed safety limit."

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 376
    :cond_5f
    invoke-virtual {v4, v3, v7, v12}, Ljava/io/FileOutputStream;->write([BII)V

    move-wide v10, v15

    goto :goto_19

    .line 378
    :cond_64
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_67
    .catchall {:try_start_19 .. :try_end_67} :catchall_b0

    .line 380
    :try_start_67
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->close()V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_6a} :catch_6a

    .line 381
    :catch_6a
    :try_start_6a
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_6d
    .catch Ljava/io/IOException; {:try_start_6a .. :try_end_6d} :catch_6d

    :catch_6d
    cmp-long v3, v10, v5

    if-nez v3, :cond_88

    .line 385
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is empty."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 387
    :cond_88
    array-length v3, v2

    if-ge v9, v3, :cond_8f

    invoke-static {v2, v9}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    .line 388
    :cond_8f
    invoke-static {v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasBlockedBinarySignature([B)Z

    move-result v3

    if-eqz v3, :cond_ac

    .line 389
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " contains blocked executable/archive signature."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 391
    :cond_ac
    invoke-static {v1, v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->verifyExpectedFileMagic(Ljava/lang/String;[B)V

    return-wide v10

    :catchall_b0
    move-exception v0

    move-object v1, v0

    .line 380
    :try_start_b2
    invoke-virtual/range {p0 .. p0}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catch Ljava/io/IOException; {:try_start_b2 .. :try_end_b5} :catch_b5

    .line 381
    :catch_b5
    :try_start_b5
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_b8
    .catch Ljava/io/IOException; {:try_start_b5 .. :try_end_b8} :catch_b8

    .line 382
    :catch_b8
    throw v1
.end method

.method private static u16le([BI)I
    .registers 3

    .line 692
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32le([BI)J
    .registers 10

    .line 696
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long v4, v0, v2

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    int-to-long v0, v0

    and-long v6, v0, v2

    const/16 v0, 0x8

    shl-long v0, v6, v0

    or-long v6, v4, v0

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    int-to-long v0, v0

    and-long v4, v0, v2

    const/16 v0, 0x10

    shl-long v0, v4, v0

    or-long v4, v6, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long v0, p0, v2

    const/16 p0, 0x18

    shl-long p0, v0, p0

    or-long v0, v4, p0

    return-wide v0
.end method

.method public static validateFolderFileAllowed(Ljava/lang/String;Ljava/io/InputStream;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 592
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->normalizeEntryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 593
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isUnsafePath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 594
    new-instance p1, Ljava/lang/SecurityException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Blocked unsafe path: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 596
    :cond_21
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validatePathAllowed(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gtz v2, :cond_41

    .line 598
    new-instance p1, Ljava/lang/SecurityException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is empty."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_41
    const-wide/32 v0, 0x1900000

    cmp-long v2, p2, v0

    if-lez v2, :cond_5f

    .line 601
    new-instance p1, Ljava/lang/SecurityException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " exceeds 25 MB per-file safety cap."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 603
    :cond_5f
    invoke-static {p0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isTextVerifiedEntry(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_6f

    const/high16 p2, 0x800000

    .line 604
    invoke-static {p1, p2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->readEntryBounded(Ljava/io/InputStream;I)[B

    move-result-object p1

    .line 605
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validateTextOrSvgEntry(Ljava/lang/String;[B)V

    goto :goto_ac

    :cond_6f
    const/16 p2, 0x10

    .line 607
    new-array p2, p2, [B

    const/4 p3, 0x0

    .line 610
    :goto_74
    :try_start_74
    array-length v0, p2

    if-ge p3, v0, :cond_82

    .line 611
    array-length v0, p2

    sub-int/2addr v0, p3

    invoke-virtual {p1, p2, p3, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_7d
    .catchall {:try_start_74 .. :try_end_7d} :catchall_ad

    if-gtz v0, :cond_80

    goto :goto_82

    :cond_80
    add-int/2addr p3, v0

    goto :goto_74

    .line 616
    :cond_82
    :goto_82
    :try_start_82
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_85
    .catch Ljava/io/IOException; {:try_start_82 .. :try_end_85} :catch_85

    .line 618
    :catch_85
    array-length p1, p2

    if-ge p3, p1, :cond_8c

    invoke-static {p2, p3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p2

    .line 619
    :cond_8c
    invoke-static {p2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasBlockedBinarySignature([B)Z

    move-result p1

    if-eqz p1, :cond_a9

    .line 620
    new-instance p1, Ljava/lang/SecurityException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " contains blocked executable/archive signature."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 622
    :cond_a9
    invoke-static {p0, p2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->verifyExpectedFileMagic(Ljava/lang/String;[B)V

    :goto_ac
    return-void

    :catchall_ad
    move-exception p0

    .line 616
    :try_start_ae
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b1} :catch_b1

    .line 617
    :catch_b1
    throw p0
.end method

.method private static validatePathAllowed(Ljava/lang/String;)V
    .registers 6

    .line 499
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "layout.json"

    .line 500
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13c

    const-string v1, "manifest.json"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13c

    const-string v1, "thumbnail.png"

    .line 501
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13c

    const-string v1, "thumbnail.jpg"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    goto/16 :goto_13c

    :cond_28
    const/16 v1, 0x2f

    .line 504
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_120

    .line 505
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_3a

    goto/16 :goto_120

    :cond_3a
    const/4 v2, 0x0

    .line 508
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 509
    sget-object v4, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->ALLOWED_SUBDIRS:Ljava/util/Set;

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    .line 510
    new-instance p0, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Folder \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/\' is not in whitelist (icons, img, media, anim, fonts)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 512
    :cond_69
    invoke-static {v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->isAllowedAnimFramesJson(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_70

    return-void

    :cond_70
    const/16 v4, 0x2e

    .line 515
    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-ltz v4, :cond_7d

    .line 516
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_7f

    :cond_7d
    const-string v0, ""

    .line 517
    :goto_7f
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9c

    .line 518
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "File without extension not allowed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 520
    :cond_9c
    sget-object v4, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->BLOCKED_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_101

    sget-object v4, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->ALLOWED_EXTENSIONS:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ad

    goto :goto_101

    :cond_ad
    const-string v4, ".ttf"

    .line 523
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bd

    const-string v4, ".otf"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_be

    :cond_bd
    const/4 v2, 0x1

    :cond_be
    const-string v0, "fonts"

    .line 524
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_df

    if-nez v2, :cond_df

    .line 525
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Only .ttf/.otf files allowed in fonts/: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_df
    const-string v0, "fonts"

    .line 527
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_100

    if-eqz v2, :cond_100

    .line 528
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Font files must be inside fonts/: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_100
    return-void

    .line 521
    :cond_101
    :goto_101
    new-instance v1, Ljava/lang/SecurityException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Disallowed file type \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\' in "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 506
    :cond_120
    :goto_120
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Disallowed root file \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\'"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13c
    :goto_13c
    return-void
.end method

.method static validateSvgSafety(Ljava/lang/String;[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 422
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 423
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "javascript:"

    .line 424
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_117

    const-string v1, "vbscript:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto/16 :goto_117

    :cond_1f
    const-string v1, "<!entity"

    .line 427
    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3e

    .line 428
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG contains disallowed <!ENTITY declaration"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 430
    :cond_3e
    sget-object p1, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->SIMPLE_DOCTYPE_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {p1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 431
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "<!doctype"

    .line 432
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6f

    .line 433
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG contains disallowed internal DTD subset"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6f
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 437
    :goto_71
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_8d

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const v3, 0xfeff

    if-eq v2, v3, :cond_8a

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_8d

    :cond_8a
    add-int/lit8 v1, v1, 0x1

    goto :goto_71

    .line 440
    :cond_8d
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 442
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v1

    const/4 v2, 0x1

    .line 443
    invoke-virtual {v1, v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    .line 444
    invoke-virtual {v1, v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->setExpandEntityReferences(Z)V

    const-string v3, "http://javax.xml.XMLConstants/feature/secure-processing"

    .line 445
    invoke-static {v1, v3, v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V

    const-string v3, "http://apache.org/xml/features/disallow-doctype-decl"

    .line 446
    invoke-static {v1, v3, v2}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V

    const-string v2, "http://xml.org/sax/features/external-general-entities"

    .line 447
    invoke-static {v1, v2, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V

    const-string v2, "http://xml.org/sax/features/external-parameter-entities"

    .line 448
    invoke-static {v1, v2, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V

    const-string v2, "http://apache.org/xml/features/nonvalidating/load-external-dtd"

    .line 449
    invoke-static {v1, v2, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->setFeatureQuietly(Ljavax/xml/parsers/DocumentBuilderFactory;Ljava/lang/String;Z)V

    .line 451
    invoke-virtual {v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    .line 452
    new-instance v1, Ljava/io/ByteArrayInputStream;

    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object p1

    .line 453
    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    if-nez p1, :cond_e5

    .line 455
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": empty SVG document"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 457
    :cond_e5
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f0

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getLocalName()Ljava/lang/String;

    move-result-object v0

    goto :goto_f4

    :cond_f0
    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v0

    :goto_f4
    const-string v1, "svg"

    .line 458
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_113

    .line 459
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG root element must be <svg>"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 461
    :cond_113
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->inspectSvgElementRecursive(Ljava/lang/String;Lorg/w3c/dom/Element;)V

    return-void

    .line 425
    :cond_117
    :goto_117
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": SVG contains disallowed script URI scheme"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static validateTextOrSvgEntry(Ljava/lang/String;[B)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 336
    array-length v0, p1

    if-nez v0, :cond_1a

    .line 337
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " is empty."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 339
    :cond_1a
    invoke-static {p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasBlockedBinarySignature([B)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 340
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " has blocked binary header."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 342
    :cond_37
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".svg"

    .line 343
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 344
    invoke-static {p0, p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->validateSvgSafety(Ljava/lang/String;[B)V

    return-void

    .line 347
    :cond_49
    new-instance p0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 348
    new-instance p1, Lorg/json/JSONTokener;

    invoke-direct {p1, p0}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p0

    const-string p1, "layout.json"

    .line 349
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6d

    instance-of p0, p0, Lorg/json/JSONObject;

    if-nez p0, :cond_6d

    .line 350
    new-instance p0, Ljava/lang/SecurityException;

    const-string p1, "layout.json must be a JSON object."

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6d
    return-void
.end method

.method private static verifyExpectedFileMagic(Ljava/lang/String;[B)V
    .registers 4

    .line 396
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".png"

    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 398
    invoke-static {p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasPngMagic([B)Z

    move-result p1

    if-nez p1, :cond_126

    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": invalid PNG header"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    const-string v1, ".jpg"

    .line 399
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_109

    const-string v1, ".jpeg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3d

    goto/16 :goto_109

    :cond_3d
    const-string v1, ".gif"

    .line 401
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6c

    const-string v0, "GIF87a"

    .line 402
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_126

    const-string v0, "GIF89a"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_126

    .line 403
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": invalid GIF header"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    const-string v1, ".webp"

    .line 405
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b8

    .line 406
    array-length v0, p1

    const/16 v1, 0xc

    if-lt v0, v1, :cond_a1

    const-string v0, "RIFF"

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a1

    const/16 v0, 0x8

    aget-byte v0, p1, v0

    const/16 v1, 0x57

    if-ne v0, v1, :cond_a1

    const/16 v0, 0x9

    aget-byte v0, p1, v0

    const/16 v1, 0x45

    if-ne v0, v1, :cond_a1

    const/16 v0, 0xa

    aget-byte v0, p1, v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_a1

    const/16 v0, 0xb

    aget-byte p1, p1, v0

    const/16 v0, 0x50

    if-eq p1, v0, :cond_126

    .line 408
    :cond_a1
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": invalid WebP header"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b8
    const-string v1, ".ttf"

    .line 410
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c8

    const-string v1, ".otf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_126

    :cond_c8
    const/4 v0, 0x4

    .line 411
    new-array v0, v0, [I

    fill-array-data v0, :array_128

    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasSignature([B[I)Z

    move-result v0

    if-nez v0, :cond_ef

    const-string v0, "OTTO"

    .line 412
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ef

    const-string v0, "true"

    .line 413
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_ef

    const-string v0, "typ1"

    .line 414
    invoke-static {p1, v0}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasAsciiPrefix([BLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_ed

    goto :goto_ef

    :cond_ed
    const/4 p1, 0x0

    goto :goto_f0

    :cond_ef
    :goto_ef
    const/4 p1, 0x1

    :goto_f0
    if-nez p1, :cond_126

    .line 416
    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": invalid font header"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 400
    :cond_109
    :goto_109
    invoke-static {p1}, Lcom/gen5w/launcher/render/SafeThemeZipExtractor;->hasJpegMagic([B)Z

    move-result p1

    if-nez p1, :cond_126

    new-instance p1, Ljava/lang/SecurityException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": invalid JPEG header"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_126
    return-void

    nop

    :array_128
    .array-data 4
        0x0
        0x1
        0x0
        0x0
    .end array-data
.end method
