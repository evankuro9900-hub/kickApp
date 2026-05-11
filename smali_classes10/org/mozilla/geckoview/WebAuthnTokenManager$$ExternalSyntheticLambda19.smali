.class public final synthetic Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lorg/mozilla/geckoview/WebAuthnTokenManager;"
    method = "lambda$webAuthnMakeCredential$9"
    proto = "(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V"
.end annotation

.annotation build Lcom/android/tools/r8/annotations/SynthesizedClassV2;
    apiLevel = -0x2
    kind = 0x13
    versionHash = "4b55be2c9864cfa0f3e2262a2208567ab6bc862a59e7853c580a1f24fbae9ba1"
.end annotation


# instance fields
.field public final synthetic f$0:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$1:[B

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lorg/mozilla/geckoview/GeckoResult;

.field public final synthetic f$4:[B

.field public final synthetic f$5:[B

.field public final synthetic f$6:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

.field public final synthetic f$7:Lorg/mozilla/gecko/util/GeckoBundle;

.field public final synthetic f$8:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method public synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$1:[B

    iput-object p3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$3:Lorg/mozilla/geckoview/GeckoResult;

    iput-object p5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$4:[B

    iput-object p6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$5:[B

    iput-object p7, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$6:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iput-object p8, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$7:Lorg/mozilla/gecko/util/GeckoBundle;

    iput-object p9, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$8:Lorg/mozilla/gecko/util/GeckoBundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$0:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v1, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$1:[B

    iget-object v2, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$3:Lorg/mozilla/geckoview/GeckoResult;

    iget-object v4, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$4:[B

    iget-object v5, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$5:[B

    iget-object v6, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$6:[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    iget-object v7, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$7:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object v8, p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;->f$8:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-static/range {v0 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->lambda$webAuthnMakeCredential$9(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method
