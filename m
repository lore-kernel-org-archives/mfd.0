Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421963;
	b=Rlo5WfgPCdQbULmch/CDVo+nN5Yz545vBCpnz1lo+0q2e5vACstHS7Ki1omQNChmPIRH
	 WJWMKLJQOLgcnHiKHJtwm7XfnMF7UbGXhFesv0NJts0ssUO58G9dZ/O7VykOS72JCluzw
	 sVXFM4h12j2fSZ+2ZCBa7Zsle9CmrRHV6hAMxRh17WTDq+yfXg6QRO3PvNqPgTXkWWX3c
	 VbmukKbO8BXfSVycyGxQKpFkE+0SQAcpUhMQbbBieJfomAGnWTNOets3nBeHiNnOxGjkE
	 fI06PwAy39sqj+oROVRKZdxGVvDSYILUFi0nihEr/vuBMhJXpksIWH3B2lJXs7WW0Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/71Fn0veezxIM4KkMBL0tynnM+NA0d2RMnwxRZvwqGw=;
	b=t1Kq7JiWJjHkJ7uZFleBuRz4/AL5DCG0P1sZ+0oxaIFe5cij+lxj6PIvWm1AHi5Qh+Bn
	 eGsUxWDwvl/GlJ0YrzZTyUbBDUBZQODVAzU6Jhjt6X+ah2WlDdqazypgNCYSNAhfI/S4W
	 aFz34iJROfXg/P72tqTRzApa/LGTkOi+ZIJh0SIotwTf+lNW+QOP+M3Hg3+8sAc21yXUc
	 lJQQs+kY9I3gb/Oa0DByiBhh2E5h4WUjoEGmn8um/R0pwBZpifeDzA6S+FlX0ymcciw98
	 QE+zLNUY0QFgBIsrojyi2Yp4emrgRrCJPoQzVRee8QRVOR5HCwc9Q1z5FUZCiZ2Aexw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5iEZd0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4595606A31F;
	Mon, 28 Dec 2026 01:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5iEZd0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E416C1F000D9;
	Mon, 28 Dec 2026 01:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798421963;
	bh=/71Fn0veezxIM4KkMBL0tynnM+NA0d2RMnwxRZvwqGw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5iEZd0djD3S9hEc6A/P0dWuDblqmC25mUuPuCTC4jM12LyLpa31nCmNitb5lSUdX
	 xUDpYLeNgN5vlxghD7x3zjZ/tXmoomUzXdENbsOgSGlqzrqC9AAAWxGXI/Gl4/+BVE
	 rEAJZ48uc5BMGh6YY/tbTCHYag1UWLRIbbGa6bSLVu03Irzkxy0neT+Q5QcYKo0/k8
	 DFqk2b2100Oz/sQYKKV8iaBhhP2GlPODCVFCgGAV+jKfrePwmQN4TmBbZpyuK7JPMQ
	 NkVEp/6JK3pC1M/hHyR1FWyQHp1q0rW1WRPhx6k0x6cgSVUGkScRrxPe74tnnbimuY
	 99Tp8mPGfiDOQ==
Message-ID: <sashiko-outbox-289918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] media: sophgo: Add SG2000 MIPI CSI-2 receiver
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuwei Wu" <shuwei.wu@mailbox.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, lee@kernel.org
In-Reply-To: <20261228-sg2000-camera-v1-4-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-4-f5e7c5b5377e@mailbox.org>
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
Date: Mon, 28 Dec 2026 01:39:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: sophgo: inverted async unregistration order in
  sg2000-csi2
--

commit eed8a3b9e9e34b95d6d24ac33d7c3bbd26f6a23d
Author: Shuwei Wu <shuwei.wu@mailbox.org>

media: sophgo: Add SG2000 MIPI CSI-2 receiver driver

This commit adds a V4L2 subdevice driver for the dual-MAC MIPI CSI-2 receiv=
er
and shared six-lane D-PHY on Sophgo SG2000 SoCs.

> diff --git a/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c b/dr=
ivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c
> new file mode 100644
> index 0000000000000..e6b90d5fc8041
> --- /dev/null
> +++ b/drivers/media/platform/sophgo/sg2000/csi2/sg2000-csi2.c
> @@ -0,0 +1,746 @@

[ ... ]

> +static int sg2000_csi2_async_register(struct sg2000_csi2_dev *csi_dev)
> +{
> +	unsigned int i;
> +	int ret;
> +
> +	for (i =3D 0; i < SG2000_CSI2_NUM_MACS; i++) {
> +		struct sg2000_csi2_mac *mac =3D &csi_dev->macs[i];
> +
> +		if (mac->has_sensor) {
> +			ret =3D v4l2_async_nf_register(&mac->notifier);
> +			if (ret)
> +				goto err_unregister;
> +		}
> +
> +		ret =3D v4l2_async_register_subdev(&mac->sd);
> +		if (ret) {
> +			if (mac->has_sensor)
> +				v4l2_async_nf_unregister(&mac->notifier);
> +			goto err_unregister;
> +		}
> +	}
> +
> +	return 0;
> +
> +err_unregister:
> +	while (i--) {
> +		struct sg2000_csi2_mac *mac =3D &csi_dev->macs[i];
> +
> +		v4l2_async_unregister_subdev(&mac->sd);
> +		if (mac->has_sensor)
> +			v4l2_async_nf_unregister(&mac->notifier);
> +	}
> +	return ret;
> +}
> +
> +static void sg2000_csi2_async_unregister(struct sg2000_csi2_dev *csi_dev)
> +{
> +	unsigned int i;
> +
> +	for (i =3D 0; i < SG2000_CSI2_NUM_MACS; i++) {
> +		struct sg2000_csi2_mac *mac =3D &csi_dev->macs[i];
> +
> +		v4l2_async_unregister_subdev(&mac->sd);
> +		if (mac->has_sensor)
> +			v4l2_async_nf_unregister(&mac->notifier);
> +	}
> +
> +	sg2000_csi2_async_cleanup(csi_dev);
> +}

[Severity: Medium]
Can unregistering mac->sd before mac->notifier hit BUG_ON(!mdev) when a
sensor binds concurrently?

Because mac->notifier is registered directly rather than through
sd->subdev_notifier, v4l2_async_unregister_subdev() leaves mac->notifier
active on notifier_list with its parent still pointing to the root notifier,
while tearing down mac->sd's media entity and clearing graph_obj.mdev:

CPU0                            CPU1
sg2000_csi2_async_unregister()
  v4l2_async_unregister_subdev()
    ...
    media_gobj_destroy()
      graph_obj.mdev =3D NULL
                                v4l2_async_register_subdev(sensor)
                                  ... (matches mac->notifier)
                                  sg2000_csi2_notify_bound()
                                    v4l2_create_fwnode_links_to_pad()
                                      media_create_pad_link()
                                        media_gobj_create(NULL, ...)
                                          <-- BUG_ON(!mdev)
  v4l2_async_nf_unregister()

Both sg2000_csi2_async_unregister() and the err_unregister path in
sg2000_csi2_async_register() use this order.  Unregistering mac->notifier
before mac->sd removes the notifier while mac->sd.entity is still registere=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-sg2000-cam=
era-v1-0-f5e7c5b5377e@mailbox.org?part=3D4
