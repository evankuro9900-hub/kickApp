.class public Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
.super Ljava/lang/Object;
.source "TrackSelectionParameters.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field disabledTextTrackSelectionFlags:I

.field preferredAudioLanguage:Ljava/lang/String;

.field preferredTextLanguage:Ljava/lang/String;

.field preferredTextRoleFlags:I

.field selectUndeterminedTextLanguage:Z


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const/4 v0, 0x0

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredAudioLanguage:Ljava/lang/String;

    .line 63
    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextLanguage:Ljava/lang/String;

    .line 64
    const/4 v0, 0x0

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextRoleFlags:I

    .line 65
    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->selectUndeterminedTextLanguage:Z

    .line 66
    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->disabledTextTrackSelectionFlags:I

    .line 67
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 52
    invoke-direct {p0}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;-><init>()V

    .line 53
    invoke-virtual {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;

    .line 54
    return-void
.end method

.method constructor <init>(Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;)V
    .locals 1
    .param p1, "initialValues"    # Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->preferredAudioLanguage:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredAudioLanguage:Ljava/lang/String;

    .line 75
    iget-object v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->preferredTextLanguage:Ljava/lang/String;

    iput-object v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextLanguage:Ljava/lang/String;

    .line 76
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->preferredTextRoleFlags:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextRoleFlags:I

    .line 77
    iget-boolean v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->selectUndeterminedTextLanguage:Z

    iput-boolean v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->selectUndeterminedTextLanguage:Z

    .line 78
    iget v0, p1, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;->disabledTextTrackSelectionFlags:I

    iput v0, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->disabledTextTrackSelectionFlags:I

    .line 79
    return-void
.end method

.method private setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettingsV19(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 175
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_0

    .line 178
    return-void

    .line 180
    :cond_0
    nop

    .line 181
    const-string v0, "captioning"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/CaptioningManager;

    .line 182
    .local v0, "captioningManager":Landroid/view/accessibility/CaptioningManager;
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/accessibility/CaptioningManager;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 185
    :cond_1
    const/16 v1, 0x440

    iput v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextRoleFlags:I

    .line 186
    invoke-virtual {v0}, Landroid/view/accessibility/CaptioningManager;->getLocale()Ljava/util/Locale;

    move-result-object v1

    .line 187
    .local v1, "preferredLocale":Ljava/util/Locale;
    if-eqz v1, :cond_2

    .line 188
    invoke-static {v1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->getLocaleLanguageTag(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextLanguage:Ljava/lang/String;

    .line 190
    :cond_2
    return-void

    .line 183
    .end local v1    # "preferredLocale":Ljava/util/Locale;
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public build()Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;
    .locals 6

    .line 162
    new-instance v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;

    iget-object v1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredAudioLanguage:Ljava/lang/String;

    iget-object v2, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextLanguage:Ljava/lang/String;

    iget v3, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextRoleFlags:I

    iget-boolean v4, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->selectUndeterminedTextLanguage:Z

    iget v5, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->disabledTextTrackSelectionFlags:I

    invoke-direct/range {v0 .. v5}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters;-><init>(Ljava/lang/String;Ljava/lang/String;IZI)V

    return-object v0
.end method

.method public setDisabledTextTrackSelectionFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0
    .param p1, "disabledTextTrackSelectionFlags"    # I

    .line 156
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->disabledTextTrackSelectionFlags:I

    .line 157
    return-object p0
.end method

.method public setPreferredAudioLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0
    .param p1, "preferredAudioLanguage"    # Ljava/lang/String;

    .line 89
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredAudioLanguage:Ljava/lang/String;

    .line 90
    return-object p0
.end method

.method public setPreferredTextLanguage(Ljava/lang/String;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0
    .param p1, "preferredTextLanguage"    # Ljava/lang/String;

    .line 118
    iput-object p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextLanguage:Ljava/lang/String;

    .line 119
    return-object p0
.end method

.method public setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettings(Landroid/content/Context;)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 104
    sget v0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/util/Util;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 105
    invoke-direct {p0, p1}, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->setPreferredTextLanguageAndRoleFlagsToCaptioningManagerSettingsV19(Landroid/content/Context;)V

    .line 107
    :cond_0
    return-object p0
.end method

.method public setPreferredTextRoleFlags(I)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0
    .param p1, "preferredTextRoleFlags"    # I

    .line 129
    iput p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->preferredTextRoleFlags:I

    .line 130
    return-object p0
.end method

.method public setSelectUndeterminedTextLanguage(Z)Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;
    .locals 0
    .param p1, "selectUndeterminedTextLanguage"    # Z

    .line 143
    iput-boolean p1, p0, Lorg/mozilla/thirdparty/com/google/android/exoplayer2/trackselection/TrackSelectionParameters$Builder;->selectUndeterminedTextLanguage:Z

    .line 144
    return-object p0
.end method
