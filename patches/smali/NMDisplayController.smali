.class public final Lcom/reactnativecommunity/webview/NMDisplayController;
.super Ljava/lang/Object;
.source "NMDisplayController.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    return-object v0
.end method
