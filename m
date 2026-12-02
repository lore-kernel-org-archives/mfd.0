Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206867;
	b=M0Ru08JtZ9BTi0CDGsqh0j9Fi+Mc53txkFIQ6uYfak58o2JlSuJpdGYqhIZm3+7APlf2
	 y77p2Fl5NTCtskjkaUgUO3jLrSdGCDvoTvY2eCK1mD2xhKjOzbQdGZujEydqvqFCWVzHq
	 CRMZ14feU3A5PtTc3ojyHUwz8gx7Ou6c54lS16+NkgQb3lB5iu2/v0j1yWwgYmVj5zpCP
	 6JStEBIBOaeaD0YsdzlsVhE02/NEAyBlRiRfpKRShfxVKp18rcwS/QVp4FVMgU9gRoZXb
	 Xi7mZVjOXq+D9PHJmJASQqWpHk9ez/Q5nCgtved+sCV2yu1WE2VAmNogxf/3ge0Eg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bD/kpLH8hZ4iaHQVF5WyNdrc60ggsWykWG06fwmOazU=;
	b=sdHHyVI9eMzz+4okTtqWs6NtvMkVlH2aTZ3Z0xnSF6f6NjFQlogZWT5l8ezQjDFs0ZDU
	 QmVHDLOUAAaMALKLQNUIfQx1V6EH745itnwWOSuJDWfBgRhHNFwAvvOpkHzkY4bAcl0BR
	 NEhetIVqWqzaew2wqbwOCIN3dpwVcZjoAbyNr4bvQlx9pm49mxZCXoWBT+t4cFluP5vdn
	 QqrNH4tDf6trMj+UnKPJPVYJyQOzJc89avdeVXGGYwnFI0SN4xPz05ovfTVeAOSAX1uyr
	 2KfSppqnInvQbkj3D8fvp5zkW/Pln/gB7wG59M9ys/dtcRUA7m9NhRWDtFrfpihmX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvZA15gh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1A9606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 10:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvZA15gh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1166E1F0089F;
	Wed,  2 Dec 2026 10:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206866;
	bh=bD/kpLH8hZ4iaHQVF5WyNdrc60ggsWykWG06fwmOazU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gvZA15gh12FzruA3zNua69JGN7zqIXIfwSQiGwy2ddu6OlF5EgT3DaiiC+pnvu2fg
	 ujK3NWa+bILqpNxbEyik2a7lYvlqD42jGSuTAs3lDSi57IhxpN8AzUxTa9jTmmKzT2
	 Y5qRn+NujCD7XMyKHR101Uy9XJ4Eu/nxG0JIDu5S2eL5/L1JMpHNYK3ApRSuQG4CD+
	 mW0KkyS4MLsotMgnmrDtmymN7Qtr1L8ckiLG3pn3YtETtmyVyJ5duY8TBndg24Et3o
	 c3DKHKSANeFNiZrUufSDm+UJguP+SOAp+42fsUzNQij471rYKtThzsxXv9DVfq9T57
	 jJuYj+MYBAN0Q==
Message-ID: <sashiko-outbox-245433@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD regulators
Reply-To: sashiko-reviews@lists.linux.dev
To: "Linus Walleij" <linusw@kernel.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 10:21:05 +0000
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
- [High] mfd: db8500-prcmu: premature EPOD regulator removal breaks
  consumer probing
--

commit 510ec597d62c96f49ee13c54a49f76350ab87dfc
Author: Linus Walleij <linusw@kernel.org>

mfd/regulator: db8500-prcmu: Remove EPOD regulators

This commit removes the DB8500 PRCMU regulator drivers, their Kconfig and
Makefile entries, and the db8500-prcmu-regulators MFD cell.

> diff --git a/drivers/mfd/db8500-prcmu.c b/drivers/mfd/db8500-prcmu.c
> index cdfcbeb2a88c7..f85901f47a972 100644
> --- a/drivers/mfd/db8500-prcmu.c
> +++ b/drivers/mfd/db8500-prcmu.c

[ ... ]

> @@ -2939,9 +2705,6 @@ static const struct mfd_cell common_prcmu_devs[] =
=3D {
>  };
> =20
>  static const struct mfd_cell db8500_prcmu_devs[] =3D {
> -	MFD_CELL_OF("db8500-prcmu-regulators", NULL,
> -		    &db8500_regulators, sizeof(db8500_regulators), 0,
> -		    "stericsson,db8500-prcmu-regulator"),
>  	MFD_CELL_OF("db8500-thermal",
>  		    NULL, NULL, 0, 0, "stericsson,db8500-thermal"),
>  };

[Severity: High]
Does removing the db8500-prcmu-regulators cell and driver break probing for
consumer drivers on this branch?

arch/arm/boot/dts/st/ste-dbx5x0.dtsi still defines the
db8500-prcmu-regulators node and references its child regulators via
epod-supply on mcde, mali-supply on gpu, and v-ape-supply on msp0..msp3.
Because those consumer drivers (mcde_probe(), lima_regulator_init(), and
ux500_msp_drv_probe()) still request these regulators,
of_regulator_dev_lookup() finds the unprobed DT regulator nodes and returns
-EPROBE_DEFER indefinitely.

In addition, drivers/pmdomain/st/ste-ux500-pm-domain.c in this tree only
defines DOMAIN_VAPE with stub callbacks, leaving db8500_prcmu_set_epod()
with no callers to power on the hardware EPOD domains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-ux500-epod=
-regulator-removal-v3-1-9778bff59110@kernel.org?part=3D1
