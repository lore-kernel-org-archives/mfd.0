Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152003;
	b=2Wz20np+yM5uP4oKTLjfsoM1rtzTN2YJiih5BTfNhT1fcrD+xSiomkTt+gH0qAOTOyk1
	 tyIY/T8cZYniXIuDUqazazWnZhOK3szIOHbDV0kSfxuTdQqM0BLPGvlmvyXq6MIDHSmBj
	 biy3G74dKR2WF5PjMM8pU5oTEZ/SO+qAjOXb+Px5fsURqjCMbfHcUTyzNLatp1jTRsEro
	 RcaJ573t3RryzzWrM3DohWx5hqitPd/MiVumqBDvgqjgcrO4a2itpslXj+/iQx3ckDuJ/
	 WJ4XekORBGkUO1gSgwAAZ4vn+LTKYxI9cntALO0QISTq/GYPBh+Y8IxVtRgJ/a5yKnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152003;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ONvmoB5vthekqTEMjecdKItIdY61MW1gv2x84s0/W7U=;
	b=jMYPVJWlKOsTZ0vmdOi15tULB0Z1PKtyvsWEC6EOfneJwm3rBqVgZXN9BR7K3StvjU/b
	 YRqyDESot85wV2Gd0IkwALmHWMCftAX13AdK9f9ihHghCnD6qxP9txSFxAWXX4x/QQDwJ
	 QWafapXxhfcBvXRl560WPILAVBVRkVMQHQywAzGntLaxCY6E+eb2n9S+7TSroYQ+9CnDC
	 bPbJnw98cao2h6vUCdYufuFcPAEIHSdkxUiqwDmIxdPFr07BA0H5Gt+wSTqaeKYOVTBHJ
	 vNBrCyxW1mrTSSE9PkvgSE9yCyZyvye+RWhift9FofDk9hZn+6Thb4XyP5gBnRRq7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9dbnqM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79717606A327;
	Sun, 13 Dec 2026 08:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9dbnqM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1896B1F00936;
	Sun, 13 Dec 2026 08:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152003;
	bh=ONvmoB5vthekqTEMjecdKItIdY61MW1gv2x84s0/W7U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H9dbnqM6Q8Nyjd2UQC1o7+fKn3wlb0amPR7mNy29+xGl1vGf8auQdx05Llz6UGpgW
	 l88JJSjlnLHsVz1roY8paDg7nATrCVW3gBWKg7odL9QTINaNGUtA4H8LKeBh96joF1
	 fOmgWnBx6JojIYLTxX02NMBxELYbwsU5nSurVeXAAyMO9WY/dzDctbxHKh3OrXh0zo
	 mS3fg1xY9WUUoA3dYDRixbiClLIgS9MGBPElNd6mvok4z4ubHI68IRIThFG4JD4AJ2
	 k++zPERQwr2twZD5ZiuI4RLRwqFM5b4Uj43k7XWGPX/Oh8NDvw35H5cOzFWDYAEKw/
	 c8xjzPnwUM2JQ==
Message-ID: <sashiko-outbox-266492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] pmdomain: mediatek: Support extra SRAM bank enable
 bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-2-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
 <20261213-aries-pmdomain-v1-2-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:53:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pmdomain: mediatek: scpsys_sram_enable() leaks sram_bank_bits
  on poll timeout
- [Medium] pmdomain: mediatek: scpsys_sram_disable() clears
  sram_bank_bits before SRAM_ISO
--

commit 14b62e18f72ef076312fefb8a0b4cb26dcbd161d
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

pmdomain: mediatek: Support extra SRAM bank enable bits

This commit adds optional sram_bank_offs and sram_bank_bits fields to
struct scpsys_domain_data and updates scpsys_sram_enable() and
scpsys_sram_disable() to set and clear those bits during SRAM power
transitions.

> diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomai=
n/mediatek/mtk-pm-domains.c
> index 6ec77ed0dd661..29759aee51078 100644
> --- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
> +++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> @@ -146,6 +146,13 @@ static int scpsys_sram_enable(struct scpsys_domain *=
pd)
>  	unsigned int tmp;
>  	int ret;
> =20
> +	if (pd->data->sram_bank_bits) {
> +		ret =3D regmap_set_bits(scpsys->base, pd->data->sram_bank_offs,
> +				      pd->data->sram_bank_bits);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_PDN_INVERTED)) {
>  		regmap_set_bits(scpsys->base, pd->data->ctl_offs, pd->data->sram_pdn_b=
its);
>  		expected_ack =3D pdn_ack;

[Severity: Medium]
Can scpsys_sram_enable() leave sram_bank_bits set if
regmap_read_poll_timeout() fails?

When the sram_pdn_ack_bits poll fails, scpsys_sram_enable() returns
without clearing sram_bank_bits.  scpsys_power_on() then jumps to
err_disable_subsys_clks, bypassing scpsys_sram_disable(), leaving the
bank enable bits asserted while the domain stays powered off.

> @@ -175,6 +182,14 @@ static int scpsys_sram_disable(struct scpsys_domain =
*pd)
>  	u32 expected_ack, pdn_ack =3D pd->data->sram_pdn_ack_bits;
>  	struct scpsys *scpsys =3D pd->scpsys;
>  	unsigned int tmp;
> +	int ret;
> +
> +	if (pd->data->sram_bank_bits) {
> +		ret =3D regmap_clear_bits(scpsys->base, pd->data->sram_bank_offs,
> +					pd->data->sram_bank_bits);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	if (MTK_SCPD_CAPS(pd, MTK_SCPD_SRAM_ISO)) {
>  		regmap_set_bits(scpsys->base, pd->data->ctl_offs, PWR_SRAM_CLKISO_BIT);

[Severity: Medium]
Should sram_bank_bits be cleared after asserting MTK_SCPD_SRAM_ISO
isolation instead of before it?

In scpsys_sram_enable(), sram_bank_bits is set while SRAM isolation is
still active, and isolation is only released after SRAM power-on
completes.

Clearing sram_bank_bits here before setting PWR_SRAM_CLKISO_BIT and
clearing PWR_SRAM_ISOINT_B_BIT disables the banks while clocks and
internal SRAM interfaces are unisolated, which risks bus glitches or
corrupted dormant SRAM state on domains using MTK_SCPD_SRAM_ISO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com?part=3D2
