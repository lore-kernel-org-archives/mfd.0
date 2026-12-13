Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189030;
	b=0q7wBydTbL2945vuqjKlogPvdyKBEXH9a0s0gxk/Ld+znBGCdqk7PDiwNOWhG1OR7E5b
	 1nymvHei3Hjd28dN9LU7Uutn2a26qb0jWVPeOdavFwNi+969+hbJ5zF8XwzSFRndufPEN
	 P9wc2TUePVjR7ADNdayCYwS6uv8XjvcLZOu9nSGfDCpxX1U44n7DBPmWwXCSmtIhKCzwZ
	 yKiS9meKiKb89+9+W4E4Ikt4BokN8pZUO/3NcklKSNJpZsqL5DDtfbQXyYS75LuA0vaLe
	 t2TlU6kEYUMYWPgG5Pqs6MkgkzO8lbTwFFsY/V3+lLk8UJh4XVfpUyeoBrOGQSHszvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=caHj7T51udjqLjmPOOQcw8D0R9auxr0H4v+pC/S7V2s=;
	b=dXVBdAhcNqBq95vOwTwOtYqj2MXIId2bTe5n3JN/OYmsnKujKKl7uAypEQ1Od3TObQqw
	 VQk90BKBE5QYva+n6wnq0GnBwbH2d6XKOMSgEDqs5Vi2tJBjFB0RIMsf1XEOWUlrZPnf0
	 TUWwXs6tttXl4dA/srwnUuWkRnIKhGO4SbaSamDdXP7pNJkHfr2xYpWHfoz+ZrI39l07c
	 JTv9jB8tfwG8sn6jVNqp3TjSPL0576IXqDYdaZ78Qen1UNZIxytdMti1bME3/V2I2a3gf
	 DpOpQfIP+RfkslUZ5ZchvyMEyFyIK5zVNcZ3olPPsRB53U/VXltBtIc10uKBp9E4Vwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab5+lQKs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40B7606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 19:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ab5+lQKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710EF1F01562;
	Sun, 13 Dec 2026 19:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189030;
	bh=caHj7T51udjqLjmPOOQcw8D0R9auxr0H4v+pC/S7V2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ab5+lQKskhgq4tBPpKNSQC08jkTEaGO3gRiMcY1rH5YTYjTuuAtSm/BZeLCEAAvUQ
	 5eFJ7wkxG0i/k++0i0yMR3wfFhjbWO8CBKYfHmtBc/U0c4muBPprbDbhxJJtTCH9AB
	 2rv7DDhG+Um5rTPWB9Hc+qTrc+wfOeS3x+MDVxJRupuCBFU7A4iekAGJgVBCy1l3wT
	 ZHhE6AacoCp7JyHhUDS6nybZNoPlOn3F9WsmciZUwRshiK0u3pdydls1So3INOAFLg
	 /QieJOR5YRGZVai/PuiI4VJq92lIwKy8KtNvFvUBkfsC9W+UZi5SEkMcwdW+0jPQB2
	 +vV2oXOWeXjDQ==
Message-ID: <sashiko-outbox-267174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: rk8xx: Move the poweroff handler before
 efi_power_off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Stuebner" <heiko@sntech.de>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213190240.3476278-1-heiko@sntech.de>
References: <20261213190240.3476278-1-heiko@sntech.de>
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
Date: Sun, 13 Dec 2026 19:10:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] mfd: rk8xx: SYS_OFF_PRIO_FIRMWARE + 2 collides with
  psci_hibernate_init()
--

commit 6952af900c93c40f47c08c4646f9278b62ef74f3
Author: Heiko Stuebner <heiko@sntech.de>

mfd: rk8xx: Move the poweroff handler before efi_power_off

This commit raises the RK8xx SYS_OFF_MODE_POWER_OFF handler priority from
SYS_OFF_PRIO_HIGH to SYS_OFF_PRIO_FIRMWARE + 2 so rk808_power_off() runs
before efi_power_off().

> diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
> index 21182df45d1b6..accfc15ee3f33 100644
> --- a/drivers/mfd/rk8xx-core.c
> +++ b/drivers/mfd/rk8xx-core.c
> @@ -875,7 +875,7 @@ int rk8xx_probe(struct device *dev, int variant, unsi=
gned int irq, struct regmap
>  	if (device_property_read_bool(dev, "system-power-controller") ||
>  	    device_property_read_bool(dev, "rockchip,system-power-controller"))=
 {
>  		ret =3D devm_register_sys_off_handler(dev,
> -				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
> +				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_FIRMWARE + 2,
>  				    &rk808_power_off, rk808);
>  		if (ret)
>  			return dev_err_probe(dev, ret,

[Severity: High]
Does SYS_OFF_PRIO_FIRMWARE + 2 collide with psci_hibernate_init()?

register_sys_off_handler() requires unique non-default priorities and
returns -EBUSY on duplicates.  With CONFIG_HIBERNATION enabled and PSCI 1.3
SYSTEM_OFF2 hibernate support, psci_hibernate_init() already claims
SYS_OFF_PRIO_FIRMWARE + 2 at subsys_initcall time:

drivers/firmware/psci/psci.c:psci_hibernate_init() {
    ...
	if (psci_system_off2_hibernate_supported) {
		/* Higher priority than EFI shutdown, but only for hibernate */
		register_sys_off_handler(SYS_OFF_MODE_POWER_OFF,
					 SYS_OFF_PRIO_FIRMWARE + 2,
					 psci_sys_hibernate, NULL);
	}
    ...
}

Because the RK8xx I2C and SPI drivers probe later at device_initcall time,
devm_register_sys_off_handler() will fail with -EBUSY and abort
rk8xx_probe(), tearing down the PMIC IRQ chip and all MFD child devices.

Simply bumping rk808_power_off() to SYS_OFF_PRIO_FIRMWARE + 3 would run it
before psci_sys_hibernate() when hibernate's power_down() calls
kernel_power_off().  The priorities for EFI shutdown, PMIC power-off, and
PSCI hibernate need to be coordinated explicitly instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213190240.3476=
278-1-heiko@sntech.de?part=3D1
