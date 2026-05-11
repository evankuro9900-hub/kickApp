.class public Lorg/mozilla/geckoview/Autocomplete$LoginEntry;
.super Ljava/lang/Object;
.source "Autocomplete.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autocomplete;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LoginEntry"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/Autocomplete$LoginEntry$Builder;
    }
.end annotation


# static fields
.field private static final FORM_ACTION_ORIGIN_KEY:Ljava/lang/String; = "formActionOrigin"

.field private static final GUID_KEY:Ljava/lang/String; = "guid"

.field private static final HTTP_REALM_KEY:Ljava/lang/String; = "httpRealm"

.field private static final ORIGIN_KEY:Ljava/lang/String; = "origin"

.field private static final PASSWORD_KEY:Ljava/lang/String; = "password"

.field private static final USERNAME_KEY:Ljava/lang/String; = "username"


# instance fields
.field public final formActionOrigin:Ljava/lang/String;

.field public final guid:Ljava/lang/String;

.field public final httpRealm:Ljava/lang/String;

.field public final origin:Ljava/lang/String;

.field public final password:Ljava/lang/String;

.field public final username:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 2

    .line 917
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 918
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 919
    const-string v1, ""

    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 920
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 921
    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 922
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 923
    iput-object v1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 924
    return-void
.end method

.method constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 932
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 933
    const-string v0, "guid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 934
    const-string v0, "origin"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 935
    const-string v0, "formActionOrigin"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 936
    const-string v0, "httpRealm"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 937
    const-string/jumbo v0, "username"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 938
    const-string v0, "password"

    invoke-virtual {p1, v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 939
    return-void
.end method


# virtual methods
.method toBundle()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 970
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 971
    const-string v1, "guid"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 972
    const-string v1, "origin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    const-string v1, "formActionOrigin"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    const-string v1, "httpRealm"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 975
    const-string/jumbo v1, "username"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 976
    const-string v1, "password"

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 978
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 944
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LoginEntry {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 945
    nop

    .line 946
    const-string v1, "guid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->guid:Ljava/lang/String;

    .line 947
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 948
    const-string v2, ", origin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->origin:Ljava/lang/String;

    .line 949
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 950
    const-string v2, ", formActionOrigin="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->formActionOrigin:Ljava/lang/String;

    .line 951
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 952
    const-string v2, ", httpRealm="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->httpRealm:Ljava/lang/String;

    .line 953
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 954
    const-string v2, ", username="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->username:Ljava/lang/String;

    .line 955
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 956
    const-string v2, ", password="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/mozilla/geckoview/Autocomplete$LoginEntry;->password:Ljava/lang/String;

    .line 957
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 958
    const-string/jumbo v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 959
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
