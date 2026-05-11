.class Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;
.super Ljava/lang/Object;
.source "GeckoView.java"

# interfaces
.implements Lorg/mozilla/geckoview/Autofill$Delegate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/GeckoView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AndroidAutofillDelegate"
.end annotation


# instance fields
.field mAutofillManager:Landroid/view/autofill/AutofillManager;

.field mDisabled:Z

.field final synthetic this$0:Lorg/mozilla/geckoview/GeckoView;


# direct methods
.method private constructor <init>(Lorg/mozilla/geckoview/GeckoView;)V
    .locals 0

    .line 1077
    iput-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1079
    const/4 p1, 0x0

    iput-boolean p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/mozilla/geckoview/GeckoView;Lorg/mozilla/geckoview/GeckoView-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;-><init>(Lorg/mozilla/geckoview/GeckoView;)V

    return-void
.end method

.method private displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;
    .locals 2

    .line 1096
    if-nez p2, :cond_0

    .line 1097
    new-instance p1, Landroid/graphics/Rect;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p1

    .line 1100
    :cond_0
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1101
    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getScreenRect()Landroid/graphics/Rect;

    move-result-object p1

    return-object p1

    .line 1104
    :cond_1
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 1105
    new-instance v1, Landroid/graphics/RectF;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Node;->getDimensions()Landroid/graphics/Rect;

    move-result-object p2

    invoke-direct {v1, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 1106
    invoke-virtual {p1, v0}, Lorg/mozilla/geckoview/GeckoSession;->getPageToScreenMatrix(Landroid/graphics/Matrix;)V

    .line 1107
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 1109
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    .line 1110
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    .line 1111
    return-object p1
.end method

.method private ensureAutofillManager()V
    .locals 2

    .line 1082
    iget-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1087
    :cond_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/view/autofill/AutofillManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/autofill/AutofillManager;

    iput-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    .line 1088
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    .line 1090
    const/4 v0, 0x1

    iput-boolean v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mDisabled:Z

    .line 1092
    :cond_1
    return-void

    .line 1084
    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 3

    .line 1135
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->isVisible(Lorg/mozilla/geckoview/Autofill$Node;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 1136
    return-void

    .line 1138
    :cond_0
    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p2, p2, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p2}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p2

    invoke-virtual {p2}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object p2

    .line 1140
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1142
    iget-object p3, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    iget-object p3, p3, Lorg/mozilla/geckoview/GeckoView;->mSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/GeckoSession;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object p3

    invoke-virtual {p3, p2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object p3

    .line 1143
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1145
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1146
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_1

    .line 1147
    return-void

    .line 1150
    :cond_1
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V

    .line 1151
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1152
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1151
    invoke-virtual {v0, v1, p3, p1}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1158
    goto :goto_0

    .line 1153
    :catch_0
    move-exception p1

    .line 1154
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited or AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1159
    :goto_0
    return-void
.end method

.method public onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1119
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1120
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1121
    return-void

    .line 1124
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/view/autofill/AutofillManager;->notifyViewExited(Landroid/view/View;I)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1127
    goto :goto_0

    .line 1125
    :catch_0
    move-exception p1

    .line 1126
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewExited: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1128
    :goto_0
    return-void
.end method

.method public onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 2

    .line 1166
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1167
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez v0, :cond_0

    .line 1168
    return-void

    .line 1171
    :cond_0
    :try_start_0
    iget-object v0, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object v1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1172
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result p3

    invoke-direct {p0, p1, p2}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->displayRectForId(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;)Landroid/graphics/Rect;

    move-result-object p1

    .line 1171
    invoke-virtual {v0, v1, p3, p1}, Landroid/view/autofill/AutofillManager;->notifyViewEntered(Landroid/view/View;ILandroid/graphics/Rect;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1175
    goto :goto_0

    .line 1173
    :catch_0
    move-exception p1

    .line 1174
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyViewEntered: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1176
    :goto_0
    return-void
.end method

.method public onNodeRemove(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1182
    return-void
.end method

.method public onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 1

    .line 1189
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1190
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1191
    return-void

    .line 1194
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    iget-object p2, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->this$0:Lorg/mozilla/geckoview/GeckoView;

    .line 1195
    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getId()I

    move-result v0

    invoke-virtual {p3}, Lorg/mozilla/geckoview/Autofill$NodeData;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    move-result-object p3

    .line 1194
    invoke-virtual {p1, p2, v0, p3}, Landroid/view/autofill/AutofillManager;->notifyValueChanged(Landroid/view/View;ILandroid/view/autofill/AutofillValue;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1198
    goto :goto_0

    .line 1196
    :catch_0
    move-exception p1

    .line 1197
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.notifyValueChanged: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1199
    :goto_0
    return-void
.end method

.method public onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1203
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1204
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1205
    return-void

    .line 1209
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1212
    goto :goto_0

    .line 1210
    :catch_0
    move-exception p1

    .line 1211
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1213
    :goto_0
    return-void
.end method

.method public onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V
    .locals 0

    .line 1220
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1221
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1222
    return-void

    .line 1225
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->commit()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1228
    goto :goto_0

    .line 1226
    :catch_0
    move-exception p1

    .line 1227
    const-string p2, "GeckoView"

    const-string p3, "Failed to call AutofillManager.commit: "

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1229
    :goto_0
    return-void
.end method

.method public onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 2

    .line 1233
    invoke-direct {p0}, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->ensureAutofillManager()V

    .line 1234
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    if-nez p1, :cond_0

    .line 1235
    return-void

    .line 1239
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/mozilla/geckoview/GeckoView$AndroidAutofillDelegate;->mAutofillManager:Landroid/view/autofill/AutofillManager;

    invoke-virtual {p1}, Landroid/view/autofill/AutofillManager;->cancel()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1242
    goto :goto_0

    .line 1240
    :catch_0
    move-exception p1

    .line 1241
    const-string v0, "GeckoView"

    const-string v1, "Failed to call AutofillManager.cancel: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1243
    :goto_0
    return-void
.end method
