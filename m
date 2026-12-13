Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153550;
	b=SwIdtcHTIoNLHhgLMkZuzQvgxi0V6GFDKTTmdBMxZeWgENUrUIpo1Nw+qk8+1FptzZhS
	 t8fKdCzdsxNjUUQO+iW9SSxe0GIbUZHdFNPlod1d+2nfl67PSKvnH7e5Q5j/MVERHfWC7
	 7gFqa5sC6du3mhIJ2dAt/wbqVvrKZszsVzb6lJVqv5tZFNPnw74aar5g5s/BGnk0Ug9wU
	 z5algJcMAymrx1fUVCh/72kDWZg8KzcFhQvogmB9ThMkm+8nB+Z3yS3GM4nnG/hA7dXZH
	 GQv/3AbRHgQlZ7MgrLDPAcMKYrMjHMvILdqUXQm4EFK5f3g0Gt3L8L12lhRMrOTrk/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rGUPTn2qg4SZ8kBWyi17xtP09Qq5U0ytoFBtiq1Wkgk=;
	b=LjV/JhxsPKmJ0Sx8ixiiFz1JeFBpYrcmbk8FFPRJkEjgA7xpJZ/8hxGtCCWPaOxJKU/9
	 l5Q9hjC4/EKD81X5aekkTgwuL6VOUEN9vdTIZaW2dfJlVKqwvNGKEWeyWLJBx8PqwWjvB
	 2b8M7H58HtPr1S0uKUbBaebZYlIbzCL/MIwCgqlOo6pXWWIy4gB3/B6cg+e7sgQkYeLiX
	 5WJ3iEKxkpEBTR4Iz90Im5GCYnIGFQ9BOGC8Oe72NQyttJrnponnc4nfjYTVve2FCSafy
	 drnWG08qxpc15+P+tpSsgT+CI4OTuDcPWrhDrrqGDgMC2kstXB5EMhY+tZANjV21WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IarEBOom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12AF606A31D;
	Sun, 13 Dec 2026 09:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IarEBOom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4DB1F00936;
	Sun, 13 Dec 2026 09:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153549;
	bh=rGUPTn2qg4SZ8kBWyi17xtP09Qq5U0ytoFBtiq1Wkgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IarEBOom9hedeuNUwNpk7QYTPkkKQKBiS0Y78SuXdlbzxfGuHQUtYKbOJuZdC3sfd
	 z2bWUOa0r2OMzVIj0bcz8djiVnuNDpPOeBT+MbBL2HRJJhkHwJNmyw0Jk61eknCA8i
	 By6EhHw+6iKXoUB3YalXOOoknmS7nZQH9ufy0XmSqsHH0D3RKu+mMCBCsM6r0Mya2H
	 XGgXXlvBXuf1IAkPZYoo+hXNEXOcPy6aF1NQllLdwLVjHIsvZju5d9+99iCqSpZOo4
	 i/80/S2TGlSm171wrthbjDTzwKrHDQk9Bu19W9BblPzPpZTMxM/9PAYYQ5Fg1f7FaY
	 ffPf1vhU/R+jA==
Message-ID: <sashiko-outbox-266534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] pmdomain: mediatek: Add MT6983 power domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-6-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
 <20261213-aries-pmdomain-v1-6-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:19:09 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: mediatek: missing MT6983_POWER_DOMAIN_MD1 in mt6983
  domain table
- [Medium] pmdomain: mediatek: NULL bus_prot deref and VLP aliasing on
  MT6983
- [Medium] pmdomain: mediatek: scpsys_sram_disable() clears
  sram_bank_bits before ISO
--

commit 46f254f4b5b62749ece964e9421a0da510ab376a
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pmdomain: mediatek: Add MT6983 power domains

This commit adds the power domain definitions for the MediaTek MT6983 SoC
and registers the mediatek,mt6983-power-controller compatible in the
scpsys driver.

> diff --git a/drivers/pmdomain/mediatek/mt6983-pm-domains.h b/drivers/pmdo=
main/mediatek/mt6983-pm-domains.h
> new file mode 100644
> index 0000000000000..66a7baca3dcc0
> --- /dev/null
> +++ b/drivers/pmdomain/mediatek/mt6983-pm-domains.h
> @@ -0,0 +1,346 @@

[ ... ]

> +static const struct scpsys_domain_data scpsys_domain_data_mt6983[] =3D {
> +	[MT6983_POWER_DOMAIN_CONN] =3D {

[Severity: High]
Is MT6983_POWER_DOMAIN_MD1 intentionally missing from
scpsys_domain_data_mt6983[]?

Both the commit message and include/dt-bindings/power/mediatek,mt6983-power=
.h
advertise MT6983_POWER_DOMAIN_MD1 (ID 0), but slot 0 is left
zero-initialized here with sta_mask =3D=3D 0.

If a device tree instantiates the modem domain, scpsys_add_one_domain()
fails with -EINVAL ("undefined domain id 0") and aborts scpsys_probe(),
preventing the entire MT6983 power controller from registering.

[ ... ]

> +	[MT6983_POWER_DOMAIN_MM_PROC_DORMANT] =3D {

[ ... ]

> +		.sram_bank_offs =3D MT6983_SPM_MM_PROC_SRAM_CTRL,
> +		.sram_bank_bits =3D GENMASK(11, 8),
> +		.bp_cfg =3D {
> +			BUS_PROT_WR_IGN(VLP, GENMASK(11, 10),
> +					MT6983_VLP_PROT_EN_SET,
> +					MT6983_VLP_PROT_EN_CLR, MT6983_VLP_PROT_EN_RDY),
> +			BUS_PROT_WR_IGN(VLP, GENMASK(13, 12),
> +					MT6983_VLP_PROT_EN_SET,
> +					MT6983_VLP_PROT_EN_CLR, MT6983_VLP_PROT_EN_RDY),
> +		},
> +		.caps =3D MTK_SCPD_KEEP_DEFAULT_OFF | MTK_SCPD_SRAM_ISO |
> +			MTK_SCPD_SRAM_PDN_INVERTED,
> +	},

[Severity: Medium]
Does powering off MT6983_POWER_DOMAIN_MM_PROC_DORMANT clear
sram_bank_bits before SRAM isolation is asserted?

This is the first domain combining sram_bank_bits with MTK_SCPD_SRAM_ISO.
In scpsys_sram_enable(), sram_bank_bits are set while isolation is still
asserted and isolation is released last.  In scpsys_sram_disable(),
sram_bank_bits are cleared before isolation is asserted:

drivers/pmdomain/mediatek/mtk-pm-domains.c:scpsys_sram_disable() {
	if (pd->data->sram_bank_bits) {
		ret =3D regmap_clear_bits(scpsys->base, pd->data->sram_bank_offs,
					pd->data->sram_bank_bits);
		if (ret)
			return ret;
	}

	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_ISO)) {
		regmap_set_bits(scpsys->base, pd->data->ctl_offs, PWR_SRAM_CLKISO_BIT);
		udelay(1);
		regmap_clear_bits(scpsys->base, pd->data->ctl_offs, PWR_SRAM_ISOINT_B_BIT=
);
	}
	...
}

Disabling the VCP SRAM bank bits while the SRAM clocks and interface
signals are still un-isolated risks dormant SRAM retention corruption or
bus glitches on power-down.  Clearing sram_bank_bits after asserting
isolation would keep power-off symmetric with scpsys_sram_enable().

[ ... ]

> +static const struct scpsys_soc_data mt6983_scpsys_data =3D {
> +	.domains_data =3D scpsys_domain_data_mt6983,
> +	.num_domains =3D ARRAY_SIZE(scpsys_domain_data_mt6983),
> +	.bus_prot_blocks =3D scpsys_bus_prot_blocks_mt6983,
> +	.num_bus_prot_blocks =3D ARRAY_SIZE(scpsys_bus_prot_blocks_mt6983),
> +	.num_optional_bus_prot_blocks =3D 1,
> +};

[Severity: Medium]
Can setting num_optional_bus_prot_blocks here trigger a NULL pointer
dereference during scpsys_probe() if access-controllers is absent from
the DT?

MT6983 is the only SoC that enables the num_optional_bus_prot_blocks
check in scpsys_add_one_domain().  When access-controllers is omitted,
scpsys_probe() falls back to scpsys_get_bus_protection_legacy(), which
returns 0 with scpsys->bus_prot =3D NULL if no legacy phandles exist.

scpsys_add_one_domain() then calls scpsys_bus_protect_get_regmap(),
which dereferences scpsys->bus_prot[block_idx] without checking for NULL
and crashes during probe instead of returning -EINVAL.

If legacy mediatek,infracfg is present without access-controllers,
bus_prot_index[BUS_PROT_BLOCK_VLP] also remains 0 and aliases onto
scpsys->bus_prot[0], causing VLP domains to bypass the check and write
VLP bus-protection offsets into INFRACFG_AO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com?part=3D6
