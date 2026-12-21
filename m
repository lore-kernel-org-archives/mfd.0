Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890231;
	b=egi2PVkD0hMycgyXX3DsGruuli6gVDlfyK3xzgYJ566JQgd1/BqR0T9dXOcL9pVGVuyQ
	 F7A5k8mVqJ/yOo2ls/OqAT5Xp2VHk5d5QRv69aT21zMn9Va7pIy4RBwnGKOS5U75XRHoC
	 lDMzdeyE17Upzxz5xMeUK7b5bR0GGA9UI7tV9kT27H4V28UYlwMVBTPlHO5m8Z18OI1lj
	 Hq0Fa5GUGbeHFRj2psy3spEe/eKj5+2NWfywsYSdBAukM51QdpcYvnTMyxnACjEyvTXAf
	 dGND/wLcDC1Tb7J/IzFwBrcrnuF55E2WgywW+Ig/mXjS/MmQqMRF+TvGxuZyxzEsJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kIwPO5oD8JyiFsMVAq6Xius2pqXjoL3wLdrxAo/6YNg=;
	b=eR1ENtoAA9Tv3WhYudQzXHB7ODJc+J8HrGfBkWjgU7imoGB17WODAOrGNAB4pTzdhHNO
	 G3hLLrgLBgkjQYnbnVtIWZd3DbTDpy0DYcN4bp4/qSOAw18BhOGHfkTL6ajuvUkPW/Hlz
	 R01hhWtMMcOW408rXllIdr6G0css+ziQf8E9PGJmenUAuZCm08pffrebqqOnaO2s/SHoi
	 jh/zrSAJsPXWUdGbak500nrBcAGia0nM65XOXfhcAcKfAIHMbcAQ4QHbYsAcswrBxmQa4
	 vmpbAxBiCPH1GTBKN56VBXD/uEQXs4YDGFzHoGoWsmPZ5J2EUP9s4XhxjEx1I81iCWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GscMEPfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C366606A31A;
	Mon, 21 Dec 2026 21:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GscMEPfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7600A1F000D9;
	Mon, 21 Dec 2026 21:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890230;
	bh=kIwPO5oD8JyiFsMVAq6Xius2pqXjoL3wLdrxAo/6YNg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GscMEPfSdNpkE+QCspYNriWjywZU7rZbp4ZFLqoKLHpzhFCPMJDCCplARedJ+GXDw
	 PtKC0xaZ6vAvQ+uW2Iej8RAWknQzTAROxjoHTxOjwAPhUPhoPtV3VL01Ry/aQJZ66E
	 ylsuOq/op8Hd0SsjfGt08c8O7JeNKgJ6GdePnqqwlEo5Y7FUqJgGzeEZtAl4NfAVkJ
	 PmlqQInYKrugLFeoHxnBwUb9CeVBTuOqNj8UbhIrpnGwU9qal1hjRzvGCLs3kfTWMA
	 1Vk4N4CaV8zDRVI7M4u5I5h8NRXGH78e7wtWWsKDYQpj0CWUSG4jmqikbJXOr2DFPb
	 gsmswB/EbX+rw==
Message-ID: <sashiko-outbox-283369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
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
Date: Mon, 21 Dec 2026 21:57:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: zx297520v3: MFD used for single-function TYPE_SOCSYS device
--

commit 3d798f4ccd1a654856de4b7e9d3a96ede53edf6a
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

mfd: zx297520v3: Add socsys to the mfd host driver

This commit adds the zte,zx297520v3-socsys compatible string to the
zx297520v3 CRM MFD driver and registers a single zx297520v3-socsys-power
child cell for it.

> diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v=
3-crm.c
> index 7c29a860be3f5..2db985bc0a4af 100644
> --- a/drivers/mfd/zte-zx297520v3-crm.c
> +++ b/drivers/mfd/zte-zx297520v3-crm.c

[ ... ]

> @@ -42,6 +43,10 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[]=
 =3D {
>  	MFD_CELL_NAME("zx297520v3-lspreset"),
>  };
> =20
> +static const struct mfd_cell zx297520v3_socsys_cells[] =3D {
> +	MFD_CELL_NAME("zx297520v3-socsys-power"),
> +};
> +
>  static int zx297520v3_crm_probe(struct platform_device *pdev)
>  {
>  	struct device *dev =3D &pdev->dev;

[Severity: Low]
Should zte,zx297520v3-socsys be registered through MFD when it only has a
single child device?

MFD is meant for devices registering multiple children across different
subsystems, not single-function devices.  Here zx297520v3_socsys_cells
only registers zx297520v3-socsys-power and the TYPE_SOCSYS path in
zx297520v3_crm_probe() sets up no shared parent resources.

Since the zte,zx297520v3-socsys DT node is a flat syscon node, the power
domain driver can bind to it directly for now and migrate to MFD without a
DT ABI change once a second subsystem child driver is added.

Also, zte-zx297520v3-crm.c is scoped to the clock and reset managers,
whereas socsys has no clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-zx29usb-v2=
-0-24b72874c3e5@gmail.com?part=3D2
