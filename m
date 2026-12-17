Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547398;
	b=Q3I76KjWNtQ8m36yI8bGX5Y7BLJTiNY7NQpPhYeMo+QTqQ/DM1vuXJaQth5Gk/V5Ik2a
	 aKEYs5L3aHyLRoud9jjdr6O8AAhyuhPTui6u6j3OgT6HqcZHnjUzLsedUS0RoIi7SadLC
	 /cy/G7bxt0zvZ5vbnP+ZRYQvVuhBN5xmYKyfze74rI4306FPbCx/c9P1eA4UAe1wpn1jX
	 24MenTEPujqflV9jMC22dzej3wEwlcW5AFBVskFLSp8s6WxhWhlinlf3LpJYsaKZmnM9O
	 Ys2ZMcroPQn0ZmSGjZE5WMQENCvH0S4GsY0F6RNtFRuc8B/zAJ5YtQmKl6Cjz3DJGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VxH6Ik4af8gDHe07h7LXpX0IHcrwsT620E2SV0rVcSs=;
	b=e+XYfHI7/lk77n1FYabeStw1k9psl12pt6+ICaiebyF/jYJ1lXg+VEgGVsnJW8QnDucm
	 6xlB8KwPymXMQUTsraMrnqxhbtlFnOeeUQ9laFoTMtXRcAZJnFw5+yvFstTCZq37E7FZt
	 WLf0BWlgvJGo3PRYrWUPkZ1DHwGLrVrt/7CKoun0Ilxrk/jPX4GsYcyMyBhXUaOeTsI9/
	 ILzlJmtwQWkJCaTZX9TEjATcUChuGhRY/kyCr69O+YuS8hp28Xq6yQIcWRZ92VTIUITqA
	 A6YhDuiWTp2U81GUt4PqKLDymZgq7vRWmLUW1eJo8mD+AibzmUsxil2hdjP6WmL2Scw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6EU3xcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BF0606A31D;
	Thu, 17 Dec 2026 22:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6EU3xcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A3F61F000D9;
	Thu, 17 Dec 2026 22:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547397;
	bh=VxH6Ik4af8gDHe07h7LXpX0IHcrwsT620E2SV0rVcSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6EU3xcEMIcIY8W1vS3T0D/bfJTQQpGflZvX85YukT2EKPebNnYFvfYMyk3wC7NWq
	 zbpQD+o/P4qIpAnRB0f9Wp4Gjq83bKPPrzSl2hTMbFG0fpZj3jJawTToKtmAAmqFeE
	 e8pXPFrS8OmBII8jDu6iBX0sIvm+9biYSbH8d4yGW6NemShDM12J2VeMKB5rmC5wDo
	 qGACuYATXplMexsRgx+6unr2XPq/k7gm5sXIEkKl+WxBWPgG0MWnFRVvDEfMV+V/Qn
	 ilPifAAJGEUAFpNN0cu3Yb50+/QPug6eLBNjiQ4thGN1+UELSxuHv01mDf0i2o39U4
	 0Di/MJFsD4Bow==
Message-ID: <sashiko-outbox-276338@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:43:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: s2mpg10-meter: failed trim write poisons
  REGCACHE_FLAT cache
--

commit cfa0757179fb1d79d99dbbe592c4dc3c442fe1ca
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: apply DSM offset trim workaround

This commit adds a +28 offset (saturated at S8_MAX) to the 8-bit signed
S2MPG10 DSM offset trim during hardware initialization and restores the
original boot value on unbind and shutdown.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 3bdb4bc1ee603..2929c02472f3e 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> @@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter =
*st,
>  	return ret;
>  }
> =20
> +static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
> +{
> +	unsigned int lo, hi;
> +	u8 orig, adjusted;
> +	s8 trim;
> +	int ret;
> +
> +	lockdep_assert_held(&st->lock);
> +
> +	ret =3D regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
> +	if (ret)
> +		return ret;
> +
> +	orig =3D (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
> +	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
> +	trim =3D orig;
> +	adjusted =3D min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
> +
> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> +				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
> +				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
> +	if (ret) {
> +		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
> +				   S2MPG10_METER_DSM_TRIM_LOW, orig);
> +		return ret;
> +	}

[Severity: Medium]
Can a failed regmap_update_bits() here leave the parent MFD's
REGCACHE_FLAT cache poisoned with half of the adjusted trim?

In drivers/mfd/sec-acpm.c, the shared meter regmap uses REGCACHE_FLAT
and leaves both trim registers non-volatile.  _regmap_raw_write_impl()
writes to the cache before the ACPM bus write and can only drop the
entry on failure if cache_ops->drop exists, which REGCACHE_FLAT lacks.

If the second write fails, S2MPG10_METER_BUCK_METER_TRIM3 stays cached
with adjusted[7:6] while hardware keeps orig[7:6].  A later re-probe or
rebind then combines mismatched slices from the cache, programming a
corrupted trim (such as a 64-LSB shunt offset error).

Because that corrupted value is also saved in st->dsm_trim_orig, a
subsequent unbind or shutdown permanently overwrites the boot trim in
hardware.  Marking both trim registers volatile, or switching the meter
regmap to REGCACHE_FLAT_S, would prevent stale cache entries on failure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D8
