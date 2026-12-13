Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153492;
	b=5Zu9Y2XhaG1Cj7KVF1T3/vk4aEQv20S3JuGEo0AVtA0/QK7o3E0Rwq7Ugv0nvs3fnxRr
	 cATsQH280fccEj28FKsLrHOhtKjBcwMtL/djJEu6289OadSOXFBPFNp5aHzLoHwIegrMr
	 hS1pxtXOJIB3BN5Zf6Qx2B+5PGNaWalmmEDXZSakAbs1GTWuyAKARGLjDEdQuViLUJ+rD
	 mVFyjr7LWwQFENXVb85uoXKJEsGhSL+PRpECRPNPZ5T4U6PMVP1qkIeDNs6ns2X/NbM7X
	 wS1so63F09llKLp0/uRk3qR0v9jcsjPtgovpDc0OeEp5BkPaXwA9q/sKOQzaQivUD2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RsTy7eo016Lo6gZXvLA4tB1ET51hCuIfp4KSp6G4Gq4=;
	b=ZJpjDjAlQ+bnNVuiXmURnOPl4Y2/Bkvn5w93wUVBcYH1Nw6k0PQb1640TEs6sVzamilO
	 C0pPi+mULGZJF4xH6oK6Fzqll3eayuc1A1AnQntm/ew/tcRe7SfuHp9bYvgQ94/aMyNa1
	 GlrmeN/gsHEIFIaXKb06Dqz/UaW3r55nKjjp1KJ9jxi4NkyYpGrqr+/X50mJvSovtdqsd
	 QsPf7ts19TxcJe07gCHxVUCOGkfh/lwvjeSZs0Hd5LY/SwJH/v8QcgENB4J9hRgtfz2j0
	 dtoVXFQYnzY2WGj6bka0kHS987RXGC7EGGP3POnwBTeU81zUFHKUdJswKBkDtXr9Ijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAGqvBT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B7F606A31D;
	Sun, 13 Dec 2026 09:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAGqvBT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF32C1F00936;
	Sun, 13 Dec 2026 09:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153492;
	bh=RsTy7eo016Lo6gZXvLA4tB1ET51hCuIfp4KSp6G4Gq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gAGqvBT2fBvcS9e6CJuvezLZgTMrve5RZJajMkk/rVvSj8L/1Ta90qzK3LKt66sMn
	 JEfL4okJtdpBQi1SekK2ILWCSVyAZNdlduijkRze8N0+fMgbVs8pUK8BvXxB09t2BQ
	 a3IpAcTlXXFLTi9ixtwuNY16Eb7rAat11oTSNoq+uq3Be9BfrHFUU8ry7oOIwRVay5
	 g4aLA1d1OT9ZW9xsXaneSwCNxruqGlcxLm1YztFHSk5Fu+hXcVUIXXmuUQ4KcznFRz
	 7LPkCDZj/x7oT6LgT+DR9j3w/C2ohUZtsaJoMamZAm/jLTgvJuNekEgm1PoDiYh/Ng
	 zwz2cL1+Wu4iA==
Message-ID: <sashiko-outbox-266529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] pmdomain: mediatek: Allow optional bus protection
 blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-4-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
 <20261213-aries-pmdomain-v1-4-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:18:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: mediatek: NULL deref or regmap aliasing without
  access-controllers
- [Low] pmdomain: mediatek: wrong expected count in
  scpsys_get_bus_protection() error
--

commit e67d391163aec103d0623de3e93b1a96e80cb9f5
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pmdomain: mediatek: Allow optional bus protection blocks

This commit lets MediaTek SoC data mark trailing bus protection blocks
as optional in access-controllers, falls back to mediatek,vlpcfg for a
missing VLP block, and checks during domain creation that every bus
protection block used by a domain is available.

> diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomai=
n/mediatek/mtk-pm-domains.c
> index ae2119949e1d4..663490a58b4dc 100644
> --- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
> +++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> @@ -926,6 +926,20 @@ generic_pm_domain *scpsys_add_one_domain(struct scps=
ys *scpsys, struct device_no
>  	pd->hwv_data =3D hwv_domain_data;
>  	pd->scpsys =3D scpsys;
> =20
> +	if (domain_data && scpsys->soc_data->num_optional_bus_prot_blocks) {
> +		for (i =3D 0; i < SPM_MAX_BUS_PROT_DATA; i++) {
> +			const struct scpsys_bus_prot_data *bpd =3D &domain_data->bp_cfg[i];
> +
> +			if (!bpd->bus_prot_set_clr_mask)
> +				break;
> +			if (!scpsys_bus_protect_get_regmap(pd, bpd) ||
> +			    !scpsys_bus_protect_get_sta_regmap(pd, bpd))
> +				return dev_err_ptr_probe(scpsys->dev, -EINVAL,
> +							 "%pOF: missing bus protection controller\n",
> +							 node);
> +		}
> +	}

[Severity: Medium]
Can scpsys_bus_protect_get_regmap() dereference a NULL scpsys->bus_prot
here when a devicetree omits access-controllers?

scpsys_probe() falls back to scpsys_get_bus_protection_legacy() whenever
access-controllers is absent.  That path ignores mediatek,vlpcfg and sets
scpsys->bus_prot to NULL if no legacy phandles exist, so indexing
scpsys->bus_prot[block_idx] causes a NULL pointer dereference on probe.

If a legacy property like mediatek,infracfg is present without
access-controllers, bus_prot_index[BUS_PROT_BLOCK_VLP] remains 0, so this
check aliases VLP onto bus_prot[0] and later writes VLPCFG offsets into
the wrong MMIO block.

[ ... ]

> @@ -1269,32 +1283,40 @@ static int scpsys_get_bus_protection(struct devic=
e *dev, struct scpsys *scpsys)
>  	int i, num_handles;
> =20
>  	num_handles =3D of_count_phandle_with_args(np, "access-controllers", NU=
LL);
> -	if (num_handles < 0 || num_handles !=3D soc->num_bus_prot_blocks)
> +	if (num_handles < 0 ||
> +	    num_handles < soc->num_bus_prot_blocks - soc->num_optional_bus_prot=
_blocks ||
> +	    num_handles > soc->num_bus_prot_blocks)
>  		return dev_err_probe(dev, -EINVAL,
>  				     "Cannot get access controllers: expected %u, got %d\n",
>  				     soc->num_bus_prot_blocks, num_handles);

[Severity: Low]
Should this error message report the allowed range when
num_optional_bus_prot_blocks is non-zero?

As written, an out-of-range access-controllers property logs only the
maximum soc->num_bus_prot_blocks even when fewer handles are valid.  The
%u format specifier also mismatches signed int soc->num_bus_prot_blocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com?part=3D4
