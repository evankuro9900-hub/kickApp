.class public final Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$1;
.super Landroidx/room/EntityInsertAdapter;
.source "AccountDao_Impl.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dpan/kickmultiviewer/data/AccountDao_Impl;-><init>(Landroidx/room/RoomDatabase;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/room/EntityInsertAdapter<",
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0008\u0010\u0003\u001a\u00020\u0004H\u0014J\u0018\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0002H\u0014\u00a8\u0006\n"
    }
    d2 = {
        "com/dpan/kickmultiviewer/data/AccountDao_Impl$1",
        "Landroidx/room/EntityInsertAdapter;",
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        "createQuery",
        "",
        "bind",
        "",
        "statement",
        "Landroidx/sqlite/SQLiteStatement;",
        "entity",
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


# direct methods
.method constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Landroidx/room/EntityInsertAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method protected bind(Landroidx/sqlite/SQLiteStatement;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V
    .locals 13
    .param p1, "statement"    # Landroidx/sqlite/SQLiteStatement;
    .param p2, "entity"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;

    const-string v0, "statement"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "entity"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    const/4 v0, 0x1

    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 45
    const/4 v0, 0x2

    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 46
    const/4 v0, 0x3

    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getAvatarColor()J

    move-result-wide v1

    invoke-interface {p1, v0, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 47
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getOnline()Z

    move-result v0

    .line 48
    .local v0, "_tmp":I
    const/4 v1, 0x4

    int-to-long v2, v0

    invoke-interface {p1, v1, v2, v3}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 49
    const/4 v1, 0x5

    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getChannelUrl()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 50
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyType()Ljava/lang/String;

    move-result-object v1

    .line 51
    .local v1, "_tmpProxyType":Ljava/lang/String;
    const/4 v2, 0x6

    if-nez v1, :cond_0

    .line 52
    invoke-interface {p1, v2}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_0

    .line 54
    :cond_0
    invoke-interface {p1, v2, v1}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 56
    :goto_0
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyHost()Ljava/lang/String;

    move-result-object v2

    .line 57
    .local v2, "_tmpProxyHost":Ljava/lang/String;
    const/4 v3, 0x7

    if-nez v2, :cond_1

    .line 58
    invoke-interface {p1, v3}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_1

    .line 60
    :cond_1
    invoke-interface {p1, v3, v2}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 62
    :goto_1
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyPort()Ljava/lang/Integer;

    move-result-object v3

    .line 63
    .local v3, "_tmpProxyPort":Ljava/lang/Integer;
    const/16 v4, 0x8

    if-nez v3, :cond_2

    .line 64
    invoke-interface {p1, v4}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_2

    .line 66
    :cond_2
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    int-to-long v5, v5

    invoke-interface {p1, v4, v5, v6}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 68
    :goto_2
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyUsername()Ljava/lang/String;

    move-result-object v4

    .line 69
    .local v4, "_tmpProxyUsername":Ljava/lang/String;
    const/16 v5, 0x9

    if-nez v4, :cond_3

    .line 70
    invoke-interface {p1, v5}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_3

    .line 72
    :cond_3
    invoke-interface {p1, v5, v4}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 74
    :goto_3
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyPassword()Ljava/lang/String;

    move-result-object v5

    .line 75
    .local v5, "_tmpProxyPassword":Ljava/lang/String;
    const/16 v6, 0xa

    if-nez v5, :cond_4

    .line 76
    invoke-interface {p1, v6}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_4

    .line 78
    :cond_4
    invoke-interface {p1, v6, v5}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 80
    :goto_4
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getUserAgent()Ljava/lang/String;

    move-result-object v6

    .line 81
    .local v6, "_tmpUserAgent":Ljava/lang/String;
    const/16 v7, 0xb

    if-nez v6, :cond_5

    .line 82
    invoke-interface {p1, v7}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_5

    .line 84
    :cond_5
    invoke-interface {p1, v7, v6}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 86
    :goto_5
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getNotes()Ljava/lang/String;

    move-result-object v7

    .line 87
    .local v7, "_tmpNotes":Ljava/lang/String;
    const/16 v8, 0xc

    if-nez v7, :cond_6

    .line 88
    invoke-interface {p1, v8}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_6

    .line 90
    :cond_6
    invoke-interface {p1, v8, v7}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 92
    :goto_6
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getGroup()Ljava/lang/String;

    move-result-object v8

    .line 93
    .local v8, "_tmpGroup":Ljava/lang/String;
    const/16 v9, 0xd

    if-nez v8, :cond_7

    .line 94
    invoke-interface {p1, v9}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_7

    .line 96
    :cond_7
    invoke-interface {p1, v9, v8}, Landroidx/sqlite/SQLiteStatement;->bindText(ILjava/lang/String;)V

    .line 98
    :goto_7
    const/16 v9, 0xe

    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getCreatedAt()J

    move-result-wide v10

    invoke-interface {p1, v9, v10, v11}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 99
    invoke-virtual {p2}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getLastLoginAt()Ljava/lang/Long;

    move-result-object v9

    .line 100
    .local v9, "_tmpLastLoginAt":Ljava/lang/Long;
    const/16 v10, 0xf

    if-nez v9, :cond_8

    .line 101
    invoke-interface {p1, v10}, Landroidx/sqlite/SQLiteStatement;->bindNull(I)V

    goto :goto_8

    .line 103
    :cond_8
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-interface {p1, v10, v11, v12}, Landroidx/sqlite/SQLiteStatement;->bindLong(IJ)V

    .line 105
    :goto_8
    return-void
.end method

.method public bridge synthetic bind(Landroidx/sqlite/SQLiteStatement;Ljava/lang/Object;)V
    .locals 1
    .param p1, "statement"    # Landroidx/sqlite/SQLiteStatement;
    .param p2, "entity"    # Ljava/lang/Object;

    .line 39
    move-object v0, p2

    check-cast v0, Lcom/dpan/kickmultiviewer/data/AccountEntity;

    invoke-virtual {p0, p1, v0}, Lcom/dpan/kickmultiviewer/data/AccountDao_Impl$1;->bind(Landroidx/sqlite/SQLiteStatement;Lcom/dpan/kickmultiviewer/data/AccountEntity;)V

    return-void
.end method

.method protected createQuery()Ljava/lang/String;
    .locals 1

    .line 41
    const-string v0, "INSERT OR REPLACE INTO `accounts` (`id`,`name`,`avatarColor`,`online`,`channelUrl`,`proxyType`,`proxyHost`,`proxyPort`,`proxyUsername`,`proxyPassword`,`userAgent`,`notes`,`group`,`createdAt`,`lastLoginAt`) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"

    return-object v0
.end method
