.class public Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;
.super Ljava/lang/Object;
.source "TranslationsController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/TranslationsController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionTranslation"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationState;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$DetectedLanguages;,
        Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Delegate;
    }
.end annotation


# static fields
.field private static final GET_NEVER_TRANSLATE_SITE:Ljava/lang/String; = "GeckoView:Translations:GetNeverTranslateSite"

.field private static final ON_OFFER_EVENT:Ljava/lang/String; = "GeckoView:Translations:Offer"

.field private static final ON_STATE_CHANGE_EVENT:Ljava/lang/String; = "GeckoView:Translations:StateChange"

.field private static final RESTORE_PAGE_EVENT:Ljava/lang/String; = "GeckoView:Translations:RestorePage"

.field private static final SET_NEVER_TRANSLATE_SITE:Ljava/lang/String; = "GeckoView:Translations:SetNeverTranslateSite"

.field private static final TRANSLATE_EVENT:Ljava/lang/String; = "GeckoView:Translations:Translate"


# instance fields
.field private final mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

.field private final mSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public static synthetic $r8$lambda$2CWSldu0bR7aJptHwNdgefjAb9E(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->lambda$translate$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 724
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 725
    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 726
    new-instance p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;-><init>(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/TranslationsController-IA;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    .line 727
    return-void
.end method

.method private baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 821
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 823
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 824
    const-string/jumbo v1, "sourceLanguage"

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 825
    const-string/jumbo p1, "targetLanguage"

    invoke-virtual {v0, p1, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 826
    iget-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 827
    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    .line 828
    const-string p2, "GeckoView:Translations:Translate"

    invoke-virtual {p1, p2, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda2;-><init>()V

    new-instance v0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda3;-><init>()V

    .line 829
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    .line 826
    return-object p1
.end method

.method static synthetic lambda$baseTranslate$1(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 830
    return-object p0
.end method

.method static synthetic lambda$baseTranslate$2(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 832
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x3

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method static synthetic lambda$restoreOriginalPage$3(Ljava/lang/Void;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 850
    return-object p0
.end method

.method static synthetic lambda$restoreOriginalPage$4(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 852
    new-instance p0, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/4 v0, -0x4

    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    return-object p0
.end method

.method private synthetic lambda$translate$0(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 775
    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p4, v0, v2

    if-lez p4, :cond_0

    .line 776
    new-instance p2, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;

    const/16 p3, -0xb

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/TranslationsController$TranslationsException;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_0

    .line 781
    :cond_0
    invoke-direct {p0, p2, p3}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p2

    invoke-virtual {p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->completeFrom(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 783
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getHandler()Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;
    .locals 1

    .line 736
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mHandler:Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$Handler;

    return-object v0
.end method

.method public getNeverTranslateSiteSetting()Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 862
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnHandlerThread()V

    .line 866
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const-string v1, "GeckoView:Translations:GetNeverTranslateSite"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryBoolean(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    return-object v0
.end method

.method public restoreOriginalPage()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 842
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 846
    iget-object v0, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 847
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    .line 848
    const-string v1, "GeckoView:Translations:RestorePage"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda0;-><init>()V

    new-instance v2, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda1;-><init>()V

    .line 849
    invoke-virtual {v0, v1, v2}, Lorg/mozilla/geckoview/GeckoResult;->map(Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;Lorg/mozilla/geckoview/GeckoResult$OnExceptionMapper;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    .line 846
    return-object v0
.end method

.method public setNeverTranslateSiteSetting(Ljava/lang/Boolean;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Boolean;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 880
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->warnOnHandlerThread()V

    .line 884
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 885
    const-string v1, "neverTranslate"

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, v1, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 886
    iget-object p1, p0, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p1}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object p1

    const-string v1, "GeckoView:Translations:SetNeverTranslateSite"

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/EventDispatcher;->queryVoid(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public translate(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 769
    if-eqz p3, :cond_0

    iget-boolean p3, p3, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;->downloadModel:Z

    if-nez p3, :cond_0

    .line 770
    new-instance p3, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p3}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 771
    invoke-static {p1, p2}, Lorg/mozilla/geckoview/TranslationsController$RuntimeTranslation;->checkPairDownloadSize(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p3, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/String;Ljava/lang/String;)V

    .line 772
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->then(Lorg/mozilla/geckoview/GeckoResult$OnValueListener;)Lorg/mozilla/geckoview/GeckoResult;

    .line 785
    return-object p3

    .line 788
    :cond_0
    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->baseTranslate(Ljava/lang/String;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method

.method public translate(Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;",
            "Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 805
    iget-object v0, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->fromLanguage:Ljava/lang/String;

    iget-object p1, p1, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationPair;->toLanguage:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lorg/mozilla/geckoview/TranslationsController$SessionTranslation;->translate(Ljava/lang/String;Ljava/lang/String;Lorg/mozilla/geckoview/TranslationsController$SessionTranslation$TranslationOptions;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    return-object p1
.end method
