Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152485;
	b=OD7s4lpqAHxa3MKtydvp/Vc9Nd8gTXYyYZRd7CjJdXIxfMOSSkeU22ihWmUCC9p3Zmfh
	 Le7Rb5zHUfSvoXXmJuci22lu4oNcLqllVa52+xXsvr9ZSvgs0ME7xO9Gk2rVycgqmrPOP
	 UHWOwh9upp4ibvmVhkKZ6ZLihe4jattTtF50E5lLsvp7PNyEkW4kpqypNj/uXJD0Cc6l7
	 OAcVwvtnHLrz9De2GucXQey93Za3DAnuVKuLvjsA2mx4/aeLYyvZP8Dh6oBUw3p/AEF31
	 4/TLt3MfEz07MCOzwmArTDSUdGTh80w5WrIhwZ4gUeLDiSln9jUeRJuITUBYFqZq7OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tVnG0MaC/NOfjk6wNjyU248vbC4TIlAj7ppCsQq6f+A=;
	b=dC2cs5hXCc3nnALfJaiaRSIEw7x+Au6Wa88dw8Rz6VzjrM/ZuPoyrMD74Ll9kIsS0j6n
	 ZnlpBBnYTgRr1Wn1k2CQJL6YxNwZypG78KVNwkr+xtYn2UkFGfZr42Uq4DMzMCmKKfNVT
	 eR2/dIHTbILeOto+CQPIj5qhj6LaFZWn7HRz3vxUlqKlO4FdSuQz6fQlkGKYM7Ce1xnHR
	 FpM3Azm88CrkAshKwEb5nzusMn3U+xT0bgOTpULZKDS+nCFibqokIIh72xqoxEZUwx8Nc
	 dFFqU8FYkRkau8QNWdfyScmYBtrFFNkpNkzPsZknSaeTd0zIIuWUTWhyKosFMhVSD1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYh5gp+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE30606A31D;
	Sun, 13 Dec 2026 09:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYh5gp+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32B81F00936;
	Sun, 13 Dec 2026 09:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152485;
	bh=tVnG0MaC/NOfjk6wNjyU248vbC4TIlAj7ppCsQq6f+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TYh5gp+NUgJal8b6KVkd8mL8m78Y2AVrxNNbg3+L/ax5GIWcwMVVDXLav0fEdou2r
	 eXW7FoK37BvnqBedMboH27p89IDXhPLLyTlObhsBBH4WC/rwv09qOWxOdrzYQkNr8Q
	 s5ONk+heiUSNRFduumCW+EGwkldU2OjTfwvrcQpMZbxZagnmMvXSK2//DMOSrE5d/1
	 UoIfHQzWX8h8mTWqPVTe1m/ZsPy/VOK7NuPJc2CWBG7YuvSBrm/Y/7XhL7z7iduVKS
	 AuyQ9EFpYKi4NHyWPAXrbsKQU9E8rAeWZhEV5vbS0A/qXi9cPeWtOb2IZbeHZk001i
	 0FjJWuyOh+uIg==
Message-ID: <sashiko-outbox-266513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] pmdomain: mediatek: Undo the bus protection of a
 failed power off
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-3-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
 <20261213-aries-pmdomain-v1-3-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:01:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: mediatek: scpsys_bus_protect_disable() stops
  rollback on error
- [Low] pmdomain: mediatek: missing Fixes trailer on bus-protection
  rollback fix
--

commit f1e38011efbca9825583b825c41d299a630ea955
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

> pmdomain: mediatek: Undo the bus protection of a failed power off
>
> When enabling one of the bus protection steps of a domain times out
> during power off, scpsys_power_off_internal() returns the error and
> genpd keeps the domain on, but the bus protection steps that were already
> enabled stay so. The domain is then on, but with part of its bus
> isolated from the rest of the system.
>
> That happens on MT6983 when the VDE1 video decoder domain is powered off
> while its SMI arbiter can't acknowledge the protection request:
>
>   vdec1: bus protection 0x100000 at 0xc1c failed: -110 (rollback 0)
>
> Disable the protection steps already enabled when a later one fails,
> in reverse order, so the domain stays usable.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

[Severity: Low]
This fixes a bug in the multi-step bus protection loop.  Should this
include:

  Fixes: 916d6d71ba56 ("soc: mediatek: pm-domains: Add bus protection proto=
col")

> diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomai=
n/mediatek/mtk-pm-domains.c
> index 29759aee51078..ae2119949e1d4 100644
> --- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
> +++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c

[ ... ]

> @@ -288,6 +290,14 @@ static int scpsys_bus_protect_enable(struct scpsys_d=
omain *pd, u8 flags)
>  			ret =3D scpsys_bus_protect_clear(pd, bpd);
>  		else
>  			ret =3D scpsys_bus_protect_set(pd, bpd);
> +		if (ret && rollback) {
> +			int undo =3D scpsys_bus_protect_disable(pd, flags, i);
> +
> +			dev_warn_ratelimited(pd->scpsys->dev,
> +					     "%s: bus protection %#x at %#x failed: %d (rollback %d)\n",
> +					     pd->genpd.name, bpd->bus_prot_set_clr_mask,
> +					     bpd->bus_prot_sta, ret, undo);
> +		}
>  		if (ret)
>  			return ret;
>  	}
> @@ -295,9 +305,9 @@ static int scpsys_bus_protect_disable(struct scpsys_d=
omain *pd, u8 flags)
>  	return 0;
>  }
> =20
> -static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags)
> +static int scpsys_bus_protect_disable(struct scpsys_domain *pd, u8 flags=
, int last)
>  {
> -	for (int i =3D SPM_MAX_BUS_PROT_DATA - 1; i >=3D 0; i--) {
> +	for (int i =3D last; i >=3D 0; i--) {
>  		const struct scpsys_bus_prot_data *bpd =3D &pd->data->bp_cfg[i];
>  		int ret;

[Severity: Medium]
Can scpsys_bus_protect_disable() abort the rollback early and leave earlier
bus protection steps enabled?

Rollback starts at the failing step i, and scpsys_bus_protect_disable()
returns immediately on the first error.  When step i polls bus_prot_sta on
disable (entries without BUS_PROT_IGNORE_CLR_ACK, or BUS_PROT_INVERTED), a
second timeout on that arbiter exits before clearing steps i - 1 down to 0.

Because genpd keeps the domain on when power_off() returns an error, those
earlier steps remain asserted and the domain stays bus-isolated.  During
rollback, continuing best-effort through index 0 while recording the error
would avoid leaving earlier steps asserted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com?part=3D3
