.class public final Lapp/netmirror/nmv2/PipJsResult;
.super Ljava/lang/Object;
.source "PipJsResult.java"
.implements Landroid/webkit/ValueCallback;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiveValue(Ljava/lang/Object;)V
    .locals 6

    if-nez p1, :got_string

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->retryDownload()V

    return-void

    :got_string
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :is_string

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->retryDownload()V

    return-void

    :is_string
    check-cast p1, Ljava/lang/String;

    const-string v0, "SivaPiP"

    const-string v1, "download js: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "M:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :check_u

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_m

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_m
    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "SivaPiP"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "m3u8 url: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    sput v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    const/4 v0, 0x1

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->hideLoader()V

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->startHlsJob(Ljava/lang/String;)V

    return-void

    :check_u
    const-string v1, "U:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_notfound

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x22

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_0
    const-string v2, "UTF-8"

    invoke-static {v1, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "SivaPiP"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "video url: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :call_dl

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->retryDownload()V

    return-void

    :call_dl
    const/4 v0, 0x0

    sput v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    const/4 v0, 0x1

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->startDownload(Ljava/lang/String;)V

    return-void

    :cond_notfound
    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->retryDownload()V

    return-void
.end method
