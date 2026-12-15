Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344838;
	b=FrlmsfQfkCAjPwAv8HbpRQ62520MsG92is/BPUWBIU6+0TignxKbbS59SevJzEo3mGmc
	 50a5NxvQl0jg9TJUBCJtIKz8TTfep9aF2VzhoJHLhyuxcUpvbRw7bndRUrSHBkymTteq0
	 WD/WuKaEOgf5BNmnmS5kigUJN83pu8JSBf/F/27RTeVzRALOY6KIKobeNS+LM6iX1eDeN
	 9hO1OfgnPvWzeF7h5XtggGGN3qU3b2Qu6yycDb5zTmpAHt8oJ6rJNMwtPvymM3lzoqD1g
	 IKioO4+bQk99u9kzh+/lVnVeO/C2JjXf98fp8x94y9ggBs9g/bIJOedxynOukrPJ/yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4NBzmeBEa5t6HHt7E2VH3RYr4WqtCnE0mUT8lOOxVKk=;
	b=BJrtgH+FEkkbCqtyHF2LRvte9VABnOf/ZwY6Nfz6rwk5yGHDUX6wyOgJThlUbdVVMdOG
	 CVdN+VWcjqSRslYnqn1ti9iG/G8ic/+N3Nt0UX+NlV+J/7z2Kvjah+ClQg6FsO3ADsCwi
	 n8zXkUqmLgaKYYpgIExOfJNM+U5Kx8cxDAIMjiFtuXczH42WBBFFQ3qGmpI+A0cqA7kRH
	 WBPOBfRjXf6TtT64M/Wl4eYbEt2yqCG5+4UUCUxZENJXUHAiLgs/SPzmWRwBzk+6OfaWP
	 JtVg5D3jl8HbMhRHlmhBQuH6hGM9hSLI2a8sU8E1N0flCS4ZDKJrdkgBfLd+3uKNG/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irPEbrEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FDC606A31D;
	Tue, 15 Dec 2026 14:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=irPEbrEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954601F00936;
	Tue, 15 Dec 2026 14:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344837;
	bh=4NBzmeBEa5t6HHt7E2VH3RYr4WqtCnE0mUT8lOOxVKk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=irPEbrEpmY0iQ2LM6VG4YwlGWeQnyCztVWDqhguw1mSoIM8G23mLR2jSdIfC+E2pn
	 x1IOkSoWpriSzCFrBd9mZBllYuNIn0YAls/AwOAD3OEl4kiXf5GT68wNKMr+M6G9iN
	 yF/d7mYu89+/pzE3l3Ig2Qkup6grmcDruLGMkLnmI21E8Uv5XJBdwzdb8Fd9MSvPfo
	 CnPbHQhovxBN+abBLeydQqejqsAynvV0eGWmo/OZbxqawQfddYjE2O/nfcyb+Rtp4m
	 zmR2/8o1W4o8ono2qbxj+dbN6f234pqMdL2ibB2EvhhZXp3RIyG9HXyFK/1ejyA+J8
	 kyVNCfO4wwTiw==
Message-ID: <sashiko-outbox-270808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG
 voltage range support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215141210.617139-6-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com>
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
Date: Tue, 15 Dec 2026 14:27:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] regulator: bq257xx: unclamped 12-bit DAC field in
  sc8886_vbus_get_voltage()
- [Low] regulator: bq257xx: inaccurate comment on high-to-low range
  switch voltage
--

commit 556c70cbff70381b2dc1cc77a45633d7abb7b301
Author: Jun Yan <jerrysteve1101@gmail.com>

regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support

This commit adds two-range OTG voltage getter and setter callbacks and
regulator descriptors for the SC8886 and SC8886S chargers in the bq257xx
regulator driver.

> diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq=
257xx-regulator.c
> index 577b277efd7fc..f45c149703320 100644
> --- a/drivers/regulator/bq257xx-regulator.c
> +++ b/drivers/regulator/bq257xx-regulator.c

[ ... ]

> @@ -73,6 +75,142 @@ static int bq25703_vbus_disable(struct regulator_dev =
*rdev)
>  	return regulator_disable_regmap(rdev);
>  }
> =20
> +/*
> + * The SC8886/SC8886S OTG voltage DAC has an extra range-select bit:
> + * depending on it, the programmed value either maps directly to the out=
put
> + * voltage or is offset by a fixed DC voltage. The setter translates the
> + * regulator selector to the DAC field; the getter returns the actual ou=
tput
> + * voltage.
> + */
> +static int sc8886_vbus_get_voltage(struct regulator_dev *rdev)
> +{
> +	struct regmap *regmap =3D rdev_get_regmap(rdev);
> +	unsigned int field, option3;
> +	int ret;
> +
> +	ret =3D regmap_read(regmap, BQ25703_OTG_VOLT, &field);
> +	if (ret)
> +		return ret;
> +	field =3D FIELD_GET(SC8886_OTG_VOLT_MASK, field);
> +
> +	ret =3D regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The low range stores the voltage directly in DAC steps; the high
> +	 * range stores it relative to the fixed offset.
> +	 */
> +	if (option3 & SC8886_OTG_RANGE_LOW)
> +		return field * SC8886_OTG_VOLT_STEP_UV;
> +
> +	return SC8886_OTG_VOLT_OFFSET_UV +
> +	       field * SC8886_OTG_VOLT_STEP_UV;
> +}

[Severity: Low]
Should sc8886_vbus_get_voltage() clamp the DAC voltage to
[SC8886_OTG_VOLT_MIN_UV, pdata->otg_low_max_uv] before adding
SC8886_OTG_VOLT_OFFSET_UV?

SC8886_OTG_VOLT_MASK spans 0 to 32.76 V, wider than the 3.00-19.52 V
(SC8886) and 3.00-22.72 V (SC8886S) low-range limits.  If BQ25703_OTG_VOLT
holds an out-of-range code from reset or firmware, this reports a value
outside the regulator range and can trigger reprogramming during probe.

[ ... ]

> +	/*
> +	 * Moving to the low range: change the range bit first so the
> +	 * intermediate voltage is below the target as well.
> +	 */
> +	ret =3D regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
> +				 SC8886_OTG_RANGE_LOW,
> +				 SC8886_OTG_RANGE_LOW);

[Severity: Low]
Is this comment accurate about the intermediate voltage staying below the
target?

Setting SC8886_OTG_RANGE_LOW first drops the output to V_old - 1.28 V
while BQ25703_OTG_VOLT still holds old_field.  Whenever V_old exceeds
V_new + 1.28 V (e.g. 5.00 V to 3.00 V passes through 3.72 V), that
intermediate voltage is above the target.

The write order keeps the intermediate voltage below V_old to avoid
overshooting rather than below the target; the commit message has the
same wording.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141210.6171=
39-1-jerrysteve1101@gmail.com?part=3D5
