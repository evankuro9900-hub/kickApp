.class public final Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;
.super Ljava/lang/Object;
.source "Theme.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001a\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u001a \u0010\u001d\u001a\u00020\u001e2\u0011\u0010\u001f\u001a\r\u0012\u0004\u0012\u00020\u001e0 \u00a2\u0006\u0002\u0008!H\u0007\u00a2\u0006\u0002\u0010\"\"\u0013\u0010\u0000\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0002\u0010\u0003\"\u0013\u0010\u0005\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0006\u0010\u0003\"\u0013\u0010\u0007\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0008\u0010\u0003\"\u0013\u0010\t\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\n\u0010\u0003\"\u0013\u0010\u000b\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u000c\u0010\u0003\"\u0013\u0010\r\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u000e\u0010\u0003\"\u0013\u0010\u000f\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0010\u0010\u0003\"\u0013\u0010\u0011\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0012\u0010\u0003\"\u0013\u0010\u0013\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0014\u0010\u0003\"\u0013\u0010\u0015\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0016\u0010\u0003\"\u0013\u0010\u0017\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u0018\u0010\u0003\"\u0013\u0010\u0019\u001a\u00020\u0001\u00a2\u0006\n\n\u0002\u0010\u0004\u001a\u0004\u0008\u001a\u0010\u0003\"\u000e\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006#"
    }
    d2 = {
        "KickGreen",
        "Landroidx/compose/ui/graphics/Color;",
        "getKickGreen",
        "()J",
        "J",
        "KickGreenDim",
        "getKickGreenDim",
        "Ink900",
        "getInk900",
        "Ink800",
        "getInk800",
        "Ink700",
        "getInk700",
        "Ink600",
        "getInk600",
        "Ink500",
        "getInk500",
        "Ink400",
        "getInk400",
        "InkText",
        "getInkText",
        "InkMuted",
        "getInkMuted",
        "InkSubtle",
        "getInkSubtle",
        "LiveRed",
        "getLiveRed",
        "DarkColors",
        "Landroidx/compose/material3/ColorScheme;",
        "KickViewerTheme",
        "",
        "content",
        "Lkotlin/Function0;",
        "Landroidx/compose/runtime/Composable;",
        "(Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final DarkColors:Landroidx/compose/material3/ColorScheme;

.field private static final Ink400:J

.field private static final Ink500:J

.field private static final Ink600:J

.field private static final Ink700:J

.field private static final Ink800:J

.field private static final Ink900:J

.field private static final InkMuted:J

.field private static final InkSubtle:J

.field private static final InkText:J

.field private static final KickGreen:J

.field private static final KickGreenDim:J

.field private static final LiveRed:J


# direct methods
.method static constructor <clinit>()V
    .locals 77

    .line 8
    const-wide v0, 0xff53fc18L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreen:J

    .line 9
    const-wide v0, 0xff3fcc0fL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreenDim:J

    .line 10
    const-wide v0, 0xff06070aL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 11
    const-wide v0, 0xff0b0e14L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink800:J

    .line 12
    const-wide v0, 0xff11151fL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink700:J

    .line 13
    const-wide v0, 0xff181d2aL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink600:J

    .line 14
    const-wide v0, 0xff222837L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink500:J

    .line 15
    const-wide v0, 0xff2d3548L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink400:J

    .line 16
    const-wide v0, 0xffe6e9f0L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkText:J

    .line 17
    const-wide v0, 0xff8a93adL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkMuted:J

    .line 18
    const-wide v0, 0xff555e74L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkSubtle:J

    .line 19
    const-wide v0, 0xffef4444L

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v0

    sput-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->LiveRed:J

    .line 21
    nop

    .line 22
    sget-wide v2, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreen:J

    .line 23
    sget-wide v4, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 24
    sget-wide v6, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreenDim:J

    .line 25
    sget-wide v8, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 26
    const-wide v0, 0xff22d3eeL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v12

    .line 27
    sget-wide v14, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 28
    const-wide v0, 0xffa78bfaL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v20

    .line 29
    sget-wide v28, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 30
    sget-wide v30, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkText:J

    .line 31
    sget-wide v32, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink800:J

    .line 32
    sget-wide v34, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkText:J

    .line 33
    sget-wide v36, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink700:J

    .line 34
    sget-wide v38, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkMuted:J

    .line 35
    sget-wide v70, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 36
    sget-wide v68, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink800:J

    .line 37
    sget-wide v62, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink700:J

    .line 38
    sget-wide v64, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink600:J

    .line 39
    sget-wide v66, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink500:J

    .line 40
    sget-wide v54, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink500:J

    .line 41
    sget-wide v56, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink400:J

    .line 42
    sget-wide v46, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->LiveRed:J

    .line 43
    sget-wide v48, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    .line 22
    nop

    .line 23
    nop

    .line 24
    nop

    .line 25
    nop

    .line 21
    nop

    .line 26
    nop

    .line 27
    nop

    .line 21
    nop

    .line 28
    nop

    .line 21
    nop

    .line 29
    nop

    .line 30
    nop

    .line 31
    nop

    .line 32
    nop

    .line 33
    nop

    .line 34
    nop

    .line 21
    nop

    .line 42
    nop

    .line 43
    nop

    .line 21
    nop

    .line 40
    nop

    .line 41
    nop

    .line 21
    nop

    .line 37
    nop

    .line 38
    nop

    .line 39
    nop

    .line 36
    nop

    .line 35
    nop

    .line 21
    const/16 v75, 0x8

    const/16 v76, 0x0

    const-wide/16 v10, 0x0

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    const-wide/16 v22, 0x0

    const-wide/16 v24, 0x0

    const-wide/16 v26, 0x0

    const-wide/16 v40, 0x0

    const-wide/16 v42, 0x0

    const-wide/16 v44, 0x0

    const-wide/16 v50, 0x0

    const-wide/16 v52, 0x0

    const-wide/16 v58, 0x0

    const-wide/16 v60, 0x0

    const-wide/16 v72, 0x0

    const v74, 0x33381d90

    invoke-static/range {v2 .. v76}, Landroidx/compose/material3/ColorSchemeKt;->darkColorScheme-C-Xl9yA$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    sput-object v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->DarkColors:Landroidx/compose/material3/ColorScheme;

    return-void
.end method

.method public static final KickViewerTheme(Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V
    .locals 8
    .param p0, "content"    # Lkotlin/jvm/functions/Function2;
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            "I)V"
        }
    .end annotation

    const-string v0, "content"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    const v0, -0x722caff9

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .end local p1    # "$composer":Landroidx/compose/runtime/Composer;
    .local v5, "$composer":Landroidx/compose/runtime/Composer;
    const-string p1, "C(KickViewerTheme)47@1377L117:Theme.kt#u1p0ww"

    invoke-static {v5, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move p1, p2

    .local p1, "$dirty":I
    and-int/lit8 v1, p2, 0x6

    const/4 v2, 0x2

    if-nez v1, :cond_1

    invoke-interface {v5, p0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr p1, v1

    :cond_1
    and-int/lit8 v1, p1, 0x3

    if-ne v1, v2, :cond_3

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 46
    :cond_2
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v4, p0

    goto :goto_2

    .line 47
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, -0x1

    const-string v2, "com.dpan.kickmultiviewer.ui.theme.KickViewerTheme (Theme.kt:46)"

    invoke-static {v0, p1, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 49
    :cond_4
    sget-object v1, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->DarkColors:Landroidx/compose/material3/ColorScheme;

    .line 50
    invoke-static {}, Lcom/dpan/kickmultiviewer/ui/theme/TypeKt;->getAppTypography()Landroidx/compose/material3/Typography;

    move-result-object v3

    .line 51
    shl-int/lit8 v0, p1, 0x9

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v6, v0, 0x186

    .line 48
    const/4 v2, 0x0

    const/4 v7, 0x2

    move-object v4, p0

    .end local p0    # "content":Lkotlin/jvm/functions/Function2;
    .local v4, "content":Lkotlin/jvm/functions/Function2;
    invoke-static/range {v1 .. v7}, Landroidx/compose/material3/MaterialThemeKt;->MaterialTheme(Landroidx/compose/material3/ColorScheme;Landroidx/compose/material3/Shapes;Landroidx/compose/material3/Typography;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 53
    :cond_5
    :goto_2
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endRestartGroup()Landroidx/compose/runtime/ScopeUpdateScope;

    move-result-object p0

    if-eqz p0, :cond_6

    new-instance v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;

    invoke-direct {v0, v4, p2}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/functions/Function2;I)V

    invoke-interface {p0, v0}, Landroidx/compose/runtime/ScopeUpdateScope;->updateScope(Lkotlin/jvm/functions/Function2;)V

    :cond_6
    return-void
.end method

.method static final KickViewerTheme$lambda$0(Lkotlin/jvm/functions/Function2;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .locals 1

    or-int/lit8 v0, p1, 0x1

    invoke-static {v0}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v0

    invoke-static {p0, p2, v0}, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickViewerTheme(Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static final getInk400()J
    .locals 2

    .line 15
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink400:J

    return-wide v0
.end method

.method public static final getInk500()J
    .locals 2

    .line 14
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink500:J

    return-wide v0
.end method

.method public static final getInk600()J
    .locals 2

    .line 13
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink600:J

    return-wide v0
.end method

.method public static final getInk700()J
    .locals 2

    .line 12
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink700:J

    return-wide v0
.end method

.method public static final getInk800()J
    .locals 2

    .line 11
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink800:J

    return-wide v0
.end method

.method public static final getInk900()J
    .locals 2

    .line 10
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->Ink900:J

    return-wide v0
.end method

.method public static final getInkMuted()J
    .locals 2

    .line 17
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkMuted:J

    return-wide v0
.end method

.method public static final getInkSubtle()J
    .locals 2

    .line 18
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkSubtle:J

    return-wide v0
.end method

.method public static final getInkText()J
    .locals 2

    .line 16
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->InkText:J

    return-wide v0
.end method

.method public static final getKickGreen()J
    .locals 2

    .line 8
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreen:J

    return-wide v0
.end method

.method public static final getKickGreenDim()J
    .locals 2

    .line 9
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->KickGreenDim:J

    return-wide v0
.end method

.method public static final getLiveRed()J
    .locals 2

    .line 19
    sget-wide v0, Lcom/dpan/kickmultiviewer/ui/theme/ThemeKt;->LiveRed:J

    return-wide v0
.end method
