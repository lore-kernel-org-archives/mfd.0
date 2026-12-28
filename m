Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422147;
	b=hDX8sT2GuCSP9R1WF3UtFjvhQLulEoSeNJOmLoHzZ0CLe1jrW6MuJclRWfH9nAvkLrNf
	 qXfNQ++MSJcvdCz5Nr5lGdcEyVf/BqqAWdgUZ18liYeHcJHrtgWRgwuLQ++a4iCqENiMX
	 BT2MFDN0uRrJAoYKmKoWWGbLO1/sNUGFdkdyV9eM/9jYzXbay+AvEEiYY4uAxbHJJD6X8
	 5MP2FHohCUMMafl01igpq9SA0j9El5z0k6PBR9EsK2t1xGiVi8nGSocSBzoBGPR3d3Ie/
	 U84UnPLPwdLSnjHrJsM/4ywlRUtf0jw1T2+mtvfrHmodxwHD0hJ6aI7AJRKzAwJotEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JWy8+TLV1KqeB20s6mcM10gT06LbC/njr+RCEz3EZY=;
	b=i3IkVMXyxUXFi61L3wadCdnkaExGLbNEVcIt/RMliJAquobEw1WMZJZe0TFItpUEiFKS
	 ulWudslRUV5I8edXx67hVl0JcplK814oL8GOUyf+yWBHOHu8QECu5MTcZJnAgvA4XDAJr
	 EJ2AUZk6G/UJNzunNGnJOczx+MuiqSNphVbHOQD8iToCveG5AMqkdRmERPMe/UgCIMHfl
	 0ySC+289LUvRBSiLYvmbqv8sa9otje2ZoogZadlShhiPMziEMBHwnNEruTdFAipHKgTkX
	 Dh/r1g9yxkde86/YCpxNKqGfWs6mJQx3kgTzGuN3ynQB/PeAUWkt1b8lGndEuauDkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQjOzfIR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E04E606A31F;
	Mon, 28 Dec 2026 01:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQjOzfIR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60A0B1F000D9;
	Mon, 28 Dec 2026 01:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798422146;
	bh=/JWy8+TLV1KqeB20s6mcM10gT06LbC/njr+RCEz3EZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NQjOzfIRi2qmBfH5Gc2hRzTJ7YWcT5od61+usiERarho3LaQxz5J7T9yq+pDFcvFT
	 76dKd9U97HjD+FTwKiAIgHsmWGuDDP8/SPDDsbmay5Frgq5a92LLEzRZI9jlD/fL4x
	 rdLy9TvSqJFUsCOXWFvdZc8vI6ft6TgHHS1rvFAmHohiC6peX7TWAnFRVfftbaaoWd
	 3Kh0HH5nCj1Z/EIiBQcZZLPNXGa5aD3gIT6z6gxyKQhl+uR7w/V/8gD0vxYfo2nsv4
	 h5TvYue2Ki7tVQlHpWIleglwsKdAS3B0ILSsqvCyV0yBXtnEqpLxqocve5yfUdCUZ0
	 ZoHFdSkXvo60g==
Message-ID: <sashiko-outbox-289919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/7] media: sophgo: Add SG2000 ISP RAW capture driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuwei Wu" <shuwei.wu@mailbox.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, lee@kernel.org
In-Reply-To: <20261228-sg2000-camera-v1-5-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-5-f5e7c5b5377e@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 01:42:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: sophgo: lockless remote pad lookup and UAF in capture
  streaming ops
- [Medium] media: sophgo: incomplete front-end stop and idle check
  during stream quiesce
- [Medium] media: sg2000-isp: unregister async notifier before capture
  video devices
- [Low] media: sophgo: mix goto and scoped_guard() in
  sg2000_capture_start_streaming()
--

commit 6c193c05b5bb61df04eb4f03a9ccf3574f252650
Author: Shuwei Wu <shuwei.wu@mailbox.org>

media: sophgo: Add SG2000 ISP RAW capture driver

This commit adds a V4L2 and Media Controller driver for the RAW capture
front ends of the Sophgo SG2000 ISP, exposing two video capture nodes for
FE0 and FE1 that write linear Bayer RAW10 input to memory as packed
RAW12P.

> diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.=
c b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.c
> new file mode 100644
> index 0000000000000..259780b682c58
> --- /dev/null
> +++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-capture.c
> @@ -0,0 +1,637 @@

[ ... ]

> +		if (frame_done) {
> +			if (cap->stopping) {
> +				complete(&cap->last_frame_done);
> +			} else {
> +				if (cap->frame_error)
> +					state =3D VB2_BUF_STATE_ERROR;
> +				done =3D sg2000_capture_finish_frame(cap);
> +			}
> +		}

[ ... ]

> +static void sg2000_capture_quiesce(struct sg2000_capture *cap)
> +{
> +	unsigned long left;
> +
> +	scoped_guard(spinlock_irqsave, &cap->qlock)
> +		cap->stopping =3D true;
> +
> +	left =3D wait_for_completion_timeout(&cap->last_frame_done,
> +					   msecs_to_jiffies(SG2000_EOF_MS));
> +
> +	scoped_guard(spinlock_irqsave, &cap->qlock) {
> +		cap->stopping =3D false;
> +		cap->streaming =3D false;
> +		sg2000_isp_fe_stop(cap);
> +		sg2000_isp_top_stop(cap);
> +	}
> +
> +	synchronize_irq(cap->isp->irq);
> +	if (!left)
> +		sg2000_isp_fe_recover(cap);
> +}

[Severity: Medium]
Can CSIBDG be disabled mid-frame and left busy here when stopping a
stream?

sg2000_capture_stop_streaming() calls sg2000_capture_quiesce() before
v4l2_subdev_disable_streams(), so upstream frames keep arriving.  When
frame_done fires with cap->stopping set, sg2000_isp_capture_irq() wakes
the waiter without calling sg2000_isp_fe_stop():

CPU0                               <hardirq>
sg2000_capture_quiesce()
  wait_for_completion_timeout()
                                   sg2000_isp_capture_irq()
                                     complete(&cap->last_frame_done)
  (scheduling delay > VBLANK)      /* CSIBDG still enabled, next */
                                   /* frame starts               */
  sg2000_isp_fe_stop(cap)          <-- stops CSIBDG mid-frame
  synchronize_irq()
  if (!left) /* false, skipped */

Because wait_for_completion_timeout() returned non-zero,
sg2000_isp_fe_recover() is skipped and SG2000_CSIBDG_CH0_IDLE_STATUS is
never checked before freeing cap->scratch and returning VB2 buffers.
This can leave the channel wedged or allow active DMA to outlive buffer
teardown when the other channel keeps runtime PM active.

Calling sg2000_isp_fe_stop() directly in the cap->stopping branch of
sg2000_isp_capture_irq() and calling sg2000_isp_fe_recover()
unconditionally after synchronize_irq() (it already returns immediately
when idle) would close this window.

[ ... ]

> +static int sg2000_capture_start_streaming(struct vb2_queue *queue,
> +					  unsigned int count)
> +{
> +	struct sg2000_capture *cap =3D vb2_get_drv_priv(queue);
> +	struct sg2000_isp *isp =3D cap->isp;
> +	struct media_pad *src_pad;
> +	struct v4l2_subdev *src_sd;
> +	int ret;
> +
> +	src_pad =3D media_pad_remote_pad_unique(&cap->pad);
> +	if (IS_ERR(src_pad)) {
> +		ret =3D PTR_ERR(src_pad);
> +		goto err_buffers;
> +	}
> +	src_sd =3D media_entity_to_v4l2_subdev(src_pad->entity);
> +
> +	ret =3D video_device_pipeline_alloc_start(&cap->vdev);
> +	if (ret)
> +		goto err_buffers;
> +
> +	ret =3D sg2000_capture_alloc_scratch(cap);
> +	if (ret)
> +		goto err_pipeline;
> +
> +	ret =3D pm_runtime_resume_and_get(isp->dev);
> +	if (ret < 0)
> +		goto err_scratch;
> +
> +	ret =3D v4l2_subdev_enable_streams(src_sd, src_pad->index, BIT_ULL(0));
> +	if (ret)
> +		goto err_pm;
> +
> +	reinit_completion(&cap->last_frame_done);
> +	cap->sequence =3D 0;
> +	cap->frame_error =3D false;
> +
> +	scoped_guard(spinlock_irqsave, &cap->qlock) {
> +		dma_addr_t addr =3D sg2000_capture_next_buffer(cap);
> +
> +		sg2000_isp_top_start(cap);
> +		sg2000_isp_fe_start(cap, addr);
> +		cap->streaming =3D true;
> +	}

[Severity: Low]
This isn't a bug, but sg2000_capture_start_streaming() mixes goto-based
error unwinding with scoped_guard().  Using explicit
spin_lock_irqsave()/spin_unlock_irqrestore() (or converting the whole
function to scope-based cleanup) would match the cleanup API convention.

[ ... ]

> +static void sg2000_capture_stop_streaming(struct vb2_queue *queue)
> +{
> +	struct sg2000_capture *cap =3D vb2_get_drv_priv(queue);
> +	struct media_pad *src_pad =3D media_pad_remote_pad_unique(&cap->pad);
> +	struct v4l2_subdev *src_sd;
> +	int ret;
> +
> +	sg2000_capture_quiesce(cap);
> +
> +	if (!IS_ERR(src_pad)) {
> +		src_sd =3D media_entity_to_v4l2_subdev(src_pad->entity);
> +		ret =3D v4l2_subdev_disable_streams(src_sd, src_pad->index,
> +						  BIT_ULL(0));

[Severity: Medium]
Can sg2000_capture_stop_streaming() dereference a freed src_pad and
src_sd after sg2000_capture_quiesce()?

src_pad is looked up before sg2000_capture_quiesce() sleeps for up to
500 ms.  If sg2000-csi2 is unbound via sysfs during that window, its
subdev and device memory are torn down before the cached pointer is used:

CPU0                               CPU1
sg2000_capture_stop_streaming()
  src_pad =3D media_pad_remote_pad_unique()
  sg2000_capture_quiesce()
    wait_for_completion_timeout()
                                   sg2000_csi2_remove()
                                     sg2000_csi2_async_unregister()
                                     sg2000_csi2_pm_disable()
                                     sg2000_csi2_subdev_deinit()
                                     devres frees sg2000_csi2_dev
  src_sd =3D media_entity_to_v4l2_subdev(src_pad->entity)
  v4l2_subdev_disable_streams(src_sd, ...)
                                   <-- use-after-free

Both sg2000_capture_start_streaming() and sg2000_capture_stop_streaming()
also call media_pad_remote_pad_unique(&cap->pad) without holding
isp->media_dev.graph_mutex (and before video_device_pipeline_alloc_start()
in start_streaming()).  That walks cap->vdev.entity.links locklessly and
races with media_create_pad_link() adding a zeroed backlink during async
bind and __media_entity_remove_link() unlinking and freeing it on unbind.

> diff --git a/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c b/=
drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c
> new file mode 100644
> index 0000000000000..338c0ea6bbf34
> --- /dev/null
> +++ b/drivers/media/platform/sophgo/sg2000/isp/sg2000-isp-dev.c
> @@ -0,0 +1,472 @@

[ ... ]

> +static void sg2000_isp_remove(struct platform_device *pdev)
> +{
> +	struct sg2000_isp *isp =3D platform_get_drvdata(pdev);
> +
> +	sg2000_isp_captures_unregister(isp);
> +	sg2000_isp_async_nf_unregister(isp);
> +	sg2000_isp_pm_disable(&pdev->dev);
> +}

[Severity: Medium]
Can unregistering the capture devices before the async notifier trigger a
BUG_ON(!mdev) panic in media_gobj_create()?

When no userspace file descriptor is open, sg2000_isp_captures_unregister()
immediately runs v4l2_device_release(), which unregisters the capture
media entity and clears vdev->entity.graph_obj.mdev to NULL.  Because
isp->notifier is still registered until sg2000_isp_async_nf_unregister(),
a concurrently probing upstream CSI-2 subdevice can bind in that window:

CPU0                               CPU1
sg2000_isp_remove()
  sg2000_isp_captures_unregister()
    vb2_video_unregister_device()
      ...
        media_gobj_destroy()       /* entity.graph_obj.mdev =3D NULL */
                                   v4l2_async_register_subdev()
                                     sg2000_isp_notify_bound()
                                       v4l2_create_fwnode_links_to_pad()
                                         media_create_pad_link()
                                           media_gobj_create(NULL, ...)
                                           <-- BUG_ON(!mdev)
  sg2000_isp_async_nf_unregister()

If all async connections finish binding in the same window,
sg2000_isp_notify_complete() can also register subdev nodes during device
removal.

Note that simply swapping the two calls is not sufficient while streaming
is active, because sg2000_capture_stop_streaming() looks up the upstream
subdev via the media link that sg2000_isp_async_nf_unregister() removes;
active queues need to be stopped (or the bound upstream subdev tracked
directly) before unregistering the notifier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-sg2000-cam=
era-v1-0-f5e7c5b5377e@mailbox.org?part=3D5
