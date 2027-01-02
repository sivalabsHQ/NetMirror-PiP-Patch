.class public final Lapp/netmirror/nmv2/PipBridge;
.super Ljava/lang/Object;
.source "PipBridge.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setHasVideo(Z)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->setHasVideo(Z)V

    return-void
.end method

.method public startMediaDownload(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->startMediaDownload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public jobFailed(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->jobFailed(Ljava/lang/String;)V

    return-void
.end method

.method public downloadClick()V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->onDownloadClick()V

    return-void
.end method

.method public setSupport(Z)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->onSupportShown(Z)V

    return-void
.end method

.method public setPlaying(Z)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lapp/netmirror/nmv2/PipHelper;->setPlaying(Z)V

    return-void
.end method
