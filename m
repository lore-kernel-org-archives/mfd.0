Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322936;
	b=3hBhUg8G3ABOF7SLAB4eQE/nChG8lPetiDye04tFKlqmJoqllbjrJ4c+DqirUj9swPQa
	 KQwK1hLYnbrWrNKV30XaAow7mQJB+JREufZk/5LyTWb/giqBs3SAAyLGonjdfDHgaqV70
	 AT9pAB8uxvNzXQRWg3s9FyCFgQT4mTv59pr1iKxTN1FTj9s3m/rDJ5zg/fML0179xxN9J
	 h2P/AXbpo3gg6l6k56+Y06AnGvSeNpWQNjDg/Qa3pJ3y+v84ZWdt/X3vlrx77XehDE9At
	 cb+jkIuSdge6/C7I+f+90gBUU8XMPN1jODqoQx8crFnYOxmMEm88Vlnjh+nvSahEDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322936;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=loHxIpfYkkm/c4CzBF4Wk5E1lIf4WHXRfyqKx6c397s=;
	b=igUNokbgECFB4IChLZn2443Hj4DoaW7Ty3IoakwOKdnbuwG4iF1CMAvLG0DkcQI2Kkcu
	 QX8sSlVR1BSOsYWmMPpsU7kQO8yl5hzJBWlI8qmowjLs52GO2dGVlA9sADOorGAksTm8M
	 xOdYnjLigqcTQQE7gKRnpN6xiVpTsidf0XhnwXkbCe/MQMNUAF0J6SXogjDaQQcShW4lH
	 QUjA7svAJrAoqB7OqMwNCLh6Sdg+5hGPgzZB4l/L/louy2S1Sj5gS1k9qIWshItcTCL9r
	 QhaPCNhpXO/IXpv4q8baU1xbibMZN1/zAL0VZJ8OXkPJ5/rS+E0mAE2KPfWn12KqAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsTgr6e8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D217606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 18:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EsTgr6e8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE861F000C1;
	Thu,  3 Dec 2026 18:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796322936;
	bh=loHxIpfYkkm/c4CzBF4Wk5E1lIf4WHXRfyqKx6c397s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EsTgr6e8uKZIKIOc4CX7meT8UquT3fbcC1iawT4RPaVuLiNbMkhtuQ7vcl47biym7
	 oDPRc8Fn83hqxH5qROprkCeNy0nsCF0liAnZzdng+92GFkaoVPfeudpkmKC/+i4BXh
	 +mwXvPWDaxJSNCI9f0Vpmf6Tc5aXGCEpk4U2bqRG8kvpyFCq3tdezZlKBdLndGK/vq
	 nWYa/yJQiWwbWGrq/Cz+YDSF0VSrvMlyNdvIvV2w/RdhQDo1b7mei8nLY0+zMjUo/W
	 9k2+vZL+4X8JhDYWsNBwVAEc11AQDKJHTEbyDVY4VFRZscP6ip6c5S+760WDyuuaZI
	 pveGZUbHDtqWQ==
Message-ID: <sashiko-outbox-248402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] mfd: rk8xx-core: Leave a warm restart to the next
 handler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nguyen Cong Thanh" <congthanh.ml.2509@gmail.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261203172934.130136-1-congthanh.ml.2509@gmail.com>
References: <20261203172934.130136-1-congthanh.ml.2509@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:35:35 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mfd: rk8xx: rk8xx_shutdown() leaves SLPPIN_DN_FUN armed on
  warm restart
- [Low] mfd: rk8xx-core: Missing Fixes tag for commit 56f216d8efbc
--

commit 9f10ed0e4b4cd736c6c26012ba636bef4e988f57
Author: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

> mfd: rk8xx-core: Leave a warm restart to the next handler
>
> On RK809 and RK817 the restart handler sets DEV_RST, which restarts the
> PMIC. It is registered at SYS_OFF_PRIO_HIGH, ahead of the PSCI handler
> (priority 129), and it runs whatever the reboot mode is.
>
> On an RK3566 board with an RK809 this loses the log of a panic. After a
> restart through this handler, by reboot or by SysRq b, /sys/fs/pstore
> was empty, while the vendor kernel of the board, which restarts through
> the firmware, kept its console log in the same ramoops region. Asking
> for a warm restart after a panic with reboot=3Dpanic_warm does not change
> that, as the handler does not look at the reboot mode.
>
> Return NOTIFY_DONE for REBOOT_WARM, so that the next handler restarts
> the system. The default mode, cold, and the other modes still restart
> the PMIC.
>
> The PMIC restart came with commit 56f216d8efbc ("mfd: rk808: Add reboot
> support to rk808.c"), whose submission noted that psci-reset was not
> reliable on RK356x at the time. This change keeps the PMIC as the
> default and only leaves it when a warm restart is asked for.
>
> Signed-off-by: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>

[Severity: Low]
This fixes the unconditional PMIC restart on warm reboot.  Should it
include:

  Fixes: 56f216d8efbc ("mfd: rk808: Add reboot support to rk808.c")

> diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> index 058cd4ed671a2..c070d3337c64f 100644
> --- a/drivers/mfd/rk8xx-core.c
> +++ b/drivers/mfd/rk8xx-core.c
> @@ -716,6 +716,16 @@ static int rk808_restart(struct sys_off_data *data)
>  	unsigned int reg, bit;
>  	int ret;
> =20
> +	/*
> +	 * Restarting the PMIC is not a warm restart. A warm restart is asked
> +	 * for to keep the memory content, for example the log of a panic in
> +	 * a ramoops region with reboot=3Dpanic_warm, so leave it to the next
> +	 * handler, such as the firmware's system reset. Every other mode
> +	 * still restarts the PMIC.
> +	 */
> +	if (data->mode =3D=3D REBOOT_WARM)
> +		return NOTIFY_DONE;

[Severity: Medium]
Does skipping DEV_RST leave RK817_SLPPIN_FUNC_MSK armed with
SLPPIN_DN_FUN across a normal warm reboot?

Unlike emergency_restart() on reboot=3Dpanic_warm, a normal warm restart
via kernel_restart() runs device_shutdown() -> rk8xx_shutdown() before
rk808_restart().  rk8xx_shutdown() unconditionally programs
SLPPIN_DN_FUN into RK817_SYS_CFG(3) without checking system_state.

Previously DEV_RST reset the PMIC and cleared this setting.  With the
PMIC left unreset, SLPPIN_DN_FUN persists into the next boot because
rk817_pre_init_reg[] never clears it (only rk8xx_resume() writes
SLPPIN_NULL_FUN).

If PMIC_SLEEP asserts or glitches during warm reset, boot, or runtime
before a suspend/resume cycle, the PMIC will power off instead of
completing the warm restart.

Guarding rk8xx_shutdown() on system_state =3D=3D SYSTEM_POWER_OFF (or
clearing RK817_SLPPIN_FUNC_MSK to SLPPIN_NULL_FUN in
rk817_pre_init_reg[]) would avoid leaving power-down armed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203172934.1301=
36-1-congthanh.ml.2509@gmail.com?part=3D1
