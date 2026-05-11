.class public final Lcom/dpan/kickmultiviewer/data/AppContainer;
.super Ljava/lang/Object;
.source "AppContainer.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0016\u0010\u0006\u001a\n \u0007*\u0004\u0018\u00010\u00030\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0008\u001a\u00020\t8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\n\u0010\u000bR\u001b\u0010\u000e\u001a\u00020\u000f8FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0012\u0010\r\u001a\u0004\u0008\u0010\u0010\u0011R\u001b\u0010\u0013\u001a\u00020\u00148FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0017\u0010\r\u001a\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/dpan/kickmultiviewer/data/AppContainer;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "appContext",
        "kotlin.jvm.PlatformType",
        "database",
        "Lcom/dpan/kickmultiviewer/data/AppDatabase;",
        "getDatabase",
        "()Lcom/dpan/kickmultiviewer/data/AppDatabase;",
        "database$delegate",
        "Lkotlin/Lazy;",
        "accounts",
        "Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;",
        "getAccounts",
        "()Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;",
        "accounts$delegate",
        "settings",
        "Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;",
        "getSettings",
        "()Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;",
        "settings$delegate",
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
.field private final accounts$delegate:Lkotlin/Lazy;

.field private final appContext:Landroid/content/Context;

.field private final database$delegate:Lkotlin/Lazy;

.field private final settings$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/dpan/kickmultiviewer/data/AppContainer;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->appContext:Landroid/content/Context;

    .line 15
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda0;-><init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->database$delegate:Lkotlin/Lazy;

    .line 21
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda1;-><init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->accounts$delegate:Lkotlin/Lazy;

    .line 22
    new-instance v0, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/dpan/kickmultiviewer/data/AppContainer$$ExternalSyntheticLambda2;-><init>(Lcom/dpan/kickmultiviewer/data/AppContainer;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->settings$delegate:Lkotlin/Lazy;

    .line 12
    return-void
.end method

.method static final accounts_delegate$lambda$1(Lcom/dpan/kickmultiviewer/data/AppContainer;)Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;
    .locals 4
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 21
    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    invoke-virtual {p0}, Lcom/dpan/kickmultiviewer/data/AppContainer;->getDatabase()Lcom/dpan/kickmultiviewer/data/AppDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dpan/kickmultiviewer/data/AppDatabase;->accountDao()Lcom/dpan/kickmultiviewer/data/AccountDao;

    move-result-object v1

    iget-object v2, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->appContext:Landroid/content/Context;

    const-string v3, "appContext"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;-><init>(Lcom/dpan/kickmultiviewer/data/AccountDao;Landroid/content/Context;)V

    return-object v0
.end method

.method static final database_delegate$lambda$0(Lcom/dpan/kickmultiviewer/data/AppContainer;)Lcom/dpan/kickmultiviewer/data/AppDatabase;
    .locals 3
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 16
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->appContext:Landroid/content/Context;

    const-string v1, "appContext"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-class v1, Lcom/dpan/kickmultiviewer/data/AppDatabase;

    const-string v2, "kmav.db"

    invoke-static {v0, v1, v2}, Landroidx/room/Room;->databaseBuilder(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;)Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->fallbackToDestructiveMigration()Landroidx/room/RoomDatabase$Builder;

    move-result-object v0

    .line 18
    invoke-virtual {v0}, Landroidx/room/RoomDatabase$Builder;->build()Landroidx/room/RoomDatabase;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/data/AppDatabase;

    return-object v0
.end method

.method static final settings_delegate$lambda$2(Lcom/dpan/kickmultiviewer/data/AppContainer;)Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    .locals 3
    .param p0, "this$0"    # Lcom/dpan/kickmultiviewer/data/AppContainer;

    .line 22
    new-instance v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    iget-object v1, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->appContext:Landroid/content/Context;

    const-string v2, "appContext"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/dpan/kickmultiviewer/data/AppContainerKt;->getAppDataStore(Landroid/content/Context;)Landroidx/datastore/core/DataStore;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;-><init>(Landroidx/datastore/core/DataStore;)V

    return-object v0
.end method


# virtual methods
.method public final getAccounts()Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->accounts$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/data/repo/AccountRepository;

    return-object v0
.end method

.method public final getDatabase()Lcom/dpan/kickmultiviewer/data/AppDatabase;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->database$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/data/AppDatabase;

    return-object v0
.end method

.method public final getSettings()Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/dpan/kickmultiviewer/data/AppContainer;->settings$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dpan/kickmultiviewer/data/repo/SettingsRepository;

    return-object v0
.end method
