.class public final Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;
.super Ljava/lang/Object;
.source "AccountDao_Impl.kt"

# interfaces
.implements Lcom/dpan/kickmultiviewer/data/AccountDao;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0007\u0018\u0000 $2\u00020\u0001:\u0001$B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0008H\u0096@\u00a2\u0006\u0002\u0010\u0011J\u0016\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0013\u001a\u00020\nH\u0096@\u00a2\u0006\u0002\u0010\u0014J\u0016\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0008H\u0096@\u00a2\u0006\u0002\u0010\u0011J\u0016\u0010\u0016\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0008H\u0096@\u00a2\u0006\u0002\u0010\u0011J\u0014\u0010\u0017\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00080\u00190\u0018H\u0016J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u001b\u001a\u00020\u001cH\u0096@\u00a2\u0006\u0002\u0010\u001dJ\u001c\u0010\u001e\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u001c0\u00190\u00182\u0006\u0010\u001b\u001a\u00020\u001cH\u0016J\u0016\u0010\u001f\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u001cH\u0096@\u00a2\u0006\u0002\u0010\u001dJ\u001e\u0010 \u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010!\u001a\u00020\u001cH\u0096@\u00a2\u0006\u0002\u0010\"J\u0016\u0010#\u001a\u00020\u000f2\u0006\u0010\u001b\u001a\u00020\u001cH\u0096@\u00a2\u0006\u0002\u0010\u001dR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\n0\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\r\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;",
        "Lcom/dpan/kickmultiviewer/data/AccountDao;",
        "__db",
        "Landroidx/room/RoomDatabase;",
        "<init>",
        "(Landroidx/room/RoomDatabase;)V",
        "__insertAdapterOfAccountEntity",
        "Landroidx/room/EntityInsertAdapter;",
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        "__insertAdapterOfWatchedChannelEntity",
        "Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;",
        "__deleteAdapterOfAccountEntity",
        "Landroidx/room/EntityDeleteOrUpdateAdapter;",
        "__updateAdapterOfAccountEntity",
        "insert",
        "",
        "account",
        "(Lcom/dpan/kickmultiviewer/data/AccountEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "addWatched",
        "entity",
        "(Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "delete",
        "update",
        "observeAll",
        "Lkotlinx/coroutines/flow/Flow;",
        "",
        "byId",
        "id",
        "",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "observeWatched",
        "deleteById",
        "removeWatched",
        "slug",
        "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "clearWatched",
        "Companion",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$Companion;


# instance fields
.field private final __db:Landroidx/room/RoomDatabase;

.field private final __deleteAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeleteOrUpdateAdapter<",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertAdapterOfAccountEntity:Landroidx/room/EntityInsertAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertAdapter<",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __insertAdapterOfWatchedChannelEntity:Landroidx/room/EntityInsertAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityInsertAdapter<",
            "Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;",
            ">;"
        }
    .end annotation
.end field

.field private final __updateAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/room/EntityDeleteOrUpdateAdapter<",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->Companion:Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroidx/room/RoomDatabase;)V
    .locals 1
    .param p1, "__db"    # Landroidx/room/RoomDatabase;

    const-string v0, "__db"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    nop

    .line 38
    iput-object p1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 39
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$1;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$1;-><init>()V

    check-cast v0, Landroidx/room/EntityInsertAdapter;

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__insertAdapterOfAccountEntity:Landroidx/room/EntityInsertAdapter;

    .line 107
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$2;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$2;-><init>()V

    check-cast v0, Landroidx/room/EntityInsertAdapter;

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__insertAdapterOfWatchedChannelEntity:Landroidx/room/EntityInsertAdapter;

    .line 118
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$3;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$3;-><init>()V

    check-cast v0, Landroidx/room/EntityDeleteOrUpdateAdapter;

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__deleteAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;

    .line 125
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$4;

    invoke-direct {v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$4;-><init>()V

    check-cast v0, Landroidx/room/EntityDeleteOrUpdateAdapter;

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__updateAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;

    .line 194
    nop

    .line 25
    return-void
.end method

.method static final addWatched$lambda$1(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;
    .param p1, "$entity"    # Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 203
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__insertAdapterOfWatchedChannelEntity:Landroidx/room/EntityInsertAdapter;

    invoke-virtual {v0, p2, p1}, Landroidx/room/EntityInsertAdapter;->insert(Landroidx/sqlite/SQLiteConnection;Ljava/lang/Object;)V

    .line 204
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final byId$lambda$5(Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .locals 40
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "$id"    # Ljava/lang/String;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    move-object/from16 v1, p2

    const-string v0, "_connection"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 321
    move-object/from16 v2, p0

    invoke-interface {v1, v2}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v3

    .line 322
    .local v3, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 323
    const/4 v0, 0x1

    .line 324
    .local v0, "_argIndex":I
    move-object/from16 v4, p1

    :try_start_0
    invoke-interface {v3, v0, v4}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 325
    const-string v5, "id"

    invoke-static {v3, v5}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v5

    .line 326
    .local v5, "_columnIndexOfId":I
    const-string v6, "name"

    invoke-static {v3, v6}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v6

    .line 327
    .local v6, "_columnIndexOfName":I
    const-string v7, "avatarColor"

    invoke-static {v3, v7}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v7

    .line 328
    .local v7, "_columnIndexOfAvatarColor":I
    const-string v8, "online"

    invoke-static {v3, v8}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v8

    .line 329
    .local v8, "_columnIndexOfOnline":I
    const-string v9, "channelUrl"

    invoke-static {v3, v9}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v9

    .line 330
    .local v9, "_columnIndexOfChannelUrl":I
    const-string v10, "proxyType"

    invoke-static {v3, v10}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v10

    .line 331
    .local v10, "_columnIndexOfProxyType":I
    const-string v11, "proxyHost"

    invoke-static {v3, v11}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v11

    .line 332
    .local v11, "_columnIndexOfProxyHost":I
    const-string v12, "proxyPort"

    invoke-static {v3, v12}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v12

    .line 333
    .local v12, "_columnIndexOfProxyPort":I
    const-string v13, "proxyUsername"

    invoke-static {v3, v13}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v13

    .line 334
    .local v13, "_columnIndexOfProxyUsername":I
    const-string v14, "proxyPassword"

    invoke-static {v3, v14}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v14

    .line 335
    .local v14, "_columnIndexOfProxyPassword":I
    const-string v15, "userAgent"

    invoke-static {v3, v15}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v15

    .line 336
    .local v15, "_columnIndexOfUserAgent":I
    move/from16 v16, v0

    .end local v0    # "_argIndex":I
    .local v16, "_argIndex":I
    const-string v0, "notes"

    invoke-static {v3, v0}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v0

    .line 337
    .local v0, "_columnIndexOfNotes":I
    const-string v1, "group"

    invoke-static {v3, v1}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v1

    .line 338
    .local v1, "_columnIndexOfGroup":I
    const-string v2, "createdAt"

    invoke-static {v3, v2}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v2

    .line 339
    .local v2, "_columnIndexOfCreatedAt":I
    const-string v4, "lastLoginAt"

    invoke-static {v3, v4}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v4

    .line 340
    .local v4, "_columnIndexOfLastLoginAt":I
    const/16 v17, 0x0

    .line 341
    .local v17, "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->step()Z

    move-result v18

    if-eqz v18, :cond_a

    .line 342
    const/16 v18, 0x0

    .line 343
    .local v18, "_tmpId":Ljava/lang/String;
    invoke-interface {v3, v5}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v21, v19

    .line 344
    .end local v18    # "_tmpId":Ljava/lang/String;
    .local v21, "_tmpId":Ljava/lang/String;
    const/16 v18, 0x0

    .line 345
    .local v18, "_tmpName":Ljava/lang/String;
    invoke-interface {v3, v6}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v22

    .line 346
    .end local v18    # "_tmpName":Ljava/lang/String;
    .local v22, "_tmpName":Ljava/lang/String;
    const-wide/16 v18, 0x0

    .line 347
    .local v18, "_tmpAvatarColor":J
    invoke-interface {v3, v7}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v23

    .line 348
    .end local v18    # "_tmpAvatarColor":J
    .local v23, "_tmpAvatarColor":J
    const/16 v18, 0x0

    .line 349
    .local v18, "_tmpOnline":Z
    const/16 v19, 0x0

    .line 350
    .local v19, "_tmp":I
    move/from16 v38, v5

    move/from16 v39, v6

    .end local v5    # "_columnIndexOfId":I
    .end local v6    # "_columnIndexOfName":I
    .local v38, "_columnIndexOfId":I
    .local v39, "_columnIndexOfName":I
    invoke-interface {v3, v8}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v5

    long-to-int v5, v5

    .line 351
    .end local v19    # "_tmp":I
    .local v5, "_tmp":I
    if-eqz v5, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    move/from16 v25, v6

    .line 352
    .end local v18    # "_tmpOnline":Z
    .local v25, "_tmpOnline":Z
    const/4 v6, 0x0

    .line 353
    .local v6, "_tmpChannelUrl":Ljava/lang/String;
    invoke-interface {v3, v9}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v26

    .line 354
    .end local v6    # "_tmpChannelUrl":Ljava/lang/String;
    .local v26, "_tmpChannelUrl":Ljava/lang/String;
    const/4 v6, 0x0

    .line 355
    .local v6, "_tmpProxyType":Ljava/lang/String;
    invoke-interface {v3, v10}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_1

    .line 356
    const/4 v6, 0x0

    move-object/from16 v27, v6

    goto :goto_1

    .line 358
    :cond_1
    invoke-interface {v3, v10}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v6, v18

    move-object/from16 v27, v6

    .line 360
    .end local v6    # "_tmpProxyType":Ljava/lang/String;
    .local v27, "_tmpProxyType":Ljava/lang/String;
    :goto_1
    const/4 v6, 0x0

    .line 361
    .local v6, "_tmpProxyHost":Ljava/lang/String;
    invoke-interface {v3, v11}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_2

    .line 362
    const/4 v6, 0x0

    move-object/from16 v28, v6

    goto :goto_2

    .line 364
    :cond_2
    invoke-interface {v3, v11}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v6, v18

    move-object/from16 v28, v6

    .line 366
    .end local v6    # "_tmpProxyHost":Ljava/lang/String;
    .local v28, "_tmpProxyHost":Ljava/lang/String;
    :goto_2
    const/4 v6, 0x0

    .line 367
    .local v6, "_tmpProxyPort":Ljava/lang/Integer;
    invoke-interface {v3, v12}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_3

    .line 368
    const/4 v6, 0x0

    move/from16 v18, v5

    move-object/from16 v29, v6

    goto :goto_3

    .line 370
    :cond_3
    move/from16 v18, v5

    move-object/from16 v19, v6

    .end local v5    # "_tmp":I
    .end local v6    # "_tmpProxyPort":Ljava/lang/Integer;
    .local v18, "_tmp":I
    .local v19, "_tmpProxyPort":Ljava/lang/Integer;
    invoke-interface {v3, v12}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v6, v5

    move-object/from16 v29, v6

    .line 372
    .end local v19    # "_tmpProxyPort":Ljava/lang/Integer;
    .local v29, "_tmpProxyPort":Ljava/lang/Integer;
    :goto_3
    const/4 v5, 0x0

    .line 373
    .local v5, "_tmpProxyUsername":Ljava/lang/String;
    invoke-interface {v3, v13}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 374
    const/4 v5, 0x0

    move-object/from16 v30, v5

    goto :goto_4

    .line 376
    :cond_4
    invoke-interface {v3, v13}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v30, v5

    .line 378
    .end local v5    # "_tmpProxyUsername":Ljava/lang/String;
    .local v30, "_tmpProxyUsername":Ljava/lang/String;
    :goto_4
    const/4 v5, 0x0

    .line 379
    .local v5, "_tmpProxyPassword":Ljava/lang/String;
    invoke-interface {v3, v14}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 380
    const/4 v5, 0x0

    move-object/from16 v31, v5

    goto :goto_5

    .line 382
    :cond_5
    invoke-interface {v3, v14}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v31, v5

    .line 384
    .end local v5    # "_tmpProxyPassword":Ljava/lang/String;
    .local v31, "_tmpProxyPassword":Ljava/lang/String;
    :goto_5
    const/4 v5, 0x0

    .line 385
    .local v5, "_tmpUserAgent":Ljava/lang/String;
    invoke-interface {v3, v15}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 386
    const/4 v5, 0x0

    move-object/from16 v32, v5

    goto :goto_6

    .line 388
    :cond_6
    invoke-interface {v3, v15}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v32, v5

    .line 390
    .end local v5    # "_tmpUserAgent":Ljava/lang/String;
    .local v32, "_tmpUserAgent":Ljava/lang/String;
    :goto_6
    const/4 v5, 0x0

    .line 391
    .local v5, "_tmpNotes":Ljava/lang/String;
    invoke-interface {v3, v0}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 392
    const/4 v5, 0x0

    move-object/from16 v33, v5

    goto :goto_7

    .line 394
    :cond_7
    invoke-interface {v3, v0}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v33, v5

    .line 396
    .end local v5    # "_tmpNotes":Ljava/lang/String;
    .local v33, "_tmpNotes":Ljava/lang/String;
    :goto_7
    const/4 v5, 0x0

    .line 397
    .local v5, "_tmpGroup":Ljava/lang/String;
    invoke-interface {v3, v1}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 398
    const/4 v5, 0x0

    move-object/from16 v34, v5

    goto :goto_8

    .line 400
    :cond_8
    invoke-interface {v3, v1}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v34, v5

    .line 402
    .end local v5    # "_tmpGroup":Ljava/lang/String;
    .local v34, "_tmpGroup":Ljava/lang/String;
    :goto_8
    const-wide/16 v5, 0x0

    .line 403
    .local v5, "_tmpCreatedAt":J
    invoke-interface {v3, v2}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v35

    .line 404
    .end local v5    # "_tmpCreatedAt":J
    .local v35, "_tmpCreatedAt":J
    const/4 v5, 0x0

    .line 405
    .local v5, "_tmpLastLoginAt":Ljava/lang/Long;
    invoke-interface {v3, v4}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 406
    const/4 v5, 0x0

    move-object/from16 v37, v5

    goto :goto_9

    .line 408
    :cond_9
    invoke-interface {v3, v4}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    move-object v5, v6

    move-object/from16 v37, v5

    .line 411
    .end local v5    # "_tmpLastLoginAt":Ljava/lang/Long;
    .local v37, "_tmpLastLoginAt":Ljava/lang/Long;
    :goto_9
    new-instance v20, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    invoke-direct/range {v20 .. v37}, Lcom/dpan/kickmultiviewer/data/AccountEntity;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 410
    nop

    .end local v17    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .end local v18    # "_tmp":I
    .end local v21    # "_tmpId":Ljava/lang/String;
    .end local v22    # "_tmpName":Ljava/lang/String;
    .end local v23    # "_tmpAvatarColor":J
    .end local v25    # "_tmpOnline":Z
    .end local v26    # "_tmpChannelUrl":Ljava/lang/String;
    .end local v27    # "_tmpProxyType":Ljava/lang/String;
    .end local v28    # "_tmpProxyHost":Ljava/lang/String;
    .end local v29    # "_tmpProxyPort":Ljava/lang/Integer;
    .end local v30    # "_tmpProxyUsername":Ljava/lang/String;
    .end local v31    # "_tmpProxyPassword":Ljava/lang/String;
    .end local v32    # "_tmpUserAgent":Ljava/lang/String;
    .end local v33    # "_tmpNotes":Ljava/lang/String;
    .end local v34    # "_tmpGroup":Ljava/lang/String;
    .end local v35    # "_tmpCreatedAt":J
    .end local v37    # "_tmpLastLoginAt":Ljava/lang/Long;
    .local v20, "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    goto :goto_a

    .line 413
    .end local v20    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .end local v38    # "_columnIndexOfId":I
    .end local v39    # "_columnIndexOfName":I
    .local v5, "_columnIndexOfId":I
    .local v6, "_columnIndexOfName":I
    .restart local v17    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    :cond_a
    move/from16 v38, v5

    move/from16 v39, v6

    .end local v5    # "_columnIndexOfId":I
    .end local v6    # "_columnIndexOfName":I
    .restart local v38    # "_columnIndexOfId":I
    .restart local v39    # "_columnIndexOfName":I
    const/16 v20, 0x0

    .line 415
    .end local v17    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .restart local v20    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    :goto_a
    nop

    .line 417
    .end local v0    # "_columnIndexOfNotes":I
    .end local v1    # "_columnIndexOfGroup":I
    .end local v2    # "_columnIndexOfCreatedAt":I
    .end local v4    # "_columnIndexOfLastLoginAt":I
    .end local v7    # "_columnIndexOfAvatarColor":I
    .end local v8    # "_columnIndexOfOnline":I
    .end local v9    # "_columnIndexOfChannelUrl":I
    .end local v10    # "_columnIndexOfProxyType":I
    .end local v11    # "_columnIndexOfProxyHost":I
    .end local v12    # "_columnIndexOfProxyPort":I
    .end local v13    # "_columnIndexOfProxyUsername":I
    .end local v14    # "_columnIndexOfProxyPassword":I
    .end local v15    # "_columnIndexOfUserAgent":I
    .end local v16    # "_argIndex":I
    .end local v20    # "_result":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .end local v38    # "_columnIndexOfId":I
    .end local v39    # "_columnIndexOfName":I
    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 418
    return-object v20

    .line 417
    :catchall_0
    move-exception v0

    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v0
.end method

.method static final clearWatched$lambda$9(Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 2
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "$id"    # Ljava/lang/String;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 476
    invoke-interface {p2, p0}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v0

    .line 477
    .local v0, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 478
    const/4 v1, 0x1

    .line 479
    .local v1, "_argIndex":I
    :try_start_0
    invoke-interface {v0, v1, p1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 480
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->step()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 482
    .end local v1    # "_argIndex":I
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 483
    nop

    .line 484
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 482
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v1
.end method

.method static final delete$lambda$2(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;
    .param p1, "$account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 208
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__deleteAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;

    invoke-virtual {v0, p2, p1}, Landroidx/room/EntityDeleteOrUpdateAdapter;->handle(Landroidx/sqlite/SQLiteConnection;Ljava/lang/Object;)I

    .line 209
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final deleteById$lambda$7(Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 2
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "$id"    # Ljava/lang/String;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 446
    invoke-interface {p2, p0}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v0

    .line 447
    .local v0, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 448
    const/4 v1, 0x1

    .line 449
    .local v1, "_argIndex":I
    :try_start_0
    invoke-interface {v0, v1, p1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 450
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->step()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 452
    .end local v1    # "_argIndex":I
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 453
    nop

    .line 454
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 452
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v1
.end method

.method static final insert$lambda$0(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;
    .param p1, "$account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__insertAdapterOfAccountEntity:Landroidx/room/EntityInsertAdapter;

    invoke-virtual {v0, p2, p1}, Landroidx/room/EntityInsertAdapter;->insert(Landroidx/sqlite/SQLiteConnection;Ljava/lang/Object;)V

    .line 199
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final observeAll$lambda$4(Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Ljava/util/List;
    .locals 40
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    move-object/from16 v1, p1

    const-string v0, "_connection"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    move-object/from16 v2, p0

    invoke-interface {v1, v2}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v3

    .line 220
    .local v3, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 221
    :try_start_0
    const-string v0, "id"

    invoke-static {v3, v0}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v0

    .line 222
    .local v0, "_columnIndexOfId":I
    const-string v4, "name"

    invoke-static {v3, v4}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v4

    .line 223
    .local v4, "_columnIndexOfName":I
    const-string v5, "avatarColor"

    invoke-static {v3, v5}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v5

    .line 224
    .local v5, "_columnIndexOfAvatarColor":I
    const-string v6, "online"

    invoke-static {v3, v6}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v6

    .line 225
    .local v6, "_columnIndexOfOnline":I
    const-string v7, "channelUrl"

    invoke-static {v3, v7}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v7

    .line 226
    .local v7, "_columnIndexOfChannelUrl":I
    const-string v8, "proxyType"

    invoke-static {v3, v8}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v8

    .line 227
    .local v8, "_columnIndexOfProxyType":I
    const-string v9, "proxyHost"

    invoke-static {v3, v9}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v9

    .line 228
    .local v9, "_columnIndexOfProxyHost":I
    const-string v10, "proxyPort"

    invoke-static {v3, v10}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v10

    .line 229
    .local v10, "_columnIndexOfProxyPort":I
    const-string v11, "proxyUsername"

    invoke-static {v3, v11}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v11

    .line 230
    .local v11, "_columnIndexOfProxyUsername":I
    const-string v12, "proxyPassword"

    invoke-static {v3, v12}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v12

    .line 231
    .local v12, "_columnIndexOfProxyPassword":I
    const-string v13, "userAgent"

    invoke-static {v3, v13}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v13

    .line 232
    .local v13, "_columnIndexOfUserAgent":I
    const-string v14, "notes"

    invoke-static {v3, v14}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v14

    .line 233
    .local v14, "_columnIndexOfNotes":I
    const-string v15, "group"

    invoke-static {v3, v15}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v15

    .line 234
    .local v15, "_columnIndexOfGroup":I
    const-string v1, "createdAt"

    invoke-static {v3, v1}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v1

    .line 235
    .local v1, "_columnIndexOfCreatedAt":I
    const-string v2, "lastLoginAt"

    invoke-static {v3, v2}, Landroidx/room/util/SQLiteStatementUtil;->getColumnIndexOrThrow(Landroidx/sqlite/SQLiteStatement;Ljava/lang/String;)I

    move-result v2

    .line 236
    .local v2, "_columnIndexOfLastLoginAt":I
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    check-cast v16, Ljava/util/List;

    move-object/from16 v17, v16

    .line 237
    .local v17, "_result":Ljava/util/List;
    :goto_0
    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->step()Z

    move-result v16

    if-eqz v16, :cond_a

    .line 238
    const/16 v16, 0x0

    .line 239
    .local v16, "_item":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    const/16 v18, 0x0

    .line 240
    .local v18, "_tmpId":Ljava/lang/String;
    invoke-interface {v3, v0}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v21, v19

    .line 241
    .end local v18    # "_tmpId":Ljava/lang/String;
    .local v21, "_tmpId":Ljava/lang/String;
    const/16 v18, 0x0

    .line 242
    .local v18, "_tmpName":Ljava/lang/String;
    invoke-interface {v3, v4}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v22

    .line 243
    .end local v18    # "_tmpName":Ljava/lang/String;
    .local v22, "_tmpName":Ljava/lang/String;
    const-wide/16 v18, 0x0

    .line 244
    .local v18, "_tmpAvatarColor":J
    invoke-interface {v3, v5}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v23

    .line 245
    .end local v18    # "_tmpAvatarColor":J
    .local v23, "_tmpAvatarColor":J
    const/16 v18, 0x0

    .line 246
    .local v18, "_tmpOnline":Z
    const/16 v19, 0x0

    .line 247
    .local v19, "_tmp":I
    move/from16 v38, v4

    move/from16 v39, v5

    .end local v4    # "_columnIndexOfName":I
    .end local v5    # "_columnIndexOfAvatarColor":I
    .local v38, "_columnIndexOfName":I
    .local v39, "_columnIndexOfAvatarColor":I
    invoke-interface {v3, v6}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v4

    long-to-int v4, v4

    .line 248
    .end local v19    # "_tmp":I
    .local v4, "_tmp":I
    if-eqz v4, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    move/from16 v25, v5

    .line 249
    .end local v18    # "_tmpOnline":Z
    .local v25, "_tmpOnline":Z
    const/4 v5, 0x0

    .line 250
    .local v5, "_tmpChannelUrl":Ljava/lang/String;
    invoke-interface {v3, v7}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v26

    .line 251
    .end local v5    # "_tmpChannelUrl":Ljava/lang/String;
    .local v26, "_tmpChannelUrl":Ljava/lang/String;
    const/4 v5, 0x0

    .line 252
    .local v5, "_tmpProxyType":Ljava/lang/String;
    invoke-interface {v3, v8}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_1

    .line 253
    const/4 v5, 0x0

    move-object/from16 v27, v5

    goto :goto_2

    .line 255
    :cond_1
    invoke-interface {v3, v8}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v5, v18

    move-object/from16 v27, v5

    .line 257
    .end local v5    # "_tmpProxyType":Ljava/lang/String;
    .local v27, "_tmpProxyType":Ljava/lang/String;
    :goto_2
    const/4 v5, 0x0

    .line 258
    .local v5, "_tmpProxyHost":Ljava/lang/String;
    invoke-interface {v3, v9}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_2

    .line 259
    const/4 v5, 0x0

    move-object/from16 v28, v5

    goto :goto_3

    .line 261
    :cond_2
    invoke-interface {v3, v9}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v5, v18

    move-object/from16 v28, v5

    .line 263
    .end local v5    # "_tmpProxyHost":Ljava/lang/String;
    .local v28, "_tmpProxyHost":Ljava/lang/String;
    :goto_3
    const/4 v5, 0x0

    .line 264
    .local v5, "_tmpProxyPort":Ljava/lang/Integer;
    invoke-interface {v3, v10}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v18

    if-eqz v18, :cond_3

    .line 265
    const/4 v5, 0x0

    move/from16 v18, v4

    move-object/from16 v29, v5

    goto :goto_4

    .line 267
    :cond_3
    move/from16 v18, v4

    move-object/from16 v19, v5

    .end local v4    # "_tmp":I
    .end local v5    # "_tmpProxyPort":Ljava/lang/Integer;
    .local v18, "_tmp":I
    .local v19, "_tmpProxyPort":Ljava/lang/Integer;
    invoke-interface {v3, v10}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v5, v4

    move-object/from16 v29, v5

    .line 269
    .end local v19    # "_tmpProxyPort":Ljava/lang/Integer;
    .local v29, "_tmpProxyPort":Ljava/lang/Integer;
    :goto_4
    const/4 v4, 0x0

    .line 270
    .local v4, "_tmpProxyUsername":Ljava/lang/String;
    invoke-interface {v3, v11}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 271
    const/4 v4, 0x0

    move-object/from16 v30, v4

    goto :goto_5

    .line 273
    :cond_4
    invoke-interface {v3, v11}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v30, v4

    .line 275
    .end local v4    # "_tmpProxyUsername":Ljava/lang/String;
    .local v30, "_tmpProxyUsername":Ljava/lang/String;
    :goto_5
    const/4 v4, 0x0

    .line 276
    .local v4, "_tmpProxyPassword":Ljava/lang/String;
    invoke-interface {v3, v12}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 277
    const/4 v4, 0x0

    move-object/from16 v31, v4

    goto :goto_6

    .line 279
    :cond_5
    invoke-interface {v3, v12}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v31, v4

    .line 281
    .end local v4    # "_tmpProxyPassword":Ljava/lang/String;
    .local v31, "_tmpProxyPassword":Ljava/lang/String;
    :goto_6
    const/4 v4, 0x0

    .line 282
    .local v4, "_tmpUserAgent":Ljava/lang/String;
    invoke-interface {v3, v13}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 283
    const/4 v4, 0x0

    move-object/from16 v32, v4

    goto :goto_7

    .line 285
    :cond_6
    invoke-interface {v3, v13}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v32, v4

    .line 287
    .end local v4    # "_tmpUserAgent":Ljava/lang/String;
    .local v32, "_tmpUserAgent":Ljava/lang/String;
    :goto_7
    const/4 v4, 0x0

    .line 288
    .local v4, "_tmpNotes":Ljava/lang/String;
    invoke-interface {v3, v14}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 289
    const/4 v4, 0x0

    move-object/from16 v33, v4

    goto :goto_8

    .line 291
    :cond_7
    invoke-interface {v3, v14}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v33, v4

    .line 293
    .end local v4    # "_tmpNotes":Ljava/lang/String;
    .local v33, "_tmpNotes":Ljava/lang/String;
    :goto_8
    const/4 v4, 0x0

    .line 294
    .local v4, "_tmpGroup":Ljava/lang/String;
    invoke-interface {v3, v15}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 295
    const/4 v4, 0x0

    move-object/from16 v34, v4

    goto :goto_9

    .line 297
    :cond_8
    invoke-interface {v3, v15}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v34, v4

    .line 299
    .end local v4    # "_tmpGroup":Ljava/lang/String;
    .local v34, "_tmpGroup":Ljava/lang/String;
    :goto_9
    const-wide/16 v4, 0x0

    .line 300
    .local v4, "_tmpCreatedAt":J
    invoke-interface {v3, v1}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v35

    .line 301
    .end local v4    # "_tmpCreatedAt":J
    .local v35, "_tmpCreatedAt":J
    const/4 v4, 0x0

    .line 302
    .local v4, "_tmpLastLoginAt":Ljava/lang/Long;
    invoke-interface {v3, v2}, Landroidx/sqlite/SQLiteStatement;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 303
    const/4 v4, 0x0

    move-object/from16 v37, v4

    goto :goto_a

    .line 305
    :cond_9
    invoke-interface {v3, v2}, Landroidx/sqlite/SQLiteStatement;->getLong(I)J

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object v4, v5

    move-object/from16 v37, v4

    .line 308
    .end local v4    # "_tmpLastLoginAt":Ljava/lang/Long;
    .local v37, "_tmpLastLoginAt":Ljava/lang/Long;
    :goto_a
    new-instance v20, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    invoke-direct/range {v20 .. v37}, Lcom/dpan/kickmultiviewer/data/AccountEntity;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;)V

    .line 307
    move-object/from16 v4, v20

    .line 309
    .end local v16    # "_item":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .local v4, "_item":Lcom/dpan/kickmultiviewer/data/AccountEntity;
    move-object/from16 v5, v17

    .end local v17    # "_result":Ljava/util/List;
    .local v5, "_result":Ljava/util/List;
    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v17, v5

    move/from16 v4, v38

    move/from16 v5, v39

    goto/16 :goto_0

    .line 311
    .end local v18    # "_tmp":I
    .end local v21    # "_tmpId":Ljava/lang/String;
    .end local v22    # "_tmpName":Ljava/lang/String;
    .end local v23    # "_tmpAvatarColor":J
    .end local v25    # "_tmpOnline":Z
    .end local v26    # "_tmpChannelUrl":Ljava/lang/String;
    .end local v27    # "_tmpProxyType":Ljava/lang/String;
    .end local v28    # "_tmpProxyHost":Ljava/lang/String;
    .end local v29    # "_tmpProxyPort":Ljava/lang/Integer;
    .end local v30    # "_tmpProxyUsername":Ljava/lang/String;
    .end local v31    # "_tmpProxyPassword":Ljava/lang/String;
    .end local v32    # "_tmpUserAgent":Ljava/lang/String;
    .end local v33    # "_tmpNotes":Ljava/lang/String;
    .end local v34    # "_tmpGroup":Ljava/lang/String;
    .end local v35    # "_tmpCreatedAt":J
    .end local v37    # "_tmpLastLoginAt":Ljava/lang/Long;
    .end local v38    # "_columnIndexOfName":I
    .end local v39    # "_columnIndexOfAvatarColor":I
    .local v4, "_columnIndexOfName":I
    .local v5, "_columnIndexOfAvatarColor":I
    .restart local v17    # "_result":Ljava/util/List;
    :cond_a
    move/from16 v38, v4

    move/from16 v39, v5

    move-object/from16 v5, v17

    .line 313
    .end local v0    # "_columnIndexOfId":I
    .end local v1    # "_columnIndexOfCreatedAt":I
    .end local v2    # "_columnIndexOfLastLoginAt":I
    .end local v4    # "_columnIndexOfName":I
    .end local v5    # "_columnIndexOfAvatarColor":I
    .end local v6    # "_columnIndexOfOnline":I
    .end local v7    # "_columnIndexOfChannelUrl":I
    .end local v8    # "_columnIndexOfProxyType":I
    .end local v9    # "_columnIndexOfProxyHost":I
    .end local v10    # "_columnIndexOfProxyPort":I
    .end local v11    # "_columnIndexOfProxyUsername":I
    .end local v12    # "_columnIndexOfProxyPassword":I
    .end local v13    # "_columnIndexOfUserAgent":I
    .end local v14    # "_columnIndexOfNotes":I
    .end local v15    # "_columnIndexOfGroup":I
    .end local v17    # "_result":Ljava/util/List;
    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 314
    return-object v5

    .line 313
    :catchall_0
    move-exception v0

    invoke-interface {v3}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v0
.end method

.method static final observeWatched$lambda$6(Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Ljava/util/List;
    .locals 5
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "$id"    # Ljava/lang/String;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 426
    invoke-interface {p2, p0}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v0

    .line 427
    .local v0, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 428
    const/4 v1, 0x1

    .line 429
    .local v1, "_argIndex":I
    :try_start_0
    invoke-interface {v0, v1, p1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 430
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 431
    .local v2, "_result":Ljava/util/List;
    :goto_0
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->step()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 432
    const/4 v3, 0x0

    .line 433
    .local v3, "_item":Ljava/lang/String;
    const/4 v4, 0x0

    invoke-interface {v0, v4}, Landroidx/sqlite/SQLiteStatement;->getText(I)Ljava/lang/String;

    move-result-object v4

    .line 434
    .end local v3    # "_item":Ljava/lang/String;
    .local v4, "_item":Ljava/lang/String;
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 436
    .end local v4    # "_item":Ljava/lang/String;
    :cond_0
    nop

    .line 438
    .end local v1    # "_argIndex":I
    .end local v2    # "_result":Ljava/util/List;
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 439
    return-object v2

    .line 438
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v1
.end method

.method static final removeWatched$lambda$8(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 2
    .param p0, "$_sql"    # Ljava/lang/String;
    .param p1, "$id"    # Ljava/lang/String;
    .param p2, "$slug"    # Ljava/lang/String;
    .param p3, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 460
    invoke-interface {p3, p0}, Landroidx/sqlite/SQLiteConnection;->prepare(Ljava/lang/String;)Landroidx/sqlite/SQLiteStatement;

    move-result-object v0

    .line 461
    .local v0, "_stmt":Landroidx/sqlite/SQLiteStatement;
    nop

    .line 462
    const/4 v1, 0x1

    .line 463
    .local v1, "_argIndex":I
    :try_start_0
    invoke-interface {v0, v1, p1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 464
    const/4 v1, 0x2

    .line 465
    invoke-interface {v0, v1, p2}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 466
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->step()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    .end local v1    # "_argIndex":I
    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    .line 469
    nop

    .line 470
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 468
    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroidx/sqlite/SQLiteStatement;->close()V

    throw v1
.end method

.method static final update$lambda$3(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;Landroidx/sqlite/SQLiteConnection;)Lkotlin/Unit;
    .locals 1
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;
    .param p1, "$account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "_connection"    # Landroidx/sqlite/SQLiteConnection;

    const-string v0, "_connection"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__updateAdapterOfAccountEntity:Landroidx/room/EntityDeleteOrUpdateAdapter;

    invoke-virtual {v0, p2, p1}, Landroidx/room/EntityDeleteOrUpdateAdapter;->handle(Landroidx/sqlite/SQLiteConnection;Ljava/lang/Object;)I

    .line 214
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public addWatched(Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .param p1, "entity"    # Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v1, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda8;-><init>(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/WatchedChannelEntity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 204
    return-object v0
.end method

.method public byId(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 319
    const-string v0, "SELECT * FROM accounts WHERE id = ? LIMIT 1"

    .line 320
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v2, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v3, v4, v2, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method public clearWatched(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 474
    const-string v0, "DELETE FROM watched_channels WHERE accountId = ?"

    .line 475
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v2, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v2, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public delete(Lcom/dpan/kickmultiviewer/data/AccountEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .param p1, "account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 206
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 207
    nop

    .line 206
    new-instance v1, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda1;-><init>(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 209
    return-object v0
.end method

.method public deleteById(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 444
    const-string v0, "DELETE FROM accounts WHERE id = ?"

    .line 445
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v2, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda5;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v2, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public insert(Lcom/dpan/kickmultiviewer/data/AccountEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .param p1, "account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 196
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 197
    nop

    .line 196
    new-instance v1, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda4;-><init>(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 199
    return-object v0
.end method

.method public observeAll()Lkotlinx/coroutines/flow/Flow;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            ">;>;"
        }
    .end annotation

    .line 217
    const-string v0, "SELECT * FROM accounts ORDER BY createdAt ASC"

    .line 218
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "accounts"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v4, v2, v3}, Landroidx/room/coroutines/FlowUtil;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    return-object v1
.end method

.method public observeWatched(Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lkotlinx/coroutines/flow/Flow<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 424
    nop

    .line 423
    const-string v0, "SELECT channelSlug FROM watched_channels WHERE accountId = ? ORDER BY addedAt ASC"

    .line 425
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "watched_channels"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda7;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v4, v2, v3}, Landroidx/room/coroutines/FlowUtil;->createFlow(Landroidx/room/RoomDatabase;Z[Ljava/lang/String;Lkotlin/jvm/functions/Function1;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    return-object v1
.end method

.method public removeWatched(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "slug"    # Ljava/lang/String;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 458
    const-string v0, "DELETE FROM watched_channels WHERE accountId = ? AND channelSlug = ?"

    .line 459
    .local v0, "_sql":Ljava/lang/String;
    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    new-instance v2, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0, p1, p2}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v4, v2, p3}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method

.method public update(Lcom/dpan/kickmultiviewer/data/AccountEntity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .param p1, "account"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 211
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;->__db:Landroidx/room/RoomDatabase;

    .line 212
    nop

    .line 211
    new-instance v1, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$$ExternalSyntheticLambda9;-><init>(Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v2, v3, v1, p2}, Landroidx/room/util/DBUtil;->performSuspending(Landroidx/room/RoomDatabase;ZZLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 214
    return-object v0
.end method
