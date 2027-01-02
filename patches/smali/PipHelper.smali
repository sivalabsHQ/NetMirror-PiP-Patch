.class public final Lapp/netmirror/nmv2/PipHelper;
.super Ljava/lang/Object;
.source "PipHelper.java"


# static fields
.field public static sActivity:Landroid/app/Activity;

.field public static sLoader:Landroid/view/View;

.field public static sDownloading:Z

.field public static sPendingDownload:Z

.field public static sRetryCount:I

.field public static sHasVideo:Z

.field public static sPlaying:Z

.field public static sWebView:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addMenuButton(Landroid/view/ViewGroup;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V
    .locals 8

    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, 0xcc4d4d4d

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x42c80000

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x1a

    const/16 v2, 0xc

    const/16 v3, 0x1a

    const/16 v4, 0xc

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x33

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v2, 0x0

    invoke-virtual {v1, p2, p3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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
    .locals 6

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow called"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sHasVideo:Z

    if-nez v0, :cond_0

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: no video loaded, no buttons"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const v1, 0x1020002

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-nez v2, :cond_2

    return-void

    :cond_2
    check-cast v1, Landroid/view/ViewGroup;

    const-string v2, "PiP"

    new-instance v3, Lapp/netmirror/nmv2/PipMenuClick;

    invoke-direct {v3, v0, p0}, Lapp/netmirror/nmv2/PipMenuClick;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    const/16 v4, 0x28

    const/16 v5, 0x28

    invoke-static {v1, v2, v4, v5, v3}, Lapp/netmirror/nmv2/PipHelper;->addMenuButton(Landroid/view/ViewGroup;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V

    const-string v0, "SivaPiP"

    const-string v1, "onModalShow: PiP button added to gear menu"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static onOpenUrl(Ljava/lang/String;)Z
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".mp4"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_dl

    const-string v1, ".m3u8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_dl

    const-string v1, ".mkv"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_dl

    const-string v1, "download"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_dl

    const/4 v0, 0x0

    return v0

    :cond_dl
    const-string v0, "SivaPiP"

    const-string v1, "onOpenUrl: media link -> DownloadManager"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lapp/netmirror/nmv2/PipHelper;->startDownload(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static clickPageDownload()V
    .locals 4

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "SivaPiP"

    const-string v2, "clickPageDownload: searching page for a download control"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "(function(){try{var els=document.querySelectorAll('a,button,div,span,li,i,svg');for(var i=0;i<els.length;i++){var e=els[i];var t=((e.innerText||e.textContent||'')+'').toLowerCase();var c=((e.className||'')+'').toLowerCase();var h=((e.getAttribute&&e.getAttribute('href'))||'')+'';var a=((e.getAttribute&&(e.getAttribute('aria-label')||e.getAttribute('title')))||'')+'';a=a.toLowerCase();if(t.indexOf('download')>=0||c.indexOf('download')>=0||h.indexOf('download')>=0||a.indexOf('download')>=0){e.click();return 'clicked'}}return 'notfound'}catch(err){return 'err'}})()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    new-instance v1, Lapp/netmirror/nmv2/PipHelper$4;

    invoke-direct {v1}, Lapp/netmirror/nmv2/PipHelper$4;-><init>()V

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static hideLoader()V
    .locals 2

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sLoader:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lapp/netmirror/nmv2/PipHelper;->sLoader:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    const-string v0, "SivaPiP"

    const-string v1, "loader hidden"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static requestDownload()V
    .locals 4

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-boolean v1, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    if-eqz v1, :not_downloading

    return-void

    :not_downloading
    const-string v1, "SivaPiP"

    const-string v2, "requestDownload: reading video currentSrc"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->showLoader()V

    const-string v1, "(function(){try{var v=document.querySelector('video');var cs=(v&&v.currentSrc)?v.currentSrc:'';if(cs.indexOf('http')==0){return 'U:'+encodeURIComponent(cs)}var best='';try{var rs=performance.getEntriesByType('resource');for(var i=0;i<rs.length;i++){var n=rs[i].name||'';if(n.indexOf('m3u8')>=0){best=n}}}catch(e){}if(best){return 'M:'+encodeURIComponent(best)}var s=document.querySelectorAll('video source');for(var i=0;i<s.length;i++){var u=s[i].src||s[i].getAttribute('src')||'';if(u.indexOf('http')==0){return 'U:'+encodeURIComponent(u)}}return 'NONE'}catch(e){return 'ERR'}})()"

    new-instance v2, Lapp/netmirror/nmv2/PipJsResult;

    invoke-direct {v2}, Lapp/netmirror/nmv2/PipJsResult;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public static showLoader()V
    .locals 5

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lapp/netmirror/nmv2/PipHelper;->sLoader:Landroid/view/View;

    if-eqz v1, :cond_1

    return-void

    :cond_1
    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x11

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sput-object v1, Lapp/netmirror/nmv2/PipHelper;->sLoader:Landroid/view/View;

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "Getting download link..."

    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const-string v0, "SivaPiP"

    const-string v1, "loader shown"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static onSupportShown(Z)V
    .locals 1

    if-eqz p0, :done

    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->requestStoragePermission()V

    :done
    return-void
.end method

.method public static requestStoragePermission()V
    .locals 2

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lapp/netmirror/nmv2/PipPerm;

    invoke-direct {v1}, Lapp/netmirror/nmv2/PipPerm;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static requestStoragePermissionNow()V
    .locals 6

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :have_act

    return-void

    :have_act
    const-string v1, "nm_pip_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "asked_storage"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :not_asked

    return-void

    :not_asked
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "asked_storage"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v1, "SivaPiP"

    const-string v2, "storage permission: asking user"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ge v1, v2, :modern

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :done

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v4, v2, v3

    const/16 v3, 0x1092

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    goto :done

    :modern
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v1

    if-nez v1, :done

    :try_start
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "package:"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_perm

    goto :done

    :catch_perm
    move-exception v1

    const-string v2, "SivaPiP"

    const-string v3, "storage settings intent failed"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :done
    return-void
.end method

.method public static onDownloadClick()V
    .locals 4

    const-string v0, "SivaPiP"

    const-string v1, "page Download button clicked -> open player and download"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    sput v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    const/4 v0, 0x1

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sPendingDownload:Z

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "(function(){try{var els=document.querySelectorAll('button,a,div,span,li');for(var i=0;i<els.length;i++){var e=els[i];var t=((e.innerText||e.textContent||'')+'').trim().toLowerCase();if(t.length>0&&t.length<16&&t.indexOf('play')>=0){e.click();return 'play'}}return 'noplay'}catch(err){return 'err'}})()"

    new-instance v2, Lapp/netmirror/nmv2/PipJsLog;

    invoke-direct {v2}, Lapp/netmirror/nmv2/PipJsLog;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    new-instance v1, Lapp/netmirror/nmv2/PipHelper$5;

    invoke-direct {v1}, Lapp/netmirror/nmv2/PipHelper$5;-><init>()V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static retryDownload()V
    .locals 4

    sget v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    const/16 v1, 0xf

    if-ge v0, v1, :give_up

    add-int/lit8 v0, v0, 0x1

    sput v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-eqz v0, :give_up

    new-instance v1, Lapp/netmirror/nmv2/PipHelper$5;

    invoke-direct {v1}, Lapp/netmirror/nmv2/PipHelper$5;-><init>()V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    const-string v0, "SivaPiP"

    const-string v1, "download: link not ready, retrying"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :give_up
    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->hideLoader()V

    const-string v0, "SivaPiP"

    const-string v1, "download: link not found"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static startHlsJob(Ljava/lang/String;)V
    .locals 5

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sWebView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :ck_ok

    const-string v2, ""

    :ck_ok
    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "(function(u,ck){try{u=decodeURIComponent(u.replace(/\\+/g,'%20'));function go(url,d){fetch(url).then(function(r){return r.text()}).then(function(t){var L=t.split(/\\r?\\n/);var segs=[];var durs=[];var ku='';var ki='';var vv='';for(var i=0;i<L.length;i++){var x=L[i].trim();if(!x)continue;if(x.indexOf('#EXT-X-KEY')===0){var m=x.match(/URI=\"([^\"]+)\"/);if(m){try{ku=new URL(m[1],url).href}catch(e){}}var v=x.match(/IV=0x([0-9A-Fa-f]+)/);if(v){ki='0x'+v[1]}}else if(x.indexOf('#EXTINF:')===0){durs.push(parseFloat(x.substring(8)))}else if(x.charAt(0)!=='#'){if(x.indexOf('.m3u8')>=0&&d<2){if(!vv)vv=x}else{try{segs.push(new URL(x,url).href)}catch(e){}}}}if(segs.length===0){if(vv){go(new URL(vv,url).href,d+1);return}SivaPip.jobFailed('no segments');return}var job={id:'nm_'+Date.now(),title:(document.title||'NetMirror'),videoSegUrls:segs,videoDurations:durs,videoKeyUrl:ku,videoKeyIv:ki,videoKeyMethod:ku?'AES-128':'',userAgent:navigator.userAgent,cookies:(ck||document.cookie),referer:location.href};SivaPip.startMediaDownload(JSON.stringify(job))}).catch(function(e){SivaPip.jobFailed('fetch error')})}go(u,0)}catch(e){SivaPip.jobFailed('js error')}})("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "','"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "')"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lapp/netmirror/nmv2/PipJsLog;

    invoke-direct {v2}, Lapp/netmirror/nmv2/PipJsLog;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public static jobFailed(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    const-string v0, "SivaPiP"

    const-string v1, "download job failed: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-eqz v0, :done

    new-instance v1, Lapp/netmirror/nmv2/PipHelper$4;

    invoke-direct {v1}, Lapp/netmirror/nmv2/PipHelper$4;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v1, Lapp/netmirror/nmv2/PipToast;

    const-string v2, "Download failed"

    invoke-direct {v1, v0, v2}, Lapp/netmirror/nmv2/PipToast;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :done
    return-void
.end method

.method public static startMediaDownload(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :have_act

    const-string v0, "ERR:no_activity"

    return-object v0

    :have_act
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->startDownload(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "SivaPiP"

    const-string v2, "startMediaDownload -> "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "ERR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :check_wait

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->jobFailed(Ljava/lang/String;)V

    return-object v1

    :check_wait
    const-string v2, "WAIT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :ok

    invoke-static {v1}, Lapp/netmirror/nmv2/PipHelper;->jobFailed(Ljava/lang/String;)V

    return-object v1

    :ok
    const/4 v0, 0x0

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sDownloading:Z

    return-object v1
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

    if-eqz p0, :done_hv

    sget-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sPendingDownload:Z

    if-eqz v0, :done_hv

    const/4 v0, 0x0

    sput-boolean v0, Lapp/netmirror/nmv2/PipHelper;->sPendingDownload:Z

    const/4 v0, 0x0

    sput v0, Lapp/netmirror/nmv2/PipHelper;->sRetryCount:I

    new-instance v0, Lapp/netmirror/nmv2/PipHelper$5;

    invoke-direct {v0}, Lapp/netmirror/nmv2/PipHelper$5;-><init>()V

    sget-object v1, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-eqz v1, :done_hv

    invoke-virtual {v1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :done_hv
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

.method public static startDownload(Ljava/lang/String;)V
    .locals 9

    if-nez p0, :have_url

    return-void

    :have_url
    invoke-static {}, Lapp/netmirror/nmv2/PipHelper;->hideLoader()V

    const-string v1, "http"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :blob_ok

    const-string v1, "SivaPiP"

    const-string v2, "startDownload: unsupported url (not http) - skipped"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :blob_ok
    sget-object v0, Lapp/netmirror/nmv2/PipHelper;->sActivity:Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3f

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    const-string v1, "netmirror_video.mp4"

    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NetMirror/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :try_start

    const-string v3, "download"

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/DownloadManager;

    new-instance v4, Landroid/app/DownloadManager$Request;

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    const-string v5, "NetMirror"

    invoke-virtual {v4, v5}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    const-string v5, "Download"

    invoke-virtual {v4, v5, v2}, Landroid/app/DownloadManager$Request;->setDestinationInExternalPublicDir(Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    invoke-virtual {v3, v4}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide v5

    const-string v3, "SivaPiP"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "startDownload: enqueue id="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " -> Download/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Downloading to Download/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-static {v0, v7, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :try_end
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :catch_dl

    return-void

    :catch_dl
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startDownload error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SivaPiP"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
