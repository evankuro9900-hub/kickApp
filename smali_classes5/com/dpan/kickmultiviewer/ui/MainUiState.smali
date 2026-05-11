.class public final Lcom/dpan/kickmultiviewer/ui/MainUiState;
.super Ljava/lang/Object;
.source "MainViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainViewModel.kt\ncom/dpan/kickmultiviewer/ui/MainUiState\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,97:1\n296#2,2:98\n*S KotlinDebug\n*F\n+ 1 MainViewModel.kt\ncom/dpan/kickmultiviewer/ui/MainUiState\n*L\n22#1:98,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B-\u0012\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\u000f\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0008H\u00c6\u0003J/\u0010\u0017\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0008H\u00c6\u0001J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0006H\u00d6\u0001R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/ui/MainUiState;",
        "",
        "accounts",
        "",
        "Lcom/dpan/kickmultiviewer/data/Account;",
        "activeAccountId",
        "",
        "settings",
        "Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "<init>",
        "(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)V",
        "getAccounts",
        "()Ljava/util/List;",
        "getActiveAccountId",
        "()Ljava/lang/String;",
        "getSettings",
        "()Lcom/dpan/kickmultiviewer/data/AppSettings;",
        "activeAccount",
        "getActiveAccount",
        "()Lcom/dpan/kickmultiviewer/data/Account;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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


# instance fields
.field private final accounts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;"
        }
    .end annotation
.end field

.field private final activeAccount:Lcom/dpan/kickmultiviewer/data/Account;

.field private final activeAccountId:Ljava/lang/String;

.field private final settings:Lcom/dpan/kickmultiviewer/data/AppSettings;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/dpan/kickmultiviewer/ui/MainUiState;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)V
    .locals 8
    .param p1, "accounts"    # Ljava/util/List;
    .param p2, "activeAccountId"    # Ljava/lang/String;
    .param p3, "settings"    # Lcom/dpan/kickmultiviewer/data/AppSettings;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ")V"
        }
    .end annotation

    const-string v0, "accounts"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settings"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    .line 19
    iput-object p2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    .line 20
    iput-object p3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    .line 22
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$firstOrNull\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 98
    .local v1, "$i$f$firstOrNull\\1\\22":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "element\\1":Ljava/lang/Object;
    move-object v4, v3

    check-cast v4, Lcom/dpan/kickmultiviewer/data/Account;

    .local v4, "it\\2":Lcom/dpan/kickmultiviewer/data/Account;
    const/4 v5, 0x0

    .line 22
    .local v5, "$i$a$-firstOrNull-MainUiState$activeAccount$1\\2\\98\\0":I
    invoke-virtual {v4}, Lcom/dpan/kickmultiviewer/data/Account;->getId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    .line 98
    .end local v4    # "it\\2":Lcom/dpan/kickmultiviewer/data/Account;
    .end local v5    # "$i$a$-firstOrNull-MainUiState$activeAccount$1\\2\\98\\0":I
    if-eqz v4, :cond_0

    goto :goto_0

    .line 99
    .end local v3    # "element\\1":Ljava/lang/Object;
    :cond_1
    const/4 v3, 0x0

    .line 22
    .end local v0    # "$this$firstOrNull\\1":Ljava/lang/Iterable;
    .end local v1    # "$i$f$firstOrNull\\1\\22":I
    :goto_0
    check-cast v3, Lcom/dpan/kickmultiviewer/data/Account;

    if-nez v3, :cond_2

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/dpan/kickmultiviewer/data/Account;

    :cond_2
    iput-object v3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccount:Lcom/dpan/kickmultiviewer/data/Account;

    .line 17
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 19

    .line 17
    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    .line 18
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    .line 17
    :cond_0
    move-object/from16 v0, p1

    :goto_0
    and-int/lit8 v1, p4, 0x2

    if-eqz v1, :cond_1

    .line 19
    const/4 v1, 0x0

    goto :goto_1

    .line 17
    :cond_1
    move-object/from16 v1, p2

    :goto_1
    and-int/lit8 v2, p4, 0x4

    if-eqz v2, :cond_2

    .line 20
    new-instance v3, Lcom/dpan/kickmultiviewer/data/AppSettings;

    const/16 v17, 0x1fff

    const/16 v18, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v3 .. v18}, Lcom/dpan/kickmultiviewer/data/AppSettings;-><init>(FZZZZZZZZLjava/lang/String;Ljava/lang/String;ZLcom/dpan/kickmultiviewer/data/LayoutKind;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_2

    .line 17
    :cond_2
    move-object/from16 v3, p3

    :goto_2
    move-object/from16 v2, p0

    invoke-direct {v2, v0, v1, v3}, Lcom/dpan/kickmultiviewer/ui/MainUiState;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)V

    .line 21
    return-void
.end method

.method public static synthetic copy$default(Lcom/dpan/kickmultiviewer/ui/MainUiState;Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;ILjava/lang/Object;)Lcom/dpan/kickmultiviewer/ui/MainUiState;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/dpan/kickmultiviewer/ui/MainUiState;->copy(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/ui/MainUiState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 1

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    return-object v0
.end method

.method public final copy(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)Lcom/dpan/kickmultiviewer/ui/MainUiState;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/dpan/kickmultiviewer/data/AppSettings;",
            ")",
            "Lcom/dpan/kickmultiviewer/ui/MainUiState;"
        }
    .end annotation

    const-string v0, "accounts"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settings"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    invoke-direct {v0, p1, p2, p3}, Lcom/dpan/kickmultiviewer/ui/MainUiState;-><init>(Ljava/util/List;Ljava/lang/String;Lcom/dpan/kickmultiviewer/data/AppSettings;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/dpan/kickmultiviewer/ui/MainUiState;

    iget-object v3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    iget-object v4, v1, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    iget-object v1, v1, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAccounts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/dpan/kickmultiviewer/data/Account;",
            ">;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    return-object v0
.end method

.method public final getActiveAccount()Lcom/dpan/kickmultiviewer/data/Account;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccount:Lcom/dpan/kickmultiviewer/data/Account;

    return-object v0
.end method

.method public final getActiveAccountId()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    return-object v0
.end method

.method public final getSettings()Lcom/dpan/kickmultiviewer/data/AppSettings;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    invoke-virtual {v2}, Lcom/dpan/kickmultiviewer/data/AppSettings;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->accounts:Ljava/util/List;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->activeAccountId:Ljava/lang/String;

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/ui/MainUiState;->settings:Lcom/dpan/kickmultiviewer/data/AppSettings;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MainUiState(accounts="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", activeAccountId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settings="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
