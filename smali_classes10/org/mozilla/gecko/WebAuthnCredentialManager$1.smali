.class Lorg/mozilla/gecko/WebAuthnCredentialManager$1;
.super Ljava/lang/Object;
.source "WebAuthnCredentialManager.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/mozilla/gecko/WebAuthnCredentialManager;->makeCredential(Ljava/lang/String;[BLjava/lang/String;)Lorg/mozilla/geckoview/GeckoResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/CreateCredentialResponse;",
        "Landroid/credentials/CreateCredentialException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$result:Lorg/mozilla/geckoview/GeckoResult;


# direct methods
.method constructor <init>(Lorg/mozilla/geckoview/GeckoResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 167
    iput-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/CreateCredentialException;)V
    .locals 2

    .line 192
    invoke-virtual {p1}, Landroid/credentials/CreateCredentialException;->getType()Ljava/lang/String;

    move-result-object p1

    .line 196
    const-string v0, "android.credentials.CreateCredentialException.TYPE_USER_CANCELED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "ABORT_ERR"

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 198
    return-void

    .line 200
    :cond_0
    const-string v0, "android.credentials.CreateCredentialException.TYPE_NO_CREATE_OPTIONS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 204
    iget-object v0, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    .line 200
    if-eqz p1, :cond_1

    .line 201
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "NOT_SUPPORTED_ERR"

    invoke-direct {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 202
    return-void

    .line 204
    :cond_1
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    const-string v1, "UNKNOWN_ERR"

    invoke-direct {p1, v1}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 205
    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 167
    check-cast p1, Landroid/credentials/CreateCredentialException;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->onError(Landroid/credentials/CreateCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/CreateCredentialResponse;)V
    .locals 3

    .line 170
    const-string v0, "WebAuthnCredMan"

    invoke-virtual {p1}, Landroid/credentials/CreateCredentialResponse;->getData()Landroid/os/Bundle;

    move-result-object p1

    .line 171
    const-string v1, "androidx.credentials.BUNDLE_KEY_REGISTRATION_RESPONSE_JSON"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 172
    nop

    .line 180
    iget-object v1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    .line 172
    const-string v2, "DATA_ERR"

    if-nez p1, :cond_0

    .line 173
    new-instance p1, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {p1, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 174
    return-void

    .line 180
    :cond_0
    :try_start_0
    invoke-static {p1}, Lorg/mozilla/gecko/util/WebAuthnUtils;->getMakeCredentialResponse(Ljava/lang/String;)Lorg/mozilla/gecko/util/WebAuthnUtils$MakeCredentialResponse;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/mozilla/geckoview/GeckoResult;->complete(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 184
    :catch_0
    move-exception p1

    .line 185
    const-string v1, "Couldn\'t parse response JSON"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 186
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    goto :goto_1

    .line 181
    :catch_1
    move-exception p1

    .line 182
    const-string v1, "Invalid response"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    iget-object p1, p0, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->val$result:Lorg/mozilla/geckoview/GeckoResult;

    new-instance v0, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;

    invoke-direct {v0, v2}, Lorg/mozilla/gecko/util/WebAuthnUtils$Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoResult;->completeExceptionally(Ljava/lang/Throwable;)V

    .line 187
    :goto_0
    nop

    .line 188
    :goto_1
    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 167
    check-cast p1, Landroid/credentials/CreateCredentialResponse;

    invoke-virtual {p0, p1}, Lorg/mozilla/gecko/WebAuthnCredentialManager$1;->onResult(Landroid/credentials/CreateCredentialResponse;)V

    return-void
.end method
