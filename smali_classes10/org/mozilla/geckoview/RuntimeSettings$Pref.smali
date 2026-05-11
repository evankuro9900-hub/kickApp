.class Lorg/mozilla/geckoview/RuntimeSettings$Pref;
.super Ljava/lang/Object;
.source "RuntimeSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/RuntimeSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Pref"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final defaultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private mIsSet:Z

.field private mValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final name:Ljava/lang/String;

.field final synthetic this$0:Lorg/mozilla/geckoview/RuntimeSettings;


# direct methods
.method static bridge synthetic -$$Nest$maddToBundle(Lorg/mozilla/geckoview/RuntimeSettings$Pref;Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/RuntimeSettings;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "TT;)V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p2, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    .line 84
    iput-object p3, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    .line 85
    iput-object p3, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 87
    invoke-virtual {p1, p0}, Lorg/mozilla/geckoview/RuntimeSettings;->addPref(Lorg/mozilla/geckoview/RuntimeSettings$Pref;)V

    .line 88
    return-void
.end method

.method private addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 2

    .line 158
    iget-boolean v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    .line 159
    :goto_0
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 160
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 161
    :cond_1
    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_2

    .line 162
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putInt(Ljava/lang/String;I)V

    goto :goto_1

    .line 163
    :cond_2
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_3

    .line 164
    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p1, v1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 168
    :goto_1
    return-void

    .line 166
    :cond_3
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unhandled pref type for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public commit()V
    .locals 3

    .line 115
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->this$0:Lorg/mozilla/geckoview/RuntimeSettings;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/RuntimeSettings;->getRuntime()Lorg/mozilla/geckoview/GeckoRuntime;

    move-result-object v0

    .line 116
    if-nez v0, :cond_0

    .line 117
    return-void

    .line 119
    :cond_0
    new-instance v1, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    .line 120
    invoke-direct {p0, v1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->addToBundle(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 121
    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/GeckoRuntime;->setDefaultPrefs(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 122
    return-void
.end method

.method public commit(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    return-void

    .line 109
    :cond_0
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->set(Ljava/lang/Object;)V

    .line 110
    invoke-virtual {p0}, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->commit()V

    .line 111
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    return-object v0
.end method

.method public hasDefault()Z
    .locals 1

    .line 148
    const/4 v0, 0x1

    return v0
.end method

.method public isSet()Z
    .locals 1

    .line 139
    iget-boolean v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    return v0
.end method

.method public reset()V
    .locals 1

    .line 153
    iget-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->defaultValue:Ljava/lang/Object;

    iput-object v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 154
    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 155
    return-void
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mValue:Ljava/lang/Object;

    .line 97
    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/mozilla/geckoview/RuntimeSettings$Pref;->mIsSet:Z

    .line 98
    return-void
.end method
