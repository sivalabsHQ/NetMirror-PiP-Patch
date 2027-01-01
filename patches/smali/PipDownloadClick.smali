.class public final Lapp/netmirror/nmv2/PipDownloadClick;
.super Ljava/lang/Object;
.source "PipDownloadClick.java"
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final dialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/netmirror/nmv2/PipDownloadClick;->dialog:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v0, "SivaPiP"

    const-string v1, "Download menu button clicked"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lapp/netmirror/nmv2/PipDownloadClick;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->requestDownload()V

    return-void
.end method
