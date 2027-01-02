.class Lapp/netmirror/nmv2/PipHelper$5;
.super Ljava/lang/Object;
.source "PipHelper.java"
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->requestDownload()V

    return-void
.end method
