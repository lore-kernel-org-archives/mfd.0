Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607967;
	b=isD3ZnE7bhV6kHzh3NDbqbdlHqAQ6YfNz8rdIhaTya9uI2wRUP4IfDJJ4BawI73t7Fc+
	 QEqIrMZO8SgKq+jxaAMVD3I+/HwtYtpJU8+g0npbMm8oAZkfviIVlAyiXRmc+ngwA3/gs
	 6ER/r+WpguujVrfYllyw6fXbKpc11zx+ZVCwegmTVWHuVAnOJG5XkkP2eq98SJ6jbC77w
	 GXdHgJnBxvNru++07cZz8+vRhmMHj4UE/hrZqYx0hWUdEk/qVh53Jp1RoRfiBshYbAuqW
	 naTrQOqznLAPMIpdZ54Rb8UzttMpl0JSE6K9pTGXtHifGZFLi2U+2+3V0/gGI46aL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jxHtOOhP/hrR9YXAP7omLrjBOcZg769t8eSYjCQ9ieI=;
	b=opzr++NzKcBjTFg5kNzKVG2X1r1DZ2vposaIAMpA8v61wDlB6ecSP8FKn32xglWLp0/y
	 0X1gKKI5nFXRqUI9GzXm5mSGQPQpJNfZY0sFj7n/0wRKPfcAJP6c1AgsADUNC/lWWJUjt
	 pzaRazaVhYIgh2BbfP8xGkh8dLfbzDlnVsI6YDfAIA1/kc5WCXkWlaveUKG0jKDlpCiRG
	 7C3BXL1Qgr5IXpmZvbboUxBVBxr+HGqwP7pH7S52jxBwRyI2qQg1oboX6IaPmkzqcnf2H
	 dCi24VyDNVukTr0r2iFNvu4HqIO7GYTclmtklm65Y7APtoghxHPNdinQEe5n8mexr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHw2RKeG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CE7606A684;
	Fri, 18 Dec 2026 15:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHw2RKeG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E56DA1F000DB;
	Fri, 18 Dec 2026 15:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607967;
	bh=jxHtOOhP/hrR9YXAP7omLrjBOcZg769t8eSYjCQ9ieI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nHw2RKeGC4+XGNYpe9BwaBRj6dYLBNlpnlLoLLZEv9B/nfGEx0Nhg+vPZ1RptpobP
	 Gn1IzU5eCUiuhKo8GBegjhClMKXzl3ugW6/ut2s/RXr0E1gRKyIh5TkNcmPW7kvaMM
	 8uI0kuVhSRMF0ZAtQQcYxJg2+k8l74sloXb80K1AbRw7whvOYYA2OHBbrd9/bQyDB0
	 BHFXCExsYs2Z0qoep9aIxLG17h1mueojSxUKkDyoYUnpbBnpCtlRbDkJsDo6baaW9V
	 kiUC6qoBxzPoVIPn/CJFlGNZcNueNaypMMxbaV47chYvBBg8bbnQZAxMNH+7AkAe0o
	 VCXgu1LsFN0yA==
Message-ID: <sashiko-outbox-278031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG
 voltage range support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218152022.13561-6-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
 <20261218152022.13561-6-jerrysteve1101@gmail.com>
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
Date: Fri, 18 Dec 2026 15:32:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] regulator: bq257xx: restore_field rollback ignored for
  out-of-range DAC
--

commit 81bacfad98b4e35bb9490f60ea687d9b690961a4
Author: Jun Yan <jerrysteve1101@gmail.com>

regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support

This commit adds two-range OTG voltage getter and setter callbacks and
regulator descriptors for the SC8886 and SC8886S variants in the bq257xx
regulator driver.

> diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq=
257xx-regulator.c
> index 577b277efd7fc..a1876a355aa68 100644
> --- a/drivers/regulator/bq257xx-regulator.c
> +++ b/drivers/regulator/bq257xx-regulator.c

[ ... ]

> @@ -73,6 +75,153 @@ static int bq25703_vbus_disable(struct regulator_dev =
*rdev)

[ ... ]

> +static int sc8886_vbus_set_voltage_sel(struct regulator_dev *rdev,
> +				       unsigned int sel)
> +{

[ ... ]

> +	if (!new_low_range) {
> +		/*
> +		 * Moving to the high range: write the DAC first so the
> +		 * intermediate voltage is 1.28 V below the target instead of
> +		 * 1.28 V above the old output.
> +		 */
> +		ret =3D regmap_update_bits(regmap, BQ25703_OTG_VOLT,
> +					 SC8886_OTG_VOLT_MASK,
> +					 FIELD_PREP(SC8886_OTG_VOLT_MASK,
> +						    field));
> +		if (ret)
> +			return ret;
> +
> +		ret =3D regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
> +					 SC8886_OTG_RANGE_LOW, 0);
> +		if (ret)
> +			goto restore_field;
> +
> +		return 0;
> +	}

[ ... ]

> +restore_field:
> +	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
> +			   SC8886_OTG_VOLT_MASK,
> +			   FIELD_PREP(SC8886_OTG_VOLT_MASK, old_field));
> +	return ret;
> +}

[Severity: Low]
Can restore_field revert BQ25703_OTG_VOLT when old_field is out of range?

As noted in sc8886_vbus_get_voltage(), the hardware ignores out-of-range DAC
commands, including the 0x00 reset value.  If SC8886_OTG_RANGE_LOW is set
with BQ25703_OTG_VOLT at 0x00 and a request above otg_low_max_uv fails on t=
he
BQ25703_CHARGE_OPTION_3 write, the rollback write is a no-op.

BQ25703_OTG_VOLT then stays latched at the newly written low-range value
(1.28 V below target) despite returning an error, so later
sc8886_vbus_get_voltage() calls report that unintended voltage instead of
-ENOTRECOVERABLE.

When old_field is out of range, no active voltage can overshoot, so clearing
SC8886_OTG_RANGE_LOW before writing BQ25703_OTG_VOLT would let restore_range
cleanly revert on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218152022.1356=
1-1-jerrysteve1101@gmail.com?part=3D5
