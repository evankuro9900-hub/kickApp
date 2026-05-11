.class public final Lcoil/intercept/EngineInterceptor;
.super Ljava/lang/Object;
.source "EngineInterceptor.kt"

# interfaces
.implements Lcoil/intercept/Interceptor;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcoil/intercept/EngineInterceptor$Companion;,
        Lcoil/intercept/EngineInterceptor$ExecuteResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEngineInterceptor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EngineInterceptor.kt\ncoil/intercept/EngineInterceptor\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Utils.kt\ncoil/util/-Utils\n+ 4 Logs.kt\ncoil/util/-Logs\n*L\n1#1,302:1\n1#2:303\n1#2:305\n1#2:307\n184#3:304\n188#3:306\n21#4,4:308\n21#4,4:312\n21#4,4:316\n*S KotlinDebug\n*F\n+ 1 EngineInterceptor.kt\ncoil/intercept/EngineInterceptor\n*L\n116#1:305\n117#1:307\n116#1:304\n117#1:306\n230#1:308,4\n262#1:312,4\n268#1:316,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000|\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0000\u0018\u0000 02\u00020\u0001:\u000201B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J&\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u000c\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00130\u0012H\u0002JA\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020\u001fH\u0082@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010 J1\u0010!\u001a\u00020\u00152\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020\u001fH\u0082@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010#J9\u0010$\u001a\u00020%2\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020\u001fH\u0082@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010&J\u0019\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020*H\u0096@\u00f8\u0001\u0000\u00a2\u0006\u0002\u0010+J3\u0010,\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u00152\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u001e\u001a\u00020\u001fH\u0081@\u00f8\u0001\u0000\u00a2\u0006\u0004\u0008.\u0010/R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u0082\u0002\u0004\n\u0002\u0008\u0019\u00a8\u00062"
    }
    d2 = {
        "Lcoil/intercept/EngineInterceptor;",
        "Lcoil/intercept/Interceptor;",
        "imageLoader",
        "Lcoil/ImageLoader;",
        "requestService",
        "Lcoil/request/RequestService;",
        "logger",
        "Lcoil/util/Logger;",
        "(Lcoil/ImageLoader;Lcoil/request/RequestService;Lcoil/util/Logger;)V",
        "memoryCacheService",
        "Lcoil/memory/MemoryCacheService;",
        "convertDrawableToBitmap",
        "Landroid/graphics/Bitmap;",
        "drawable",
        "Landroid/graphics/drawable/Drawable;",
        "options",
        "Lcoil/request/Options;",
        "transformations",
        "",
        "Lcoil/transform/Transformation;",
        "decode",
        "Lcoil/intercept/EngineInterceptor$ExecuteResult;",
        "fetchResult",
        "Lcoil/fetch/SourceResult;",
        "components",
        "Lcoil/ComponentRegistry;",
        "request",
        "Lcoil/request/ImageRequest;",
        "mappedData",
        "",
        "eventListener",
        "Lcoil/EventListener;",
        "(Lcoil/fetch/SourceResult;Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "execute",
        "_options",
        "(Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "fetch",
        "Lcoil/fetch/FetchResult;",
        "(Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "intercept",
        "Lcoil/request/ImageResult;",
        "chain",
        "Lcoil/intercept/Interceptor$Chain;",
        "(Lcoil/intercept/Interceptor$Chain;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "transform",
        "result",
        "transform$coil_base_release",
        "(Lcoil/intercept/EngineInterceptor$ExecuteResult;Lcoil/request/ImageRequest;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "Companion",
        "ExecuteResult",
        "coil-base_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcoil/intercept/EngineInterceptor$Companion;

.field private static final TAG:Ljava/lang/String; = "EngineInterceptor"


# instance fields
.field private final imageLoader:Lcoil/ImageLoader;

.field private final logger:Lcoil/util/Logger;

.field private final memoryCacheService:Lcoil/memory/MemoryCacheService;

.field private final requestService:Lcoil/request/RequestService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcoil/intercept/EngineInterceptor$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcoil/intercept/EngineInterceptor$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcoil/intercept/EngineInterceptor;->Companion:Lcoil/intercept/EngineInterceptor$Companion;

    return-void
.end method

.method public constructor <init>(Lcoil/ImageLoader;Lcoil/request/RequestService;Lcoil/util/Logger;)V
    .locals 4
    .param p1, "imageLoader"    # Lcoil/ImageLoader;
    .param p2, "requestService"    # Lcoil/request/RequestService;
    .param p3, "logger"    # Lcoil/util/Logger;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    .line 43
    iput-object p2, p0, Lcoil/intercept/EngineInterceptor;->requestService:Lcoil/request/RequestService;

    .line 44
    iput-object p3, p0, Lcoil/intercept/EngineInterceptor;->logger:Lcoil/util/Logger;

    .line 47
    new-instance v0, Lcoil/memory/MemoryCacheService;

    iget-object v1, p0, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    iget-object v2, p0, Lcoil/intercept/EngineInterceptor;->requestService:Lcoil/request/RequestService;

    iget-object v3, p0, Lcoil/intercept/EngineInterceptor;->logger:Lcoil/util/Logger;

    invoke-direct {v0, v1, v2, v3}, Lcoil/memory/MemoryCacheService;-><init>(Lcoil/ImageLoader;Lcoil/request/RequestService;Lcoil/util/Logger;)V

    iput-object v0, p0, Lcoil/intercept/EngineInterceptor;->memoryCacheService:Lcoil/memory/MemoryCacheService;

    .line 41
    return-void
.end method

.method public static final synthetic access$convertDrawableToBitmap(Lcoil/intercept/EngineInterceptor;Landroid/graphics/drawable/Drawable;Lcoil/request/Options;Ljava/util/List;)Landroid/graphics/Bitmap;
    .locals 1
    .param p0, "$this"    # Lcoil/intercept/EngineInterceptor;
    .param p1, "drawable"    # Landroid/graphics/drawable/Drawable;
    .param p2, "options"    # Lcoil/request/Options;
    .param p3, "transformations"    # Ljava/util/List;

    .line 41
    invoke-direct {p0, p1, p2, p3}, Lcoil/intercept/EngineInterceptor;->convertDrawableToBitmap(Landroid/graphics/drawable/Drawable;Lcoil/request/Options;Ljava/util/List;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$decode(Lcoil/intercept/EngineInterceptor;Lcoil/fetch/SourceResult;Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcoil/intercept/EngineInterceptor;
    .param p1, "fetchResult"    # Lcoil/fetch/SourceResult;
    .param p2, "components"    # Lcoil/ComponentRegistry;
    .param p3, "request"    # Lcoil/request/ImageRequest;
    .param p4, "mappedData"    # Ljava/lang/Object;
    .param p5, "options"    # Lcoil/request/Options;
    .param p6, "eventListener"    # Lcoil/EventListener;
    .param p7, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 41
    invoke-direct/range {p0 .. p7}, Lcoil/intercept/EngineInterceptor;->decode(Lcoil/fetch/SourceResult;Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$execute(Lcoil/intercept/EngineInterceptor;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcoil/intercept/EngineInterceptor;
    .param p1, "request"    # Lcoil/request/ImageRequest;
    .param p2, "mappedData"    # Ljava/lang/Object;
    .param p3, "_options"    # Lcoil/request/Options;
    .param p4, "eventListener"    # Lcoil/EventListener;
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 41
    invoke-direct/range {p0 .. p5}, Lcoil/intercept/EngineInterceptor;->execute(Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$fetch(Lcoil/intercept/EngineInterceptor;Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "$this"    # Lcoil/intercept/EngineInterceptor;
    .param p1, "components"    # Lcoil/ComponentRegistry;
    .param p2, "request"    # Lcoil/request/ImageRequest;
    .param p3, "mappedData"    # Ljava/lang/Object;
    .param p4, "options"    # Lcoil/request/Options;
    .param p5, "eventListener"    # Lcoil/EventListener;
    .param p6, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 41
    invoke-direct/range {p0 .. p6}, Lcoil/intercept/EngineInterceptor;->fetch(Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getMemoryCacheService$p(Lcoil/intercept/EngineInterceptor;)Lcoil/memory/MemoryCacheService;
    .locals 1
    .param p0, "$this"    # Lcoil/intercept/EngineInterceptor;

    .line 41
    iget-object v0, p0, Lcoil/intercept/EngineInterceptor;->memoryCacheService:Lcoil/memory/MemoryCacheService;

    return-object v0
.end method

.method private final convertDrawableToBitmap(Landroid/graphics/drawable/Drawable;Lcoil/request/Options;Ljava/util/List;)Landroid/graphics/Bitmap;
    .locals 14
    .param p1, "drawable"    # Landroid/graphics/drawable/Drawable;
    .param p2, "options"    # Lcoil/request/Options;
    .param p3, "transformations"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/drawable/Drawable;",
            "Lcoil/request/Options;",
            "Ljava/util/List<",
            "+",
            "Lcoil/transform/Transformation;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 256
    move-object/from16 v0, p3

    instance-of v1, p1, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v2, 0x0

    const/16 v3, 0x2e

    const-string v4, " to apply transformations: "

    if-eqz v1, :cond_3

    .line 257
    move-object v1, p1

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 258
    .local v1, "bitmap":Landroid/graphics/Bitmap;
    invoke-static {v1}, Lcoil/util/-Bitmaps;->getSafeConfig(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap$Config;

    move-result-object v5

    .line 259
    .local v5, "config":Landroid/graphics/Bitmap$Config;
    invoke-static {}, Lcoil/util/-Utils;->getVALID_TRANSFORMATION_CONFIGS()[Landroid/graphics/Bitmap$Config;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/collections/ArraysKt;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 260
    return-object v1

    .line 262
    :cond_0
    iget-object v6, p0, Lcoil/intercept/EngineInterceptor;->logger:Lcoil/util/Logger;

    if-eqz v6, :cond_2

    const-string v7, "EngineInterceptor"

    .local v7, "tag$iv":Ljava/lang/String;
    const/4 v8, 0x4

    .local v6, "$this$log$iv":Lcoil/util/Logger;
    .local v8, "priority$iv":I
    const/4 v9, 0x0

    .line 312
    .local v9, "$i$f$log":I
    invoke-interface {v6}, Lcoil/util/Logger;->getLevel()I

    move-result v10

    if-gt v10, v8, :cond_1

    .line 313
    const/4 v10, 0x0

    .line 263
    .local v10, "$i$a$-log-EngineInterceptor$convertDrawableToBitmap$1":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Converting bitmap with config "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 264
    nop

    .line 263
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 313
    .end local v10    # "$i$a$-log-EngineInterceptor$convertDrawableToBitmap$1":I
    invoke-interface {v6, v7, v8, v3, v2}, Lcoil/util/Logger;->log(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 315
    :cond_1
    nop

    .end local v6    # "$this$log$iv":Lcoil/util/Logger;
    .end local v7    # "tag$iv":Ljava/lang/String;
    .end local v8    # "priority$iv":I
    .end local v9    # "$i$f$log":I
    goto :goto_0

    .line 262
    .end local v1    # "bitmap":Landroid/graphics/Bitmap;
    .end local v5    # "config":Landroid/graphics/Bitmap$Config;
    :cond_2
    goto :goto_0

    .line 268
    :cond_3
    iget-object v1, p0, Lcoil/intercept/EngineInterceptor;->logger:Lcoil/util/Logger;

    if-eqz v1, :cond_5

    const-string v5, "EngineInterceptor"

    .local v5, "tag$iv":Ljava/lang/String;
    const/4 v6, 0x4

    .local v1, "$this$log$iv":Lcoil/util/Logger;
    .local v6, "priority$iv":I
    const/4 v7, 0x0

    .line 316
    .local v7, "$i$f$log":I
    invoke-interface {v1}, Lcoil/util/Logger;->getLevel()I

    move-result v8

    if-gt v8, v6, :cond_4

    .line 317
    const/4 v8, 0x0

    .line 269
    .local v8, "$i$a$-log-EngineInterceptor$convertDrawableToBitmap$2":I
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Converting drawable of type "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 270
    nop

    .line 269
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 317
    .end local v8    # "$i$a$-log-EngineInterceptor$convertDrawableToBitmap$2":I
    invoke-interface {v1, v5, v6, v3, v2}, Lcoil/util/Logger;->log(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 319
    :cond_4
    nop

    .line 275
    .end local v1    # "$this$log$iv":Lcoil/util/Logger;
    .end local v5    # "tag$iv":Ljava/lang/String;
    .end local v6    # "priority$iv":I
    .end local v7    # "$i$f$log":I
    :cond_5
    :goto_0
    sget-object v8, Lcoil/util/DrawableUtils;->INSTANCE:Lcoil/util/DrawableUtils;

    .line 276
    nop

    .line 277
    invoke-virtual/range {p2 .. p2}, Lcoil/request/Options;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v10

    .line 278
    invoke-virtual/range {p2 .. p2}, Lcoil/request/Options;->getSize()Lcoil/size/Size;

    move-result-object v11

    .line 279
    invoke-virtual/range {p2 .. p2}, Lcoil/request/Options;->getScale()Lcoil/size/Scale;

    move-result-object v12

    .line 280
    invoke-virtual/range {p2 .. p2}, Lcoil/request/Options;->getAllowInexactSize()Z

    move-result v13

    .line 275
    move-object v9, p1

    invoke-virtual/range {v8 .. v13}, Lcoil/util/DrawableUtils;->convertToBitmap(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$Config;Lcoil/size/Size;Lcoil/size/Scale;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    return-object v1
.end method

.method private final decode(Lcoil/fetch/SourceResult;Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/fetch/SourceResult;",
            "Lcoil/ComponentRegistry;",
            "Lcoil/request/ImageRequest;",
            "Ljava/lang/Object;",
            "Lcoil/request/Options;",
            "Lcoil/EventListener;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcoil/intercept/EngineInterceptor$ExecuteResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p7

    instance-of v1, v0, Lcoil/intercept/EngineInterceptor$decode$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcoil/intercept/EngineInterceptor$decode$1;

    iget v2, v1, Lcoil/intercept/EngineInterceptor$decode$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcoil/intercept/EngineInterceptor$decode$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcoil/intercept/EngineInterceptor$decode$1;->label:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcoil/intercept/EngineInterceptor$decode$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcoil/intercept/EngineInterceptor$decode$1;-><init>(Lcoil/intercept/EngineInterceptor;Lkotlin/coroutines/Continuation;)V

    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v0, v1, Lcoil/intercept/EngineInterceptor$decode$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    .line 182
    iget v4, v1, Lcoil/intercept/EngineInterceptor$decode$1;->label:I

    packed-switch v4, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    iget v4, v1, Lcoil/intercept/EngineInterceptor$decode$1;->I$0:I

    .local v4, "searchIndex":I
    iget-object v5, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$7:Ljava/lang/Object;

    check-cast v5, Lcoil/decode/Decoder;

    .local v5, "decoder":Lcoil/decode/Decoder;
    iget-object v6, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$6:Ljava/lang/Object;

    check-cast v6, Lcoil/EventListener;

    .local v6, "eventListener":Lcoil/EventListener;
    iget-object v7, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$5:Ljava/lang/Object;

    check-cast v7, Lcoil/request/Options;

    .local v7, "options":Lcoil/request/Options;
    iget-object v8, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$4:Ljava/lang/Object;

    .local v8, "mappedData":Ljava/lang/Object;
    iget-object v9, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$3:Ljava/lang/Object;

    check-cast v9, Lcoil/request/ImageRequest;

    .local v9, "request":Lcoil/request/ImageRequest;
    iget-object v10, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$2:Ljava/lang/Object;

    check-cast v10, Lcoil/ComponentRegistry;

    .local v10, "components":Lcoil/ComponentRegistry;
    iget-object v11, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lcoil/fetch/SourceResult;

    .local v11, "fetchResult":Lcoil/fetch/SourceResult;
    iget-object v12, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcoil/intercept/EngineInterceptor;

    .local v12, "this":Lcoil/intercept/EngineInterceptor;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v13, v5

    move v5, v4

    move-object v4, v3

    move-object v3, v1

    move-object v1, v0

    goto :goto_2

    .end local v4    # "searchIndex":I
    .end local v5    # "decoder":Lcoil/decode/Decoder;
    .end local v6    # "eventListener":Lcoil/EventListener;
    .end local v7    # "options":Lcoil/request/Options;
    .end local v8    # "mappedData":Ljava/lang/Object;
    .end local v9    # "request":Lcoil/request/ImageRequest;
    .end local v10    # "components":Lcoil/ComponentRegistry;
    .end local v11    # "fetchResult":Lcoil/fetch/SourceResult;
    .end local v12    # "this":Lcoil/intercept/EngineInterceptor;
    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p0

    .local v4, "this":Lcoil/intercept/EngineInterceptor;
    move-object/from16 v5, p2

    .local v5, "components":Lcoil/ComponentRegistry;
    move-object/from16 v6, p6

    .restart local v6    # "eventListener":Lcoil/EventListener;
    move-object/from16 v7, p4

    .local v7, "mappedData":Ljava/lang/Object;
    move-object/from16 v8, p1

    .local v8, "fetchResult":Lcoil/fetch/SourceResult;
    move-object/from16 v9, p3

    .restart local v9    # "request":Lcoil/request/ImageRequest;
    move-object/from16 v10, p5

    .line 191
    .local v10, "options":Lcoil/request/Options;
    const/4 v11, 0x0

    move-object v12, v4

    move v4, v11

    move-object v11, v8

    move-object v8, v7

    move-object v7, v10

    move-object v10, v5

    .line 192
    .end local v5    # "components":Lcoil/ComponentRegistry;
    .local v4, "searchIndex":I
    .local v7, "options":Lcoil/request/Options;
    .local v8, "mappedData":Ljava/lang/Object;
    .local v10, "components":Lcoil/ComponentRegistry;
    .restart local v11    # "fetchResult":Lcoil/fetch/SourceResult;
    .restart local v12    # "this":Lcoil/intercept/EngineInterceptor;
    :goto_1
    nop

    .line 193
    iget-object v5, v12, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    invoke-virtual {v10, v11, v7, v5, v4}, Lcoil/ComponentRegistry;->newDecoder(Lcoil/fetch/SourceResult;Lcoil/request/Options;Lcoil/ImageLoader;I)Lkotlin/Pair;

    move-result-object v5

    .line 194
    .local v5, "pair":Lkotlin/Pair;
    if-eqz v5, :cond_5

    .line 195
    invoke-virtual {v5}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcoil/decode/Decoder;

    .line 196
    .local v13, "decoder":Lcoil/decode/Decoder;
    invoke-virtual {v5}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v14

    const/4 v15, 0x1

    add-int/lit8 v4, v14, 0x1

    .line 198
    .end local v5    # "pair":Lkotlin/Pair;
    invoke-interface {v6, v9, v13, v7}, Lcoil/EventListener;->decodeStart(Lcoil/request/ImageRequest;Lcoil/decode/Decoder;Lcoil/request/Options;)V

    .line 199
    iput-object v12, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$0:Ljava/lang/Object;

    iput-object v11, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$1:Ljava/lang/Object;

    iput-object v10, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$2:Ljava/lang/Object;

    iput-object v9, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$3:Ljava/lang/Object;

    iput-object v8, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$4:Ljava/lang/Object;

    iput-object v7, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$5:Ljava/lang/Object;

    iput-object v6, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$6:Ljava/lang/Object;

    iput-object v13, v1, Lcoil/intercept/EngineInterceptor$decode$1;->L$7:Ljava/lang/Object;

    iput v4, v1, Lcoil/intercept/EngineInterceptor$decode$1;->I$0:I

    iput v15, v1, Lcoil/intercept/EngineInterceptor$decode$1;->label:I

    invoke-interface {v13, v1}, Lcoil/decode/Decoder;->decode(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v3, :cond_1

    .line 182
    return-object v3

    .line 199
    :cond_1
    move-object/from16 v16, v1

    move-object v1, v0

    move-object v0, v5

    move v5, v4

    move-object v4, v3

    move-object/from16 v3, v16

    .line 182
    .end local v0    # "$result":Ljava/lang/Object;
    .end local v4    # "searchIndex":I
    .local v1, "$result":Ljava/lang/Object;
    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    .local v5, "searchIndex":I
    :goto_2
    check-cast v0, Lcoil/decode/DecodeResult;

    .line 200
    .local v0, "result":Lcoil/decode/DecodeResult;
    invoke-interface {v6, v9, v13, v7, v0}, Lcoil/EventListener;->decodeEnd(Lcoil/request/ImageRequest;Lcoil/decode/Decoder;Lcoil/request/Options;Lcoil/decode/DecodeResult;)V

    .line 202
    if-eqz v0, :cond_4

    .line 203
    .end local v5    # "searchIndex":I
    .end local v6    # "eventListener":Lcoil/EventListener;
    .end local v7    # "options":Lcoil/request/Options;
    .end local v8    # "mappedData":Ljava/lang/Object;
    .end local v9    # "request":Lcoil/request/ImageRequest;
    .end local v10    # "components":Lcoil/ComponentRegistry;
    .end local v12    # "this":Lcoil/intercept/EngineInterceptor;
    move-object v4, v0

    .line 204
    .local v4, "decodeResult":Lcoil/decode/DecodeResult;
    nop

    .line 209
    .end local v0    # "result":Lcoil/decode/DecodeResult;
    .end local v13    # "decoder":Lcoil/decode/Decoder;
    new-instance v0, Lcoil/intercept/EngineInterceptor$ExecuteResult;

    .line 210
    invoke-virtual {v4}, Lcoil/decode/DecodeResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    .line 211
    invoke-virtual {v4}, Lcoil/decode/DecodeResult;->isSampled()Z

    move-result v4

    .line 212
    .end local v4    # "decodeResult":Lcoil/decode/DecodeResult;
    invoke-virtual {v11}, Lcoil/fetch/SourceResult;->getDataSource()Lcoil/decode/DataSource;

    move-result-object v6

    .line 213
    invoke-virtual {v11}, Lcoil/fetch/SourceResult;->getSource()Lcoil/decode/ImageSource;

    move-result-object v7

    .end local v11    # "fetchResult":Lcoil/fetch/SourceResult;
    instance-of v8, v7, Lcoil/decode/FileImageSource;

    const/4 v9, 0x0

    if-eqz v8, :cond_2

    check-cast v7, Lcoil/decode/FileImageSource;

    goto :goto_3

    :cond_2
    move-object v7, v9

    :goto_3
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Lcoil/decode/FileImageSource;->getDiskCacheKey$coil_base_release()Ljava/lang/String;

    move-result-object v9

    .line 209
    :cond_3
    invoke-direct {v0, v5, v4, v6, v9}, Lcoil/intercept/EngineInterceptor$ExecuteResult;-><init>(Landroid/graphics/drawable/Drawable;ZLcoil/decode/DataSource;Ljava/lang/String;)V

    return-object v0

    .line 202
    .restart local v0    # "result":Lcoil/decode/DecodeResult;
    .restart local v5    # "searchIndex":I
    .restart local v6    # "eventListener":Lcoil/EventListener;
    .restart local v7    # "options":Lcoil/request/Options;
    .restart local v8    # "mappedData":Ljava/lang/Object;
    .restart local v9    # "request":Lcoil/request/ImageRequest;
    .restart local v10    # "components":Lcoil/ComponentRegistry;
    .restart local v11    # "fetchResult":Lcoil/fetch/SourceResult;
    .restart local v12    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local v13    # "decoder":Lcoil/decode/Decoder;
    :cond_4
    move-object v0, v1

    move-object v1, v3

    move-object v3, v4

    move v4, v5

    goto :goto_1

    .line 303
    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v13    # "decoder":Lcoil/decode/Decoder;
    .local v0, "$result":Ljava/lang/Object;
    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    .local v4, "searchIndex":I
    .local v5, "pair":Lkotlin/Pair;
    :cond_5
    nop

    .end local v5    # "pair":Lkotlin/Pair;
    const/4 v3, 0x0

    .line 194
    .local v3, "$i$a$-checkNotNull-EngineInterceptor$decode$2":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Unable to create a decoder that supports: "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .end local v3    # "$i$a$-checkNotNull-EngineInterceptor$decode$2":I
    new-instance v5, Ljava/lang/IllegalStateException;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v5

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final execute(Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/request/ImageRequest;",
            "Ljava/lang/Object;",
            "Lcoil/request/Options;",
            "Lcoil/EventListener;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcoil/intercept/EngineInterceptor$ExecuteResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p5

    instance-of v1, v0, Lcoil/intercept/EngineInterceptor$execute$1;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Lcoil/intercept/EngineInterceptor$execute$1;

    iget v2, v1, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v0, v1, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    sub-int/2addr v0, v3

    iput v0, v1, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Lcoil/intercept/EngineInterceptor$execute$1;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Lcoil/intercept/EngineInterceptor$execute$1;-><init>(Lcoil/intercept/EngineInterceptor;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v1

    .local v8, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v1, v8, Lcoil/intercept/EngineInterceptor$execute$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 101
    iget v3, v8, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    packed-switch v3, :pswitch_data_0

    move-object/from16 v17, v1

    .end local v1    # "$result":Ljava/lang/Object;
    .end local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v17, v1

    move-object v9, v8

    const/4 v11, 0x0

    goto/16 :goto_9

    :pswitch_1
    iget-object v3, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$4:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    .local v3, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v4, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$3:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    .local v4, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v5, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lcoil/EventListener;

    .local v5, "eventListener":Lcoil/EventListener;
    iget-object v6, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$1:Ljava/lang/Object;

    check-cast v6, Lcoil/request/ImageRequest;

    .local v6, "request":Lcoil/request/ImageRequest;
    iget-object v7, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lcoil/intercept/EngineInterceptor;

    .local v7, "this":Lcoil/intercept/EngineInterceptor;
    :try_start_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v17, v1

    move-object v9, v8

    goto/16 :goto_6

    .line 140
    .end local v4    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v5    # "eventListener":Lcoil/EventListener;
    .end local v6    # "request":Lcoil/request/ImageRequest;
    .end local v7    # "this":Lcoil/intercept/EngineInterceptor;
    :catchall_0
    move-exception v0

    move-object/from16 v17, v1

    move-object v9, v8

    const/4 v11, 0x0

    goto/16 :goto_b

    .line 101
    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :pswitch_2
    iget-object v3, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$7:Ljava/lang/Object;

    check-cast v3, Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v4, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$6:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/Ref$ObjectRef;

    .local v4, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v5, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$5:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/Ref$ObjectRef;

    .local v5, "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v6, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$4:Ljava/lang/Object;

    check-cast v6, Lkotlin/jvm/internal/Ref$ObjectRef;

    .local v6, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v7, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$3:Ljava/lang/Object;

    check-cast v7, Lcoil/EventListener;

    .local v7, "eventListener":Lcoil/EventListener;
    iget-object v9, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$2:Ljava/lang/Object;

    .local v9, "mappedData":Ljava/lang/Object;
    iget-object v11, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$1:Ljava/lang/Object;

    check-cast v11, Lcoil/request/ImageRequest;

    .local v11, "request":Lcoil/request/ImageRequest;
    iget-object v12, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcoil/intercept/EngineInterceptor;

    .local v12, "this":Lcoil/intercept/EngineInterceptor;
    :try_start_1
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v17, v1

    move-object/from16 v21, v5

    move-object/from16 v24, v6

    move-object/from16 v25, v7

    move-object/from16 v23, v9

    move-object/from16 v22, v11

    move-object/from16 v19, v12

    move-object v9, v8

    goto/16 :goto_5

    .line 140
    .end local v5    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v6    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v7    # "eventListener":Lcoil/EventListener;
    .end local v9    # "mappedData":Ljava/lang/Object;
    .end local v11    # "request":Lcoil/request/ImageRequest;
    .end local v12    # "this":Lcoil/intercept/EngineInterceptor;
    :catchall_1
    move-exception v0

    move-object/from16 v17, v1

    move-object v3, v4

    move-object v9, v8

    const/4 v11, 0x0

    goto/16 :goto_b

    .line 101
    .end local v4    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :pswitch_3
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v3, p0

    .local v3, "this":Lcoil/intercept/EngineInterceptor;
    move-object/from16 v6, p2

    .local v6, "mappedData":Ljava/lang/Object;
    move-object/from16 v4, p4

    .local v4, "eventListener":Lcoil/EventListener;
    move-object/from16 v5, p1

    .local v5, "request":Lcoil/request/ImageRequest;
    move-object/from16 v7, p3

    .line 107
    .local v7, "_options":Lcoil/request/Options;
    new-instance v9, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v9}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v11, v9

    .local v11, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    iput-object v7, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 108
    .end local v7    # "_options":Lcoil/request/Options;
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v12, v7

    .local v12, "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object v7, v3, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    invoke-interface {v7}, Lcoil/ImageLoader;->getComponents()Lcoil/ComponentRegistry;

    move-result-object v7

    iput-object v7, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 109
    new-instance v7, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    move-object v13, v7

    .line 110
    .local v13, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    nop

    .line 111
    :try_start_2
    iget-object v7, v3, Lcoil/intercept/EngineInterceptor;->requestService:Lcoil/request/RequestService;

    iget-object v9, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v9, Lcoil/request/Options;

    invoke-virtual {v7, v9}, Lcoil/request/RequestService;->allowHardwareWorkerThread(Lcoil/request/Options;)Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    if-nez v7, :cond_1

    .line 112
    :try_start_3
    iget-object v7, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v14, v7

    check-cast v14, Lcoil/request/Options;

    sget-object v16, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v30, 0x7ffd

    const/16 v31, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v14 .. v31}, Lcoil/request/Options;->copy$default(Lcoil/request/Options;Landroid/content/Context;Landroid/graphics/Bitmap$Config;Landroid/graphics/ColorSpace;Lcoil/size/Size;Lcoil/size/Scale;ZZZLjava/lang/String;Lokhttp3/Headers;Lcoil/request/Tags;Lcoil/request/Parameters;Lcoil/request/CachePolicy;Lcoil/request/CachePolicy;Lcoil/request/CachePolicy;ILjava/lang/Object;)Lcoil/request/Options;

    move-result-object v7

    iput-object v7, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 140
    .end local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v4    # "eventListener":Lcoil/EventListener;
    .end local v5    # "request":Lcoil/request/ImageRequest;
    .end local v6    # "mappedData":Ljava/lang/Object;
    .end local v11    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v12    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    :catchall_2
    move-exception v0

    move-object/from16 v17, v1

    move-object v9, v8

    move-object v3, v13

    const/4 v11, 0x0

    goto/16 :goto_b

    .line 114
    .restart local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local v4    # "eventListener":Lcoil/EventListener;
    .restart local v5    # "request":Lcoil/request/ImageRequest;
    .restart local v6    # "mappedData":Ljava/lang/Object;
    .restart local v11    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v12    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    :cond_1
    :goto_1
    :try_start_4
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getFetcherFactory()Lkotlin/Pair;

    move-result-object v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_b

    if-nez v7, :cond_3

    :try_start_5
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getDecoderFactory()Lcoil/decode/Decoder$Factory;

    move-result-object v7
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    move-object/from16 v17, v1

    goto :goto_4

    .line 115
    :cond_3
    :goto_2
    :try_start_6
    iget-object v7, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v7, Lcoil/ComponentRegistry;

    invoke-virtual {v7}, Lcoil/ComponentRegistry;->newBuilder()Lcoil/ComponentRegistry$Builder;

    move-result-object v7

    .line 116
    .local v7, "$this$addFirst$iv":Lcoil/ComponentRegistry$Builder;
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getFetcherFactory()Lkotlin/Pair;

    move-result-object v9
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    .local v9, "pair$iv":Lkotlin/Pair;
    const/4 v14, 0x0

    .line 304
    .local v14, "$i$f$addFirst":I
    move-object v15, v7

    .line 305
    .end local v7    # "$this$addFirst$iv":Lcoil/ComponentRegistry$Builder;
    .local v15, "$this$addFirst_u24lambda_u245$iv":Lcoil/ComponentRegistry$Builder;
    const/16 v16, 0x0

    .line 304
    .local v16, "$i$a$-apply--Utils$addFirst$1$iv":I
    if-eqz v9, :cond_4

    :try_start_7
    invoke-virtual {v15}, Lcoil/ComponentRegistry$Builder;->getFetcherFactories$coil_base_release()Ljava/util/List;

    move-result-object v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    move-object/from16 v17, v1

    const/4 v1, 0x0

    .end local v1    # "$result":Ljava/lang/Object;
    .local v17, "$result":Ljava/lang/Object;
    :try_start_8
    invoke-interface {v10, v1, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    .line 140
    .end local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v4    # "eventListener":Lcoil/EventListener;
    .end local v5    # "request":Lcoil/request/ImageRequest;
    .end local v6    # "mappedData":Ljava/lang/Object;
    .end local v9    # "pair$iv":Lkotlin/Pair;
    .end local v11    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v12    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v14    # "$i$f$addFirst":I
    .end local v15    # "$this$addFirst_u24lambda_u245$iv":Lcoil/ComponentRegistry$Builder;
    .end local v16    # "$i$a$-apply--Utils$addFirst$1$iv":I
    :catchall_3
    move-exception v0

    move-object v9, v8

    move-object v3, v13

    const/4 v11, 0x0

    goto/16 :goto_b

    .end local v17    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :catchall_4
    move-exception v0

    move-object/from16 v17, v1

    move-object v9, v8

    move-object v3, v13

    const/4 v11, 0x0

    .end local v1    # "$result":Ljava/lang/Object;
    .restart local v17    # "$result":Ljava/lang/Object;
    goto/16 :goto_b

    .line 304
    .end local v17    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local v4    # "eventListener":Lcoil/EventListener;
    .restart local v5    # "request":Lcoil/request/ImageRequest;
    .restart local v6    # "mappedData":Ljava/lang/Object;
    .restart local v9    # "pair$iv":Lkotlin/Pair;
    .restart local v11    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v12    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v14    # "$i$f$addFirst":I
    .restart local v15    # "$this$addFirst_u24lambda_u245$iv":Lcoil/ComponentRegistry$Builder;
    .restart local v16    # "$i$a$-apply--Utils$addFirst$1$iv":I
    :cond_4
    move-object/from16 v17, v1

    .line 117
    .end local v1    # "$result":Ljava/lang/Object;
    .end local v9    # "pair$iv":Lkotlin/Pair;
    .end local v14    # "$i$f$addFirst":I
    .end local v15    # "$this$addFirst_u24lambda_u245$iv":Lcoil/ComponentRegistry$Builder;
    .end local v16    # "$i$a$-apply--Utils$addFirst$1$iv":I
    .restart local v7    # "$this$addFirst$iv":Lcoil/ComponentRegistry$Builder;
    .restart local v17    # "$result":Ljava/lang/Object;
    :goto_3
    :try_start_9
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getDecoderFactory()Lcoil/decode/Decoder$Factory;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    .local v1, "factory$iv":Lcoil/decode/Decoder$Factory;
    const/4 v9, 0x0

    .line 306
    .local v9, "$i$f$addFirst":I
    move-object v10, v7

    .line 307
    .end local v7    # "$this$addFirst$iv":Lcoil/ComponentRegistry$Builder;
    .local v10, "$this$addFirst_u24lambda_u246$iv":Lcoil/ComponentRegistry$Builder;
    const/4 v14, 0x0

    .line 306
    .local v14, "$i$a$-apply--Utils$addFirst$2$iv":I
    if-eqz v1, :cond_5

    :try_start_a
    invoke-virtual {v10}, Lcoil/ComponentRegistry$Builder;->getDecoderFactories$coil_base_release()Ljava/util/List;

    move-result-object v15

    const/4 v2, 0x0

    invoke-interface {v15, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 118
    .end local v1    # "factory$iv":Lcoil/decode/Decoder$Factory;
    .end local v9    # "$i$f$addFirst":I
    .end local v10    # "$this$addFirst_u24lambda_u246$iv":Lcoil/ComponentRegistry$Builder;
    .end local v14    # "$i$a$-apply--Utils$addFirst$2$iv":I
    :cond_5
    :try_start_b
    invoke-virtual {v7}, Lcoil/ComponentRegistry$Builder;->build()Lcoil/ComponentRegistry;

    move-result-object v1

    .line 115
    iput-object v1, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 122
    :goto_4
    iget-object v1, v12, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Lcoil/ComponentRegistry;

    iget-object v2, v11, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lcoil/request/Options;

    iput-object v3, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$0:Ljava/lang/Object;

    iput-object v5, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$1:Ljava/lang/Object;

    iput-object v6, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$2:Ljava/lang/Object;

    iput-object v4, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$3:Ljava/lang/Object;

    iput-object v11, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$4:Ljava/lang/Object;

    iput-object v12, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$5:Ljava/lang/Object;

    iput-object v13, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$6:Ljava/lang/Object;

    iput-object v13, v8, Lcoil/intercept/EngineInterceptor$execute$1;->L$7:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, v8, Lcoil/intercept/EngineInterceptor$execute$1;->label:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    move-object v9, v8

    move-object v8, v4

    move-object v4, v1

    .end local v4    # "eventListener":Lcoil/EventListener;
    .local v8, "eventListener":Lcoil/EventListener;
    .local v9, "$continuation":Lkotlin/coroutines/Continuation;
    :try_start_c
    invoke-direct/range {v3 .. v9}, Lcoil/intercept/EngineInterceptor;->fetch(Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    if-ne v1, v0, :cond_6

    .line 101
    return-object v0

    .line 122
    :cond_6
    move-object/from16 v19, v3

    move-object/from16 v22, v5

    move-object/from16 v23, v6

    move-object/from16 v25, v8

    move-object/from16 v24, v11

    move-object/from16 v21, v12

    move-object v3, v13

    move-object v4, v3

    .line 101
    .end local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v5    # "request":Lcoil/request/ImageRequest;
    .end local v6    # "mappedData":Ljava/lang/Object;
    .end local v8    # "eventListener":Lcoil/EventListener;
    .end local v11    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v12    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v13    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v19, "this":Lcoil/intercept/EngineInterceptor;
    .local v21, "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v22, "request":Lcoil/request/ImageRequest;
    .local v23, "mappedData":Ljava/lang/Object;
    .local v24, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v25, "eventListener":Lcoil/EventListener;
    :goto_5
    :try_start_d
    iput-object v1, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 125
    iget-object v1, v4, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Lcoil/fetch/FetchResult;

    .line 126
    instance-of v2, v1, Lcoil/fetch/SourceResult;

    if-eqz v2, :cond_8

    invoke-virtual/range {v22 .. v22}, Lcoil/request/ImageRequest;->getDecoderDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v18, Lcoil/intercept/EngineInterceptor$execute$executeResult$1;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    const/16 v26, 0x0

    move-object/from16 v20, v4

    .end local v4    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v20, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :try_start_e
    invoke-direct/range {v18 .. v26}, Lcoil/intercept/EngineInterceptor$execute$executeResult$1;-><init>(Lcoil/intercept/EngineInterceptor;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lcoil/request/ImageRequest;Ljava/lang/Object;Lkotlin/jvm/internal/Ref$ObjectRef;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    move-object/from16 v7, v19

    move-object/from16 v3, v20

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    .end local v19    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v20    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v22    # "request":Lcoil/request/ImageRequest;
    .end local v24    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v25    # "eventListener":Lcoil/EventListener;
    .local v3, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v5, "eventListener":Lcoil/EventListener;
    .local v6, "request":Lcoil/request/ImageRequest;
    .local v7, "this":Lcoil/intercept/EngineInterceptor;
    :try_start_f
    move-object/from16 v2, v18

    check-cast v2, Lkotlin/jvm/functions/Function2;

    iput-object v7, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$0:Ljava/lang/Object;

    iput-object v6, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$1:Ljava/lang/Object;

    iput-object v5, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$2:Ljava/lang/Object;

    iput-object v4, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$3:Ljava/lang/Object;

    iput-object v3, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$4:Ljava/lang/Object;

    const/4 v8, 0x0

    iput-object v8, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$5:Ljava/lang/Object;

    iput-object v8, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$6:Ljava/lang/Object;

    iput-object v8, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$7:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v9, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    invoke-static {v1, v2, v9}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v21    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v23    # "mappedData":Ljava/lang/Object;
    if-ne v1, v0, :cond_7

    .line 101
    return-object v0

    .line 126
    :cond_7
    :goto_6
    check-cast v1, Lcoil/intercept/EngineInterceptor$ExecuteResult;

    move-object/from16 v19, v4

    move-object v4, v1

    move-object/from16 v1, v19

    move-object/from16 v19, v7

    move-object v7, v5

    move-object v5, v6

    goto :goto_7

    .line 140
    .end local v4    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v5    # "eventListener":Lcoil/EventListener;
    .end local v6    # "request":Lcoil/request/ImageRequest;
    .end local v7    # "this":Lcoil/intercept/EngineInterceptor;
    :catchall_5
    move-exception v0

    const/4 v11, 0x0

    goto/16 :goto_b

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v20    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :catchall_6
    move-exception v0

    move-object/from16 v3, v20

    const/4 v11, 0x0

    .end local v20    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    goto/16 :goto_b

    .line 126
    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v19    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local v21    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v22    # "request":Lcoil/request/ImageRequest;
    .restart local v23    # "mappedData":Ljava/lang/Object;
    .restart local v24    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v25    # "eventListener":Lcoil/EventListener;
    :cond_8
    move-object v3, v4

    move-object/from16 v7, v19

    move-object/from16 v6, v22

    move-object/from16 v4, v24

    move-object/from16 v5, v25

    .line 129
    .end local v19    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v21    # "components":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v22    # "request":Lcoil/request/ImageRequest;
    .end local v23    # "mappedData":Ljava/lang/Object;
    .end local v24    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v25    # "eventListener":Lcoil/EventListener;
    .restart local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v5    # "eventListener":Lcoil/EventListener;
    .restart local v6    # "request":Lcoil/request/ImageRequest;
    .restart local v7    # "this":Lcoil/intercept/EngineInterceptor;
    instance-of v1, v1, Lcoil/fetch/DrawableResult;

    if-eqz v1, :cond_e

    .line 130
    new-instance v1, Lcoil/intercept/EngineInterceptor$ExecuteResult;

    .line 131
    iget-object v2, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Lcoil/fetch/DrawableResult;

    invoke-virtual {v2}, Lcoil/fetch/DrawableResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 132
    iget-object v8, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v8, Lcoil/fetch/DrawableResult;

    invoke-virtual {v8}, Lcoil/fetch/DrawableResult;->isSampled()Z

    move-result v8

    .line 133
    iget-object v10, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v10, Lcoil/fetch/DrawableResult;

    invoke-virtual {v10}, Lcoil/fetch/DrawableResult;->getDataSource()Lcoil/decode/DataSource;

    move-result-object v10
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 134
    nop

    .line 130
    const/4 v11, 0x0

    :try_start_10
    invoke-direct {v1, v2, v8, v10, v11}, Lcoil/intercept/EngineInterceptor$ExecuteResult;-><init>(Landroid/graphics/drawable/Drawable;ZLcoil/decode/DataSource;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    move-object/from16 v19, v4

    move-object v4, v1

    move-object/from16 v1, v19

    move-object/from16 v19, v7

    move-object v7, v5

    move-object v5, v6

    .line 140
    .end local v4    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v6    # "request":Lcoil/request/ImageRequest;
    .local v1, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v5, "request":Lcoil/request/ImageRequest;
    .local v7, "eventListener":Lcoil/EventListener;
    .restart local v19    # "this":Lcoil/intercept/EngineInterceptor;
    :goto_7
    iget-object v2, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    instance-of v3, v2, Lcoil/fetch/SourceResult;

    if-eqz v3, :cond_9

    move-object v8, v2

    check-cast v8, Lcoil/fetch/SourceResult;

    goto :goto_8

    :cond_9
    const/4 v8, 0x0

    :goto_8
    if-eqz v8, :cond_a

    invoke-virtual {v8}, Lcoil/fetch/SourceResult;->getSource()Lcoil/decode/ImageSource;

    move-result-object v2

    if-eqz v2, :cond_a

    check-cast v2, Ljava/io/Closeable;

    invoke-static {v2}, Lcoil/util/-Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 141
    :cond_a
    nop

    .line 110
    nop

    .line 144
    .local v4, "executeResult":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    iget-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    move-object v6, v2

    check-cast v6, Lcoil/request/Options;

    const/4 v11, 0x0

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$0:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$1:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$2:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$3:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$4:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$5:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$6:Ljava/lang/Object;

    iput-object v11, v9, Lcoil/intercept/EngineInterceptor$execute$1;->L$7:Ljava/lang/Object;

    const/4 v2, 0x3

    iput v2, v9, Lcoil/intercept/EngineInterceptor$execute$1;->label:I

    move-object v8, v9

    move-object/from16 v3, v19

    .end local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v19    # "this":Lcoil/intercept/EngineInterceptor;
    .local v3, "this":Lcoil/intercept/EngineInterceptor;
    .local v8, "$continuation":Lkotlin/coroutines/Continuation;
    invoke-virtual/range {v3 .. v8}, Lcoil/intercept/EngineInterceptor;->transform$coil_base_release(Lcoil/intercept/EngineInterceptor$ExecuteResult;Lcoil/request/ImageRequest;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v3    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v4    # "executeResult":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    .end local v5    # "request":Lcoil/request/ImageRequest;
    .end local v7    # "eventListener":Lcoil/EventListener;
    .end local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    if-ne v1, v0, :cond_b

    .line 101
    return-object v0

    :cond_b
    :goto_9
    move-object v0, v1

    check-cast v0, Lcoil/intercept/EngineInterceptor$ExecuteResult;

    .line 145
    .local v0, "finalResult":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    invoke-virtual {v0}, Lcoil/intercept/EngineInterceptor$ExecuteResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_c

    move-object v10, v1

    check-cast v10, Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_a

    :cond_c
    move-object v10, v11

    :goto_a
    if-eqz v10, :cond_d

    invoke-virtual {v10}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->prepareToDraw()V

    .line 146
    :cond_d
    return-object v0

    .line 129
    .end local v0    # "finalResult":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    .local v3, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v5, "eventListener":Lcoil/EventListener;
    .restart local v6    # "request":Lcoil/request/ImageRequest;
    .local v7, "this":Lcoil/intercept/EngineInterceptor;
    :cond_e
    const/4 v11, 0x0

    .line 130
    .end local v4    # "options":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v5    # "eventListener":Lcoil/EventListener;
    .end local v6    # "request":Lcoil/request/ImageRequest;
    .end local v7    # "this":Lcoil/intercept/EngineInterceptor;
    :try_start_11
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .end local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v17    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 140
    .restart local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v17    # "$result":Ljava/lang/Object;
    :catchall_7
    move-exception v0

    goto :goto_b

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .local v4, "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :catchall_8
    move-exception v0

    move-object v3, v4

    const/4 v11, 0x0

    .end local v4    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    goto :goto_b

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v13    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    :catchall_9
    move-exception v0

    const/4 v11, 0x0

    move-object v3, v13

    goto :goto_b

    .end local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    :catchall_a
    move-exception v0

    move-object v9, v8

    const/4 v11, 0x0

    move-object v3, v13

    .end local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    goto :goto_b

    .end local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v17    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    .restart local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    :catchall_b
    move-exception v0

    move-object/from16 v17, v1

    move-object v9, v8

    const/4 v11, 0x0

    move-object v3, v13

    .end local v1    # "$result":Ljava/lang/Object;
    .end local v8    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v13    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    .restart local v9    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v17    # "$result":Ljava/lang/Object;
    :goto_b
    iget-object v1, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .end local v3    # "fetchResult":Lkotlin/jvm/internal/Ref$ObjectRef;
    instance-of v2, v1, Lcoil/fetch/SourceResult;

    if-eqz v2, :cond_f

    move-object v10, v1

    check-cast v10, Lcoil/fetch/SourceResult;

    goto :goto_c

    :cond_f
    move-object v10, v11

    :goto_c
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Lcoil/fetch/SourceResult;->getSource()Lcoil/decode/ImageSource;

    move-result-object v1

    if-eqz v1, :cond_10

    check-cast v1, Ljava/io/Closeable;

    invoke-static {v1}, Lcoil/util/-Utils;->closeQuietly(Ljava/io/Closeable;)V

    :cond_10
    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final fetch(Lcoil/ComponentRegistry;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/ComponentRegistry;",
            "Lcoil/request/ImageRequest;",
            "Ljava/lang/Object;",
            "Lcoil/request/Options;",
            "Lcoil/EventListener;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcoil/fetch/FetchResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p6, Lcoil/intercept/EngineInterceptor$fetch$1;

    if-eqz v0, :cond_0

    move-object v0, p6

    check-cast v0, Lcoil/intercept/EngineInterceptor$fetch$1;

    iget v1, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p6, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->label:I

    sub-int/2addr p6, v2

    iput p6, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcoil/intercept/EngineInterceptor$fetch$1;

    invoke-direct {v0, p0, p6}, Lcoil/intercept/EngineInterceptor$fetch$1;-><init>(Lcoil/intercept/EngineInterceptor;Lkotlin/coroutines/Continuation;)V

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object p6, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->result:Ljava/lang/Object;

    .local p6, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 149
    iget v2, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local p6    # "$result":Ljava/lang/Object;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local p6    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget p1, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->I$0:I

    .local p1, "searchIndex":I
    iget-object p2, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$6:Ljava/lang/Object;

    check-cast p2, Lcoil/fetch/Fetcher;

    .local p2, "fetcher":Lcoil/fetch/Fetcher;
    iget-object p3, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$5:Ljava/lang/Object;

    check-cast p3, Lcoil/EventListener;

    .local p3, "eventListener":Lcoil/EventListener;
    iget-object p4, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$4:Ljava/lang/Object;

    check-cast p4, Lcoil/request/Options;

    .local p4, "options":Lcoil/request/Options;
    iget-object p5, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$3:Ljava/lang/Object;

    .local p5, "mappedData":Ljava/lang/Object;
    iget-object v2, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$2:Ljava/lang/Object;

    check-cast v2, Lcoil/request/ImageRequest;

    .local v2, "request":Lcoil/request/ImageRequest;
    iget-object v3, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$1:Ljava/lang/Object;

    check-cast v3, Lcoil/ComponentRegistry;

    .local v3, "components":Lcoil/ComponentRegistry;
    iget-object v4, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$0:Ljava/lang/Object;

    check-cast v4, Lcoil/intercept/EngineInterceptor;

    .local v4, "this":Lcoil/intercept/EngineInterceptor;
    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p6

    goto :goto_2

    .end local v2    # "request":Lcoil/request/ImageRequest;
    .end local v3    # "components":Lcoil/ComponentRegistry;
    .end local v4    # "this":Lcoil/intercept/EngineInterceptor;
    .end local p1    # "searchIndex":I
    .end local p2    # "fetcher":Lcoil/fetch/Fetcher;
    .end local p3    # "eventListener":Lcoil/EventListener;
    .end local p4    # "options":Lcoil/request/Options;
    .end local p5    # "mappedData":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p6}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, p0

    .line 157
    .local v2, "this":Lcoil/intercept/EngineInterceptor;
    .local p1, "components":Lcoil/ComponentRegistry;
    .local p2, "request":Lcoil/request/ImageRequest;
    .local p3, "mappedData":Ljava/lang/Object;
    .restart local p4    # "options":Lcoil/request/Options;
    .local p5, "eventListener":Lcoil/EventListener;
    const/4 v3, 0x0

    move v4, v3

    move-object v3, p1

    move p1, v4

    move-object v4, p5

    move-object p5, p3

    move-object p3, v4

    move-object v4, v2

    move-object v2, p2

    .line 158
    .end local p2    # "request":Lcoil/request/ImageRequest;
    .local v2, "request":Lcoil/request/ImageRequest;
    .restart local v3    # "components":Lcoil/ComponentRegistry;
    .restart local v4    # "this":Lcoil/intercept/EngineInterceptor;
    .local p1, "searchIndex":I
    .local p3, "eventListener":Lcoil/EventListener;
    .local p5, "mappedData":Ljava/lang/Object;
    :goto_1
    nop

    .line 159
    iget-object p2, v4, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    invoke-virtual {v3, p5, p4, p2, p1}, Lcoil/ComponentRegistry;->newFetcher(Ljava/lang/Object;Lcoil/request/Options;Lcoil/ImageLoader;I)Lkotlin/Pair;

    move-result-object p2

    .line 160
    .local p2, "pair":Lkotlin/Pair;
    if-eqz p2, :cond_5

    .line 161
    invoke-virtual {p2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcoil/fetch/Fetcher;

    .line 162
    .local v5, "fetcher":Lcoil/fetch/Fetcher;
    invoke-virtual {p2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v7, 0x1

    add-int/lit8 p1, v6, 0x1

    .line 164
    .end local p2    # "pair":Lkotlin/Pair;
    invoke-interface {p3, v2, v5, p4}, Lcoil/EventListener;->fetchStart(Lcoil/request/ImageRequest;Lcoil/fetch/Fetcher;Lcoil/request/Options;)V

    .line 165
    iput-object v4, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$0:Ljava/lang/Object;

    iput-object v3, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$1:Ljava/lang/Object;

    iput-object v2, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$2:Ljava/lang/Object;

    iput-object p5, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$3:Ljava/lang/Object;

    iput-object p4, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$4:Ljava/lang/Object;

    iput-object p3, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$5:Ljava/lang/Object;

    iput-object v5, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->L$6:Ljava/lang/Object;

    iput p1, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->I$0:I

    iput v7, v0, Lcoil/intercept/EngineInterceptor$fetch$1;->label:I

    invoke-interface {v5, v0}, Lcoil/fetch/Fetcher;->fetch(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_1

    .line 149
    return-object v1

    .line 165
    :cond_1
    move-object v8, p6

    move-object p6, p2

    move-object p2, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, v8

    .line 149
    .end local v2    # "request":Lcoil/request/ImageRequest;
    .end local p6    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    .local v1, "$continuation":Lkotlin/coroutines/Continuation;
    .local v3, "request":Lcoil/request/ImageRequest;
    .local v4, "components":Lcoil/ComponentRegistry;
    .local v5, "this":Lcoil/intercept/EngineInterceptor;
    .local p2, "fetcher":Lcoil/fetch/Fetcher;
    :goto_2
    check-cast p6, Lcoil/fetch/FetchResult;

    .line 166
    .local p6, "result":Lcoil/fetch/FetchResult;
    nop

    .line 167
    :try_start_0
    invoke-interface {p3, v3, p2, p4, p6}, Lcoil/EventListener;->fetchEnd(Lcoil/request/ImageRequest;Lcoil/fetch/Fetcher;Lcoil/request/Options;Lcoil/fetch/FetchResult;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 174
    .end local p2    # "fetcher":Lcoil/fetch/Fetcher;
    if-eqz p6, :cond_2

    .line 175
    move-object p2, p6

    .line 176
    .local p2, "fetchResult":Lcoil/fetch/FetchResult;
    nop

    .line 179
    .end local p6    # "result":Lcoil/fetch/FetchResult;
    return-object p2

    .line 174
    .end local p2    # "fetchResult":Lcoil/fetch/FetchResult;
    .restart local p6    # "result":Lcoil/fetch/FetchResult;
    :cond_2
    move-object p6, v0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    goto :goto_1

    .line 168
    .end local v3    # "request":Lcoil/request/ImageRequest;
    .end local v4    # "components":Lcoil/ComponentRegistry;
    .end local v5    # "this":Lcoil/intercept/EngineInterceptor;
    .end local p1    # "searchIndex":I
    .end local p3    # "eventListener":Lcoil/EventListener;
    .end local p4    # "options":Lcoil/request/Options;
    .end local p5    # "mappedData":Ljava/lang/Object;
    :catchall_0
    move-exception p1

    .line 170
    .local p1, "throwable":Ljava/lang/Throwable;
    instance-of p2, p6, Lcoil/fetch/SourceResult;

    if-eqz p2, :cond_3

    move-object p2, p6

    check-cast p2, Lcoil/fetch/SourceResult;

    goto :goto_3

    .end local p6    # "result":Lcoil/fetch/FetchResult;
    :cond_3
    const/4 p2, 0x0

    :goto_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Lcoil/fetch/SourceResult;->getSource()Lcoil/decode/ImageSource;

    move-result-object p2

    if-eqz p2, :cond_4

    check-cast p2, Ljava/io/Closeable;

    invoke-static {p2}, Lcoil/util/-Utils;->closeQuietly(Ljava/io/Closeable;)V

    .line 171
    :cond_4
    throw p1

    .line 303
    .end local v1    # "$continuation":Lkotlin/coroutines/Continuation;
    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v2    # "request":Lcoil/request/ImageRequest;
    .local v3, "components":Lcoil/ComponentRegistry;
    .local v4, "this":Lcoil/intercept/EngineInterceptor;
    .local p1, "searchIndex":I
    .local p2, "pair":Lkotlin/Pair;
    .restart local p3    # "eventListener":Lcoil/EventListener;
    .restart local p4    # "options":Lcoil/request/Options;
    .restart local p5    # "mappedData":Ljava/lang/Object;
    .local p6, "$result":Ljava/lang/Object;
    :cond_5
    nop

    .end local p2    # "pair":Lkotlin/Pair;
    const/4 p2, 0x0

    .line 160
    .local p2, "$i$a$-checkNotNull-EngineInterceptor$fetch$2":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to create a fetcher that supports: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .end local p2    # "$i$a$-checkNotNull-EngineInterceptor$fetch$2":I
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public intercept(Lcoil/intercept/Interceptor$Chain;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/intercept/Interceptor$Chain;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcoil/request/ImageResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcoil/intercept/EngineInterceptor$intercept$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcoil/intercept/EngineInterceptor$intercept$1;

    iget v1, v0, Lcoil/intercept/EngineInterceptor$intercept$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget p2, v0, Lcoil/intercept/EngineInterceptor$intercept$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lcoil/intercept/EngineInterceptor$intercept$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcoil/intercept/EngineInterceptor$intercept$1;

    invoke-direct {v0, p0, p2}, Lcoil/intercept/EngineInterceptor$intercept$1;-><init>(Lcoil/intercept/EngineInterceptor;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object p2, v0

    .local p2, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v1, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 49
    iget v2, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->label:I

    packed-switch v2, :pswitch_data_0

    .end local v1    # "$result":Ljava/lang/Object;
    .end local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local p2    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    iget-object p1, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->L$1:Ljava/lang/Object;

    check-cast p1, Lcoil/intercept/Interceptor$Chain;

    .local p1, "chain":Lcoil/intercept/Interceptor$Chain;
    iget-object v0, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->L$0:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcoil/intercept/EngineInterceptor;

    .local v2, "this":Lcoil/intercept/EngineInterceptor;
    :try_start_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto/16 :goto_2

    .line 91
    :catchall_0
    move-exception v0

    goto/16 :goto_3

    .line 49
    .end local v2    # "this":Lcoil/intercept/EngineInterceptor;
    .end local p1    # "chain":Lcoil/intercept/Interceptor$Chain;
    :pswitch_1
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, p0

    .local v4, "this":Lcoil/intercept/EngineInterceptor;
    move-object v10, p1

    .line 50
    .local v10, "chain":Lcoil/intercept/Interceptor$Chain;
    nop

    .line 51
    :try_start_1
    invoke-interface {v10}, Lcoil/intercept/Interceptor$Chain;->getRequest()Lcoil/request/ImageRequest;

    move-result-object v5

    .line 52
    .local v5, "request":Lcoil/request/ImageRequest;
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getData()Ljava/lang/Object;

    move-result-object p1

    .line 53
    .local p1, "data":Ljava/lang/Object;
    invoke-interface {v10}, Lcoil/intercept/Interceptor$Chain;->getSize()Lcoil/size/Size;

    move-result-object v2

    .line 54
    .local v2, "size":Lcoil/size/Size;
    invoke-static {v10}, Lcoil/util/-Utils;->getEventListener(Lcoil/intercept/Interceptor$Chain;)Lcoil/EventListener;

    move-result-object v8

    .line 55
    .local v8, "eventListener":Lcoil/EventListener;
    iget-object v3, v4, Lcoil/intercept/EngineInterceptor;->requestService:Lcoil/request/RequestService;

    invoke-virtual {v3, v5, v2}, Lcoil/request/RequestService;->options(Lcoil/request/ImageRequest;Lcoil/size/Size;)Lcoil/request/Options;

    move-result-object v7

    .line 56
    .local v7, "options":Lcoil/request/Options;
    invoke-virtual {v7}, Lcoil/request/Options;->getScale()Lcoil/size/Scale;

    move-result-object v3

    .line 59
    .local v3, "scale":Lcoil/size/Scale;
    invoke-interface {v8, v5, p1}, Lcoil/EventListener;->mapStart(Lcoil/request/ImageRequest;Ljava/lang/Object;)V

    .line 60
    iget-object v6, v4, Lcoil/intercept/EngineInterceptor;->imageLoader:Lcoil/ImageLoader;

    invoke-interface {v6}, Lcoil/ImageLoader;->getComponents()Lcoil/ComponentRegistry;

    move-result-object v6

    invoke-virtual {v6, p1, v7}, Lcoil/ComponentRegistry;->map(Ljava/lang/Object;Lcoil/request/Options;)Ljava/lang/Object;

    move-result-object v6

    .line 61
    .end local p1    # "data":Ljava/lang/Object;
    .local v6, "mappedData":Ljava/lang/Object;
    invoke-interface {v8, v5, v6}, Lcoil/EventListener;->mapEnd(Lcoil/request/ImageRequest;Ljava/lang/Object;)V

    .line 64
    iget-object p1, v4, Lcoil/intercept/EngineInterceptor;->memoryCacheService:Lcoil/memory/MemoryCacheService;

    invoke-virtual {p1, v5, v6, v7, v8}, Lcoil/memory/MemoryCacheService;->newCacheKey(Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;)Lcoil/memory/MemoryCache$Key;

    move-result-object v9

    .line 65
    .local v9, "cacheKey":Lcoil/memory/MemoryCache$Key;
    if-eqz v9, :cond_1

    move-object p1, v9

    .line 303
    .local p1, "it":Lcoil/memory/MemoryCache$Key;
    const/4 v11, 0x0

    .line 65
    .local v11, "$i$a$-let-EngineInterceptor$intercept$cacheValue$1":I
    iget-object v12, v4, Lcoil/intercept/EngineInterceptor;->memoryCacheService:Lcoil/memory/MemoryCacheService;

    invoke-virtual {v12, v5, p1, v2, v3}, Lcoil/memory/MemoryCacheService;->getCacheValue(Lcoil/request/ImageRequest;Lcoil/memory/MemoryCache$Key;Lcoil/size/Size;Lcoil/size/Scale;)Lcoil/memory/MemoryCache$Value;

    move-result-object v12

    .end local v2    # "size":Lcoil/size/Size;
    .end local v3    # "scale":Lcoil/size/Scale;
    .end local v11    # "$i$a$-let-EngineInterceptor$intercept$cacheValue$1":I
    .end local p1    # "it":Lcoil/memory/MemoryCache$Key;
    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    .line 68
    .local v12, "cacheValue":Lcoil/memory/MemoryCache$Value;
    :goto_1
    if-eqz v12, :cond_2

    .line 69
    .end local v6    # "mappedData":Ljava/lang/Object;
    .end local v7    # "options":Lcoil/request/Options;
    .end local v8    # "eventListener":Lcoil/EventListener;
    iget-object p1, v4, Lcoil/intercept/EngineInterceptor;->memoryCacheService:Lcoil/memory/MemoryCacheService;

    invoke-virtual {p1, v10, v5, v9, v12}, Lcoil/memory/MemoryCacheService;->newResult(Lcoil/intercept/Interceptor$Chain;Lcoil/request/ImageRequest;Lcoil/memory/MemoryCache$Key;Lcoil/memory/MemoryCache$Value;)Lcoil/request/SuccessResult;

    move-result-object p1

    return-object p1

    .line 73
    .end local v12    # "cacheValue":Lcoil/memory/MemoryCache$Value;
    .restart local v6    # "mappedData":Ljava/lang/Object;
    .restart local v7    # "options":Lcoil/request/Options;
    .restart local v8    # "eventListener":Lcoil/EventListener;
    :cond_2
    invoke-virtual {v5}, Lcoil/request/ImageRequest;->getFetcherDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lcoil/intercept/EngineInterceptor$intercept$2;

    const/4 v11, 0x0

    invoke-direct/range {v3 .. v11}, Lcoil/intercept/EngineInterceptor$intercept$2;-><init>(Lcoil/intercept/EngineInterceptor;Lcoil/request/ImageRequest;Ljava/lang/Object;Lcoil/request/Options;Lcoil/EventListener;Lcoil/memory/MemoryCache$Key;Lcoil/intercept/Interceptor$Chain;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    iput-object v4, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->L$0:Ljava/lang/Object;

    iput-object v10, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->L$1:Ljava/lang/Object;

    const/4 v2, 0x1

    iput v2, p2, Lcoil/intercept/EngineInterceptor$intercept$1;->label:I

    invoke-static {p1, v3, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .end local v5    # "request":Lcoil/request/ImageRequest;
    .end local v6    # "mappedData":Ljava/lang/Object;
    .end local v7    # "options":Lcoil/request/Options;
    .end local v8    # "eventListener":Lcoil/EventListener;
    .end local v9    # "cacheKey":Lcoil/memory/MemoryCache$Key;
    if-ne p1, v0, :cond_3

    .line 49
    return-object v0

    .line 73
    :cond_3
    move-object v0, p1

    move-object v2, v4

    move-object p1, v10

    .line 91
    .end local v4    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v10    # "chain":Lcoil/intercept/Interceptor$Chain;
    .local v2, "this":Lcoil/intercept/EngineInterceptor;
    .local p1, "chain":Lcoil/intercept/Interceptor$Chain;
    :goto_2
    return-object v0

    .end local v2    # "this":Lcoil/intercept/EngineInterceptor;
    .end local p1    # "chain":Lcoil/intercept/Interceptor$Chain;
    .restart local v4    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local v10    # "chain":Lcoil/intercept/Interceptor$Chain;
    :catchall_1
    move-exception v0

    move-object v2, v4

    move-object p1, v10

    .line 92
    .end local v4    # "this":Lcoil/intercept/EngineInterceptor;
    .end local v10    # "chain":Lcoil/intercept/Interceptor$Chain;
    .local v0, "throwable":Ljava/lang/Throwable;
    .restart local v2    # "this":Lcoil/intercept/EngineInterceptor;
    .restart local p1    # "chain":Lcoil/intercept/Interceptor$Chain;
    :goto_3
    instance-of v3, v0, Ljava/util/concurrent/CancellationException;

    if-nez v3, :cond_4

    .line 95
    iget-object v3, v2, Lcoil/intercept/EngineInterceptor;->requestService:Lcoil/request/RequestService;

    invoke-interface {p1}, Lcoil/intercept/Interceptor$Chain;->getRequest()Lcoil/request/ImageRequest;

    move-result-object v4

    invoke-virtual {v3, v4, v0}, Lcoil/request/RequestService;->errorResult(Lcoil/request/ImageRequest;Ljava/lang/Throwable;)Lcoil/request/ErrorResult;

    move-result-object v3

    return-object v3

    .line 93
    :cond_4
    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final transform$coil_base_release(Lcoil/intercept/EngineInterceptor$ExecuteResult;Lcoil/request/ImageRequest;Lcoil/request/Options;Lcoil/EventListener;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p1, "result"    # Lcoil/intercept/EngineInterceptor$ExecuteResult;
    .param p2, "request"    # Lcoil/request/ImageRequest;
    .param p3, "options"    # Lcoil/request/Options;
    .param p4, "eventListener"    # Lcoil/EventListener;
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/intercept/EngineInterceptor$ExecuteResult;",
            "Lcoil/request/ImageRequest;",
            "Lcoil/request/Options;",
            "Lcoil/EventListener;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcoil/intercept/EngineInterceptor$ExecuteResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 225
    invoke-virtual {p2}, Lcoil/request/ImageRequest;->getTransformations()Ljava/util/List;

    move-result-object v4

    .line 226
    .local v4, "transformations":Ljava/util/List;
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 229
    :cond_0
    invoke-virtual {p1}, Lcoil/intercept/EngineInterceptor$ExecuteResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-nez v0, :cond_3

    invoke-virtual {p2}, Lcoil/request/ImageRequest;->getAllowConversionToBitmap()Z

    move-result v0

    if-nez v0, :cond_3

    .line 230
    iget-object v0, p0, Lcoil/intercept/EngineInterceptor;->logger:Lcoil/util/Logger;

    if-eqz v0, :cond_2

    const-string v1, "EngineInterceptor"

    .local v1, "tag$iv":Ljava/lang/String;
    const/4 v2, 0x4

    .local v0, "$this$log$iv":Lcoil/util/Logger;
    .local v2, "priority$iv":I
    const/4 v3, 0x0

    .line 308
    .local v3, "$i$f$log":I
    invoke-interface {v0}, Lcoil/util/Logger;->getLevel()I

    move-result v5

    if-gt v5, v2, :cond_1

    .line 309
    const/4 v5, 0x0

    .line 231
    .local v5, "$i$a$-log-EngineInterceptor$transform$2":I
    invoke-virtual {p1}, Lcoil/intercept/EngineInterceptor$ExecuteResult;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v6

    .line 232
    .local v6, "type":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "allowConversionToBitmap=false, skipping transformations for type "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x2e

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 309
    .end local v5    # "$i$a$-log-EngineInterceptor$transform$2":I
    .end local v6    # "type":Ljava/lang/String;
    const/4 v6, 0x0

    invoke-interface {v0, v1, v2, v5, v6}, Lcoil/util/Logger;->log(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 311
    :cond_1
    nop

    .line 234
    .end local v0    # "$this$log$iv":Lcoil/util/Logger;
    .end local v1    # "tag$iv":Ljava/lang/String;
    .end local v2    # "priority$iv":I
    .end local v3    # "$i$f$log":I
    :cond_2
    return-object p1

    .line 238
    :cond_3
    invoke-virtual {p2}, Lcoil/request/ImageRequest;->getTransformationDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lcoil/intercept/EngineInterceptor$transform$3;

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v6, p2

    move-object v3, p3

    move-object v5, p4

    .end local p1    # "result":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    .end local p2    # "request":Lcoil/request/ImageRequest;
    .end local p3    # "options":Lcoil/request/Options;
    .end local p4    # "eventListener":Lcoil/EventListener;
    .local v2, "result":Lcoil/intercept/EngineInterceptor$ExecuteResult;
    .local v3, "options":Lcoil/request/Options;
    .local v5, "eventListener":Lcoil/EventListener;
    .local v6, "request":Lcoil/request/ImageRequest;
    invoke-direct/range {v0 .. v7}, Lcoil/intercept/EngineInterceptor$transform$3;-><init>(Lcoil/intercept/EngineInterceptor;Lcoil/intercept/EngineInterceptor$ExecuteResult;Lcoil/request/Options;Ljava/util/List;Lcoil/EventListener;Lcoil/request/ImageRequest;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {v8, v0, p5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
