.class public Lorg/mozilla/geckoview/GeckoSession$SessionState;
.super Ljava/util/AbstractSequentialList;
.source "GeckoSession.java"

# interfaces
.implements Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SessionState"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;,
        Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSequentialList<",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
        ">;",
        "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryList;",
        "Landroid/os/Parcelable;"
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lorg/mozilla/geckoview/GeckoSession$SessionState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mState:Lorg/mozilla/gecko/util/GeckoBundle;


# direct methods
.method static bridge synthetic -$$Nest$fgetmState(Lorg/mozilla/geckoview/GeckoSession$SessionState;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    iget-object p0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetHistoryEntries(Lorg/mozilla/geckoview/GeckoSession$SessionState;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 3154
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;

    invoke-direct {v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$1;-><init>()V

    sput-object v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 2981
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2982
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(I)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2983
    return-void
.end method

.method private constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 1

    .line 2985
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2986
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2987
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-void
.end method

.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;)V
    .locals 1

    .line 2994
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    .line 2995
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 2996
    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoSession-IA;)V
    .locals 0

    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>()V

    return-void
.end method

.method public static fromString(Ljava/lang/String;)Lorg/mozilla/geckoview/GeckoSession$SessionState;
    .locals 2

    .line 3094
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3098
    nop

    .line 3100
    if-nez p0, :cond_0

    .line 3101
    return-object v0

    .line 3104
    :cond_0
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    invoke-direct {v0, p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;)V

    return-object v0

    .line 3095
    :catch_0
    move-exception p0

    .line 3096
    const-string p0, "GeckoSession"

    const-string v1, "String does not represent valid session state."

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3097
    return-object v0
.end method

.method private getHistory()Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 3227
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    if-nez v0, :cond_0

    .line 3228
    const/4 v0, 0x0

    return-object v0

    .line 3231
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v1, "history"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    return-object v0
.end method

.method private getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 2

    .line 3235
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3237
    if-nez v0, :cond_0

    .line 3238
    const/4 v0, 0x0

    return-object v0

    .line 3241
    :cond_0
    const-string v1, "entries"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    return-object v0
.end method

.method private getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 6

    .line 3034
    new-instance v0, Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-direct {v0}, Lorg/mozilla/gecko/util/GeckoBundle;-><init>()V

    .line 3035
    const-string v1, "entries"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    .line 3036
    const-string v3, "fromIdx"

    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 3040
    const/4 v5, 0x0

    new-array v5, v5, [Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {p1, v1, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3043
    invoke-virtual {p1, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->remove(Ljava/lang/String;)V

    .line 3045
    const-string v3, "history"

    invoke-virtual {v0, v3, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3047
    const p1, 0x7ffffffe

    if-eq v4, p1, :cond_0

    .line 3048
    add-int/lit8 v4, v4, 0x1

    .line 3049
    nop

    .line 3050
    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 3051
    invoke-direct {p0, v4, v2}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundleArray(Ljava/lang/String;[Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3053
    :cond_0
    return-object v0
.end method

.method private spliceSessionHistory(I[Lorg/mozilla/gecko/util/GeckoBundle;)[Lorg/mozilla/gecko/util/GeckoBundle;
    .locals 3

    .line 3057
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3058
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3061
    array-length v2, p2

    add-int/2addr v2, p1

    new-array v2, v2, [Lorg/mozilla/gecko/util/GeckoBundle;

    .line 3062
    invoke-static {v0, v1, v2, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3063
    array-length v0, p2

    invoke-static {p2, v1, v2, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 3064
    return-object v2

    .line 3066
    :cond_0
    new-array p1, v1, [Lorg/mozilla/gecko/util/GeckoBundle;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 3127
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 3076
    instance-of v0, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    if-nez v0, :cond_0

    .line 3077
    const/4 p1, 0x0

    return p1

    .line 3080
    :cond_0
    check-cast p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;

    .line 3082
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    iget-object p1, p1, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 2882
    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;
    .locals 2

    .line 3181
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3183
    if-eqz v0, :cond_0

    if-ltz p1, :cond_0

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 3187
    new-instance v1, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-direct {v1, p0, p1, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateItem;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/geckoview/GeckoSession-IA;)V

    return-object v1

    .line 3184
    :cond_0
    new-instance p1, Ljava/util/NoSuchElementException;

    invoke-direct {p1}, Ljava/util/NoSuchElementException;-><init>()V

    throw p1
.end method

.method public getCurrentIndex()I
    .locals 2

    .line 3214
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistory()Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3216
    if-eqz v0, :cond_0

    .line 3222
    const-string v1, "index"

    invoke-virtual {v0, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0

    .line 3217
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No history state exists."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode()I
    .locals 1

    .line 3071
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->hashCode()I

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 3192
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Lorg/mozilla/geckoview/GeckoSession$HistoryDelegate$HistoryItem;",
            ">;"
        }
    .end annotation

    .line 3197
    new-instance v0, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p0, p1, v1}, Lorg/mozilla/geckoview/GeckoSession$SessionState$SessionStateIterator;-><init>(Lorg/mozilla/geckoview/GeckoSession$SessionState;Lorg/mozilla/geckoview/GeckoSession$SessionState;ILorg/mozilla/geckoview/GeckoSession-IA;)V

    return-object v0
.end method

.method public readFromParcel(Landroid/os/Parcel;)V
    .locals 2

    .line 3141
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GeckoSession"

    if-nez v0, :cond_0

    .line 3142
    const-string v0, "Can\'t reproduce session state from Parcel"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3146
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->fromJSONObject(Lorg/json/JSONObject;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3150
    goto :goto_0

    .line 3147
    :catch_0
    move-exception p1

    .line 3148
    const-string p1, "Could not convert string to session state."

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3149
    const/4 p1, 0x0

    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 3151
    :goto_0
    return-void
.end method

.method public size()I
    .locals 2

    .line 3202
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getHistoryEntries()[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3204
    if-nez v0, :cond_0

    .line 3205
    const-string v0, "GeckoSession"

    const-string v1, "No history entries found."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3206
    const/4 v0, 0x0

    return v0

    .line 3209
    :cond_0
    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 3109
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    const/4 v1, 0x0

    const-string v2, "GeckoSession"

    if-nez v0, :cond_0

    .line 3110
    const-string v0, "Can\'t convert SessionState with null state to string"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3111
    return-object v1

    .line 3116
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0}, Lorg/mozilla/gecko/util/GeckoBundle;->toJSONObject()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3120
    goto :goto_0

    .line 3117
    :catch_0
    move-exception v0

    .line 3118
    const-string v0, "Could not convert session state to string."

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3119
    nop

    .line 3122
    :goto_0
    return-object v1
.end method

.method updateSessionState(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 7

    .line 2999
    if-nez p1, :cond_0

    .line 3000
    const-string p1, "GeckoSession"

    const-string v0, "Session state update has no data field."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3001
    return-void

    .line 3004
    :cond_0
    const-string v0, "historychange"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3005
    const-string v1, "scroll"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v1

    .line 3006
    const-string v2, "formdata"

    invoke-virtual {p1, v2}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 3008
    if-eqz v0, :cond_2

    .line 3012
    const-string v3, "fromIdx"

    invoke-virtual {v0, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 3015
    iget-object v4, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    .line 3012
    const-string v5, "history"

    const/4 v6, -0x1

    if-ne v3, v6, :cond_1

    .line 3013
    invoke-virtual {v4, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 3015
    :cond_1
    nop

    .line 3016
    invoke-direct {p0, v0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->getPartiallyUpdatedHistoryChange(Lorg/mozilla/gecko/util/GeckoBundle;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    invoke-virtual {v0, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object v0

    .line 3015
    invoke-virtual {v4, v5, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3020
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 3021
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    const-string v3, "scrolldata"

    invoke-virtual {v0, v3, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3024
    :cond_3
    if-eqz p1, :cond_4

    .line 3025
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoSession$SessionState;->mState:Lorg/mozilla/gecko/util/GeckoBundle;

    invoke-virtual {v0, v2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->putBundle(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 3028
    :cond_4
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 3132
    invoke-virtual {p0}, Lorg/mozilla/geckoview/GeckoSession$SessionState;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 3133
    return-void
.end method
