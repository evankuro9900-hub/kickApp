.class public Lorg/mozilla/geckoview/CrashHandler;
.super Ljava/lang/Object;
.source "CrashHandler.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static final DEFAULT_SERVER_URL:Ljava/lang/String; = "https://crash-reports.mozilla.com/submit?id=%1$s&version=%2$s&buildid=%3$s"

.field private static final LOGTAG:Ljava/lang/String; = "GeckoCrashHandler"

.field private static final MAIN_THREAD:Ljava/lang/Thread;


# instance fields
.field private final mAppContext:Landroid/content/Context;

.field private mCrashing:Z

.field private final mHandlerService:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandlerThread:Ljava/lang/Thread;

.field private mUnregistered:Z

.field private final systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    sput-object v0, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 116
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    .line 117
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    .line 118
    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 119
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 120
    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 121
    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 104
    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 105
    return-void
.end method

.method public constructor <init>(Ljava/lang/Thread;Landroid/content/Context;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    .line 145
    iput-object p1, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    .line 146
    iput-object p3, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 147
    invoke-virtual {p1}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p2

    iput-object p2, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 148
    invoke-virtual {p1, p0}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 149
    return-void
.end method

.method public constructor <init>(Ljava/lang/Thread;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Thread;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Service;",
            ">;)V"
        }
    .end annotation

    .line 130
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lorg/mozilla/geckoview/CrashHandler;-><init>(Ljava/lang/Thread;Landroid/content/Context;Ljava/lang/Class;)V

    .line 131
    return-void
.end method

.method public static createDefaultCrashHandler(Landroid/content/Context;)Lorg/mozilla/geckoview/CrashHandler;
    .locals 2

    .line 587
    new-instance v0, Lorg/mozilla/geckoview/CrashHandler$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/CrashHandler$1;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    return-object v0
.end method

.method private static getCrashTime()J
    .locals 4

    .line 202
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 2

    .line 85
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 86
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 87
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 88
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 89
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getJavaPackageName()Ljava/lang/String;
    .locals 1

    .line 215
    const-class v0, Lorg/mozilla/geckoview/CrashHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getProcessName()Ljava/lang/String;
    .locals 6

    .line 221
    :try_start_0
    new-instance v0, Ljava/io/FileReader;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 222
    const/16 v1, 0x40

    new-array v2, v1, [C
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 224
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/io/FileReader;->read([C)I

    move-result v3

    if-lez v3, :cond_1

    .line 226
    filled-new-array {v2}, [[C

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 227
    new-instance v5, Ljava/lang/String;

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-direct {v5, v2, v4, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 230
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 227
    return-object v1

    .line 230
    :cond_1
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 231
    nop

    .line 233
    goto :goto_1

    .line 230
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 231
    throw v1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 232
    :catch_0
    move-exception v0

    .line 235
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 2

    .line 68
    nop

    .line 69
    move-object v0, p0

    :goto_0
    if-eqz p0, :cond_0

    .line 70
    nop

    .line 69
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    move-object v1, v0

    move-object v0, p0

    move-object p0, v1

    goto :goto_0

    .line 73
    :cond_0
    return-object v0
.end method

.method private static getStartupTime()J
    .locals 4

    .line 207
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/self/cmdline"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    .line 208
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    .line 209
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getCrashTime()J

    move-result-wide v0

    return-wide v0

    .line 211
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    return-wide v0
.end method

.method private static launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 386
    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    const-string v6, "--es"

    const-string v7, "remoteType"

    const-string v8, "processType"

    const-string v9, "processVisibility"

    const-string v10, "extrasPath"

    const-string v11, "minidumpPath"

    const-string v12, "Error launching crash reporter"

    const-string v13, "org.mozilla.gecko.ACTION_CRASHED"

    const-string v15, "GeckoCrashHandler"

    const/16 v16, 0x1

    if-eqz v0, :cond_1

    .line 387
    :try_start_0
    new-instance v6, Landroid/content/Intent;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2

    const/16 v17, 0x0

    const/4 v14, 0x0

    move-object/from16 v18, v12

    move-object/from16 v12, p0

    :try_start_1
    invoke-direct {v6, v13, v14, v0, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    .line 389
    invoke-virtual {v6, v11, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 390
    invoke-virtual {v6, v10, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 391
    invoke-virtual {v6, v9, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 392
    invoke-virtual {v6, v8, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 393
    if-eqz v5, :cond_0

    .line 394
    invoke-virtual {v6, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 396
    :cond_0
    invoke-virtual {v0, v6}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 397
    return v16

    .line 435
    :catch_0
    move-exception v0

    move-object/from16 v18, v12

    const/16 v17, 0x0

    goto/16 :goto_1

    .line 431
    :catch_1
    move-exception v0

    move-object/from16 v18, v12

    const/16 v17, 0x0

    goto/16 :goto_2

    .line 400
    :cond_1
    move-object/from16 v18, v12

    const/16 v17, 0x0

    move-object/from16 v12, p0

    new-instance v0, Ljava/util/ArrayList;

    const/16 v14, 0x14

    new-array v14, v14, [Ljava/lang/String;

    const-string v19, "/system/bin/am"

    aput-object v19, v14, v17

    const-string/jumbo v19, "start-foreground-service"

    aput-object v19, v14, v16

    const-string v19, "--user"

    const/16 v20, 0x2

    aput-object v19, v14, v20

    const-string v19, "-3"

    const/16 v20, 0x3

    aput-object v19, v14, v20

    const-string v19, "-a"

    const/16 v20, 0x4

    aput-object v19, v14, v20

    const/16 v19, 0x5

    aput-object v13, v14, v19

    const-string v13, "-n"

    const/16 v19, 0x6

    aput-object v13, v14, v19

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v1, p2

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v13, 0x2f

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 410
    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v12, 0x7

    aput-object v1, v14, v12

    const/16 v1, 0x8

    aput-object v6, v14, v1

    const/16 v1, 0x9

    aput-object v11, v14, v1

    const/16 v1, 0xa

    aput-object p3, v14, v1

    const/16 v1, 0xb

    aput-object v6, v14, v1

    const/16 v1, 0xc

    aput-object v10, v14, v1

    const/16 v1, 0xd

    aput-object v2, v14, v1

    const/16 v1, 0xe

    aput-object v6, v14, v1

    const/16 v1, 0xf

    aput-object v9, v14, v1

    const/16 v1, 0x10

    aput-object v3, v14, v1

    const/16 v1, 0x11

    aput-object v6, v14, v1

    const/16 v1, 0x12

    aput-object v8, v14, v1

    const/16 v1, 0x13

    aput-object v4, v14, v1

    .line 402
    invoke-static {v14}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 423
    if-eqz v5, :cond_2

    .line 424
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 425
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    :cond_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    move/from16 v2, v17

    new-array v3, v2, [Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 430
    invoke-virtual {v1, v0}, Ljava/lang/ProcessBuilder;->command(Ljava/util/List;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    .line 446
    goto :goto_0

    .line 443
    :catch_2
    move-exception v0

    .line 444
    const-string v1, "Interrupted while waiting to launch crash reporter"

    invoke-static {v15, v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 447
    :goto_0
    return v16

    .line 435
    :catch_3
    move-exception v0

    .line 436
    :goto_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_3

    instance-of v1, v0, Landroid/app/ForegroundServiceStartNotAllowedException;

    if-eqz v1, :cond_3

    .line 438
    move-object/from16 v1, v18

    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 439
    const/16 v17, 0x0

    return v17

    .line 441
    :cond_3
    throw v0

    .line 431
    :catch_4
    move-exception v0

    :goto_2
    move-object/from16 v1, v18

    .line 432
    invoke-static {v15, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 433
    const/16 v17, 0x0

    return v17
.end method

.method static launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Lorg/mozilla/gecko/util/GeckoBundle;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")Z"
        }
    .end annotation

    .line 453
    nop

    .line 456
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 457
    const-string v0, "minidumpPath"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 458
    const-string v0, "extrasPath"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 459
    const-string v0, "processVisibility"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 460
    const-string v0, "processType"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 461
    const-string v0, "remoteType"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 453
    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static logException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 5

    .line 180
    const-string v0, "GeckoCrashHandler"

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ">>> REPORTING UNCAUGHT EXCEPTION FROM THREAD "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 183
    invoke-virtual {p0}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 185
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 180
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 189
    sget-object p1, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    if-eq p1, p0, :cond_0

    .line 190
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Main thread ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ") stack:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    sget-object p0, Lorg/mozilla/geckoview/CrashHandler;->MAIN_THREAD:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p0, v1

    .line 192
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "    "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 191
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 198
    :cond_0
    goto :goto_1

    .line 195
    :catchall_0
    move-exception p0

    .line 199
    :goto_1
    return-void
.end method

.method private static normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 327
    if-nez p0, :cond_0

    .line 328
    const-string p0, ""

    return-object p0

    .line 330
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static terminateProcess()V
    .locals 1

    .line 95
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 96
    return-void
.end method


# virtual methods
.method public getAppContext()Landroid/content/Context;
    .locals 1

    .line 267
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mAppContext:Landroid/content/Context;

    return-object v0
.end method

.method public getAppPackageName()Ljava/lang/String;
    .locals 1

    .line 245
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v0

    .line 247
    if-eqz v0, :cond_0

    .line 248
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 252
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getProcessName()Ljava/lang/String;

    move-result-object v0

    .line 253
    if-eqz v0, :cond_1

    .line 254
    return-object v0

    .line 258
    :cond_1
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getJavaPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCrashDump(Ljava/lang/Thread;Ljava/lang/Throwable;)[B
    .locals 0

    .line 321
    const/4 p1, 0x0

    new-array p1, p1, [B

    return-object p1
.end method

.method public getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;
    .locals 6

    .line 280
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object p1

    .line 281
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 282
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v1

    .line 284
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->CrashTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getCrashTime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 285
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->StartupTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getStartupTime()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 286
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_ProcessName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->getProcessName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->Android_PackageName:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getAppNotes()Ljava/lang/String;

    move-result-object v2

    .line 290
    if-eqz v2, :cond_0

    .line 291
    sget-object v3, Lorg/mozilla/geckoview/CrashReport$Annotation;->Notes:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v3}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    :cond_0
    if-eqz p1, :cond_1

    .line 295
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 297
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 298
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 300
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->InstallTime:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 301
    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p1, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 300
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    goto :goto_0

    .line 302
    :catch_0
    move-exception p1

    .line 303
    const-string v1, "GeckoCrashHandler"

    const-string v2, "Error getting package info"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    :cond_1
    :goto_0
    sget-object p1, Lorg/mozilla/geckoview/CrashReport$Annotation;->JavaStackTrace:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lorg/mozilla/geckoview/CrashHandler;->getExceptionStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    return-object v0
.end method

.method public getServerUrl(Landroid/os/Bundle;)Ljava/lang/String;
    .locals 3

    .line 342
    sget-object v0, Lorg/mozilla/geckoview/CrashReport$Annotation;->ProductID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 344
    invoke-virtual {v0}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->Version:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 345
    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lorg/mozilla/geckoview/CrashReport$Annotation;->BuildID:Lorg/mozilla/geckoview/CrashReport$Annotation;

    .line 346
    invoke-virtual {v2}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/mozilla/geckoview/CrashHandler;->normalizeUrlString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 342
    const-string v0, "https://crash-reports.mozilla.com/submit?id=%1$s&version=%2$s&buildid=%3$s"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public launchCrashReporter(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    .line 359
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 360
    const-string p1, "GeckoCrashHandler"

    const-string p2, "No crash handler service defined, unable to report crash"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    const/4 p1, 0x0

    return p1

    .line 364
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerService:Ljava/lang/Class;

    .line 366
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v1

    .line 367
    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v2

    .line 364
    const-string v5, "MAIN"

    const-string v6, "main"

    const/4 v7, 0x0

    move-object v3, p1

    move-object v4, p2

    invoke-static/range {v0 .. v7}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/Class;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z
    .locals 7

    .line 474
    const-string v0, "GeckoCrashHandler"

    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppContext()Landroid/content/Context;

    move-result-object v1

    .line 475
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 479
    if-eqz v1, :cond_0

    .line 480
    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    goto :goto_0

    .line 482
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/data/data/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lorg/mozilla/geckoview/CrashHandler;->getAppPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/cache"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 485
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 486
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 487
    return v4

    .line 490
    :cond_1
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".dmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 491
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".extra"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 496
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashDump(Ljava/lang/Thread;Ljava/lang/Throwable;)[B

    move-result-object v1

    .line 497
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 499
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 501
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 502
    nop

    .line 507
    nop

    .line 512
    :try_start_3
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->getCrashExtras(Ljava/lang/Thread;Ljava/lang/Throwable;)Landroid/os/Bundle;

    move-result-object p1

    .line 513
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/CrashHandler;->getServerUrl(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p2

    .line 514
    sget-object v1, Lorg/mozilla/geckoview/CrashReport$Annotation;->ServerURL:Lorg/mozilla/geckoview/CrashReport$Annotation;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/CrashReport$Annotation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 517
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 518
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p2, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 519
    goto :goto_1

    .line 521
    :cond_2
    new-instance p1, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/FileWriter;

    invoke-direct {v1, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {p1, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0

    .line 523
    :try_start_4
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 525
    :try_start_5
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0

    .line 526
    nop

    .line 530
    nop

    .line 532
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->launchCrashReporter(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    .line 525
    :catchall_0
    move-exception p2

    :try_start_6
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->close()V

    .line 526
    throw p2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_0

    .line 527
    :catch_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 528
    :goto_2
    const-string p2, "Error writing extra file"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 529
    return v4

    .line 501
    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 502
    throw p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2

    .line 504
    :catch_2
    move-exception p1

    .line 505
    const-string p2, "Error writing minidump file"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 506
    return v4
.end method

.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    .line 543
    iget-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mCrashing:Z

    if-eqz v0, :cond_0

    .line 545
    return-void

    .line 548
    :cond_0
    nop

    .line 549
    if-nez p1, :cond_1

    .line 551
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    .line 555
    :cond_1
    nop

    .line 556
    :try_start_0
    iget-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mUnregistered:Z

    if-nez v0, :cond_2

    .line 559
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mCrashing:Z

    .line 560
    invoke-static {p2}, Lorg/mozilla/geckoview/CrashHandler;->getRootException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p2

    .line 561
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->logException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 563
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/CrashHandler;->reportException(Ljava/lang/Thread;Ljava/lang/Throwable;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 574
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 565
    return-void

    .line 569
    :cond_2
    :try_start_1
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_3

    .line 571
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 574
    :cond_3
    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 575
    nop

    .line 576
    return-void

    .line 574
    :catchall_0
    move-exception p1

    invoke-static {}, Lorg/mozilla/geckoview/CrashHandler;->terminateProcess()V

    .line 575
    throw p1
.end method

.method public unregister()V
    .locals 2

    .line 154
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mUnregistered:Z

    .line 160
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 162
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->mHandlerThread:Ljava/lang/Thread;

    iget-object v1, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    goto :goto_0

    .line 165
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 166
    iget-object v0, p0, Lorg/mozilla/geckoview/CrashHandler;->systemUncaughtHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 169
    :cond_1
    :goto_0
    return-void
.end method
