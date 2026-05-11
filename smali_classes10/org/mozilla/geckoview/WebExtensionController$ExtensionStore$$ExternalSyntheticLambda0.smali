.class public final synthetic Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoResult$OnValueMapper;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;"
    method = "lambda$get$0"
    proto = "(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    return-void
.end method


# virtual methods
.method public final onValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore$$ExternalSyntheticLambda0;->f$0:Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;

    check-cast p1, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;->$r8$lambda$STCiGn6ZeYEja2T9fBBBOXuTIUU(Lorg/mozilla/geckoview/WebExtensionController$ExtensionStore;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/WebExtension;

    move-result-object p1

    return-object p1
.end method
