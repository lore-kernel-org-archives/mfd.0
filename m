Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670515;
	b=XPbrvnrB29b2tkBP+G9JxwB8+pRBM6dkfUTEAC0C02O/Lc95gJ39RBsELFaa/M/5haWn
	 5cq5vpj/othgL34SfWuW+USPDTef09ZYKGoQBQrVDr6kaeAUVmDM6mVqGSjd1TkDOT5YW
	 Y/rfoUE9que/Gbt2CX5CvzfWQ7zdJEx98Y2EcBpoTb1MpDYov6x6BKv26bbUe7ZLPtxcm
	 2b3nYT46/4/uUZY/dmozbAkOoxMJgakL8Y78bAV9UZLZT8YW5g3KUGAYY43fXwQobcqax
	 pHv8g62z/87i6/9x/Yv/ZdiuSMS7gbABVNB6H3Qoj04FAgzqK7kmMjFODx/+6yG4B2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uhTEVuIlbulfmgWweZvaGHoEQEhJ5QDGDqC6KOmYSUc=;
	b=IVVKYowuQ/lGHCzNEXUVC7lTDkMllkUMaU8kaiEaRlECxsvp579Sp3z8e/+DURV37UWC
	 +QCFZkQ57MJ3ExkKgpmTqeKyIwJUvCDeNLwsJjqOXT5elzoxONfH9Xo5BLBg0OxhikjhG
	 ltx60Va7Je2Cdf9c/O452NiOtSJ3t+cXRzV9bEa6jzhsTEdpmFWlqP/ryhpQ9kF/IbU+6
	 zrIGC+9q4/0lPLDfQt9Dd3R9dliCierTZM3K6A24M/AMxOhz9NKYPilFP8EIneHXKQsL5
	 KddHElBRSv4icZ7n1X5nmPMTslxDi2vEyw4LSHB/jJu93Jf4IL0QJVah0gH44+4kPBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R77kmO/+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B67606A31D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 19:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R77kmO/+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A511F0093B;
	Mon,  7 Dec 2026 19:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670515;
	bh=uhTEVuIlbulfmgWweZvaGHoEQEhJ5QDGDqC6KOmYSUc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R77kmO/+bkvjw4PsuQJq9kuIMgpiMwPwE8NKZWVkXAvZMisCZbFQiWHnr3JPi4e1M
	 MawOirCulL7mYCBq/eeiAcX7yZ9R/YzPsWwSRnQPzXHFqFiGxE64Yrv6rXZfcUa9Dk
	 b4JcSPYxvEMqleLmtNQ8ewy1Vj7g0jCSDlF2mXleCfnbHYwyeZa/7hx4zA8XtbQUN7
	 8/8As8iNVWkZrjrETehLLzkRTVrc3ZFBct0tg4moMiRIGyvWpeNiROq1afz7iNkpxi
	 sRDG18OugfxZpL+qPSH2xRsDO/Zh/opJAIrqYfWJozQEgn9lS6lucSgiAi2K9yYDYl
	 lcpx20/jd0TCA==
Message-ID: <sashiko-outbox-254828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/11] mfd: cgbc: Use PLATFORM_DEVID_AUTO for child
 device registration
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGhvbWFzIFJpY2hhcmQgKGNvbmdhdGVjIEdtYkgp?= <thomas.richard@bootlin.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-6-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
 <20261207-cgbc-i2c-storage-devices-support-v9-6-4fa27a0815d3@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:08:34 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mfd: cgbc: PLATFORM_DEVID_AUTO changes cgbc-gpio chip label
  and child names
--

commit e8522cd38362645a133e6f5b68c90d3d95ce9b56
Author: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration

This commit removes the hardcoded cell IDs from the cgbc-i2c MFD cells
and switches mfd_add_devices() in cgbc_init_device() from -1 to
PLATFORM_DEVID_AUTO.

> diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
> index be5893889d0d1..1b45a1e41b036 100644
> --- a/drivers/mfd/cgbc-core.c
> +++ b/drivers/mfd/cgbc-core.c

[ ... ]

> @@ -350,8 +348,8 @@ static int cgbc_init_device(struct cgbc_device_data *=
cgbc)
>  	if (ret)
>  		goto release_session;
> =20
> -	ret =3D mfd_add_devices(cgbc->dev, -1, cgbc_devs, ARRAY_SIZE(cgbc_devs),
> -			      NULL, 0, NULL);
> +	ret =3D mfd_add_devices(cgbc->dev, PLATFORM_DEVID_AUTO, cgbc_devs,
> +			      ARRAY_SIZE(cgbc_devs), NULL, 0, NULL);
>  	if (ret)
>  		goto release_session;

[Severity: Medium]
Does switching to PLATFORM_DEVID_AUTO change the userspace-visible GPIO
chip label for cgbc-gpio?

Passing PLATFORM_DEVID_AUTO to mfd_add_devices() renames every child in
cgbc_devs[] to a dynamic <name>.<id>.auto device name.  In
drivers/gpio/gpio-cgbc.c, cgbc_gpio_probe() sets chip->label to
dev_name(&pdev->dev).

As a result, the label reported by GPIO_GET_CHIPINFO_IOCTL changes from
cgbc-gpio to a probe-order-dependent cgbc-gpio.<id>.auto, which can break
userspace matching the chip by label.

Using pdev->name (or "cgbc-gpio") for chip->label in cgbc_gpio_probe()
would preserve the existing label.  The commit message also only mentions
i2c-cgbc and omits the naming change for the other child devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-cgbc-i2c-s=
torage-devices-support-v9-0-4fa27a0815d3@bootlin.com?part=3D6
