.class final Lorg/mozilla/geckoview/Autofill$Support;
.super Ljava/lang/Object;
.source "Autofill.java"

# interfaces
.implements Lorg/mozilla/gecko/util/BundleEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/mozilla/geckoview/Autofill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Support"
.end annotation


# static fields
.field private static final LOGTAG:Ljava/lang/String; = "AutofillSupport"


# instance fields
.field private final mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

.field private mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

.field private final mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;


# direct methods
.method public constructor <init>(Lorg/mozilla/geckoview/GeckoSession;)V
    .locals 1

    .line 1133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1134
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1135
    new-instance p1, Lorg/mozilla/geckoview/Autofill$Session;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-direct {p1, v0}, Lorg/mozilla/geckoview/Autofill$Session;-><init>(Lorg/mozilla/geckoview/GeckoSession;)V

    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    .line 1136
    return-void
.end method

.method private addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1216
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1217
    if-nez v0, :cond_0

    .line 1218
    return-void

    .line 1221
    :cond_0
    const-string/jumbo v1, "value"

    invoke-virtual {p1, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1222
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    .line 1223
    if-nez v2, :cond_1

    .line 1224
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot find node uuid="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1225
    return-void

    .line 1227
    :cond_1
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1228
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    .line 1229
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1230
    iput-object v1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1232
    const-string v0, "children"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundleArray(Ljava/lang/String;)[Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    .line 1233
    if-eqz p1, :cond_2

    .line 1234
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 1235
    invoke-direct {p0, v2}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1234
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1238
    :cond_2
    return-void
.end method


# virtual methods
.method addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 4

    .line 1199
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1200
    new-instance v1, Lorg/mozilla/geckoview/Autofill$Node;

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getDefaultDimensions()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p1, v2, v3}, Lorg/mozilla/geckoview/Autofill$Node;-><init>(Lorg/mozilla/gecko/util/GeckoBundle;Landroid/graphics/Rect;Ljava/lang/String;)V

    .line 1202
    invoke-virtual {v0, v1, p2}, Lorg/mozilla/geckoview/Autofill$Session;->addRoot(Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/gecko/util/EventCallback;)V

    .line 1203
    invoke-direct {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->addValues(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1205
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1206
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object p2, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    invoke-interface {p1, p2, v1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeAdd(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1208
    :cond_0
    return-void
.end method

.method clear()V
    .locals 2

    .line 1321
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1322
    return-void

    .line 1329
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1330
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v0, :cond_1

    .line 1331
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {v0, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCancel(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1333
    :cond_1
    return-void
.end method

.method commit(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 3

    .line 1259
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1263
    :cond_0
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1264
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 1265
    if-nez v0, :cond_1

    .line 1266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cannot find node uuid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    return-void

    .line 1274
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1275
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionCommit(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1277
    :cond_2
    return-void

    .line 1260
    :cond_3
    :goto_0
    return-void
.end method

.method public getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;
    .locals 1

    .line 1187
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1189
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mAutofillSession:Lorg/mozilla/geckoview/Autofill$Session;

    return-object v0
.end method

.method public getDelegate()Lorg/mozilla/geckoview/Autofill$Delegate;
    .locals 1

    .line 1180
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1182
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    return-object v0
.end method

.method public handleMessage(Ljava/lang/String;Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V
    .locals 2

    .line 1155
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AutofillSupport"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    const-string v0, "GeckoView:AddAutofill"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "node"

    if-eqz v0, :cond_0

    .line 1157
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lorg/mozilla/geckoview/Autofill$Support;->addNode(Lorg/mozilla/gecko/util/GeckoBundle;Lorg/mozilla/gecko/util/EventCallback;)V

    goto :goto_0

    .line 1158
    :cond_0
    const-string p3, "GeckoView:StartAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 1159
    const-string p1, "sessionId"

    invoke-virtual {p2, p1}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->start(Ljava/lang/String;)V

    goto :goto_0

    .line 1160
    :cond_1
    const-string p3, "GeckoView:ClearAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 1161
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->clear()V

    goto :goto_0

    .line 1162
    :cond_2
    const-string p3, "GeckoView:OnAutofillFocus"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 1163
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1164
    :cond_3
    const-string p3, "GeckoView:CommitAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 1165
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->commit(Lorg/mozilla/gecko/util/GeckoBundle;)V

    goto :goto_0

    .line 1166
    :cond_4
    const-string p3, "GeckoView:UpdateAutofill"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1167
    invoke-virtual {p2, v1}, Lorg/mozilla/gecko/util/GeckoBundle;->getBundle(Ljava/lang/String;)Lorg/mozilla/gecko/util/GeckoBundle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/mozilla/geckoview/Autofill$Support;->update(Lorg/mozilla/gecko/util/GeckoBundle;)V

    .line 1169
    :cond_5
    :goto_0
    return-void
.end method

.method public onActiveChanged(Z)V
    .locals 3

    .line 1390
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1392
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v0

    .line 1394
    if-nez v0, :cond_0

    .line 1395
    return-void

    .line 1398
    :cond_0
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz v1, :cond_2

    .line 1399
    nop

    .line 1402
    iget-object v1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 1399
    if-eqz p1, :cond_1

    .line 1400
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {v1, p1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    goto :goto_0

    .line 1402
    :cond_1
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v0}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {v1, p1, v0, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1405
    :cond_2
    :goto_0
    return-void
.end method

.method onFocusChanged(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 6

    .line 1341
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    .line 1342
    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1343
    return-void

    .line 1346
    :cond_0
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Session;->getFocused()Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 1347
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lorg/mozilla/geckoview/Autofill$Node;->getUuid()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v2

    .line 1348
    :goto_0
    if-eqz p1, :cond_2

    const-string/jumbo v4, "uuid"

    invoke-virtual {p1, v4}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_2
    move-object v4, v2

    .line 1351
    :goto_1
    if-nez v4, :cond_3

    .line 1352
    goto :goto_2

    .line 1354
    :cond_3
    invoke-virtual {v0, v4}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v2

    .line 1355
    if-nez v2, :cond_4

    .line 1356
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot find node uuid="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1357
    return-void

    .line 1359
    :cond_4
    if-eqz p1, :cond_5

    .line 1360
    const-string v5, "screenRect"

    invoke-virtual {p1, v5}, Lorg/mozilla/gecko/util/GeckoBundle;->getRectF(Ljava/lang/String;)Landroid/graphics/RectF;

    move-result-object p1

    .line 1361
    invoke-virtual {v2, p1}, Lorg/mozilla/geckoview/Autofill$Node;->setScreenRect(Landroid/graphics/RectF;)V

    .line 1371
    :cond_5
    :goto_2
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1373
    return-void

    .line 1376
    :cond_6
    invoke-virtual {v0, v2}, Lorg/mozilla/geckoview/Autofill$Session;->setFocus(Lorg/mozilla/geckoview/Autofill$Node;)V

    .line 1378
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_8

    .line 1379
    if-eqz v1, :cond_7

    .line 1380
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v3

    invoke-interface {p1, v0, v1, v3}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeBlur(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1382
    :cond_7
    if-eqz v4, :cond_8

    .line 1383
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v2}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v1

    invoke-interface {p1, v0, v2, v1}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeFocus(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1386
    :cond_8
    return-void
.end method

.method public registerListeners()V
    .locals 4

    .line 1140
    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    .line 1141
    invoke-virtual {v0}, Lorg/mozilla/geckoview/GeckoSession;->getEventDispatcher()Lorg/mozilla/gecko/EventDispatcher;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "GeckoView:StartAutofill"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "GeckoView:AddAutofill"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "GeckoView:ClearAutofill"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "GeckoView:CommitAutofill"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "GeckoView:OnAutofillFocus"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "GeckoView:UpdateAutofill"

    aput-object v3, v1, v2

    .line 1142
    invoke-virtual {v0, p0, v1}, Lorg/mozilla/gecko/EventDispatcher;->registerUiThreadListener(Lorg/mozilla/gecko/util/BundleEventListener;[Ljava/lang/String;)V

    .line 1150
    return-void
.end method

.method public setDelegate(Lorg/mozilla/geckoview/Autofill$Delegate;)V
    .locals 0

    .line 1173
    invoke-static {}, Lorg/mozilla/gecko/util/ThreadUtils;->assertOnUiThread()V

    .line 1175
    iput-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    .line 1176
    return-void
.end method

.method start(Ljava/lang/String;)V
    .locals 1

    .line 1247
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/mozilla/geckoview/Autofill$Session;->clear(Ljava/lang/String;)V

    .line 1248
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_0

    .line 1249
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-interface {p1, v0}, Lorg/mozilla/geckoview/Autofill$Delegate;->onSessionStart(Lorg/mozilla/geckoview/GeckoSession;)V

    .line 1251
    :cond_0
    return-void
.end method

.method update(Lorg/mozilla/gecko/util/GeckoBundle;)V
    .locals 4

    .line 1285
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0}, Lorg/mozilla/geckoview/Autofill$Session;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 1289
    :cond_0
    const-string/jumbo v0, "uuid"

    invoke-virtual {p1, v0}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1295
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/mozilla/geckoview/Autofill$Session;->getNode(Ljava/lang/String;)Lorg/mozilla/geckoview/Autofill$Node;

    move-result-object v1

    .line 1296
    const-string/jumbo v2, "value"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Lorg/mozilla/gecko/util/GeckoBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1298
    if-nez v1, :cond_1

    .line 1299
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "could not find node "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AutofillSupport"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1300
    return-void

    .line 1312
    :cond_1
    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v0

    iput-object p1, v0, Lorg/mozilla/geckoview/Autofill$NodeData;->value:Ljava/lang/String;

    .line 1314
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    if-eqz p1, :cond_2

    .line 1315
    iget-object p1, p0, Lorg/mozilla/geckoview/Autofill$Support;->mDelegate:Lorg/mozilla/geckoview/Autofill$Delegate;

    iget-object v0, p0, Lorg/mozilla/geckoview/Autofill$Support;->mGeckoSession:Lorg/mozilla/geckoview/GeckoSession;

    invoke-virtual {p0}, Lorg/mozilla/geckoview/Autofill$Support;->getAutofillSession()Lorg/mozilla/geckoview/Autofill$Session;

    move-result-object v2

    invoke-virtual {v2, v1}, Lorg/mozilla/geckoview/Autofill$Session;->dataFor(Lorg/mozilla/geckoview/Autofill$Node;)Lorg/mozilla/geckoview/Autofill$NodeData;

    move-result-object v2

    invoke-interface {p1, v0, v1, v2}, Lorg/mozilla/geckoview/Autofill$Delegate;->onNodeUpdate(Lorg/mozilla/geckoview/GeckoSession;Lorg/mozilla/geckoview/Autofill$Node;Lorg/mozilla/geckoview/Autofill$NodeData;)V

    .line 1317
    :cond_2
    return-void

    .line 1286
    :cond_3
    :goto_0
    return-void
.end method
