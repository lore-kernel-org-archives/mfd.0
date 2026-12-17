Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547502;
	b=sAlbBqewbU69wLoNN5uWyTlAFQLOcSKIHcFIByvXl6qMEmNw2EATD6U0sennyDbzOvmd
	 Tmov4USqXI6hduRcdLERbh+s+P3i1zc3YdMZkI2683DMybRD2lA3LIhIAM4ASWLCjGn49
	 yGQxrHLEIWsxOaBZWCX+Z7RVPWB+o+IKJAVQgsi1V4ypxF2bOyRw5Oj6868135/ImyftB
	 QVu1iIdfEd5yfxamIcY5alUQt5J+6h57msrEyHsaingGBb0INW1fv+56xBXIdojV+yJ33
	 uBv5Pt1ojbXeyw1zWVtx8CMzhzKJTyV3GwXYpe6Hf2pQMpkPVXxhp0Yw/WhfSmLRbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dvbQJ5zfMM0Epbv4KTzimhTerTfh1DyIUvilYx7LDpY=;
	b=sT6NCb0UlQMpnlOAQ1BhC0af8WtLRMOxIlR2ycKoSt68fFNdKTQ561R34lxw81PnCfXE
	 fU4OyqcZnRbu/yhxOiAQgxFNgqU0czBho7ZyZtwXzPH4Ha34MSdbKGFto9S2c9WWcen3J
	 oUKfkOYJ4C57wIK3bOmarnzxMhzM7+7HGM9SXaKPnWXr46AQyJr6OfcBqkIDfob7c2lWd
	 PRg/LgW6vJc5uD6Nljj0ziZABis2dcfD1W5MEREVEtPQJ4Zc1ifxEzkN/2xKUXI120u3c
	 3ALLZprFpg1dZ9+ojERKL2hFJNBxHka9uYrBYuExL0DkMlP80fnpPZxnPzD8RouLpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekggc+5M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFD0606A323;
	Thu, 17 Dec 2026 22:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ekggc+5M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CB0C1F000D9;
	Thu, 17 Dec 2026 22:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547501;
	bh=dvbQJ5zfMM0Epbv4KTzimhTerTfh1DyIUvilYx7LDpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ekggc+5MxnOF0Zm44j+SpYUS3em089T67kM26fQjH5bco2Ao66Nnh9/BLe8L7YWPv
	 SgRNrAiwika7cqiaLc/SSleEf3IoMmu9qhfcxcYW/2juMM2FlZAf1t/h9x2l/9fBPW
	 /F9BxRSbpV2X/4sHlMRHXsWGOpYXm8qnNcSHyaNf4SrVnVZYFdJp3d0pk0Uoc6Iqt8
	 SUNwgUyYozu7HNwEAAmo8ZHKnZHrQcsXGG8eYYFfk+0SUdl28CLlL2f954gVXKu4qd
	 8XOegGAh46DLqW5P3Zdi85xglcLUuNc0qEwKHRp4iXdCbk1A9BxvvCaKdjSh4m1DYY
	 mJt711Utf2afQ==
Message-ID: <sashiko-outbox-276344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/18] iio: adc: s2mpg10-meter: add external shunt
 channels
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-7-662d53412758@linaro.org>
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
Date: Thu, 17 Dec 2026 22:45:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iio: adc: s2mpg10-meter CTRL1/CTRL2 updates bypass ACPM
  masked RMW
--

commit 496169cc85bc9d32ff59db006bfa513c7bad5b87
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: s2mpg10-meter: add external shunt channels

This commit adds support for the three external shunt-sensed rails
described in devicetree, exposing their power, current, and VSEN_P bus
voltage channels.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> index 43454ad430ed9..3bdb4bc1ee603 100644
> --- a/drivers/iio/adc/s2mpg10-meter.c
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> @@ -239,17 +297,35 @@ static int s2mpg10_meter_start(struct s2mpg10_meter=
 *st,
>  	if (ret)
>  		goto err_stop;
> =20
> -	/* Never write CTRL1 whole: preserve NTC_SAMP_RATE bits */
> +	/* Never write CTRL1/CTRL2 whole: preserve NTC_SAMP_RATE / trigger bits=
 */
> +	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_CTRL2,
> +				 S2MPG10_METER_CTRL2_EXT_CH_EN |
> +				 S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
> +				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
> +					    ext_en) |
> +				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
> +					    S2MPG10_METER_EXT_RATE_DEFAULT));
> +	if (ret)
> +		goto err_stop;
> +
>  	ctrl1 =3D FIELD_PREP(S2MPG10_METER_CTRL1_INT_SAMP_RATE,
>  			   S2MPG10_METER_INT_RATE_DEFAULT) |
>  		S2MPG10_METER_CTRL1_METER_EN;
> +	if (ext_en)
> +		ctrl1 |=3D S2MPG10_METER_CTRL1_EXT_METER_EN;
> +
>  	ret =3D regmap_update_bits(st->regmap, S2MPG10_METER_CTRL1,
>  				 S2MPG10_METER_CTRL1_INT_SAMP_RATE |
> +				 S2MPG10_METER_CTRL1_EXT_METER_EN |
>  				 S2MPG10_METER_CTRL1_METER_EN, ctrl1);

[Severity: Medium]
Do these regmap_update_bits() calls (and the regmap_clear_bits() calls in
s2mpg10_meter_stop()) actually avoid whole-byte writes to
S2MPG10_METER_CTRL1 and S2MPG10_METER_CTRL2?

In drivers/mfd/sec-acpm.c, s2mpg10_regmap_config_meter uses REGCACHE_FLAT
and s2mpg10_meter_volatile_table only marks the read-only data range as
volatile, leaving CTRL1 and CTRL2 cached as non-volatile.

Because _regmap_update_bits() only invokes map->reg_update_bits
(sec_pmic_acpm_bus_reg_update_bits()) for volatile registers, these calls
fall back to reading the cached probe-time value and writing the whole byte
back.

As a result, firmware updates to NTC_SAMP_RATE or hardware trigger bits
after probe are clobbered, and any self-clearing trigger bit set at probe
is re-written on every start and stop.  Marking CTRL1 and CTRL2 volatile in
s2mpg10_meter_volatile_table would route them through ACPM's update_reg().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-s2mpg1x-od=
pm-v2-0-662d53412758@linaro.org?part=3D7
