.class public final Lapp/netmirror/nmv2/PipHelper;
.super Ljava/lang/Object;
.source "PipHelper.java"


# static fields
.field public static sActivity:Landroid/app/Activity;

.field public static sHasVideo:Z

.field public static sPlaying:Z

.field public static sWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addPipButton(Landroid/app/Activity;)V
    .locals 2

    sput-object p0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    const-string v0, "SivaPiP"

    const-string v1, "activity stored"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static attachWebView(Landroid/webkit/WebView;)V
    .locals 3

    const-string v0, "SivaPiP"

    const-string v1, "attachWebView: JS bridge injected"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sput-object p0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    new-instance v0, Lapp/netmirror/nmv2/PipBridge;

    invoke-direct {v0}, Lapp/netmirror/nmv2/PipBridge;-><init>()V

    const-string v1, "SivaPip"

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lapp/netmirror/nmv2/PipHelper$2;

    invoke-direct {v0}, Lapp/netmirror/nmv2/PipHelper$2;-><init>()V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static enterPip(Landroid/app/Activity;)V
    .locals 4

    const-string v0, "SivaPiP"

    const-string v1, "enterPip called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_1

    const-string v0, "SivaPiP"

    const-string v1, "enterPip: API < 26, skip"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "SivaPiP"

    const-string v1, "enterPip: already in PiP"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    new-instance v0, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v0}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v1

    const-string v0, "SivaPiP"

    if-eqz v1, :cond_9

    const-string v1, "enterPip: entered PiP"

    goto :goto_9

    :cond_9
    const-string v1, "enterPip: enterPictureInPictureMode returned false"

    :goto_9
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static onModalShow(Landroid/app/Dialog;)V
    .locals 8

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-eqz v0, :cond_end

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: no video loaded, no PiP button"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_1

    return-void

    :cond_1
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "PiP"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41600000

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, 0xcc4d4d4d

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x84

    const/16 v5, 0x84

    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x33

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/16 v4, 0x28

    const/16 v5, 0x28

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    new-instance v4, Lapp/netmirror/nmv2/PipMenuClick;

    invoke-direct {v4, v0, p0}, Lapp/netmirror/nmv2/PipMenuClick;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: PiP button added to gear menu"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_end
    return-void
.end method

.method public static setHasVideo(Z)V
    .locals 2

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    sput-boolean p0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    const-string v0, "SivaPiP"

    if-eqz p0, :cond_1

    const-string v1, "has video = true"

    goto :goto_0

    :cond_1
    const-string v1, "has video = false"

    :goto_0
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static setPlaying(Z)V
    .locals 2

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sPlaying:Z

    sput-boolean p0, Lapp/netmirror/nmv2/PipHelper;->sPlaying:Z

    if-ne v0, p0, :cond_0

    return-void

    :cond_0
    const-string v0, "SivaPiP"

    if-eqz p0, :cond_1

    const-string v1, "video playing = true"

    goto :goto_0

    :cond_1
    const-string v1, "video playing = false"

    :goto_0
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
