.class public Lorg/mozilla/geckoview/WebExtensionController;
.super Ljava/lang/Object;
.source "WebExtensionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;,
        Lorg/mozilla/geckoview/WebExtensionController$Message;,
        Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$Internals;,
        Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSource;,
        Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;,
        Lorg/mozilla/geckoview/WebExtensionController$EnableSources;,
        Lorg/mozilla/geckoview/WebExtensionController$InstallationMethod;,
        Lorg/mozilla/geckoview/WebExtensionController$DelegateController;
    }
.end annotation


# static fields
.field public static final INSTALLATION_METHOD_FROM_FILE:Ljava/lang/String; = "install-from-file"

.field public static final INSTALLATION_METHOD_MANAGER:Ljava/lang/String; = "manager"

.field public static final INSTALLATION_METHOD_ONBOARDING:Ljava/lang/String; = "onboarding"

.field private static final LOGTAG:Ljava/lang/String; = "WebExtension"


# instance fields
.field private mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

.field private mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

.field final mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

.field private final mDownloads:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/mozilla/geckoview/WebExtension$Download;",
            ">;"
        }
    .end annotation
.end field

.field private mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

.field private mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

.field private mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

.field private final mListener:Lorg/mozilla/geckoview/WebExtension$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/WebExtension$Listener<",
            "Lorg/mozilla/geckoview/WebExtension$TabDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingDownload:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingMessages:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingNewTab:Lorg/mozilla/gecko/MultiMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/gecko/MultiMap<",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/WebExtensionController$Message;",
            ">;"
        }
    .end annotation
.end field

.field private mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;


# direct methods
.method public static synthetic $r8$lambda$2h4uBaIsIQW_H9aMaGXVgLhe6HE(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EFbL9jJ5422BVWLgbQhY2If8fEc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Hb3gRvxesQdMSHuq2p-g2Pm2Jzw(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KCAgLUNMETRrNWxBwoLOL2vN0iA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LUeLgvWvSIrnNVxkJXXu7saAvJU(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Sadz7tvaQ0INLUcOz5V95_gHilg(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YbUh2fSuaieuhwIikQsvcnHEa7o(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZURVWy1Ful4kk-4ih-kHprI-s2I(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pL6B4RmOHajiLrld9Q0L5HpRYHA(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qJcQgDrC8GeGUCZKhvoY12dfvgc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qaDkU_QBHn3NADgsuDJVEOHC8K0(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rxMhSsn1Z2wyBuQ4lu_2mwNg3kI(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yodSLcHGX_ynqvQAXetgoKELudc(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/geckoview/WebExtension$Listener;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingBrowsingData(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingDownload(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingNewTab(Lorg/mozilla/geckoview/WebExtensionController;)Lorg/mozilla/gecko/MultiMap;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    return-object p0
.end method

.method constructor <init>(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 2

    .line 1042
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;-><init>(Lorg/mozilla/geckoview/WebExtensionController-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    .line 127
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-direct {v0, p0, v1}, Lorg/mozilla/geckoview/WebExtensionController$Internals;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtensionController-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    .line 242
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$1;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$1;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 1043
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    .line 1044
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    .line 1045
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    .line 1046
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    .line 1047
    new-instance p1, Lorg/mozilla/gecko/MultiMap;

    invoke-direct {p1}, Lorg/mozilla/gecko/MultiMap;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    .line 1048
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->setObserver(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$Observer;)V

    .line 1049
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    .line 1050
    return-void
.end method

.method private actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;
    .locals 0

    .line 1839
    if-nez p2, :cond_0

    .line 1840
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1

    .line 1843
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getActionDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    return-object p1
.end method

.method private actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 4

    .line 1850
    if-nez p2, :cond_0

    .line 1851
    return-void

    .line 1854
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, v0}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object v0

    .line 1855
    if-nez v0, :cond_1

    .line 1856
    return-void

    .line 1859
    :cond_1
    new-instance v1, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1860
    const-string v3, "action"

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-direct {v1, p3, v2, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1861
    const/4 v2, 0x1

    if-ne p3, v2, :cond_2

    .line 1862
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onBrowserAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    goto :goto_0

    .line 1863
    :cond_2
    const/4 v2, 0x2

    if-ne p3, v2, :cond_3

    .line 1864
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, p1, v1}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onPageAction(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$Action;)V

    .line 1866
    :cond_3
    :goto_0
    return-void
.end method

.method private browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1467
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    .line 1468
    if-nez v0, :cond_0

    .line 1469
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1470
    return-void

    .line 1473
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string/jumbo v1, "since"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 1474
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "dataType"

    invoke-virtual {p2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 1477
    const-string v3, "downloads"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1478
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearDownloads(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1479
    :cond_1
    const-string v3, "formData"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1480
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearFormData(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1481
    :cond_2
    const-string v3, "history"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1482
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearHistory(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1483
    :cond_3
    const-string v3, "passwords"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1484
    invoke-interface {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onClearPasswords(J)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1489
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1490
    return-void

    .line 1486
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Illegal clear data type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 2

    .line 1765
    const-wide/16 v0, -0x1

    cmp-long v0, p2, v0

    if-nez v0, :cond_0

    .line 1766
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "Missing portId."

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1767
    return-void

    .line 1770
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Port;

    invoke-direct {v0, p1, p2, p3, p5}, Lorg/mozilla/geckoview/WebExtension$Port;-><init>(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 1772
    iget-object p2, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    invoke-direct {p0, p1, p5, p2}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object p2

    .line 1773
    if-nez p2, :cond_1

    .line 1774
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance p3, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v0, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p5, p5, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p3, p1, v0, p5}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {p2, p3, p4}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1776
    return-void

    .line 1779
    :cond_1
    invoke-interface {p2, v0}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onConnect(Lorg/mozilla/geckoview/WebExtension$Port;)V

    .line 1780
    iget-object p1, p4, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1781
    return-void
.end method

.method private extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1812
    const-string v0, "extensionId"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1813
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->get(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method private fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;
    .locals 11

    .line 1646
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1648
    return-object v0

    .line 1651
    :cond_0
    const-string v1, "envType"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1654
    const-string v2, "content_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    .line 1655
    const/4 v1, 0x2

    move v9, v1

    goto :goto_0

    .line 1656
    :cond_1
    const-string v2, "addon_child"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1658
    move v9, v4

    goto :goto_0

    .line 1660
    :cond_2
    move v9, v3

    .line 1663
    :goto_0
    if-nez v9, :cond_3

    .line 1668
    return-object v0

    .line 1671
    :cond_3
    const-string/jumbo v1, "url"

    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 1673
    if-eqz p3, :cond_9

    if-ne v9, v4, :cond_4

    goto :goto_3

    .line 1681
    :cond_4
    nop

    .line 1682
    const-string v2, "frameId"

    invoke-virtual {p2, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_5

    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-eq v5, v6, :cond_5

    move v5, v4

    goto :goto_1

    :cond_5
    move v5, v3

    .line 1683
    :goto_1
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    .line 1684
    if-eqz v5, :cond_8

    if-nez v1, :cond_6

    goto :goto_2

    .line 1695
    :cond_6
    invoke-virtual {p2, v2, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-nez p2, :cond_7

    move v3, v4

    :cond_7
    move v10, v3

    goto :goto_4

    .line 1692
    :cond_8
    :goto_2
    return-object v0

    .line 1675
    :cond_9
    :goto_3
    move v10, v4

    .line 1698
    :goto_4
    new-instance v5, Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-object v6, p1

    move-object v7, p3

    invoke-direct/range {v5 .. v10}, Lorg/mozilla/geckoview/WebExtension$MessageSender;-><init>(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;IZ)V

    return-object v5
.end method

.method private getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;
    .locals 4

    .line 1705
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-wide v0, v0, Lorg/mozilla/geckoview/WebExtension;->flags:J

    const-wide/16 v2, 0x1

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget v0, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 1707
    const-string p1, "This NativeApp can\'t receive messages from Content Scripts."

    invoke-interface {p3, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1708
    return-object v1

    .line 1711
    :cond_0
    nop

    .line 1713
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    if-eqz p3, :cond_1

    .line 1714
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1717
    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object p3

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    .line 1718
    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v1

    goto :goto_0

    .line 1719
    :cond_1
    iget p3, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->environmentType:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_2

    .line 1720
    iget-object p3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    invoke-virtual {p3, p2, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->getMessageDelegate(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v1

    .line 1723
    :cond_2
    :goto_0
    return-object v1
.end method

.method static getMenu(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension$Menu;",
            ">;>;"
        }
    .end annotation

    .line 1871
    const/4 p0, 0x0

    return-object p0
.end method

.method private getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1451
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getBrowsingDataDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;

    move-result-object v0

    .line 1452
    if-nez v0, :cond_0

    .line 1453
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingBrowsingData:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1454
    return-void

    .line 1457
    :cond_0
    nop

    .line 1458
    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate;->onGetSettings()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1459
    if-nez p2, :cond_1

    .line 1460
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "browsingData.settings is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1461
    return-void

    .line 1463
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1464
    return-void
.end method

.method private installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 5

    .line 1203
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1204
    const-string v1, "WebExtension"

    if-eqz v0, :cond_3

    .line 1205
    const-string/jumbo v2, "webExtensionId"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1206
    const-string v2, "locationURI"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 1215
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v2, v3, v0}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1217
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_1

    .line 1218
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tried to install extension "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1220
    return-void

    .line 1223
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1226
    const-string v1, "permissions"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1227
    const-string v3, "origins"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1228
    const-string v4, "dataCollectionPermissions"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1224
    invoke-interface {v0, v2, v1, v3, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onInstallPromptRequest(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1230
    if-nez p1, :cond_2

    .line 1231
    return-void

    .line 1234
    :cond_2
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda10;-><init>()V

    .line 1235
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1234
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1245
    return-void

    .line 1211
    :cond_3
    :goto_0
    const-string p1, "Missing webExtensionId or locationURI"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    return-void
.end method

.method private synthetic lambda$addOptionalPermissions$2(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 777
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$closeTab$18(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1618
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 1619
    const/4 p0, 0x0

    return-object p0

    .line 1621
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo v0, "tabs.remove is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$disable$8(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 975
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$download$15(Lorg/mozilla/geckoview/WebExtension$DownloadInitData;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1514
    if-eqz p0, :cond_0

    .line 1519
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->initData:Lorg/mozilla/geckoview/WebExtension$Download$Info;

    .line 1520
    invoke-static {v0}, Lorg/mozilla/geckoview/WebExtension$Download;->downloadInfoToBundle(Lorg/mozilla/geckoview/WebExtension$Download$Info;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 1521
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$DownloadInitData;->download:Lorg/mozilla/geckoview/WebExtension$Download;

    iget p0, p0, Lorg/mozilla/geckoview/WebExtension$Download;->id:I

    const-string v1, "id"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 1523
    return-object v0

    .line 1515
    :cond_0
    const-string p0, "WebExtension"

    const-string v0, "onDownload returned invalid null value"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1516
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "downloads.download is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$enable$7(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 951
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$ensureBuiltIn$5(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 875
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$getSettings$14(Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1463
    invoke-virtual {p0}, Lorg/mozilla/geckoview/WebExtension$BrowsingDataDelegate$Settings;->toGeckoBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$handleMessage$10(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1128
    const-string v0, "GeckoView:WebExtension:NewTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1129
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1130
    return-void

    .line 1131
    :cond_0
    const-string v0, "GeckoView:WebExtension:UpdateTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1132
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1133
    return-void

    .line 1134
    :cond_1
    const-string v0, "GeckoView:WebExtension:CloseTab"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1135
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1136
    return-void

    .line 1137
    :cond_2
    const-string v0, "GeckoView:BrowserAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 1138
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1139
    return-void

    .line 1140
    :cond_3
    const-string v0, "GeckoView:PageAction:Update"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_4

    .line 1141
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->actionUpdate(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1142
    return-void

    .line 1143
    :cond_4
    const-string v0, "GeckoView:BrowserAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1144
    invoke-direct {p0, p2, p6, v1}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1145
    return-void

    .line 1146
    :cond_5
    const-string v0, "GeckoView:PageAction:OpenPopup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1147
    invoke-direct {p0, p2, p6, v2}, Lorg/mozilla/geckoview/WebExtensionController;->openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V

    .line 1148
    return-void

    .line 1149
    :cond_6
    const-string v0, "GeckoView:WebExtension:OpenOptionsPage"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1150
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1151
    return-void

    .line 1152
    :cond_7
    const-string v0, "GeckoView:BrowsingData:GetSettings"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1153
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->getSettings(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1154
    return-void

    .line 1155
    :cond_8
    const-string v0, "GeckoView:BrowsingData:Clear"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1156
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->browsingDataClear(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1157
    return-void

    .line 1158
    :cond_9
    const-string v0, "GeckoView:WebExtension:Download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1159
    invoke-virtual {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1160
    return-void

    .line 1161
    :cond_a
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1162
    invoke-direct {p0, p2, p6}, Lorg/mozilla/geckoview/WebExtensionController;->optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1163
    return-void

    .line 1168
    :cond_b
    const-string v0, "nativeApp"

    invoke-virtual {p3, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1169
    if-nez v0, :cond_c

    .line 1173
    const-string p1, "Missing nativeApp parameter."

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1174
    return-void

    .line 1177
    :cond_c
    const-string v1, "sender"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 1178
    nop

    .line 1179
    invoke-direct {p0, p6, v2, p5}, Lorg/mozilla/geckoview/WebExtensionController;->fromBundle(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$MessageSender;

    move-result-object p6

    .line 1180
    if-nez p6, :cond_e

    .line 1181
    if-eqz p4, :cond_d

    .line 1189
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Could not find recipient for "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p4, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1191
    :cond_d
    return-void

    .line 1194
    :cond_e
    const-string p4, "GeckoView:WebExtension:Connect"

    invoke-virtual {p4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_f

    .line 1195
    const-string p1, "portId"

    const-wide/16 p4, -0x1

    invoke-virtual {p3, p1, p4, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p3

    move-object p1, p0

    move-object p5, p2

    move-object p2, v0

    invoke-direct/range {p1 .. p6}, Lorg/mozilla/geckoview/WebExtensionController;->connect(Ljava/lang/String;JLorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    goto :goto_0

    .line 1196
    :cond_f
    move-object p5, p2

    move-object p2, v0

    const-string p3, "GeckoView:WebExtension:Message"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 1197
    invoke-direct {p0, p2, p5, p6}, Lorg/mozilla/geckoview/WebExtensionController;->message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V

    .line 1199
    :cond_10
    :goto_0
    return-void
.end method

.method private synthetic lambda$install$0(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 665
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$installBuiltIn$4(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 839
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$installPromptRequest$11(Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1237
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1238
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPermissionsGranted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "allow"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1239
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isPrivateModeGranted:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "privateBrowsingAllowed"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1240
    iget-object p0, p0, Lorg/mozilla/geckoview/WebExtension$PermissionPromptResponse;->isTechnicalAndInteractionDataGranted:Ljava/lang/Boolean;

    .line 1242
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 1240
    const-string v1, "isTechnicalAndInteractionDataGranted"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1243
    return-object v0
.end method

.method private synthetic lambda$newTab$16(Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)Ljava/lang/Boolean;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1566
    if-nez p2, :cond_0

    .line 1567
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1570
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1574
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    iget-object v0, v0, Lorg/mozilla/geckoview/WebExtension$Listener;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    invoke-virtual {p2, v0, p1}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 1575
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 1571
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must use an unopened GeckoSession instance"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic lambda$optionalPrompt$13(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1304
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1305
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1306
    return-object v0
.end method

.method private synthetic lambda$removeOptionalPermissions$3(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 807
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$setAllowedInPrivateBrowsing$1(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 747
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method private synthetic lambda$uninstall$6(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 898
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/WebExtensionController;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    return-void
.end method

.method private synthetic lambda$update$9(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1037
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtension;->fromBundle(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$updatePrompt$12(Lorg/mozilla/geckoview/AllowOrDeny;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1271
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1272
    sget-object v1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {v1, p0}, Lorg/mozilla/geckoview/AllowOrDeny;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-string v1, "allow"

    invoke-virtual {v0, v1, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1273
    return-object v0
.end method

.method static synthetic lambda$updateTab$17(Lorg/mozilla/geckoview/AllowOrDeny;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1596
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p0, v0, :cond_0

    .line 1597
    const/4 p0, 0x0

    return-object p0

    .line 1599
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo v0, "tabs.update is not supported"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private listFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 980
    const-string v0, "extensions"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 981
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 983
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 984
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v3}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 985
    invoke-virtual {p0, v4}, Lorg/mozilla/geckoview/WebExtensionController;->registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 983
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 988
    :cond_0
    return-object v0
.end method

.method private message(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension$MessageSender;)V
    .locals 3

    .line 1785
    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 1789
    :try_start_0
    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1793
    nop

    .line 1795
    invoke-direct {p0, p1, p3, v0}, Lorg/mozilla/geckoview/WebExtensionController;->getDelegate(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension$MessageSender;Lorg/mozilla/gecko/util/EventCallback;)Lorg/mozilla/geckoview/WebExtension$MessageDelegate;

    move-result-object v2

    .line 1796
    if-nez v2, :cond_0

    .line 1797
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object v2, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->webExtension:Lorg/mozilla/geckoview/WebExtension;

    iget-object v2, v2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    iget-object p3, p3, Lorg/mozilla/geckoview/WebExtension$MessageSender;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {v1, p1, v2, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1799
    return-void

    .line 1802
    :cond_0
    invoke-interface {v2, p1, v1, p3}, Lorg/mozilla/geckoview/WebExtension$MessageDelegate;->onMessage(Ljava/lang/String;Ljava/lang/Object;Lorg/mozilla/geckoview/WebExtension$MessageSender;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1803
    if-nez p1, :cond_1

    .line 1804
    const/4 p1, 0x0

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1805
    return-void

    .line 1808
    :cond_1
    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1809
    return-void

    .line 1790
    :catch_0
    move-exception p1

    .line 1791
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1792
    return-void
.end method

.method private onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1353
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1354
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1355
    return-void

    .line 1358
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1359
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1360
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1361
    return-void
.end method

.method private onDisabledProcessSpawning()V
    .locals 2

    .line 1441
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v0, :cond_0

    .line 1442
    const-string v0, "WebExtension"

    const-string v1, "no extension process delegate registered"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1443
    return-void

    .line 1446
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    invoke-interface {v0}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;->onDisabledProcessSpawning()V

    .line 1447
    return-void
.end method

.method private onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1331
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1332
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1333
    return-void

    .line 1336
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1337
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1338
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onDisabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1339
    return-void
.end method

.method private onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1375
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1376
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    return-void

    .line 1380
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1381
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1382
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1383
    return-void
.end method

.method private onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1364
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1365
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1366
    return-void

    .line 1369
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1370
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1371
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onEnabling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1372
    return-void
.end method

.method private onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1311
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1312
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1313
    return-void

    .line 1316
    :cond_0
    const-string v0, "error"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 1317
    const-string v1, "extension"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1318
    nop

    .line 1319
    const-string v2, "addonId"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1320
    const-string v3, "addonName"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1321
    const-string v4, "addonVersion"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1323
    if-eqz v1, :cond_1

    .line 1324
    new-instance v4, Lorg/mozilla/geckoview/WebExtension;

    iget-object v5, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v4, v5, v1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1323
    :cond_1
    const/4 v4, 0x0

    .line 1326
    :goto_0
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    new-instance v5, Lorg/mozilla/geckoview/WebExtension$InstallException;

    invoke-direct {v5, v0, v2, v3, p1}, Lorg/mozilla/geckoview/WebExtension$InstallException;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v4, v5}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstallationFailed(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$InstallException;)V

    .line 1328
    return-void
.end method

.method private onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1419
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1420
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1421
    return-void

    .line 1424
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1425
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1426
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1427
    return-void
.end method

.method private onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1408
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1409
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1410
    return-void

    .line 1413
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1414
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1415
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onInstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1416
    return-void
.end method

.method private onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1342
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1343
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1344
    return-void

    .line 1347
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1348
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1349
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onOptionalPermissionsChanged(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1350
    return-void
.end method

.method private onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1430
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1431
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1432
    return-void

    .line 1435
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1436
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1437
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onReady(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1438
    return-void
.end method

.method private onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1397
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1398
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1399
    return-void

    .line 1402
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1403
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1404
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalled(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1405
    return-void
.end method

.method private onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 1386
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v0, :cond_0

    .line 1387
    const-string p1, "WebExtension"

    const-string v0, "no AddonManager delegate registered"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1388
    return-void

    .line 1391
    :cond_0
    const-string v0, "extension"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1392
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    invoke-direct {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1393
    iget-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;->onUninstalling(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1394
    return-void
.end method

.method private openPopup(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;I)V
    .locals 3

    .line 1820
    if-nez p2, :cond_0

    .line 1821
    return-void

    .line 1824
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Action;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1825
    const-string v2, "action"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    invoke-direct {v0, p3, v1, p2}, Lorg/mozilla/geckoview/WebExtension$Action;-><init>(ILorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1826
    iget-object p3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "popupUri"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1828
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p0, p2, p1}, Lorg/mozilla/geckoview/WebExtensionController;->actionDelegateFor(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/WebExtension$ActionDelegate;

    move-result-object p1

    .line 1829
    if-nez p1, :cond_1

    .line 1830
    return-void

    .line 1833
    :cond_1
    invoke-interface {p1, p2, v0}, Lorg/mozilla/geckoview/WebExtension$ActionDelegate;->onOpenPopup(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$Action;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1834
    invoke-virtual {v0, p1, p3}, Lorg/mozilla/geckoview/WebExtension$Action;->openPopup(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;)V

    .line 1835
    return-void
.end method

.method private optionalPrompt(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1278
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v0, :cond_0

    .line 1279
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Tried to request optional permissions for extension "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WebExtension"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1284
    return-void

    .line 1287
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1288
    const-string v1, "permissions"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1289
    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    const-string v3, "origins"

    invoke-virtual {v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1290
    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1291
    invoke-virtual {v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string v3, "data_collection"

    invoke-virtual {v1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1293
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1294
    invoke-interface {v3, p2, v0, v2, v1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onOptionalPrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1297
    if-nez p2, :cond_1

    .line 1298
    return-void

    .line 1301
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda15;-><init>()V

    .line 1302
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1301
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1308
    return-void
.end method

.method private updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1248
    new-instance v0, Lorg/mozilla/geckoview/WebExtension;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDelegateControllerProvider:Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;

    .line 1249
    const-string v2, "extension"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/WebExtension;-><init>(Lorg/mozilla/geckoview/WebExtension$DelegateControllerProvider;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1250
    const-string v1, "newPermissions"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1251
    const-string v2, "newOrigins"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 1252
    nop

    .line 1253
    const-string v3, "newDataCollectionPermissions"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1255
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v3, :cond_0

    .line 1256
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Tried to update extension "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, v0, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " but no delegate is registered"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WebExtension"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1257
    return-void

    .line 1260
    :cond_0
    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 1261
    invoke-interface {v3, v0, v1, v2, p1}, Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;->onUpdatePrompt(Lorg/mozilla/geckoview/WebExtension;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1264
    if-nez p1, :cond_1

    .line 1265
    return-void

    .line 1268
    :cond_1
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda13;-><init>()V

    .line 1269
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1268
    invoke-interface {p2, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1275
    return-void
.end method


# virtual methods
.method public addOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 768
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 769
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 770
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 771
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 772
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 773
    const-string p1, "dataCollectionPermissions"

    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 775
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 776
    const-string p2, "GeckoView:WebExtension:AddOptionalPermissions"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 777
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 778
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 775
    return-object p1
.end method

.method closeTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1605
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1606
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    .line 1609
    if-eqz v0, :cond_0

    .line 1610
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onCloseTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    goto :goto_0

    .line 1612
    :cond_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->deny()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1615
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda14;-><init>()V

    .line 1616
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1615
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1624
    return-void
.end method

.method public createDownload(I)Lorg/mozilla/geckoview/WebExtension$Download;
    .locals 2

    .line 1884
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 1887
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$Download;

    invoke-direct {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Download;-><init>(I)V

    .line 1888
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDownloads:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1890
    return-object v0

    .line 1885
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Download with this id already exists"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public disable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 968
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 969
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 970
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 971
    const-string/jumbo p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 974
    const-string p2, "GeckoView:WebExtension:Disable"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 975
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 976
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 973
    return-object p1
.end method

.method public disableExtensionProcessSpawning()V
    .locals 3

    .line 598
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:DisableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 599
    return-void
.end method

.method download(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 3

    .line 1493
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getDownloadDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;

    move-result-object v0

    .line 1494
    if-nez v0, :cond_0

    .line 1495
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingDownload:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1496
    return-void

    .line 1499
    :cond_0
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v2, "options"

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 1501
    nop

    .line 1502
    invoke-static {v1}, Lorg/mozilla/geckoview/WebExtension$DownloadRequest;->fromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension$DownloadRequest;

    move-result-object v1

    .line 1504
    nop

    .line 1505
    invoke-interface {v0, p2, v1}, Lorg/mozilla/geckoview/WebExtension$DownloadDelegate;->onDownload(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$DownloadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1506
    if-nez p2, :cond_1

    .line 1507
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string p2, "downloads.download is not supported"

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1508
    return-void

    .line 1511
    :cond_1
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda8;-><init>()V

    .line 1512
    invoke-virtual {p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1511
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1525
    return-void
.end method

.method public enable(Lorg/mozilla/geckoview/WebExtension;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 944
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 945
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 946
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 947
    const-string/jumbo p1, "source"

    invoke-static {p2}, Lorg/mozilla/geckoview/WebExtensionController$EnableSource;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 949
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 950
    const-string p2, "GeckoView:WebExtension:Enable"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 951
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 952
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 949
    return-object p1
.end method

.method public enableExtensionProcessSpawning()V
    .locals 3

    .line 583
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:WebExtension:EnableProcessSpawning"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 584
    return-void
.end method

.method public ensureBuiltIn(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 867
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 868
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 869
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 870
    const-string/jumbo p1, "webExtensionId"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 872
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 873
    const-string p2, "GeckoView:WebExtension:EnsureBuiltIn"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 874
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 877
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 872
    return-object p1
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;
    .locals 1

    .line 456
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    return-object v0
.end method

.method handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 8

    .line 1064
    new-instance v3, Lorg/mozilla/geckoview/WebExtensionController$Message;

    invoke-direct {v3, p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebExtensionController$Message;-><init>(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1066
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    :try_start_0
    const-string v0, "GeckoView:WebExtension:InstallPrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_0

    .line 1070
    :try_start_1
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->installPromptRequest(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    :try_end_1
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1071
    return-void

    .line 1117
    :catch_0
    move-exception v0

    move-object p2, v0

    move-object v2, p1

    move-object v5, p3

    goto/16 :goto_0

    .line 1072
    :cond_0
    :try_start_2
    const-string v0, "GeckoView:WebExtension:UpdatePrompt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_2
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_2 .. :try_end_2} :catch_1

    if-eqz v0, :cond_1

    .line 1073
    :try_start_3
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/WebExtensionController;->updatePrompt(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    :try_end_3
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_3 .. :try_end_3} :catch_0

    .line 1074
    return-void

    .line 1075
    :cond_1
    :try_start_4
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_4
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_4 .. :try_end_4} :catch_1

    if-eqz v0, :cond_3

    .line 1076
    :try_start_5
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz p2, :cond_2

    .line 1077
    iget-object p2, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    invoke-interface {p2}, Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;->onExtensionListUpdated()V
    :try_end_5
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_5 .. :try_end_5} :catch_0

    .line 1079
    :cond_2
    return-void

    .line 1080
    :cond_3
    :try_start_6
    const-string v0, "GeckoView:WebExtension:OnDisabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_6
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_6 .. :try_end_6} :catch_1

    if-eqz v0, :cond_4

    .line 1081
    :try_start_7
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_7
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_7 .. :try_end_7} :catch_0

    .line 1082
    return-void

    .line 1083
    :cond_4
    :try_start_8
    const-string v0, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_8
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_8 .. :try_end_8} :catch_1

    if-eqz v0, :cond_5

    .line 1084
    :try_start_9
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onOptionalPermissionsChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_9
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_9 .. :try_end_9} :catch_0

    .line 1085
    return-void

    .line 1086
    :cond_5
    :try_start_a
    const-string v0, "GeckoView:WebExtension:OnDisabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_a
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_a .. :try_end_a} :catch_1

    if-eqz v0, :cond_6

    .line 1087
    :try_start_b
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_b
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_b .. :try_end_b} :catch_0

    .line 1088
    return-void

    .line 1089
    :cond_6
    :try_start_c
    const-string v0, "GeckoView:WebExtension:OnEnabling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_c
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_c .. :try_end_c} :catch_1

    if-eqz v0, :cond_7

    .line 1090
    :try_start_d
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_d
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_d .. :try_end_d} :catch_0

    .line 1091
    return-void

    .line 1092
    :cond_7
    :try_start_e
    const-string v0, "GeckoView:WebExtension:OnEnabled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_e
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_e .. :try_end_e} :catch_1

    if-eqz v0, :cond_8

    .line 1093
    :try_start_f
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onEnabled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_f
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_f .. :try_end_f} :catch_0

    .line 1094
    return-void

    .line 1095
    :cond_8
    :try_start_10
    const-string v0, "GeckoView:WebExtension:OnUninstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_10
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_10 .. :try_end_10} :catch_1

    if-eqz v0, :cond_9

    .line 1096
    :try_start_11
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_11
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_11 .. :try_end_11} :catch_0

    .line 1097
    return-void

    .line 1098
    :cond_9
    :try_start_12
    const-string v0, "GeckoView:WebExtension:OnUninstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_12
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_12 .. :try_end_12} :catch_1

    if-eqz v0, :cond_a

    .line 1099
    :try_start_13
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onUninstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_13
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_13 .. :try_end_13} :catch_0

    .line 1100
    return-void

    .line 1101
    :cond_a
    :try_start_14
    const-string v0, "GeckoView:WebExtension:OnInstalling"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_14
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_14 .. :try_end_14} :catch_1

    if-eqz v0, :cond_b

    .line 1102
    :try_start_15
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalling(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_15
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_15 .. :try_end_15} :catch_0

    .line 1103
    return-void

    .line 1104
    :cond_b
    :try_start_16
    const-string v0, "GeckoView:WebExtension:OnInstalled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_16
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_16 .. :try_end_16} :catch_1

    if-eqz v0, :cond_c

    .line 1105
    :try_start_17
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstalled(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_17
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_17 .. :try_end_17} :catch_0

    .line 1106
    return-void

    .line 1107
    :cond_c
    :try_start_18
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_18
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_18 .. :try_end_18} :catch_1

    if-eqz v0, :cond_d

    .line 1108
    :try_start_19
    invoke-direct {p0}, Lorg/mozilla/geckoview/WebExtensionController;->onDisabledProcessSpawning()V
    :try_end_19
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_19 .. :try_end_19} :catch_0

    .line 1109
    return-void

    .line 1110
    :cond_d
    :try_start_1a
    const-string v0, "GeckoView:WebExtension:OnInstallationFailed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1a
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1a .. :try_end_1a} :catch_1

    if-eqz v0, :cond_e

    .line 1111
    :try_start_1b
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onInstallationFailed(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_1b
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1b .. :try_end_1b} :catch_0

    .line 1112
    return-void

    .line 1113
    :cond_e
    :try_start_1c
    const-string v0, "GeckoView:WebExtension:OnReady"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1c
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1c .. :try_end_1c} :catch_1

    if-eqz v0, :cond_f

    .line 1114
    :try_start_1d
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->onReady(Lorg/mozilla/gecko/util/GeckoBundle;)V
    :try_end_1d
    .catch Lorg/mozilla/geckoview/WebExtension$InvalidMetaDataException; {:try_start_1d .. :try_end_1d} :catch_0

    .line 1115
    return-void

    .line 1123
    :cond_f
    nop

    .line 1125
    invoke-direct {p0, p2}, Lorg/mozilla/geckoview/WebExtensionController;->extensionFromBundle(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v7

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1126
    invoke-virtual {v7, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 1200
    return-void

    .line 1117
    :catch_1
    move-exception v0

    move-object v2, p1

    move-object v5, p3

    move-object p2, v0

    .line 1118
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Unexpected invalid bundle data on event "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1119
    if-eqz v5, :cond_10

    .line 1120
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Unexpected invalid WebExtensions metaData on event "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1122
    :cond_10
    return-void
.end method

.method public install(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 706
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 707
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/WebExtensionController;->install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public install(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 654
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 655
    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;

    invoke-direct {v0}, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;-><init>()V

    .line 656
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 657
    const-string v2, "locationUri"

    invoke-virtual {v1, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 658
    const-string p1, "installId"

    iget-object v2, v0, Lorg/mozilla/geckoview/WebExtensionController$InstallCanceller;->installId:Ljava/lang/String;

    invoke-virtual {v1, p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    const-string p1, "installMethod"

    invoke-virtual {v1, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 662
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 663
    const-string p2, "GeckoView:WebExtension:Install"

    invoke-virtual {p1, p2, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 664
    invoke-virtual {p1, p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 667
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 668
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->setCancellationDelegate(Lorg/mozilla/geckoview/GeckoResult$CancellationDelegate;)V

    .line 669
    return-object p1
.end method

.method public installBuiltIn(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 832
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 833
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 834
    const-string v1, "locationUri"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 837
    const-string v1, "GeckoView:WebExtension:InstallBuiltIn"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 838
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 841
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 836
    return-object p1
.end method

.method public list()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/util/List<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;>;"
        }
    .end annotation

    .line 1002
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1003
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 1004
    const-string v1, "GeckoView:WebExtension:List"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 1005
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 1003
    return-object v0
.end method

.method newTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 4

    .line 1543
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1545
    iget-object v1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v1, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 1546
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;

    .line 1547
    const-string v3, "createProperties"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1550
    if-eqz v1, :cond_1

    .line 1551
    invoke-interface {v1, p2, v2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onNewTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/WebExtension$CreateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1557
    if-nez p2, :cond_0

    .line 1558
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1559
    return-void

    .line 1562
    :cond_0
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "newSessionId"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1563
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda0;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Ljava/lang/String;)V

    .line 1564
    invoke-virtual {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    .line 1563
    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1577
    return-void

    .line 1553
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingNewTab:Lorg/mozilla/gecko/MultiMap;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lorg/mozilla/gecko/MultiMap;->add(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1554
    return-void
.end method

.method openOptionsPage(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 1

    .line 1528
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1529
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$Listener;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/WebExtension$TabDelegate;

    .line 1531
    if-eqz v0, :cond_0

    .line 1532
    invoke-interface {v0, p2}, Lorg/mozilla/geckoview/WebExtension$TabDelegate;->onOpenOptionsPage(Lorg/mozilla/geckoview/WebExtension;)V

    goto :goto_0

    .line 1534
    :cond_0
    iget-object p2, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const-string v0, "runtime.openOptionsPage is not supported"

    invoke-interface {p2, v0}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1537
    :goto_0
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lorg/mozilla/gecko/util/EventCallback;->sendSuccess(Ljava/lang/Object;)V

    .line 1538
    return-void
.end method

.method registerWebExtension(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension;
    .locals 2

    .line 1053
    if-eqz p1, :cond_0

    .line 1054
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->update(Ljava/lang/String;Lorg/mozilla/geckoview/WebExtension;)V

    .line 1056
    :cond_0
    return-object p1
.end method

.method releasePendingMessages(Lorg/mozilla/geckoview/WebExtension;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "releasePendingMessages: extension="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " nativeApp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " session="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebExtension"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPendingMessages:Lorg/mozilla/gecko/MultiMap;

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-direct {v1, p2, p1, p3}, Lorg/mozilla/geckoview/WebExtensionController$MessageRecipient;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 156
    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/MultiMap;->remove(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 157
    if-nez p1, :cond_0

    .line 158
    return-void

    .line 161
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/mozilla/geckoview/WebExtensionController$Message;

    .line 162
    iget-object p3, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->event:Ljava/lang/String;

    iget-object v0, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    iget-object p2, p2, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0, p3, v0, v1, p2}, Lorg/mozilla/geckoview/WebExtensionController;->handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 164
    goto :goto_0

    .line 165
    :cond_1
    return-void
.end method

.method public removeOptionalPermissions(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 798
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 799
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 800
    const-string v1, "extensionId"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 801
    const-string p1, "permissions"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 802
    const-string p1, "origins"

    invoke-virtual {v0, p1, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 803
    const-string p1, "dataCollectionPermissions"

    invoke-virtual {v0, p1, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 805
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 806
    const-string p2, "GeckoView:WebExtension:RemoveOptionalPermissions"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda20;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 807
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 808
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 805
    return-object p1
.end method

.method public setAddonManagerDelegate(Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;)V
    .locals 26

    .line 515
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v3, "GeckoView:WebExtension:OnInstalled"

    const-string v5, "GeckoView:WebExtension:OnInstallationFailed"

    const-string v7, "GeckoView:WebExtension:OnInstalling"

    const/4 v8, 0x7

    const-string v9, "GeckoView:WebExtension:OnUninstalled"

    const/4 v10, 0x6

    const-string v11, "GeckoView:WebExtension:OnUninstalling"

    const/4 v12, 0x5

    const-string v13, "GeckoView:WebExtension:OnEnabled"

    const/4 v14, 0x4

    const-string v15, "GeckoView:WebExtension:OnEnabling"

    const/16 v16, 0x3

    const-string v17, "GeckoView:WebExtension:OnDisabled"

    const/16 v18, 0x2

    const-string v19, "GeckoView:WebExtension:OnDisabling"

    const/16 v20, 0x1

    const-string v21, "GeckoView:WebExtension:OnOptionalPermissionsChanged"

    const/16 v22, 0x0

    const/16 v23, 0xa

    const/16 v2, 0xb

    if-nez v1, :cond_0

    const/16 v24, 0x9

    iget-object v4, v0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-eqz v4, :cond_1

    .line 516
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v4

    const/16 v25, 0x8

    iget-object v6, v0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v21, v2, v22

    aput-object v19, v2, v20

    aput-object v17, v2, v18

    aput-object v15, v2, v16

    aput-object v13, v2, v14

    aput-object v11, v2, v12

    aput-object v9, v2, v10

    aput-object v7, v2, v8

    aput-object v5, v2, v25

    aput-object v3, v2, v24

    const-string v3, "GeckoView:WebExtension:OnReady"

    aput-object v3, v2, v23

    .line 517
    invoke-virtual {v4, v6, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 515
    :cond_0
    const/16 v24, 0x9

    :cond_1
    const/16 v25, 0x8

    .line 530
    if-eqz v1, :cond_2

    iget-object v4, v0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    if-nez v4, :cond_2

    .line 531
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v4

    iget-object v6, v0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v21, v2, v22

    aput-object v19, v2, v20

    aput-object v17, v2, v18

    aput-object v15, v2, v16

    aput-object v13, v2, v14

    aput-object v11, v2, v12

    aput-object v9, v2, v10

    aput-object v7, v2, v8

    aput-object v5, v2, v25

    aput-object v3, v2, v24

    const-string v3, "GeckoView:WebExtension:OnReady"

    aput-object v3, v2, v23

    .line 532
    invoke-virtual {v4, v6, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 547
    :cond_2
    :goto_0
    iput-object v1, v0, Lorg/mozilla/geckoview/WebExtensionController;->mAddonManagerDelegate:Lorg/mozilla/geckoview/WebExtensionController$AddonManagerDelegate;

    .line 548
    return-void
.end method

.method public setAllowedInPrivateBrowsing(Lorg/mozilla/geckoview/WebExtension;Z)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            "Z)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 740
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 741
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 742
    const-string v1, "extensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 743
    const-string p1, "allowed"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 745
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 746
    const-string p2, "GeckoView:WebExtension:SetPBAllowed"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 747
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 748
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 745
    return-object p1
.end method

.method public setDebuggerDelegate(Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;)V
    .locals 5

    .line 495
    const-string v0, "GeckoView:WebExtension:DebuggerListUpdated"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-eqz v3, :cond_0

    .line 496
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    .line 497
    invoke-virtual {v3, v4, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 498
    :cond_0
    if-eqz p1, :cond_1

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    if-nez v3, :cond_1

    .line 499
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    .line 500
    invoke-virtual {v3, v4, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 503
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mDebuggerDelegate:Lorg/mozilla/geckoview/WebExtensionController$DebuggerDelegate;

    .line 504
    return-void
.end method

.method public setExtensionProcessDelegate(Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;)V
    .locals 5

    .line 559
    const-string v0, "GeckoView:WebExtension:OnDisabledProcessSpawning"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-eqz v3, :cond_0

    .line 560
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    .line 561
    invoke-virtual {v3, v4, v2}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 563
    :cond_0
    if-eqz p1, :cond_1

    iget-object v3, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    if-nez v3, :cond_1

    .line 564
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v3

    iget-object v4, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v2, v2, [Ljava/lang/String;

    aput-object v0, v2, v1

    .line 565
    invoke-virtual {v3, v4, v2}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 568
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensionProcessDelegate:Lorg/mozilla/geckoview/WebExtensionController$ExtensionProcessDelegate;

    .line 569
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;)V
    .locals 9

    .line 468
    const-string v0, "GeckoView:WebExtension:OptionalPrompt"

    const/4 v1, 0x2

    const-string v2, "GeckoView:WebExtension:UpdatePrompt"

    const/4 v3, 0x1

    const-string v4, "GeckoView:WebExtension:InstallPrompt"

    const/4 v5, 0x0

    const/4 v6, 0x3

    if-nez p1, :cond_0

    iget-object v7, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-eqz v7, :cond_0

    .line 469
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v7

    iget-object v8, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v6, v6, [Ljava/lang/String;

    aput-object v4, v6, v5

    aput-object v2, v6, v3

    aput-object v0, v6, v1

    .line 470
    invoke-virtual {v7, v8, v6}, Lorg/mozilla/gecko/EventDispatcher;->unregisterUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    goto :goto_0

    .line 475
    :cond_0
    if-eqz p1, :cond_1

    iget-object v7, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    if-nez v7, :cond_1

    .line 476
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v7

    iget-object v8, p0, Lorg/mozilla/geckoview/WebExtensionController;->mInternals:Lorg/mozilla/geckoview/WebExtensionController$Internals;

    new-array v6, v6, [Ljava/lang/String;

    aput-object v4, v6, v5

    aput-object v2, v6, v3

    aput-object v0, v6, v1

    .line 477
    invoke-virtual {v7, v8, v6}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 484
    :cond_1
    :goto_0
    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController;->mPromptDelegate:Lorg/mozilla/geckoview/WebExtensionController$PromptDelegate;

    .line 485
    return-void
.end method

.method public setTabActive(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 2

    .line 1634
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1635
    const-string v1, "active"

    invoke-virtual {v0, v1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1636
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string p2, "GeckoView:WebExtension:SetTabActive"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1637
    return-void
.end method

.method public uninstall(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 892
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 893
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 894
    const-string/jumbo v1, "webExtensionId"

    iget-object v2, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 896
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    .line 897
    const-string v2, "GeckoView:WebExtension:Uninstall"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/WebExtensionController;Lorg/mozilla/geckoview/WebExtension;)V

    .line 898
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 896
    return-object p1
.end method

.method unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V
    .locals 2

    .line 1640
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mExtensions:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->remove(Ljava/lang/String;)V

    .line 1641
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController;->mListener:Lorg/mozilla/geckoview/WebExtension$Listener;

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/WebExtension$Listener;->unregisterWebExtension(Lorg/mozilla/geckoview/WebExtension;)V

    .line 1642
    return-void
.end method

.method public update(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/WebExtension;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/WebExtension;",
            ">;"
        }
    .end annotation

    .line 1030
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1031
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1032
    const-string/jumbo v1, "webExtensionId"

    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtension;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1034
    invoke-static {}, Lorg/mozilla/gecko/EventDispatcher;->getInstance()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 1035
    const-string v1, "GeckoView:WebExtension:Update"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    new-instance v1, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda6;-><init>()V

    .line 1036
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/WebExtensionController;)V

    .line 1039
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1034
    return-object p1
.end method

.method updateTab(Lorg/mozilla/geckoview/WebExtensionController$Message;Lorg/mozilla/geckoview/WebExtension;)V
    .locals 5

    .line 1580
    iget-object v0, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1581
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;

    move-result-object v0

    invoke-virtual {v0, p2}, Lorg/mozilla/geckoview/WebExtension$SessionController;->getTabDelegate(Lorg/mozilla/geckoview/WebExtension;)Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;

    move-result-object v0

    .line 1582
    iget-object v1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->callback:Lorg/mozilla/gecko/util/EventCallback;

    .line 1584
    if-nez v0, :cond_0

    .line 1585
    const-string/jumbo p1, "tabs.update is not supported"

    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->sendError(Ljava/lang/Object;)V

    .line 1586
    return-void

    .line 1589
    :cond_0
    new-instance v2, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;

    iget-object v3, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->bundle:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1590
    const-string/jumbo v4, "updateProperties"

    invoke-virtual {v3, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1591
    iget-object p1, p1, Lorg/mozilla/geckoview/WebExtensionController$Message;->session:Lorg/mozilla/geckoview/GeckoSession;

    .line 1593
    invoke-interface {v0, p2, p1, v2}, Lorg/mozilla/geckoview/WebExtension$SessionTabDelegate;->onUpdateTab(Lorg/mozilla/geckoview/WebExtension;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/WebExtension$UpdateTabDetails;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;

    invoke-direct {p2}, Lorg/mozilla/geckoview/WebExtensionController$$ExternalSyntheticLambda12;-><init>()V

    .line 1594
    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 1591
    invoke-interface {v1, p1}, Lorg/mozilla/gecko/util/EventCallback;->resolveTo(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 1602
    return-void
.end method
