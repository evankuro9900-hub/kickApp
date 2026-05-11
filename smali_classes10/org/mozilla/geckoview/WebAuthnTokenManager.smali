.class Lorg/mozilla/geckoview/WebAuthnTokenManager;
.super Ljava/lang/Object;
.source "WebAuthnTokenManager.java"


# static fields
.field private static final DEBUG:Z = false

.field private static final LOGTAG:Ljava/lang/String; = "WebAuthnTokenManager"

.field private static final SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 57
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    const/4 v1, 0x0

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES256:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES384:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ES512:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ED256:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;->ED512:Lcom/google/android/gms/fido/fido2/api/common/EC2Algorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS256:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS384:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->PS512:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS256:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS384:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;->RS512:Lcom/google/android/gms/fido/fido2/api/common/RSAAlgorithm;

    aput-object v2, v0, v1

    sput-object v0, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .line 418
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 420
    const-string v0, "isWebAuthn"

    invoke-virtual {p2, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 422
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "NOT_SUPPORTED_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 425
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 427
    nop

    .line 428
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;

    move-result-object p0

    .line 430
    const-string p1, "origin"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 431
    new-instance p2, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    invoke-direct {p2}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;-><init>()V

    .line 433
    invoke-virtual {p2, p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->setPublicKeyCredentialRequestOptions(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 434
    invoke-virtual {p0, p1}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->setOrigin(Landroid/net/Uri;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 435
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions;

    move-result-object p0

    .line 442
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object p1

    .line 444
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getSignPendingIntent(Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialRequestOptions;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 452
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda18;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda18;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 509
    nop

    .line 510
    return-object v0

    .line 502
    :catch_0
    move-exception p0

    .line 507
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t make credential"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 508
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static getRequestOptionsForGetAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;
    .locals 7

    .line 387
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 389
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 390
    new-instance v4, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;

    sget-object v5, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 392
    invoke-virtual {v5}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    iget-byte v3, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    .line 394
    invoke-static {v3}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getTransportsForByte(B)Ljava/util/List;

    move-result-object v3

    invoke-direct {v4, v5, v6, v3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;-><init>(Ljava/lang/String;[BLjava/util/List;)V

    .line 390
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 389
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 397
    :cond_0
    new-instance p1, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    invoke-direct {p1}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;-><init>()V

    .line 398
    const-string v1, "fidoAppId"

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 399
    new-instance v2, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;

    invoke-virtual {p3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {v2, p3}, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->setFido2Extension(Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    .line 401
    :cond_1
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;

    move-result-object p1

    .line 403
    new-instance p3, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    invoke-direct {p3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;-><init>()V

    .line 404
    invoke-virtual {p3, p0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setChallenge([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 405
    invoke-virtual {p0, v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setAllowList(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 406
    const-string/jumbo p3, "timeout"

    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setTimeoutSeconds(Ljava/lang/Double;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 407
    const-string p3, "rpId"

    invoke-virtual {p2, p3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setRpId(Ljava/lang/String;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 408
    invoke-virtual {p0, p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->setAuthenticationExtensions(Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;

    move-result-object p0

    .line 409
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRequestOptions;

    move-result-object p0

    .line 403
    return-object p0
.end method

.method private static getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;
    .locals 16

    .line 78
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    new-instance v4, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    invoke-direct {v4}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;-><init>()V

    .line 81
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 85
    sget-object v6, Lorg/mozilla/geckoview/WebAuthnTokenManager;->SUPPORTED_ALGORITHMS:[Lcom/google/android/gms/fido/fido2/api/common/Algorithm;

    array-length v7, v6

    const/4 v8, 0x0

    .line 124
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 85
    move v10, v8

    :goto_0
    if-ge v10, v7, :cond_0

    aget-object v11, v6, v10

    .line 86
    new-instance v12, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialParameters;

    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 88
    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v11}, Lcom/google/android/gms/fido/fido2/api/common/Algorithm;->getAlgoValue()I

    move-result v11

    invoke-direct {v12, v13, v11}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialParameters;-><init>(Ljava/lang/String;I)V

    .line 86
    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 91
    :cond_0
    const-string/jumbo v6, "user"

    invoke-virtual {v0, v6}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v6

    .line 92
    new-instance v7, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;

    .line 95
    const-string v10, "name"

    const-string v11, ""

    invoke-virtual {v6, v10, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 97
    const-string v13, "displayName"

    invoke-virtual {v6, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v13, p1

    invoke-direct {v7, v13, v12, v11, v6}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;-><init>([BLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->NONE:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 100
    const-string v12, "attestation"

    const-string v13, "NONE"

    invoke-virtual {v0, v12, v13}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 101
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->DIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->name()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 102
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->DIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    goto :goto_1

    .line 103
    :cond_1
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->INDIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 104
    invoke-virtual {v13}, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->name()Ljava/lang/String;

    move-result-object v13

    .line 103
    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 105
    sget-object v6, Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;->INDIRECT:Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;

    .line 108
    :cond_2
    :goto_1
    new-instance v12, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    invoke-direct {v12}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;-><init>()V

    .line 110
    nop

    .line 111
    const-string v13, "authenticatorAttachment"

    invoke-virtual {v2, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 112
    const-string v14, "platform"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 113
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/Attachment;->PLATFORM:Lcom/google/android/gms/fido/fido2/api/common/Attachment;

    invoke-virtual {v12, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setAttachment(Lcom/google/android/gms/fido/fido2/api/common/Attachment;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_2

    .line 114
    :cond_3
    const-string v14, "cross-platform"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 115
    sget-object v13, Lcom/google/android/gms/fido/fido2/api/common/Attachment;->CROSS_PLATFORM:Lcom/google/android/gms/fido/fido2/api/common/Attachment;

    invoke-virtual {v12, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setAttachment(Lcom/google/android/gms/fido/fido2/api/common/Attachment;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    .line 117
    :cond_4
    :goto_2
    const-string v13, "residentKey"

    invoke-virtual {v2, v13, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 118
    const-string v13, "required"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 119
    nop

    .line 120
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v12, v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_REQUIRED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 121
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_3

    .line 122
    :cond_5
    const-string v13, "preferred"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_6

    .line 123
    nop

    .line 124
    invoke-virtual {v12, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_PREFERRED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 125
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    goto :goto_3

    .line 126
    :cond_6
    const-string v13, "discouraged"

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 127
    nop

    .line 128
    invoke-virtual {v12, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setRequireResidentKey(Ljava/lang/Boolean;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    move-result-object v2

    sget-object v9, Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;->RESIDENT_KEY_DISCOURAGED:Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;

    .line 129
    invoke-virtual {v2, v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->setResidentKeyRequirement(Lcom/google/android/gms/fido/fido2/api/common/ResidentKeyRequirement;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;

    .line 131
    :cond_7
    :goto_3
    invoke-virtual {v12}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria;

    move-result-object v2

    .line 133
    new-instance v9, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    invoke-direct {v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;-><init>()V

    .line 134
    const-string v12, "fidoAppId"

    invoke-virtual {v3, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_8

    .line 135
    new-instance v13, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;

    invoke-virtual {v3, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v13, v3}, Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v13}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->setFido2Extension(Lcom/google/android/gms/fido/fido2/api/common/FidoAppIdExtension;)Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;

    .line 137
    :cond_8
    invoke-virtual {v9}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;

    move-result-object v3

    .line 141
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 143
    array-length v12, v1

    :goto_4
    if-ge v8, v12, :cond_9

    aget-object v13, v1, v8

    .line 144
    new-instance v14, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;

    sget-object v15, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->PUBLIC_KEY:Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;

    .line 146
    invoke-virtual {v15}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialType;->toString()Ljava/lang/String;

    move-result-object v15

    iget-object v1, v13, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    iget-byte v13, v13, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->transports:B

    .line 148
    invoke-static {v13}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getTransportsForByte(B)Ljava/util/List;

    move-result-object v13

    invoke-direct {v14, v15, v1, v13}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialDescriptor;-><init>(Ljava/lang/String;[BLjava/util/List;)V

    .line 144
    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p3

    goto :goto_4

    .line 151
    :cond_9
    const-string v1, "rp"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 152
    new-instance v8, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;

    .line 154
    const-string v12, "id"

    invoke-virtual {v1, v12}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 155
    invoke-virtual {v1, v10, v11}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v12, v1, v11}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    nop

    .line 159
    invoke-virtual {v4, v7}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setUser(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialUserEntity;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 160
    invoke-virtual {v1, v6}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAttestationConveyancePreference(Lcom/google/android/gms/fido/fido2/api/common/AttestationConveyancePreference;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 161
    invoke-virtual {v1, v2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAuthenticatorSelection(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorSelectionCriteria;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 162
    invoke-virtual {v1, v3}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setAuthenticationExtensions(Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensions;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 163
    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setChallenge([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 164
    invoke-virtual {v1, v8}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setRp(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialRpEntity;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 165
    invoke-virtual {v1, v5}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setParameters(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v1

    .line 166
    const-string/jumbo v2, "timeout"

    invoke-virtual {v0, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    long-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setTimeoutSeconds(Ljava/lang/Double;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v0

    .line 167
    invoke-virtual {v0, v9}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->setExcludeList(Ljava/util/List;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;

    move-result-object v0

    .line 158
    return-object v0
.end method

.method private static hasCredentialInGMS(Ljava/lang/String;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 626
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-ge v0, v1, :cond_0

    .line 628
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 635
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 638
    :try_start_0
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object v1

    .line 639
    invoke-virtual {v1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getCredentialList(Ljava/lang/String;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 640
    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda22;

    invoke-direct {v1, p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda22;-><init>([Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 658
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda23;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda23;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 662
    nop

    .line 663
    return-object v0

    .line 659
    :catch_0
    move-exception p0

    .line 661
    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromValue(Ljava/lang/Object;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$getAssertion$10(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 4

    .line 458
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "UNKNOWN_ERR"

    const-string v3, "WebAuthnTokenManager"

    if-nez v1, :cond_0

    .line 459
    const-string p1, "Failed to get credential data in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 461
    return-void

    .line 464
    :cond_0
    nop

    .line 465
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    .line 466
    nop

    .line 467
    invoke-static {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->deserializeFromBytes([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;

    move-result-object p1

    .line 468
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getResponse()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;

    move-result-object v0

    .line 470
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    move-result-object v1

    .line 471
    if-eqz v1, :cond_1

    .line 472
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 473
    return-void

    .line 476
    :cond_1
    instance-of v1, v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;

    if-nez v1, :cond_2

    .line 477
    const-string p1, "Failed to get assertion response in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 479
    return-void

    .line 482
    :cond_2
    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;

    .line 484
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;-><init>()V

    .line 486
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getClientDataJSON()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 487
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getRawId()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 488
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getAuthenticatorData()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthData([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 489
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getSignature()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setSignature([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v1

    .line 490
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAssertionResponse;->getUserHandle()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setUserHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object v0

    .line 492
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getAuthenticatorAttachment()Ljava/lang/String;

    move-result-object p1

    .line 491
    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;

    move-result-object p1

    .line 493
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;

    move-result-object p1

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GetAssertionResponse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 496
    return-void
.end method

.method static synthetic lambda$getAssertion$11(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 498
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to get FIDO intent"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 499
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "UNKNOWN_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 500
    return-void
.end method

.method static synthetic lambda$getAssertion$12(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 2

    .line 454
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 455
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda5;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda6;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 456
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 501
    return-void
.end method

.method static synthetic lambda$hasCredentialInGMS$27([Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/geckoview/GeckoResult;Ljava/util/List;)V
    .locals 5

    .line 642
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;

    .line 643
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;->getIsDiscoverable()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 645
    goto :goto_0

    .line 648
    :cond_0
    array-length v2, p0

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v3, p0, v1

    .line 649
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/FidoCredentialDetails;->getCredentialId()[B

    move-result-object v4

    iget-object v3, v3, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->id:[B

    invoke-static {v4, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 651
    const/4 p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 652
    return-void

    .line 648
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 655
    :cond_2
    goto :goto_0

    .line 656
    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 657
    return-void
.end method

.method static synthetic lambda$hasCredentialInGMS$28(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 0

    .line 658
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$makeCredential$0(Lorg/mozilla/geckoview/GeckoResult;Landroid/content/Intent;)V
    .locals 4

    .line 230
    const-string v0, "FIDO2_CREDENTIAL_EXTRA"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "UNKNOWN_ERR"

    const-string v3, "WebAuthnTokenManager"

    if-nez v1, :cond_0

    .line 231
    const-string p1, "Failed to get credential data in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 233
    return-void

    .line 235
    :cond_0
    nop

    .line 236
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    move-result-object p1

    .line 237
    nop

    .line 238
    invoke-static {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->deserializeFromBytes([B)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;

    move-result-object p1

    .line 240
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getResponse()Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;

    move-result-object v0

    .line 241
    invoke-static {v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    move-result-object v1

    .line 242
    if-eqz v1, :cond_1

    .line 243
    invoke-virtual {p0, v1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 244
    return-void

    .line 247
    :cond_1
    instance-of v1, v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;

    if-nez v1, :cond_2

    .line 248
    const-string p1, "Failed to get attestation response in FIDO intent"

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 250
    return-void

    .line 253
    :cond_2
    new-instance v1, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    invoke-direct {v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;-><init>()V

    .line 257
    nop

    .line 258
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getClientExtensionResults()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensionsClientOutputs;

    move-result-object v2

    .line 259
    if-eqz v2, :cond_3

    .line 260
    nop

    .line 261
    invoke-virtual {v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensionsClientOutputs;->getCredProps()Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensionsCredPropsOutputs;

    move-result-object v2

    .line 262
    if-eqz v2, :cond_3

    .line 263
    invoke-virtual {v2}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticationExtensionsCredPropsOutputs;->getIsDiscoverableCredential()Z

    move-result v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setCredProps(Z)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    .line 267
    :cond_3
    check-cast v0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;

    .line 269
    nop

    .line 271
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getRawId()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setKeyHandle([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object v1

    .line 273
    invoke-virtual {p1}, Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredential;->getAuthenticatorAttachment()Ljava/lang/String;

    move-result-object p1

    .line 272
    invoke-virtual {v1, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAuthenticatorAttachment(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 274
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getClientDataJSON()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setClientDataJson([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 275
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getAttestationObject()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setAttestationObject([B)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 276
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorAttestationResponse;->getTransports()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->setTransports([Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;

    move-result-object p1

    .line 277
    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse$Builder;->build()Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p1

    .line 279
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MakeCredentialResponse: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 281
    return-void
.end method

.method static synthetic lambda$makeCredential$1(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 2

    .line 283
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to launch activity: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 284
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "ABORT_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 285
    return-void
.end method

.method static synthetic lambda$makeCredential$2(Lorg/mozilla/geckoview/GeckoResult;Landroid/app/PendingIntent;)V
    .locals 2

    .line 226
    invoke-static {}, Lorg/mozilla/geckoview/GeckoRuntime;->getInstance()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 227
    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoRuntime;->startActivityForResult(Landroid/app/PendingIntent;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda13;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda14;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 228
    invoke-virtual {p1, v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 286
    return-void
.end method

.method static synthetic lambda$makeCredential$3(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 290
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "Failed to get FIDO intent"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 291
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v0, "ABORT_ERR"

    invoke-direct {p1, v0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 292
    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$13(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 559
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$14(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 560
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$15(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 575
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$16(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 576
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$17(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;)V
    .locals 0

    .line 586
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$18(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 587
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$19(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    .line 572
    if-eqz p0, :cond_0

    .line 573
    invoke-static {p0}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->getAssertion(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda9;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda9;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda10;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda10;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 574
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 577
    return-void

    .line 580
    :cond_0
    invoke-static {p2, p3, p4, p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda11;

    invoke-direct {p2, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda11;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda12;

    invoke-direct {p3, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda12;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 585
    invoke-virtual {p0, p2, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 588
    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$20(Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;)V
    .locals 7

    .line 570
    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda27;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v1, p5

    invoke-direct/range {v0 .. v6}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda27;-><init>(Landroid/credentials/PrepareGetCredentialResponse$PendingGetCredentialHandle;Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 589
    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$21(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 590
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$22(Ljava/lang/Boolean;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 0

    .line 555
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 557
    invoke-static {p1, p2, p3, p4}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getAssertion([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda1;

    invoke-direct {p1, p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda1;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda2;

    invoke-direct {p2, p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda2;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 558
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 561
    return-void

    .line 564
    :cond_0
    nop

    .line 565
    const-string p0, "origin"

    invoke-virtual {p3, p0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 564
    invoke-static {p0, p6, p7}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->prepareGetAssertion(Ljava/lang/String;[BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    move-object p6, p4

    move-object p4, p2

    move-object p2, p5

    move-object p5, p3

    move-object p3, p1

    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;

    invoke-direct/range {p1 .. p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda3;-><init>(Lorg/mozilla/geckoview/GeckoResult;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    new-instance p3, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda4;

    invoke-direct {p3, p2}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda4;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 568
    invoke-virtual {p0, p1, p3}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 591
    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$23([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;Ljava/lang/Boolean;)V
    .locals 9

    .line 553
    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda28;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    move-object/from16 v1, p7

    invoke-direct/range {v0 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda28;-><init>(Ljava/lang/Boolean;[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 593
    return-void
.end method

.method static synthetic lambda$webAuthnGetAssertion$24(Lorg/mozilla/gecko/util/GeckoBundle;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V
    .locals 9

    .line 550
    const-string v0, "rpId"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->hasCredentialInGMS(Ljava/lang/String;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object v0

    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda0;

    move-object v4, p0

    move-object v3, p1

    move-object v2, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda0;-><init>([B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    .line 551
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 594
    return-void
.end method

.method static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$25(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Boolean;)V
    .locals 0

    .line 614
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 615
    return-void
.end method

.method static synthetic lambda$webAuthnIsUserVerifyingPlatformAuthenticatorAvailable$26(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Exception;)V
    .locals 2

    .line 618
    const-string v0, "WebAuthnTokenManager"

    const-string v1, "isUserVerifyingPlatformAuthenticatorAvailable is failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 619
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    .line 620
    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$4(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 344
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$5(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;)V
    .locals 0

    .line 361
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$6(Lorg/mozilla/geckoview/GeckoResult;Ljava/lang/Throwable;)V
    .locals 0

    .line 362
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$7(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0

    .line 353
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda15;

    invoke-direct {p1, p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda15;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda16;

    invoke-direct {p2, p6}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda16;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    .line 360
    invoke-virtual {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 363
    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$8(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/lang/Throwable;)V
    .locals 2

    .line 346
    invoke-virtual {p7}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NOT_SUPPORTED_ERR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 347
    invoke-virtual {p0, p7}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 348
    return-void

    .line 350
    :cond_0
    move-object p7, p0

    new-instance p0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda24;

    invoke-direct/range {p0 .. p7}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda24;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-static {p0}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 364
    return-void
.end method

.method static synthetic lambda$webAuthnMakeCredential$9(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 8

    .line 341
    nop

    .line 342
    const-string v0, "origin"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-static {v0, p1, p2}, Lorg/mozilla/gecko/WebAuthnCredentialManager;->makeCredential(Ljava/lang/String;[BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p1

    new-instance p2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda20;

    invoke-direct {p2, p3}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda20;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    new-instance v0, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda21;

    move-object v2, p0

    move-object v1, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    move-object v6, p7

    move-object/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda21;-><init>(Lorg/mozilla/geckoview/GeckoResult;Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 343
    invoke-virtual {p1, p2, v0}, Lorg/mozilla/geckoview/GeckoResult;->accept(Lorg/mozilla/geckoview/GeckoResult$Consumer;Lorg/mozilla/geckoview/GeckoResult$Consumer;)Lorg/mozilla/geckoview/GeckoResult;

    .line 365
    return-void
.end method

.method private static makeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[B[B[",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .line 179
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 181
    const-string v0, "isWebAuthn"

    invoke-virtual {p0, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 183
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "NOT_SUPPORTED_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0

    .line 186
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 188
    nop

    .line 189
    :try_start_0
    invoke-static/range {p0 .. p5}, Lorg/mozilla/geckoview/WebAuthnTokenManager;->getRequestOptionsForMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;

    move-result-object p1

    .line 192
    const-string p2, "origin"

    invoke-virtual {p0, p2}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 194
    new-instance p2, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    invoke-direct {p2}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;-><init>()V

    .line 196
    invoke-virtual {p2, p1}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->setPublicKeyCredentialCreationOptions(Lcom/google/android/gms/fido/fido2/api/common/PublicKeyCredentialCreationOptions;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    move-result-object p1

    .line 197
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->setOrigin(Landroid/net/Uri;)Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;

    move-result-object p0

    .line 198
    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions$Builder;->build()Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;

    move-result-object p0

    .line 208
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object p1

    .line 210
    invoke-virtual {p1, p0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->getRegisterPendingIntent(Lcom/google/android/gms/fido/fido2/api/common/BrowserPublicKeyCredentialCreationOptions;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    .line 224
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda25;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda25;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 288
    new-instance p1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda26;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 300
    nop

    .line 301
    return-object v0

    .line 293
    :catch_0
    move-exception v0

    move-object p0, v0

    .line 298
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t make credential"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 299
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static parseErrorResponse(Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorResponse;)Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;
    .locals 3

    .line 370
    instance-of v0, p0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;

    if-nez v0, :cond_0

    .line 371
    const/4 p0, 0x0

    return-object p0

    .line 374
    :cond_0
    check-cast p0, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "errorCode.name: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorCode()Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WebAuthnTokenManager"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "errorMessage: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/AuthenticatorErrorResponse;->getErrorCode()Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/gms/fido/fido2/api/common/ErrorCode;->name()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static webAuthnGetAssertion(Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$GetAssertionResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 524
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v4, v0, [B

    .line 525
    invoke-virtual {p5}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v7, v0, [B

    .line 527
    :try_start_0
    invoke-virtual {p0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 528
    invoke-virtual {p5, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 529
    invoke-static {p1, p2}, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->CombineBuffers([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 533
    nop

    .line 535
    array-length p1, p1

    new-array v3, p1, [Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    .line 537
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 546
    new-instance v6, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v6}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 548
    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;

    move-object v2, p3

    move-object v5, p4

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda17;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;[BLorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoResult;[BLjava/lang/String;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 595
    return-object v6

    .line 530
    :catch_0
    move-exception v0

    move-object p0, v0

    .line 531
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t extract nio byte arrays!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 532
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method

.method private static webAuthnIsUserVerifyingPlatformAuthenticatorAvailable()Lorg/mozilla/geckoview/GeckoResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 603
    invoke-static {}, Lorg/mozilla/gecko/GeckoAppShell;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/gms/fido/Fido;->getFido2PrivilegedApiClient(Landroid/content/Context;)Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;

    move-result-object v0

    .line 604
    invoke-virtual {v0}, Lcom/google/android/gms/fido/fido2/Fido2PrivilegedApiClient;->isUserVerifyingPlatformAuthenticatorAvailable()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    .line 611
    new-instance v1, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v1}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 612
    new-instance v2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda7;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    .line 616
    new-instance v2, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda8;

    invoke-direct {v2, v1}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda8;-><init>(Lorg/mozilla/geckoview/GeckoResult;)V

    invoke-virtual {v0, v2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;

    .line 621
    return-object v1
.end method

.method private static webAuthnMakeCredential(Lorg/mozilla/gecko/util/GeckoBundle;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;[Ljava/lang/Object;Ljava/nio/ByteBuffer;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;[ILjava/nio/ByteBuffer;Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/nio/ByteBuffer;",
            "[",
            "Ljava/lang/Object;",
            "Ljava/nio/ByteBuffer;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "Lorg/mozilla/gecko/util/GeckoBundle;",
            "[I",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")",
            "Lorg/mozilla/geckoview/GeckoResult<",
            "Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;",
            ">;"
        }
    .end annotation

    .annotation runtime Lorg/mozilla/gecko/annotation/WrapForJNI;
        calledFrom = "gecko"
    .end annotation

    .line 318
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v7, v0, [B

    .line 319
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v6, v0, [B

    .line 320
    invoke-virtual/range {p8 .. p8}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v3, v0, [B

    .line 322
    :try_start_0
    invoke-virtual {p2, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 323
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 324
    move-object/from16 p1, p8

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 326
    nop

    .line 327
    invoke-static/range {p3 .. p4}, Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;->CombineBuffers([Ljava/lang/Object;Ljava/nio/ByteBuffer;)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 331
    nop

    .line 333
    array-length p2, p3

    new-array v8, p2, [Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;

    .line 335
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 337
    new-instance v5, Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {v5}, Lorg/mozilla/geckoview/GeckoResult;-><init>()V

    .line 339
    new-instance v1, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;

    move-object v2, p0

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v4, p9

    invoke-direct/range {v1 .. v10}, Lorg/mozilla/geckoview/WebAuthnTokenManager$$ExternalSyntheticLambda19;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;[BLjava/lang/String;Lorg/mozilla/geckoview/GeckoResult;[B[B[Lorg/mozilla/gecko/util/WebAuthnUtils$WebAuthnPublicCredential;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/GeckoBundle;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 366
    return-object v5

    .line 328
    :catch_0
    move-exception v0

    move-object p0, v0

    .line 329
    const-string p1, "WebAuthnTokenManager"

    const-string p2, "Couldn\'t extract nio byte arrays!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 330
    new-instance p0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string p1, "UNKNOWN_ERR"

    invoke-direct {p0, p1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/mozilla/geckoview/GeckoResult;->fromException(Ljava/lang/Throwable;)Lorg/mozilla/geckoview/GeckoResult;

    move-result-object p0

    return-object p0
.end method
