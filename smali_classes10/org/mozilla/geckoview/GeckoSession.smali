.class public Lorg/mozilla/geckoview/GeckoSession;
.super Ljava/lang/Object;
.source "GeckoSession.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;,
        Lorg/mozilla/geckoview/GeckoSession$Compositor;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$State;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;,
        Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Listener;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState;,
        Lorg/mozilla/geckoview/GeckoSession$Window;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;,
        Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;,
        Lorg/mozilla/geckoview/GeckoSession$Loader;,
        Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Owner;,
        Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$VisitFlags;,
        Lorg/mozilla/geckoview/GeckoSession$RestartReason;,
        Lorg/mozilla/geckoview/GeckoSession$TextInputDelegate;,
        Lorg/mozilla/geckoview/GeckoSession$Permission;,
        Lorg/mozilla/geckoview/GeckoSession$TargetWindow;,
        Lorg/mozilla/geckoview/GeckoSession$ClipboardPermissionType;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateHideReason;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateFlag;,
        Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegateAction;,
        Lorg/mozilla/geckoview/GeckoSession$WebResponseInfo;,
        Lorg/mozilla/geckoview/GeckoSession$PdfSaveResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderResult;,
        Lorg/mozilla/geckoview/GeckoSession$FinderDisplayFlags;,
        Lorg/mozilla/geckoview/GeckoSession$FinderFindFlags;,
        Lorg/mozilla/geckoview/GeckoSession$AppLinkLaunchType;,
        Lorg/mozilla/geckoview/GeckoSession$HeaderFilter;,
        Lorg/mozilla/geckoview/GeckoSession$LoadFlags;,
        Lorg/mozilla/geckoview/GeckoSession$Priority;,
        Lorg/mozilla/geckoview/GeckoSession$PermissionCallback;
    }
.end annotation


# static fields
.field public static final APP_LINK_LAUNCH_TYPE_COLD:I = 0x1

.field public static final APP_LINK_LAUNCH_TYPE_HOT:I = 0x3

.field public static final APP_LINK_LAUNCH_TYPE_UNKNOWN:I = 0x0

.field public static final APP_LINK_LAUNCH_TYPE_WARM:I = 0x2

.field static final COMPOSITOR_CONTROLLER_OPEN:I = 0x2

.field private static final DATA_URI_MAX_LENGTH:I = 0x200000

.field private static final DEBUG:Z = false

.field public static final FINDER_DISPLAY_DIM_PAGE:I = 0x2

.field public static final FINDER_DISPLAY_DRAW_LINK_OUTLINE:I = 0x4

.field public static final FINDER_DISPLAY_HIGHLIGHT_ALL:I = 0x1

.field public static final FINDER_FIND_BACKWARDS:I = 0x1

.field public static final FINDER_FIND_FORWARD:I = 0x0

.field public static final FINDER_FIND_LINKS_ONLY:I = 0x8

.field public static final FINDER_FIND_MATCH_CASE:I = 0x2

.field public static final FINDER_FIND_WHOLE_WORD:I = 0x4

.field static final FIRST_PAINT:I = 0x0

.field public static final HEADER_FILTER_CORS_SAFELISTED:I = 0x1

.field public static final HEADER_FILTER_UNRESTRICTED_UNSAFE:I = 0x2

.field static final IS_COMPOSITOR_CONTROLLER_OPEN:I = 0x3

.field static final LAYERS_UPDATED:I = 0x1

.field public static final LOAD_FLAGS_ALLOW_POPUPS:I = 0x8

.field public static final LOAD_FLAGS_BYPASS_CACHE:I = 0x1

.field public static final LOAD_FLAGS_BYPASS_CLASSIFIER:I = 0x10

.field public static final LOAD_FLAGS_BYPASS_LOAD_URI_DELEGATE:I = 0x80

.field public static final LOAD_FLAGS_BYPASS_PROXY:I = 0x2

.field public static final LOAD_FLAGS_EXTERNAL:I = 0x4

.field public static final LOAD_FLAGS_FORCE_ALLOW_DATA_URI:I = 0x20

.field public static final LOAD_FLAGS_NONE:I = 0x0

.field public static final LOAD_FLAGS_REPLACE_HISTORY:I = 0x40

.field private static final LOGTAG:Ljava/lang/String; = "GeckoSession"

.field private static final NOTIFY_MEMORY_PRESSURE_DELAY_MS:I = 0x2710

.field private static final NO_OWNER:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRIORITY_DEFAULT:I = 0x0

.field public static final PRIORITY_HIGH:I = 0x1

.field private static final WINDOW_CLOSE:I = 0x0

.field private static final WINDOW_OPEN:I = 0x1

.field private static final WINDOW_TRANSFER_IN:I = 0x3

.field private static final WINDOW_TRANSFER_OUT:I = 0x2


# instance fields
.field handlersCount:I

.field private mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

.field private mAttachedCompositor:Z

.field private mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

.field private mClientHeight:I

.field private mClientTop:I

.field final mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

.field private mCompositorReady:Z

.field private mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

.field private final mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ContentBlocking$Delegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mController:Lorg/mozilla/geckoview/CompositorController;

.field private mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

.field private mDynamicToolbarMaxHeight:I

.field private final mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

.field private final mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/ExperimentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mFinder:Lorg/mozilla/geckoview/SessionFinder;

.field private mFixedBottomOffset:I

.field private final mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

.field private mHeight:I

.field private final mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mId:Ljava/lang/String;

.field private mKeyboardHeight:I

.field private mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

.field private mLeft:I

.field private final mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

.field private mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

.field private final mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

.field private final mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

.field private final mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

.field private final mNotifyMemoryPressure:Ljava/lang/Runnable;

.field private mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

.field private mOwner:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorg/mozilla/geckoview/GeckoSession$Owner;",
            ">;"
        }
    .end annotation
.end field

.field private mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

.field private mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

.field private mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

.field private final mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mPromptController:Lorg/mozilla/geckoview/PromptController;

.field private mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

.field private final mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;",
            ">;"
        }
    .end annotation
.end field

.field private final mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lorg/mozilla/geckoview/GeckoSessionHandler<",
            "*>;"
        }
    .end annotation
.end field

.field private mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

.field private mShouldPinOnScreen:Z

.field private mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

.field private mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

.field private final mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

.field private mTop:I

.field private mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

.field private final mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private mViewportLeft:F

.field private mViewportTop:F

.field private mViewportZoom:F

.field private final mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

.field private mWidth:I

.field protected mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;


# direct methods
.method public static synthetic $r8$lambda$7cV2L6V2bWyDDhpQCGFV90PILq8(Lorg/mozilla/geckoview/GeckoSession;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->lambda$setActive$6(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$VIlJAT1yces1m6m2Io2bduFJvGc(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pby6lwTwz5XlmmtfjgT_-QT2sqg(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession;->lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vdirh44YvOSCDWeHCJ6n1mQYHNg(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/mozilla/geckoview/GeckoSession;->lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClientTop(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCompositorReady(Lorg/mozilla/geckoview/GeckoSession;)Z
    .locals 0

    iget-boolean p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmEventDispatcher(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/gecko/EventDispatcher;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLeft(Lorg/mozilla/geckoview/GeckoSession;)I
    .locals 0

    iget p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNavigationHandler(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSessionHandler;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNewSurfaceProvider(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPromptController(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/PromptController;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStateCache(Lorg/mozilla/geckoview/GeckoSession;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msaveAsPdfByBrowsingContext(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smfixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession;->fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 3327
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1714
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V

    .line 1715
    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSessionSettings;)V
    .locals 24

    .line 1722
    move-object/from16 v1, p0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 123
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$1;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$1;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    .line 154
    new-instance v0, Lorg/mozilla/gecko/NativeQueue;

    sget-object v2, Lorg/mozilla/geckoview/GeckoSession$State;->INITIAL:Lorg/mozilla/geckoview/GeckoSession$State;

    sget-object v3, Lorg/mozilla/geckoview/GeckoSession$State;->READY:Lorg/mozilla/geckoview/GeckoSession$State;

    invoke-direct {v0, v2, v3}, Lorg/mozilla/gecko/NativeQueue;-><init>(Lorg/mozilla/gecko/NativeQueue$State;Lorg/mozilla/gecko/NativeQueue$State;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    .line 156
    new-instance v0, Lorg/mozilla/gecko/EventDispatcher;

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v0, v2}, Lorg/mozilla/gecko/EventDispatcher;-><init>(Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 158
    new-instance v0, Lorg/mozilla/geckoview/SessionTextInput;

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v0, v1, v2}, Lorg/mozilla/geckoview/SessionTextInput;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    .line 160
    new-instance v0, Lorg/mozilla/gecko/HapticFeedbackController;

    invoke-direct {v0}, Lorg/mozilla/gecko/HapticFeedbackController;-><init>()V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

    .line 164
    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 282
    new-instance v0, Lorg/mozilla/geckoview/PanZoomController;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/PanZoomController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    .line 299
    const/4 v6, 0x0

    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 301
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 304
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 305
    const/4 v7, 0x0

    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 306
    iput v6, v1, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 461
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    .line 469
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$2;

    const/4 v8, 0x3

    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "GeckoView:OnVisited"

    aput-object v3, v2, v6

    const-string v3, "GeckoView:GetVisited"

    const/4 v9, 0x1

    aput-object v3, v2, v9

    const/4 v10, 0x2

    const-string v11, "GeckoView:StateUpdated"

    aput-object v11, v2, v10

    const-string v3, "GeckoViewHistory"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$2;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 550
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$3;

    const/16 v2, 0x12

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "GeckoView:ContentCrash"

    aput-object v3, v2, v6

    const-string v3, "GeckoView:ContentKill"

    aput-object v3, v2, v9

    const-string v3, "GeckoView:ContextMenu"

    aput-object v3, v2, v10

    const-string v3, "GeckoView:DOMMetaViewportFit"

    aput-object v3, v2, v8

    const-string v3, "GeckoView:PageTitleChanged"

    const/4 v12, 0x4

    aput-object v3, v2, v12

    const-string v3, "GeckoView:DOMWindowClose"

    const/4 v13, 0x5

    aput-object v3, v2, v13

    const-string v3, "GeckoView:ExternalResponse"

    const/4 v14, 0x6

    aput-object v3, v2, v14

    const-string v3, "GeckoView:FocusRequest"

    const/4 v15, 0x7

    aput-object v3, v2, v15

    const-string v3, "GeckoView:FullScreenEnter"

    const/16 v16, 0x8

    aput-object v3, v2, v16

    const-string v3, "GeckoView:FullScreenExit"

    const/16 v17, 0x9

    aput-object v3, v2, v17

    const-string v3, "GeckoView:WebAppManifest"

    const/16 v18, 0xa

    aput-object v3, v2, v18

    const-string v3, "GeckoView:FirstContentfulPaint"

    const/16 v19, 0xb

    aput-object v3, v2, v19

    const-string v3, "GeckoView:PaintStatusReset"

    const/16 v20, 0xc

    aput-object v3, v2, v20

    const-string v3, "GeckoView:PreviewImage"

    const/16 v21, 0xd

    aput-object v3, v2, v21

    const-string v3, "GeckoView:CookieBannerEvent:Detected"

    const/16 v4, 0xe

    aput-object v3, v2, v4

    const/16 v3, 0xf

    const-string v5, "GeckoView:CookieBannerEvent:Handled"

    aput-object v5, v2, v3

    const/16 v3, 0x10

    const-string v5, "GeckoView:SavePdf"

    aput-object v5, v2, v3

    const/16 v3, 0x11

    const-string v5, "GeckoView:GetNimbusFeature"

    aput-object v5, v2, v3

    const-string v3, "GeckoViewContent"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$3;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 666
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$4;

    move v2, v4

    new-array v4, v10, [Ljava/lang/String;

    const-string v3, "GeckoView:LocationChange"

    aput-object v3, v4, v6

    const-string v3, "GeckoView:OnNewSession"

    aput-object v3, v4, v9

    new-array v5, v10, [Ljava/lang/String;

    const-string v3, "GeckoView:OnLoadError"

    aput-object v3, v5, v6

    const-string v3, "GeckoView:OnLoadRequest"

    aput-object v3, v5, v9

    move v3, v2

    const-string v2, "GeckoViewNavigation"

    move/from16 v22, v3

    move-object/from16 v3, p0

    move/from16 v23, v6

    move/from16 v6, v22

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/geckoview/GeckoSession$4;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 832
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$5;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "GeckoView:DotPrintRequest"

    aput-object v3, v2, v23

    const-string v3, "GeckoViewPrint"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$5;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 887
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$6;

    new-array v2, v12, [Ljava/lang/String;

    const-string v3, "GeckoView:GetExperimentFeature"

    aput-object v3, v2, v23

    const-string v3, "GeckoView:RecordExposure"

    aput-object v3, v2, v9

    const-string v3, "GeckoView:RecordExperimentExposure"

    aput-object v3, v2, v10

    const-string v3, "GeckoView:RecordMalformedConfig"

    aput-object v3, v2, v8

    const-string v3, "GeckoViewExperiment"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$6;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 976
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$7;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "GeckoView:HangReport"

    aput-object v3, v2, v23

    const-string v3, "GeckoViewProcessHangMonitor"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$7;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1016
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$8;

    new-array v2, v13, [Ljava/lang/String;

    const-string v3, "GeckoView:PageStart"

    aput-object v3, v2, v23

    const-string v3, "GeckoView:PageStop"

    aput-object v3, v2, v9

    const-string v3, "GeckoView:ProgressChanged"

    aput-object v3, v2, v10

    const-string v3, "GeckoView:SecurityChanged"

    aput-object v3, v2, v8

    aput-object v11, v2, v12

    const-string v3, "GeckoViewProgress"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$8;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1062
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$9;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "GeckoView:ScrollChanged"

    aput-object v3, v2, v23

    const-string v3, "GeckoViewScroll"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$9;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1079
    iput-object v7, v1, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 1081
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$10;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "GeckoView:ContentBlockingEvent"

    aput-object v3, v2, v23

    const-string v3, "GeckoViewContentBlocking"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$10;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1102
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$11;

    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "GeckoView:AndroidPermission"

    aput-object v3, v2, v23

    const-string v3, "GeckoView:ContentPermission"

    aput-object v3, v2, v9

    const-string v3, "GeckoView:MediaPermission"

    aput-object v3, v2, v10

    const-string v3, "GeckoViewPermission"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$11;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1177
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$12;

    new-array v2, v14, [Ljava/lang/String;

    const-string v3, "GeckoView:HideSelectionAction"

    aput-object v3, v2, v23

    const-string v3, "GeckoView:ShowSelectionAction"

    aput-object v3, v2, v9

    const-string v3, "GeckoView:HideMagnifier"

    aput-object v3, v2, v10

    const-string v3, "GeckoView:ShowMagnifier"

    aput-object v3, v2, v8

    const-string v3, "GeckoView:ClipboardPermissionRequest"

    aput-object v3, v2, v12

    const-string v3, "GeckoView:DismissClipboardPermissionRequest"

    aput-object v3, v2, v13

    const-string v3, "GeckoViewSelectionAction"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$12;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1255
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$13;

    new-array v2, v9, [Ljava/lang/String;

    const-string v3, "GeckoView:MediaRecordingStatusChanged"

    aput-object v3, v2, v23

    const-string v3, "GeckoViewMedia"

    invoke-direct {v0, v1, v3, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$13;-><init>(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/GeckoSession;[Ljava/lang/String;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1281
    new-instance v0, Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/MediaSession$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    .line 1282
    iget-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    .line 1283
    invoke-virtual {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    move-result-object v0

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 1287
    new-array v0, v6, [Lorg/mozilla/geckoview/GeckoSessionHandler;

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v23

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v9

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v10

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v8

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v12

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v13

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v14

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v15

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v16

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v17

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    aput-object v2, v0, v18

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v19

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    aput-object v2, v0, v20

    iget-object v2, v1, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    aput-object v2, v0, v21

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    .line 1408
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Listener;

    invoke-direct {v0, v1, v7}, Lorg/mozilla/geckoview/GeckoSession$Listener;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    .line 3245
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v0, v7}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mStateCache:Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 3328
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 1723
    new-instance v0, Lorg/mozilla/geckoview/GeckoSessionSettings;

    move-object/from16 v2, p1

    invoke-direct {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;-><init>(Lorg/mozilla/geckoview/GeckoSessionSettings;Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    .line 1724
    iget-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mListener:Lorg/mozilla/geckoview/GeckoSession$Listener;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Listener;->registerListeners()V

    .line 1726
    new-instance v0, Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    .line 1727
    new-instance v0, Lorg/mozilla/geckoview/PromptController;

    invoke-direct {v0}, Lorg/mozilla/geckoview/PromptController;-><init>()V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mPromptController:Lorg/mozilla/geckoview/PromptController;

    .line 1729
    new-instance v0, Lorg/mozilla/geckoview/Autofill$Support;

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/Autofill$Support;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    .line 1730
    iget-object v0, v1, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->registerListeners()V

    .line 1735
    return-void
.end method

.method private createInitData()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 7

    .line 1773
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1774
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v1}, Lorg/mozilla/geckoview/GeckoSessionSettings;->toBundle()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    const-string/jumbo v2, "settings"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1776
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v2, v2

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 1777
    iget-object v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mSessionHandlers:[Lorg/mozilla/geckoview/GeckoSessionHandler;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 1778
    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lorg/mozilla/geckoview/GeckoSessionHandler;->isEnabled()Z

    move-result v5

    invoke-virtual {v1, v6, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1777
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1780
    :cond_0
    const-string v2, "modules"

    invoke-virtual {v0, v2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1781
    return-object v0
.end method

.method private static fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 8418
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8419
    return-void

    .line 8422
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/geckoview/GeckoSession;->rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 8423
    return-void
.end method

.method private static fixupWebAppManifest(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 3

    .line 8429
    :try_start_0
    const-string/jumbo v0, "theme_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 8430
    const-string v0, "background_color"

    invoke-static {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->fixupManifestColor(Lorg/json/JSONObject;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8433
    goto :goto_0

    .line 8431
    :catch_0
    move-exception v0

    .line 8432
    const-string v1, "GeckoSession"

    const-string v2, "Failed to fixup web app manifest"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8435
    :goto_0
    return-object p0
.end method

.method private getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;
    .locals 1

    .line 8309
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAutofillSupport:Lorg/mozilla/geckoview/Autofill$Support;

    return-object v0
.end method

.method private getCompositorFromNative()Ljava/lang/Object;
    .locals 1
    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "ui"
        stubName = "GetCompositor"
    .end annotation

    .line 466
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getDefaultUserAgent()Ljava/lang/String;
    .locals 2

    .line 1379
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 1380
    const-string v0, "Mozilla/5.0 (Android 10; Mobile; rv:150.0) Gecko/150.0 Firefox/150.0"

    goto :goto_0

    .line 1381
    :cond_0
    sget-object v0, Lorg/mozilla/geckoview/BuildConfig;->USER_AGENT_GECKOVIEW_MOBILE:Ljava/lang/String;

    .line 1379
    :goto_0
    return-object v0
.end method

.method private getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 2

    .line 8517
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 8518
    if-eqz v0, :cond_0

    .line 8519
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntime;->getSettings()Lorg/mozilla/geckoview/GeckoRuntimeSettings;

    move-result-object v0

    .line 8520
    if-eqz v0, :cond_0

    .line 8521
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoRuntimeSettings;->getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v0

    return-object v0

    .line 8524
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Could not retrieve experiment delegate from runtime."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8525
    const/4 v0, 0x0

    return-object v0
.end method

.method static synthetic lambda$didPrintPageContent$8(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8404
    invoke-interface {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrintWithStatus(Ljava/io/InputStream;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getWebCompatInfo$7(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 3282
    if-eqz p0, :cond_0

    .line 3285
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 3283
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Unable to get web compat info"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private synthetic lambda$load$0(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 4

    .line 2417
    invoke-static {p2}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/mozilla/geckoview/WebRequestError;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/16 v3, 0x75

    invoke-direct {v0, v3, v1, v2}, Lorg/mozilla/geckoview/WebRequestError;-><init>(IILjava/security/cert/X509Certificate;)V

    invoke-interface {p1, p0, p2, v0}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadError(Lorg/mozilla/geckoview/GeckoSession;Ljava/lang/String;Lorg/mozilla/geckoview/WebRequestError;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2424
    return-void
.end method

.method private synthetic lambda$load$1(ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;ILorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 1

    .line 2410
    sget-object v0, Lorg/mozilla/geckoview/AllowOrDeny;->DENY:Lorg/mozilla/geckoview/AllowOrDeny;

    if-ne p5, v0, :cond_0

    .line 2411
    return-void

    .line 2414
    :cond_0
    if-eqz p1, :cond_1

    .line 2415
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0, p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2425
    return-void

    .line 2428
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2429
    const-string/jumbo p2, "uri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p2, p5}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2430
    const-string p2, "flags"

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2431
    const-string p2, "headerFilter"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaderFilter(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2432
    const-string/jumbo p2, "textDirectiveUserActivation"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmTextDirectiveUserActivation(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2434
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 2435
    const-string p2, "referrerUri"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2438
    :cond_2
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 2439
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object p2

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    const-string p4, "referrerSessionId"

    invoke-virtual {p1, p4, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2442
    :cond_3
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 2443
    const-string p2, "headers"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmHeaders(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2446
    :cond_4
    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 2447
    const-string p2, "originalInput"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmOriginalInput(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p2, p4}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2450
    :cond_5
    const-string p2, "appLinkLaunchType"

    invoke-static {p3}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmAppLinkLaunchType(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2452
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string p3, "GeckoView:LoadUri"

    invoke-virtual {p2, p3, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2453
    return-void
.end method

.method static synthetic lambda$qwacStatus$5(Ljava/lang/String;)Ljava/security/cert/X509Certificate;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2592
    nop

    .line 2593
    if-eqz p0, :cond_0

    .line 2595
    :try_start_0
    const-string v0, "X.509"

    invoke-static {v0}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v0

    .line 2596
    const/4 v1, 0x2

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 2597
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 2599
    invoke-virtual {v0, v1}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;
    :try_end_0
    .catch Ljava/security/cert/CertificateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2602
    goto :goto_0

    .line 2600
    :catch_0
    move-exception p0

    .line 2601
    const-string v0, "GeckoSession"

    const-string v1, "Failed to decode certificate"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2604
    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private synthetic lambda$setActive$6(Z)V
    .locals 1

    .line 2846
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onActiveChanged(Z)V

    return-void
.end method

.method static synthetic lambda$shouldLoadUri$2(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/geckoview/AllowOrDeny;)V
    .locals 0

    .line 2490
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$shouldLoadUri$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 2491
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method private synthetic lambda$shouldLoadUri$4(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 1

    .line 2484
    invoke-interface {p1, p0, p2}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;->onLoadRequest(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 2486
    if-nez p1, :cond_0

    .line 2487
    sget-object p1, Lorg/mozilla/geckoview/AllowOrDeny;->ALLOW:Lorg/mozilla/geckoview/AllowOrDeny;

    invoke-virtual {p3, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    goto :goto_0

    .line 2489
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;

    invoke-direct {v0, p3}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2493
    :goto_0
    return-void
.end method

.method private static maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z
    .locals 2

    .line 8439
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 8440
    return v1

    .line 8443
    :cond_0
    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/high16 v0, 0x200000

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private onWindowChanged(IZ)V
    .locals 2

    .line 1893
    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    :cond_0
    if-nez p2, :cond_1

    .line 1894
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/SessionTextInput;->onWindowChanged(Lorg/mozilla/geckoview/GeckoSession$Window;)V

    .line 1896
    :cond_1
    if-eqz p1, :cond_2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    :cond_2
    if-nez p2, :cond_3

    .line 1897
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object p1

    invoke-virtual {p1}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    .line 1899
    :cond_3
    return-void
.end method

.method private static rgbaToArgb(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 8409
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 8413
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 8410
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid color format"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Long;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8365
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 8366
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 8367
    if-nez p1, :cond_0

    .line 8369
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->setFocused(Z)V

    .line 8370
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->printToPdf(Lorg/mozilla/geckoview/GeckoResult;)V

    goto :goto_0

    .line 8372
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v0, v2, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;->-$$Nest$mprintToPdf(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/geckoview/GeckoResult;J)V

    .line 8374
    :goto_0
    return-object v0
.end method

.method private shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;",
            "I)",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/geckoview/AllowOrDeny;",
            ">;"
        }
    .end annotation

    .line 2474
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 2475
    if-eqz v0, :cond_1

    and-int/lit16 p2, p2, 0x80

    if-eqz p2, :cond_0

    goto :goto_0

    .line 2480
    :cond_0
    new-instance p2, Lorg/mozilla/geckoview/GeckoResult;

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->getUiHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-direct {p2, v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>(Landroid/os/Handler;)V

    .line 2482
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0, p1, p2}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2495
    return-object p2

    .line 2476
    :cond_1
    :goto_0
    invoke-static {}, Lorg/mozilla/geckoview/GeckoResult;->allow()Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method declared-synchronized abandonWindow()V
    .locals 2

    monitor-enter p0

    .line 1746
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 1747
    monitor-exit p0

    return-void

    .line 1750
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x2

    :try_start_1
    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1751
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1752
    const/4 v0, 0x0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1753
    monitor-exit p0

    return-void

    .line 1745
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public acquireDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 2

    .line 3360
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3362
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-nez v0, :cond_0

    .line 3366
    new-instance v0, Lorg/mozilla/geckoview/GeckoDisplay;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoDisplay;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 3367
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0

    .line 3363
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Display already acquired"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public close()V
    .locals 2

    .line 1871
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1873
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1874
    const-string v0, "GeckoSession"

    const-string v1, "Attempted to close a GeckoSession that was already closed."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1875
    return-void

    .line 1878
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1881
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceDestroyed()V

    .line 1883
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->close()V

    .line 1884
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Window;->disposeNative()V

    .line 1886
    iput-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 1887
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1889
    invoke-direct {p0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1890
    return-void
.end method

.method public containsFormData()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 3266
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3267
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ContainsFormData"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public didPrintPageContent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 8396
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 8397
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    .line 8398
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 8399
    if-nez v0, :cond_0

    .line 8400
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;

    const/4 v2, -0x6

    invoke-direct {v0, v2}, Lorg/mozilla/geckoview/GeckoSession$GeckoPrintException;-><init>(I)V

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 8401
    return-object v1

    .line 8403
    :cond_0
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v1

    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V

    .line 8404
    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 8403
    return-object v0
.end method

.method public exitFullScreen()V
    .locals 3

    .line 3401
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoViewContent:ExitFullScreen"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3402
    return-void
.end method

.method public flushSessionState()V
    .locals 3

    .line 2815
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:FlushSessionState"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2816
    return-void
.end method

.method public getAccessibility()Lorg/mozilla/geckoview/SessionAccessibility;
    .locals 4

    .line 1930
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1931
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v0, :cond_0

    .line 1932
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    return-object v0

    .line 1935
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/SessionAccessibility;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionAccessibility;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    .line 1936
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_2

    .line 1937
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v0}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1938
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v1, v1, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Window;->attachAccessibility(Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;)V

    goto :goto_0

    .line 1940
    :cond_1
    sget-object v0, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    const-class v2, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    iget-object v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v3, v3, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "attachAccessibility"

    invoke-static {v0, v1, v3, v2}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1948
    :cond_2
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    return-object v0
.end method

.method public getAutofillDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 8327
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;

    move-result-object v0

    return-object v0
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 8340
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    return-object v0
.end method

.method public getClientBounds(Landroid/graphics/RectF;)V
    .locals 3

    .line 7101
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7103
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    div-float/2addr v0, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    int-to-float v1, v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    div-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 7104
    return-void
.end method

.method public getClientToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 6986
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 6988
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 6989
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 6990
    return-void
.end method

.method getClientToScreenOffsetMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7033
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7035
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7036
    return-void
.end method

.method public getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 6967
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 6969
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 6970
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-eq v0, v1, :cond_0

    .line 6971
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 6973
    :cond_0
    return-void
.end method

.method public getCompositorController()Lorg/mozilla/geckoview/CompositorController;
    .locals 1

    .line 6947
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 6949
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-nez v0, :cond_0

    .line 6950
    new-instance v0, Lorg/mozilla/geckoview/CompositorController;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/CompositorController;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    .line 6951
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    .line 6952
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 6955
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    return-object v0
.end method

.method public getCompositorScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;
    .locals 1

    .line 3521
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3522
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    return-object v0
.end method

.method public getContentBlockingDelegate()Lorg/mozilla/geckoview/ContentBlocking$Delegate;
    .locals 1

    .line 3561
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ContentBlocking$Delegate;

    return-object v0
.end method

.method public getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;
    .locals 1

    .line 3423
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3424
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    return-object v0
.end method

.method getDisplay()Lorg/mozilla/geckoview/GeckoDisplay;
    .locals 1

    .line 3347
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    return-object v0
.end method

.method getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;
    .locals 1

    .line 3723
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    return-object v0
.end method

.method public getExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;
    .locals 1

    .line 8507
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/ExperimentDelegate;

    return-object v0
.end method

.method public getFinder()Lorg/mozilla/geckoview/SessionFinder;
    .locals 2

    .line 2738
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    if-nez v0, :cond_0

    .line 2739
    new-instance v0, Lorg/mozilla/geckoview/SessionFinder;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/mozilla/geckoview/SessionFinder;-><init>(Lorg/mozilla/gecko/EventDispatcher;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    .line 2741
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFinder:Lorg/mozilla/geckoview/SessionFinder;

    return-object v0
.end method

.method getHapticFeedbackController()Lorg/mozilla/gecko/HapticFeedbackController;
    .locals 1

    .line 1920
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHapticFeedbackController:Lorg/mozilla/gecko/HapticFeedbackController;

    return-object v0
.end method

.method public getHistoryDelegate()Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;
    .locals 1

    .line 3541
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;

    return-object v0
.end method

.method getId()Ljava/lang/String;
    .locals 1

    .line 276
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    return-object v0
.end method

.method getMagnifier()Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;
    .locals 3

    .line 1959
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1960
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    if-nez v0, :cond_1

    .line 1961
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 1962
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionMagnifierP;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    goto :goto_0

    .line 1964
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$14;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$14;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    .line 1968
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMagnifier:Lorg/mozilla/geckoview/GeckoSession$SessionMagnifier;

    return-object v0
.end method

.method public getMediaDelegate()Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;
    .locals 1

    .line 3620
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;

    return-object v0
.end method

.method public getMediaSessionDelegate()Lorg/mozilla/geckoview/MediaSession$Delegate;
    .locals 1

    .line 3640
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/MediaSession$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/MediaSession$Delegate;

    return-object v0
.end method

.method public getNavigationDelegate()Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;
    .locals 1

    .line 3467
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3468
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    return-object v0
.end method

.method public getOverscrollEdgeEffect()Lorg/mozilla/geckoview/OverscrollEdgeEffect;
    .locals 1

    .line 6932
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 6934
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 6935
    new-instance v0, Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    invoke-direct {v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;-><init>()V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    .line 6937
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    return-object v0
.end method

.method public getPageToScreenMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7003
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7005
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7006
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    int-to-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7007
    return-void
.end method

.method public getPageToSurfaceMatrix(Landroid/graphics/Matrix;)V
    .locals 2

    .line 7018
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7020
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->getClientToSurfaceMatrix(Landroid/graphics/Matrix;)V

    .line 7021
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    neg-float v0, v0

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    neg-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7022
    return-void
.end method

.method public getPanZoomController()Lorg/mozilla/geckoview/PanZoomController;
    .locals 1

    .line 6920
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 6922
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    return-object v0
.end method

.method public getPdfFileSaver()Lorg/mozilla/geckoview/SessionPdfFileSaver;
    .locals 1

    .line 2763
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    if-nez v0, :cond_0

    .line 2764
    new-instance v0, Lorg/mozilla/geckoview/SessionPdfFileSaver;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/SessionPdfFileSaver;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    .line 2766
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPdfFileSaver:Lorg/mozilla/geckoview/SessionPdfFileSaver;

    return-object v0
.end method

.method public getPermissionDelegate()Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;
    .locals 1

    .line 1391
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1392
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;

    return-object v0
.end method

.method public getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;
    .locals 1

    .line 8487
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    return-object v0
.end method

.method public getProgressDelegate()Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;
    .locals 1

    .line 3445
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3446
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;

    return-object v0
.end method

.method public getPromptDelegate()Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;
    .locals 1

    .line 3581
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    return-object v0
.end method

.method getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;
    .locals 1

    .line 1739
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-nez v0, :cond_0

    .line 1740
    const/4 v0, 0x0

    return-object v0

    .line 1742
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v0, v0, Lorg/mozilla/geckoview/GeckoSession$Window;->runtime:Lorg/mozilla/geckoview/GeckoRuntime;

    return-object v0
.end method

.method getScreenToWindowManagerOffsetMatrix(Landroid/app/Activity;Landroid/graphics/Matrix;)V
    .locals 4

    .line 7050
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7052
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 7055
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 7056
    invoke-interface {p1}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    .line 7057
    iget v0, p1, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 7058
    return-void

    .line 7061
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_2

    .line 7064
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 7065
    const-class v1, Landroid/content/res/Configuration;

    const-string/jumbo v2, "windowConfiguration"

    .line 7066
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 7067
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 7068
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 7070
    invoke-virtual {p1}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 7071
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v2, "getBounds"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    goto :goto_0

    .line 7073
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v2, "getAppBounds"

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {p1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 7075
    :goto_0
    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    .line 7076
    iget v0, p1, Landroid/graphics/Rect;->left:I

    neg-int v0, v0

    int-to-float v0, v0

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7082
    goto :goto_2

    .line 7077
    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_1

    :catch_3
    move-exception p1

    .line 7081
    :goto_1
    const-string p2, "GeckoSession"

    const-string v0, "Could not convert from screen coordinate to window manager coordinate"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7083
    :goto_2
    return-void

    .line 7088
    :cond_2
    return-void
.end method

.method public getScrollDelegate()Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;
    .locals 1

    .line 3489
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3490
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;

    return-object v0
.end method

.method public getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;
    .locals 1

    .line 3698
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    return-object v0
.end method

.method public getSessionPageExtractor()Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;
    .locals 1

    .line 3685
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    if-nez v0, :cond_0

    .line 3686
    new-instance v0, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    .line 3688
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPageExtractor:Lorg/mozilla/geckoview/PageExtractionController$SessionPageExtractor;

    return-object v0
.end method

.method public getSessionTranslation()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
    .locals 1

    .line 3651
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslations:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;

    return-object v0
.end method

.method public getSettings()Lorg/mozilla/geckoview/GeckoSessionSettings;
    .locals 1

    .line 3395
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    return-object v0
.end method

.method public getSurfaceBounds(Landroid/graphics/Rect;)V
    .locals 4

    .line 7115
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7117
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    sub-int/2addr v0, v1

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 7118
    return-void
.end method

.method public getTextInput()Lorg/mozilla/geckoview/SessionTextInput;
    .locals 1

    .line 1909
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTextInput:Lorg/mozilla/geckoview/SessionTextInput;

    return-object v0
.end method

.method public getTranslationsSessionDelegate()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    .locals 1

    .line 3674
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;

    return-object v0
.end method

.method public getUserAgent()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1361
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 1362
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GetUserAgent"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public getWebCompatInfo()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 3277
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 3278
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 3279
    const-string v1, "GeckoView:GetWebCompatInfo"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda2;-><init>()V

    .line 3280
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 3278
    return-object v0
.end method

.method public getWebExtensionController()Lorg/mozilla/geckoview/WebExtension$SessionController;
    .locals 1

    .line 2616
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    return-object v0
.end method

.method public goBack()V
    .locals 1

    .line 2529
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goBack(Z)V

    .line 2530
    return-void
.end method

.method public goBack(Z)V
    .locals 2

    .line 2539
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2540
    const-string/jumbo v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2541
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoBack"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2542
    return-void
.end method

.method public goForward()V
    .locals 1

    .line 2551
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->goForward(Z)V

    .line 2552
    return-void
.end method

.method public goForward(Z)V
    .locals 2

    .line 2561
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2562
    const-string/jumbo v1, "userInteraction"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2563
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GoForward"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2564
    return-void
.end method

.method public gotoHistoryIndex(I)V
    .locals 2

    .line 2575
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2576
    const-string v1, "index"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2577
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:GotoHistoryIndex"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2578
    return-void
.end method

.method handleCompositorMessage(I)V
    .locals 2

    .line 7862
    packed-switch p1, :pswitch_data_0

    .line 7897
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unexpected message: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "GeckoSession"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 7865
    :pswitch_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->isCompositorReady()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 7866
    return-void

    .line 7871
    :cond_0
    new-instance p1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    invoke-static {p1}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThread(Ljava/lang/Runnable;)V

    .line 7872
    goto :goto_0

    .line 7889
    :pswitch_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_2

    .line 7890
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->notifyDrawCallbacks()V

    goto :goto_0

    .line 7877
    :pswitch_2
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz p1, :cond_1

    .line 7878
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/CompositorController;->onFirstPaint()V

    .line 7880
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    .line 7881
    if-eqz p1, :cond_2

    .line 7882
    invoke-interface {p1, p0}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onFirstComposite(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7901
    :cond_2
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public hasCookieBannerRuleForBrowsingContextTree()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2752
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 2753
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:HasCookieBannerRuleForBrowsingContextTree"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method isCompositorReady()Z
    .locals 1

    .line 7904
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    return v0
.end method

.method public isOpen()Z
    .locals 1

    .line 1764
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1765
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isPdfJs()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2802
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 2803
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:IsPdfJs"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method isReady()Z
    .locals 1

    .line 1769
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-virtual {v0}, Lorg/mozilla/gecko/NativeQueue;->isReady()Z

    move-result v0

    return v0
.end method

.method public load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V
    .locals 14

    .line 2374
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2379
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmReferrerSession(Lorg/mozilla/geckoview/GeckoSession$Loader;)Lorg/mozilla/geckoview/GeckoSession;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2380
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Cannot specify both a referrer session and a referrer URI."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2384
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;

    .line 2385
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession;->maybeCheckDataUriLength(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    .line 2386
    xor-int/lit8 v3, v0, 0x1

    if-nez v4, :cond_3

    if-eqz v0, :cond_2

    goto :goto_1

    .line 2387
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "data URI is too long"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2391
    :cond_3
    :goto_1
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmIsDataUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2393
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    or-int/lit8 v0, v0, 0x20

    move v6, v0

    goto :goto_2

    .line 2394
    :cond_4
    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmLoadFlags(Lorg/mozilla/geckoview/GeckoSession$Loader;)I

    move-result v0

    move v6, v0

    .line 2398
    :goto_2
    new-instance v7, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->-$$Nest$fgetmUri(Lorg/mozilla/geckoview/GeckoSession$Loader;)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;IIZZ)V

    .line 2407
    invoke-direct {p0, v7, v6}, Lorg/mozilla/geckoview/GeckoSession;->shouldLoadUri(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate$LoadRequest;I)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoSession;ZLorg/mozilla/geckoview/GeckoSession$NavigationDelegate;Lorg/mozilla/geckoview/GeckoSession$Loader;I)V

    .line 2408
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->getOrAccept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 2454
    return-void

    .line 2375
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "You need to specify at least one between `uri` and `data`."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public loadUri(Ljava/lang/String;)V
    .locals 1

    .line 2469
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$Loader;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$Loader;-><init>()V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoSession$Loader;->uri(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$Loader;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession;->load(Lorg/mozilla/geckoview/GeckoSession$Loader;)V

    .line 2470
    return-void
.end method

.method onCompositorAttached()V
    .locals 2

    .line 7831
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 7832
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPanZoomController:Lorg/mozilla/geckoview/PanZoomController;

    iget-object v1, v1, Lorg/mozilla/geckoview/PanZoomController;->mNative:Lorg/mozilla/geckoview/PanZoomController$NativeProvider;

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->attachNPZC(Lorg/mozilla/geckoview/PanZoomController$NativeProvider;)V

    .line 7834
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_0

    .line 7837
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 7840
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->sendToolbarAnimatorMessage(I)V

    .line 7841
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 7842
    return-void
.end method

.method onCompositorDetached()V
    .locals 1

    .line 7849
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_0

    .line 7850
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorDetached()V

    .line 7853
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    .line 7854
    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 7855
    return-void
.end method

.method onCompositorReady()V
    .locals 2

    .line 7912
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-nez v0, :cond_0

    .line 7913
    return-void

    .line 7916
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    .line 7918
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    if-eqz v0, :cond_1

    .line 7919
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mController:Lorg/mozilla/geckoview/CompositorController;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/CompositorController;->onCompositorReady()V

    .line 7922
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    if-eqz v0, :cond_2

    .line 7925
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V

    .line 7926
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 7929
    :cond_2
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-eqz v0, :cond_3

    .line 7930
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 7932
    :cond_3
    return-void
.end method

.method onCompositorScrollUpdate(FFFI)V
    .locals 1

    .line 7969
    mul-float v0, p1, p3

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportLeft:F

    .line 7970
    mul-float v0, p2, p3

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportTop:F

    .line 7971
    iput p3, p0, Lorg/mozilla/geckoview/GeckoSession;->mViewportZoom:F

    .line 7973
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 7974
    iput p1, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollX:F

    .line 7975
    iput p2, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->scrollY:F

    .line 7976
    iput p3, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->zoom:F

    .line 7977
    iput p4, v0, Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;->source:I

    .line 7978
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    .line 7979
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-eqz p1, :cond_0

    .line 7980
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    invoke-interface {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 7982
    :cond_0
    return-void
.end method

.method onKeyboardHeight(I)V
    .locals 1

    .line 8026
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8028
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    if-ne v0, p1, :cond_0

    .line 8029
    return-void

    .line 8032
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    .line 8034
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz p1, :cond_1

    .line 8035
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 8037
    :cond_1
    return-void
.end method

.method onSafeAreaInsetsChanged(IIII)V
    .locals 1

    .line 8018
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8020
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_0

    .line 8021
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onSafeAreaInsetsChanged(IIII)V

    .line 8023
    :cond_0
    return-void
.end method

.method onScreenOriginChanged(II)V
    .locals 1

    .line 7780
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7782
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    if-ne v0, p2, :cond_0

    .line 7783
    return-void

    .line 7786
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    .line 7787
    iput p2, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    .line 7788
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 7789
    return-void
.end method

.method onSurfaceChanged(Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;)V
    .locals 8

    .line 7738
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7740
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    .line 7741
    iget v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    .line 7742
    iget-object v0, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 7744
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v0, :cond_0

    .line 7745
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v2, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mLeft:I

    iget v3, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mTop:I

    iget v4, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mWidth:I

    iget v5, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mHeight:I

    iget-object v6, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurface:Landroid/view/Surface;

    iget-object v7, p1, Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;->mSurfaceControl:Landroid/view/SurfaceControl;

    invoke-virtual/range {v1 .. v7}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncResumeResizeCompositor(IIIILjava/lang/Object;Ljava/lang/Object;)V

    .line 7752
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 7753
    return-void

    .line 7758
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 7761
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->onWindowBoundsChanged()V

    .line 7762
    return-void
.end method

.method onSurfaceDestroyed()V
    .locals 2

    .line 7765
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 7767
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNewSurfaceProvider:Lorg/mozilla/geckoview/GeckoDisplay$NewSurfaceProvider;

    .line 7769
    iget-boolean v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz v1, :cond_0

    .line 7770
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->syncPauseCompositor()V

    .line 7771
    return-void

    .line 7776
    :cond_0
    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSurfaceInfo:Lorg/mozilla/geckoview/GeckoDisplay$SurfaceInfo;

    .line 7777
    return-void
.end method

.method onWindowBoundsChanged()V
    .locals 5

    .line 7989
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-eqz v0, :cond_0

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-ge v0, v1, :cond_0

    .line 7990
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 8002
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTop:I

    const/4 v1, 0x0

    add-int/2addr v0, v1

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    .line 8005
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    sub-int/2addr v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    .line 8007
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 8008
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLeft:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientTop:I

    iget v3, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v4, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onBoundsChanged(IIII)V

    .line 8011
    :cond_1
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-eqz v0, :cond_2

    .line 8012
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mWidth:I

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mClientHeight:I

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setSize(II)V

    .line 8014
    :cond_2
    return-void
.end method

.method public open(Lorg/mozilla/geckoview/GeckoRuntime;)V
    .locals 3

    .line 1800
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V

    .line 1801
    return-void
.end method

.method open(Lorg/mozilla/geckoview/GeckoRuntime;Ljava/lang/String;)V
    .locals 21

    .line 1804
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1806
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->isOpen()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1811
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getChromeUri()Ljava/lang/String;

    move-result-object v18

    .line 1812
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mSettings:Lorg/mozilla/geckoview/GeckoSessionSettings;

    invoke-virtual {v2}, Lorg/mozilla/geckoview/GeckoSessionSettings;->getUsePrivateMode()Z

    move-result v11

    .line 1814
    move-object/from16 v2, p2

    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 1815
    new-instance v2, Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    invoke-direct {v2, v1, v0, v3}, Lorg/mozilla/geckoview/GeckoSession$Window;-><init>(Lorg/mozilla/geckoview/GeckoRuntime;Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/gecko/NativeQueue;)V

    iput-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    .line 1816
    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mWebExtensionController:Lorg/mozilla/geckoview/WebExtension$SessionController;

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/WebExtension$SessionController;->setRuntime(Lorg/mozilla/geckoview/GeckoRuntime;)V

    .line 1817
    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->getRuntimeExperimentDelegate()Lorg/mozilla/geckoview/ExperimentDelegate;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1819
    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1821
    sget-object v2, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    invoke-static {v2}, Lorg/mozilla/gecko/GeckoThread;->isStateAtLeast(Lorg/mozilla/gecko/GeckoThread$State;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1822
    move-object v2, v3

    iget-object v3, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    iget-object v5, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 1827
    iget-object v7, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v7, :cond_0

    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_0
    move-object v7, v2

    .line 1828
    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v8

    iget-object v9, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    .line 1822
    move-object/from16 v10, v18

    invoke-static/range {v3 .. v11}, Lorg/mozilla/geckoview/GeckoSession$Window;->open(Lorg/mozilla/geckoview/GeckoSession$Window;Lorg/mozilla/gecko/NativeQueue;Lorg/mozilla/geckoview/GeckoSession$Compositor;Lorg/mozilla/gecko/EventDispatcher;Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_0

    .line 1833
    :cond_1
    move-object v2, v3

    sget-object v3, Lorg/mozilla/gecko/GeckoThread$State;->PROFILE_READY:Lorg/mozilla/gecko/GeckoThread$State;

    const-class v4, Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v5, v3

    const-class v3, Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v6, v4

    iget-object v4, v0, Lorg/mozilla/geckoview/GeckoSession;->mWindow:Lorg/mozilla/geckoview/GeckoSession$Window;

    move-object v7, v5

    const-class v5, Lorg/mozilla/gecko/NativeQueue;

    move-object v8, v6

    iget-object v6, v0, Lorg/mozilla/geckoview/GeckoSession;->mNativeQueue:Lorg/mozilla/gecko/NativeQueue;

    move-object v9, v7

    const-class v7, Lorg/mozilla/geckoview/GeckoSession$Compositor;

    move-object v10, v8

    iget-object v8, v0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    move-object v12, v9

    const-class v9, Lorg/mozilla/gecko/EventDispatcher;

    move-object v13, v10

    iget-object v10, v0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    move v14, v11

    const-class v11, Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    .line 1846
    iget-object v15, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    if-eqz v15, :cond_2

    iget-object v2, v0, Lorg/mozilla/geckoview/GeckoSession;->mAccessibility:Lorg/mozilla/geckoview/SessionAccessibility;

    iget-object v2, v2, Lorg/mozilla/geckoview/SessionAccessibility;->nativeProvider:Lorg/mozilla/geckoview/SessionAccessibility$NativeProvider;

    :cond_2
    move-object v15, v13

    const-class v13, Lorg/mozilla/gecko/util/GeckoBundle;

    .line 1848
    move/from16 v16, v14

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession;->createInitData()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v14

    move-object/from16 v17, v15

    const-class v15, Ljava/lang/String;

    iget-object v1, v0, Lorg/mozilla/geckoview/GeckoSession;->mId:Ljava/lang/String;

    move-object/from16 v19, v17

    const-class v17, Ljava/lang/String;

    .line 1853
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    move-object/from16 v20, v16

    move-object/from16 v16, v1

    move-object v1, v12

    move-object v12, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v20

    filled-new-array/range {v3 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    .line 1833
    const-string v4, "open"

    invoke-static {v1, v2, v4, v3}, Lorg/mozilla/gecko/GeckoThread;->queueNativeCallUntil(Lorg/mozilla/gecko/GeckoThread$State;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1856
    :goto_0
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lorg/mozilla/geckoview/GeckoSession;->onWindowChanged(IZ)V

    .line 1857
    return-void

    .line 1808
    :cond_3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Session is open"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public printPageContent()V
    .locals 2

    .line 8380
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getPrintDelegate()Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;

    move-result-object v0

    .line 8381
    if-eqz v0, :cond_0

    .line 8382
    invoke-interface {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;->onPrint(Lorg/mozilla/geckoview/GeckoSession;)V

    goto :goto_0

    .line 8384
    :cond_0
    const-string v0, "GeckoSession"

    const-string v1, "Print delegate required for printing."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 8386
    :goto_0
    return-void
.end method

.method public processBackPressed()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 8549
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:ProcessBackPressed"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public purgeHistory()V
    .locals 3

    .line 2626
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:PurgeHistory"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2627
    return-void
.end method

.method public qwacStatus()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 2588
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    .line 2589
    const-string v1, "GeckoView:GetQWACStatus"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda0;-><init>()V

    .line 2590
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 2588
    return-object v0
.end method

.method public releaseDisplay(Lorg/mozilla/geckoview/GeckoDisplay;)V
    .locals 1

    .line 3379
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3381
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    if-ne p1, v0, :cond_0

    .line 3385
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDisplay:Lorg/mozilla/geckoview/GeckoDisplay;

    .line 3386
    return-void

    .line 3382
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Display not attached"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method releaseOwner()V
    .locals 1

    .line 3332
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3333
    sget-object v0, Lorg/mozilla/geckoview/GeckoSession;->NO_OWNER:Ljava/lang/ref/WeakReference;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 3334
    return-void
.end method

.method public reload()V
    .locals 1

    .line 2501
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->reload(I)V

    .line 2502
    return-void
.end method

.method public reload(I)V
    .locals 2

    .line 2511
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 2512
    const-string v1, "flags"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2513
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Reload"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2514
    return-void
.end method

.method public restoreState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 2

    .line 3256
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:RestoreState"

    invoke-static {p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->-$$Nest$fgetmState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3257
    return-void
.end method

.method public saveAsPdf()Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .line 8352
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession;->saveAsPdfByBrowsingContext(Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public sendMoreWebCompatInfo(Lorg/json/JSONObject;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 3314
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 3315
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 3316
    const-string v1, "info"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3317
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SendMoreWebCompatInfo"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public setActive(Z)V
    .locals 3

    .line 2830
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2831
    const-string v1, "active"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2832
    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v2, "GeckoView:SetActive"

    invoke-virtual {v1, v2, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2834
    if-nez p1, :cond_0

    .line 2835
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->flushSessionState()V

    .line 2836
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-static {v0, v1, v2}, Lorg/mozilla/gecko/util/ThreadUtils;->postToUiThreadDelayed(Ljava/lang/Runnable;J)V

    goto :goto_0

    .line 2839
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNotifyMemoryPressure:Ljava/lang/Runnable;

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->removeUiThreadCallbacks(Ljava/lang/Runnable;)V

    .line 2841
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz v0, :cond_1

    .line 2842
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v1, p0, Lorg/mozilla/geckoview/GeckoSession;->mKeyboardHeight:I

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->onKeyboardHeightChanged(I)V

    .line 2846
    :cond_1
    :goto_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoSession;Z)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2847
    return-void
.end method

.method public setAutofillDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 1

    .line 8319
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSupport()Lorg/mozilla/geckoview/Autofill$Support;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V

    .line 8320
    return-void
.end method

.method public setCompositorScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;)V
    .locals 1

    .line 3500
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3501
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-ne v0, p1, :cond_0

    .line 3502
    return-void

    .line 3505
    :cond_0
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    .line 3509
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    if-eqz p1, :cond_1

    .line 3510
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorScrollDelegate:Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mLastScrollPositionUpdate:Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;

    invoke-interface {p1, p0, v0}, Lorg/mozilla/geckoview/GeckoSession$CompositorScrollDelegate;->onScrollChanged(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/GeckoSession$ScrollPositionUpdate;)V

    .line 3512
    :cond_1
    return-void
.end method

.method public setContentBlockingDelegate(Lorg/mozilla/geckoview/ContentBlocking$Delegate;)V
    .locals 1

    .line 3551
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentBlockingHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3552
    return-void
.end method

.method public setContentDelegate(Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;)V
    .locals 1

    .line 3411
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3412
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mContentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3413
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProcessHangHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3414
    return-void
.end method

.method setDynamicToolbarMaxHeight(I)V
    .locals 3

    .line 7792
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    if-ne v0, p1, :cond_0

    .line 7793
    return-void

    .line 7796
    :cond_0
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    if-ge v0, p1, :cond_1

    .line 7797
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The maximum height of the dynamic toolbar ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") should be smaller than GeckoView height ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/mozilla/geckoview/GeckoSession;->mHeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    const-string v1, "GeckoSession"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 7807
    :cond_1
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    .line 7809
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mAttachedCompositor:Z

    if-eqz p1, :cond_2

    .line 7810
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mDynamicToolbarMaxHeight:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setDynamicToolbarMaxHeight(I)V

    .line 7812
    :cond_2
    return-void
.end method

.method public setExperimentDelegate(Lorg/mozilla/geckoview/ExperimentDelegate;)V
    .locals 1

    .line 8536
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mExperimentHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8537
    return-void
.end method

.method setFixedBottomOffset(I)V
    .locals 1

    .line 7815
    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    if-ne v0, p1, :cond_0

    .line 7816
    return-void

    .line 7819
    :cond_0
    iput p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    .line 7821
    iget-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositorReady:Z

    if-eqz p1, :cond_1

    .line 7822
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mCompositor:Lorg/mozilla/geckoview/GeckoSession$Compositor;

    iget v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mFixedBottomOffset:I

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession$Compositor;->setFixedBottomOffset(I)V

    .line 7824
    :cond_1
    return-void
.end method

.method public setFocused(Z)V
    .locals 3

    .line 2858
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:DismissClipboardPermissionRequest"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2860
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2861
    const-string v1, "focused"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2862
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetFocused"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2863
    return-void
.end method

.method public setHistoryDelegate(Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate;)V
    .locals 1

    .line 3533
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mHistoryHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3534
    return-void
.end method

.method public setMediaDelegate(Lorg/mozilla/geckoview/GeckoSession$MediaDelegate;)V
    .locals 1

    .line 3610
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3611
    return-void
.end method

.method public setMediaSessionDelegate(Lorg/mozilla/geckoview/MediaSession$Delegate;)V
    .locals 1

    .line 3630
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mMediaSessionHandler:Lorg/mozilla/geckoview/MediaSession$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/MediaSession$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3631
    return-void
.end method

.method public setNavigationDelegate(Lorg/mozilla/geckoview/GeckoSession$NavigationDelegate;)V
    .locals 1

    .line 3456
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3457
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mNavigationHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3458
    return-void
.end method

.method setOwner(Lorg/mozilla/geckoview/GeckoSession$Owner;)V
    .locals 1

    .line 3338
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3339
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/geckoview/GeckoSession$Owner;

    .line 3340
    if-eqz v0, :cond_0

    if-eq p1, v0, :cond_0

    .line 3341
    invoke-interface {v0}, Lorg/mozilla/geckoview/GeckoSession$Owner;->onRelease()V

    .line 3343
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOwner:Ljava/lang/ref/WeakReference;

    .line 3344
    return-void
.end method

.method public setPermissionDelegate(Lorg/mozilla/geckoview/GeckoSession$PermissionDelegate;)V
    .locals 1

    .line 1402
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1403
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPermissionHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1404
    return-void
.end method

.method setPointerIcon(ILandroid/graphics/Bitmap;FF)V
    .locals 0

    .line 8041
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8044
    if-eqz p2, :cond_0

    .line 8046
    :try_start_0
    invoke-static {p2, p3, p4}, Landroid/view/PointerIcon;->create(Landroid/graphics/Bitmap;FF)Landroid/view/PointerIcon;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 8050
    goto :goto_0

    .line 8047
    :catch_0
    move-exception p1

    .line 8049
    return-void

    .line 8052
    :cond_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 8053
    invoke-static {p2, p1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    move-result-object p1

    .line 8056
    :goto_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getContentDelegate()Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;

    move-result-object p2

    .line 8057
    if-eqz p2, :cond_1

    .line 8058
    invoke-interface {p2, p0, p1}, Lorg/mozilla/geckoview/GeckoSession$ContentDelegate;->onPointerIconChange(Lorg/mozilla/geckoview/GeckoSession;Landroid/view/PointerIcon;)V

    .line 8060
    :cond_1
    return-void
.end method

.method public setPrintDelegate(Lorg/mozilla/geckoview/GeckoSession$PrintDelegate;)V
    .locals 1

    .line 8497
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mPrintHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 8498
    return-void
.end method

.method public setPriorityHint(I)V
    .locals 2

    .line 2876
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 2877
    const-string v1, "priorityHint"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    .line 2878
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:SetPriorityHint"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2879
    return-void
.end method

.method public setProgressDelegate(Lorg/mozilla/geckoview/GeckoSession$ProgressDelegate;)V
    .locals 1

    .line 3434
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3435
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mProgressHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3436
    return-void
.end method

.method public setPromptDelegate(Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;)V
    .locals 0

    .line 3571
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mPromptDelegate:Lorg/mozilla/geckoview/GeckoSession$PromptDelegate;

    .line 3572
    return-void
.end method

.method public setScrollDelegate(Lorg/mozilla/geckoview/GeckoSession$ScrollDelegate;)V
    .locals 1

    .line 3478
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3479
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mScrollHandler:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3480
    return-void
.end method

.method public setSelectionActionDelegate(Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;)V
    .locals 2

    .line 3591
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3593
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3597
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getSelectionActionDelegate()Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;

    move-result-object v0

    .line 3598
    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Lorg/mozilla/geckoview/GeckoSession$SelectionActionDelegate;->onHideAction(Lorg/mozilla/geckoview/GeckoSession;I)V

    .line 3600
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mSelectionActionDelegate:Lorg/mozilla/geckoview/GeckoSessionHandler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/GeckoSessionHandler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3601
    return-void
.end method

.method protected setShouldPinOnScreen(Z)V
    .locals 0

    .line 3712
    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    .line 3713
    return-void
.end method

.method public setTranslationsSessionDelegate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;)V
    .locals 1

    .line 3662
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mTranslationsHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    invoke-virtual {v0, p1, p0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;->setDelegate(Ljava/lang/Object;Lorg/mozilla/geckoview/GeckoSession;)V

    .line 3663
    return-void
.end method

.method shouldPinOnScreen()Z
    .locals 1

    .line 3716
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 3717
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mShouldPinOnScreen:Z

    return v0
.end method

.method startDragAndDrop(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8063
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8065
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    .line 8066
    if-nez v0, :cond_0

    .line 8067
    return-void

    .line 8070
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->startDragAndDrop(Landroid/view/View;Landroid/graphics/Bitmap;)V

    .line 8071
    return-void
.end method

.method public stop()V
    .locals 3

    .line 2519
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mEventDispatcher:Lorg/mozilla/gecko/EventDispatcher;

    const-string v1, "GeckoView:Stop"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/EventDispatcher;->dispatch(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 2520
    return-void
.end method

.method updateDragImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 8074
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 8076
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession;->getTextInput()Lorg/mozilla/geckoview/SessionTextInput;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/SessionTextInput;->getView()Landroid/view/View;

    move-result-object v0

    .line 8077
    if-nez v0, :cond_0

    .line 8078
    return-void

    .line 8081
    :cond_0
    invoke-static {v0, p1}, Lorg/mozilla/gecko/GeckoDragAndDrop;->updateDragImage(Landroid/view/View;Landroid/graphics/Bitmap;)V

    .line 8082
    return-void
.end method

.method updateOverscrollOffset(FF)V
    .locals 2

    .line 7953
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 7954
    return-void

    .line 7957
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 7958
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setDistance(FI)V

    .line 7959
    return-void
.end method

.method updateOverscrollVelocity(FF)V
    .locals 3

    .line 7939
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    if-nez v0, :cond_0

    .line 7940
    return-void

    .line 7944
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 7945
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoSession;->mOverscroll:Lorg/mozilla/geckoview/OverscrollEdgeEffect;

    mul-float/2addr p2, v1

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/OverscrollEdgeEffect;->setVelocity(FI)V

    .line 7946
    return-void
.end method
