.class public final Lcom/dpan/kickmultiviewer/data/repo/AccountRepositoryKt;
.super Ljava/lang/Object;
.source "AccountRepository.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0000\n\u0002\u0010\u0016\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\u001a\u001a\u0010\u0002\u001a\u00020\u0003*\u00020\u00042\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u0002\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0008"
    }
    d2 = {
        "AVATAR_COLORS",
        "",
        "toModel",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
        "watching",
        "",
        "",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final AVATAR_COLORS:[J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    nop

    .line 19
    nop

    .line 20
    nop

    .line 19
    nop

    .line 20
    nop

    .line 19
    nop

    .line 20
    nop

    .line 19
    nop

    .line 20
    const/16 v0, 0x8

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    .line 19
    nop

    .line 18
    sput-object v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepositoryKt;->AVATAR_COLORS:[J

    return-void

    nop

    :array_0
    .array-data 8
        0xff53fc18L
        0xff22d3eeL
        0xffa78bfaL
        0xfff472b6L
        0xfffb923cL
        0xfffacc15L
        0xff34d399L
        0xff60a5faL
    .end array-data
.end method

.method public static final synthetic access$getAVATAR_COLORS$p()[J
    .locals 1

    .line 1
    sget-object v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepositoryKt;->AVATAR_COLORS:[J

    return-object v0
.end method

.method public static final synthetic access$toModel(Lcom/dpan/kickmultiviewer/data/AccountEntity;Ljava/util/List;)Lcom/dpan/kickmultiviewer/data/Account;
    .locals 1
    .param p0, "$receiver"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p1, "watching"    # Ljava/util/List;

    .line 1
    invoke-static {p0, p1}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepositoryKt;->toModel(Lcom/dpan/kickmultiviewer/data/AccountEntity;Ljava/util/List;)Lcom/dpan/kickmultiviewer/data/Account;

    move-result-object v0

    return-object v0
.end method

.method private static final toModel(Lcom/dpan/kickmultiviewer/data/AccountEntity;Ljava/util/List;)Lcom/dpan/kickmultiviewer/data/Account;
    .locals 16
    .param p0, "$this$toModel"    # Lcom/dpan/kickmultiviewer/data/AccountEntity;
    .param p1, "watching"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/dpan/kickmultiviewer/data/AccountEntity;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/dpan/kickmultiviewer/data/Account;"
        }
    .end annotation

    .line 134
    nop

    .line 135
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getId()Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getName()Ljava/lang/String;

    move-result-object v2

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getAvatarColor()J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    .line 138
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getOnline()Z

    move-result v5

    .line 139
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getChannelUrl()Ljava/lang/String;

    move-result-object v6

    .line 140
    nop

    .line 141
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .local v0, "type\\1":Ljava/lang/String;
    const/4 v7, 0x0

    .line 142
    .local v7, "$i$a$-let-AccountRepositoryKt$toModel$1\\1\\141\\0":I
    new-instance v8, Lcom/dpan/kickmultiviewer/data/ProxyConfig;

    .line 143
    invoke-static {v0}, Lcom/dpan/kickmultiviewer/data/ProxyType;->valueOf(Ljava/lang/String;)Lcom/dpan/kickmultiviewer/data/ProxyType;

    move-result-object v9

    .line 144
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyHost()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_0

    const-string v10, ""

    .line 145
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyPort()Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    goto :goto_0

    :cond_1
    const/4 v11, 0x0

    .line 146
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyUsername()Ljava/lang/String;

    move-result-object v12

    .line 147
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getProxyPassword()Ljava/lang/String;

    move-result-object v13

    .line 142
    invoke-direct/range {v8 .. v13}, Lcom/dpan/kickmultiviewer/data/ProxyConfig;-><init>(Lcom/dpan/kickmultiviewer/data/ProxyType;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 148
    nop

    .line 141
    .end local v0    # "type\\1":Ljava/lang/String;
    .end local v7    # "$i$a$-let-AccountRepositoryKt$toModel$1\\1\\141\\0":I
    goto :goto_1

    :cond_2
    const/4 v8, 0x0

    .line 150
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getUserAgent()Ljava/lang/String;

    move-result-object v9

    .line 151
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getNotes()Ljava/lang/String;

    move-result-object v10

    .line 152
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getGroup()Ljava/lang/String;

    move-result-object v11

    .line 153
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getCreatedAt()J

    move-result-wide v12

    .line 154
    invoke-virtual/range {p0 .. p0}, Lcom/dpan/kickmultiviewer/data/AccountEntity;->getLastLoginAt()Ljava/lang/Long;

    move-result-object v14

    .line 134
    new-instance v0, Lcom/dpan/kickmultiviewer/data/Account;

    const/4 v15, 0x0

    move-object/from16 v7, p1

    invoke-direct/range {v0 .. v15}, Lcom/dpan/kickmultiviewer/data/Account;-><init>(Ljava/lang/String;Ljava/lang/String;JZLjava/lang/String;Ljava/util/List;Lcom/dpan/kickmultiviewer/data/ProxyConfig;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/Long;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 155
    return-object v0
.end method
