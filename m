Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743725;
	b=m5kcgc5rSvyv6kfybqbqcNbDi0VtXtZSl6Zhlhd8SI7Bmaw9Dok3j7glORpvX0vVVAi8
	 A4qsYN8UOmqbVkyl+CxowzG6oZnzl3WNG8U6wfHSyZoKk3PSFDRrPaBDhiaVMlqQq8W/V
	 AgTbi2mZHZimq4cAatl7s5f9sR5YZ9ncGt3Jj8pAuFZFbGUhThaKxtWu/NYMy00KHVlaW
	 pNBBswfNy74tjKNaiKu4YWAjZ971ARz2aPhA9iut5SlWelfR+E4b8hy6ak0Cf6do33ZZc
	 W5Fqe6dQfVCBvywt0CcUdjGlVm4V55Urr6A2BwYggoe38Z7WeOwKXJ3HhSmQCFGbsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HGxwCXE5JY6Mbk4I8oazG+djq6e+NxZIG962lrJbRVg=;
	b=pBUTVGt2fAJlIHBzh52iWC+lnkt9nZWROoR/epl7bJu/o/J6FDv4xHkaWEGjDGtDNBY7
	 S+AZcU4hhRNiTKtSZtZtU1F0m2ijEjLy0zdp0YhAFffUq9kJp3Y/voPPV67Qjwxt9tXFz
	 wCYeY/4HGJBRpip+9UlpmQsKimjUHGCjf7RMnDjU/XeL6IM0xnmUFQ+uu3uHdfFtiEeUz
	 3jiCPb5gyYMkQnXX75ic8xUhZNeE5Ve7icgXbypwPDKFbibf5vO6p5ObPfvKKW0TkhHe/
	 BdcOJXSpVmlC5TNgDSR3F0fBOREE9xPVQbwVkHFDYR9qOdVr1eql8il8mJGq6MjcDyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFpek8wT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BF7606A31D;
	Tue,  8 Dec 2026 15:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFpek8wT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FEF31F0092B;
	Tue,  8 Dec 2026 15:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743724;
	bh=HGxwCXE5JY6Mbk4I8oazG+djq6e+NxZIG962lrJbRVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XFpek8wTnPNRd6K53fRGLInMKjgokTagRZvgqkIC0pqPdUtasz1ePH5BfJLMujy3u
	 E5EgzFiCU4maAeyt6oGLHyZKaimF+cvmMMCbLCTpc5Po6WkFnJFhnY+Zc2YWxPimQG
	 LtswKUWhoq3X9ByoDtT+Xup7i5neD/eQOJ7ITIDwwAZXQqUwdbrlFDeNP/bSTK4jBR
	 IvNeZpkyvFD4LZkxnOOJaJnKVIvpQEckcrCjysG9XKP0mb/k3/X1RL/jt2vrdQjK+0
	 VYOAGx41SZiVNkErVuwisxI2qaK5MTuD4GZkQkjiB3I03v0nofuf1BZFhPw81WT8tf
	 bWS2F+/9HXUlg==
Message-ID: <sashiko-outbox-256898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] regulator: bq257xx: Add SC8886S OTG voltage range
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261208150146.591931-6-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-6-jerrysteve1101@gmail.com>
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
Date: Tue, 08 Dec 2026 15:28:43 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] regulator: bq257xx: glitch and no rollback in
  sc8886s_vbus_set_voltage_sel()
- [Medium] regulator: bq257xx: unclamped DAC arithmetic in
  sc8886s_vbus_get_voltage_sel()
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] regulator: bq257xx: unpropagated GPIO error in
  bq257xx_reg_dt_parse_gpio() [1]
--

commit 5b57fdca49ff20d811c9ea7624d95384d8a0bb13
Author: Jun Yan <jerrysteve1101@gmail.com>

regulator: bq257xx: Add SC8886S OTG voltage range support

This commit adds two-range OTG voltage get/set selectors and a matching
regulator description for the SC8886S to the bq257xx regulator driver,
selecting it in bq257xx_regulator_probe() based on chip type.

> diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq=
257xx-regulator.c
> index 02221a8224717..2c3ffd3024f94 100644
> --- a/drivers/regulator/bq257xx-regulator.c
> +++ b/drivers/regulator/bq257xx-regulator.c
> @@ -73,6 +73,71 @@ static int bq25703_vbus_disable(struct regulator_dev *=
rdev)
>  	return regulator_disable_regmap(rdev);
>  }
> =20
> +/*
> + * The SC8886S OTG voltage DAC has an extra range-select bit: depending =
on
> + * it, the programmed value either maps directly to the output voltage o=
r is
> + * offset by a fixed DC voltage. The helpers below translate between the
> + * regulator selector and the DAC field for both ranges.
> + */
> +static int sc8886s_vbus_get_voltage_sel(struct regulator_dev *rdev)
> +{
> +	struct regmap *regmap =3D rdev_get_regmap(rdev);
> +	unsigned int field, range_low;
> +	int ret;
> +
> +	ret =3D regmap_read(regmap, BQ25703_OTG_VOLT, &field);
> +	if (ret)
> +		return ret;
> +	field =3D FIELD_GET(SC8886S_OTG_VOLT_MASK, field);
> +
> +	ret =3D regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &range_low);
> +	if (ret)
> +		return ret;
> +	range_low =3D !!(range_low & SC8886S_OTG_RANGE_LOW);
> +
> +	/*
> +	 * The low range stores the voltage directly in DAC steps; the high
> +	 * range stores it relative to the fixed offset.
> +	 */
> +	if (range_low)
> +		return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV;
> +	return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV
> +		    + SC8886S_OTG_VOLT_OFFSET_UV / SC8886S_OTG_VOLT_STEP_UV;
> +}

[Severity: Medium]
Can this return bogus negative values when BQ25703_OTG_VOLT holds a raw
DAC code below the active range floor?

field is an unclamped 12-bit unsigned value, so when range_low is set and
field < 375 (or range_low is clear and field < 215, e.g. 0 at reset), the
subtraction wraps to a negative int.  regulator_get_voltage_rdev() treats
any negative return as an errno, which causes machine_constraints_voltage()
to abort devm_regulator_register() and pass a non-errno to ERR_PTR() when
DT voltage constraints are applied before set_voltage_sel() has run.

Likewise, field values above the range ceiling (2840) yield selectors
beyond SC8886S_OTG_VOLT_NUM_VOLT (causing regulator_list_voltage_linear()
to return -EINVAL) or report voltages outside the active range.  Clamping
field to the valid DAC bounds or returning an explicit error such as
-ENOTRECOVERABLE would avoid this.

> +static int sc8886s_vbus_set_voltage_sel(struct regulator_dev *rdev,
> +					unsigned int sel)
> +{
> +	struct regmap *regmap =3D rdev_get_regmap(rdev);
> +	unsigned int vout_mv, range_low, field;
> +	int ret;
> +
> +	vout_mv =3D SC8886S_OTG_VOLT_MIN_UV / 1000 +
> +		  sel * (SC8886S_OTG_VOLT_STEP_UV / 1000);
> +
> +	/*
> +	 * Use the low range while the requested voltage fits in it, otherwise
> +	 * switch to the high range with the fixed DC offset.
> +	 */
> +	range_low =3D vout_mv <=3D SC8886S_OTG_VOLT_LOW_MAX_UV / 1000;
> +
> +	ret =3D regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
> +				 SC8886S_OTG_RANGE_LOW,
> +				 range_low ? SC8886S_OTG_RANGE_LOW : 0);
> +	if (ret)
> +		return ret;
> +
> +	if (range_low)
> +		field =3D vout_mv / (SC8886S_OTG_VOLT_STEP_UV / 1000);
> +	else
> +		field =3D (vout_mv - SC8886S_OTG_VOLT_OFFSET_UV / 1000) /
> +			(SC8886S_OTG_VOLT_STEP_UV / 1000);
> +
> +	return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
> +				  SC8886S_OTG_VOLT_MASK,
> +				  FIELD_PREP(SC8886S_OTG_VOLT_MASK, field));
> +}

[Severity: High]
Can toggling SC8886S_OTG_RANGE_LOW before updating BQ25703_OTG_VOLT cause
a 1.28 V glitch on VBUS?

Both registers are volatile I2C registers, so the two regmap_update_bits()
calls execute in separate transactions.  When moving from low to high
range (for example 22.72 V to 22.728 V), clearing SC8886S_OTG_RANGE_LOW
first adds the 1.28 V offset to the old DAC code, transiently driving VBUS
to 24.00 V until the second write lowers BQ25703_OTG_VOLT.

Going from high to low range (including unnecessary switches in the
4.28-22.72 V overlap) conversely dips VBUS by 1.28 V between writes.  If
the second regmap_update_bits() fails, SC8886S_OTG_RANGE_LOW is also left
flipped with no rollback, leaving VBUS shifted by 1.28 V.

Preserving the active range in the overlap region, updating
BQ25703_OTG_VOLT before clearing SC8886S_OTG_RANGE_LOW on low-to-high
transitions, and rolling back on error would prevent the overvoltage
spike and persistent shift.

[ ... ]

> @@ -151,7 +246,17 @@ static int bq257xx_regulator_probe(struct platform_d=
evice *pdev)
>  	if (!pdata)
>  		return -ENOMEM;
> =20
> -	pdata->desc =3D bq25703_vbus_desc;
> +	switch (bq->type) {
> +	case BQ25703A:
> +	case BQ25792:
> +		pdata->desc =3D bq25703_vbus_desc;
> +		break;
> +	case SC8886S:
> +		pdata->desc =3D sc8886s_vbus_desc;
> +		break;
> +	default:
> +		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
> +	}
> =20
>  	platform_set_drvdata(pdev, pdata);
>  	bq257xx_reg_dt_parse_gpio(pdev);

[Severity: High]
This problem wasn't introduced by this patch, but does
bq257xx_reg_dt_parse_gpio() [1] leave an ERR_PTR in
pdata->otg_en_gpio on non-ENOENT errors?

When devm_fwnode_gpiod_get_index() fails with an error such as
-EPROBE_DEFER, bq257xx_reg_dt_parse_gpio() logs it and returns void
without clearing pdata->otg_en_gpio or propagating the error to
bq257xx_regulator_probe().

The regulator is then registered anyway, and later calls to
bq25703_vbus_enable() or bq25703_vbus_disable() (also wired into
sc8886s_vbus_ops) pass that ERR_PTR to gpiod_set_value_cansleep(),
triggering a gpiolib warning and leaving the OTG enable line uncontrolled.

[1] https://sashiko.dev/#/bug/linux-0d1fc150-1400-4ba5-ad27-3d7376fb2d7d

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150146.5919=
31-1-jerrysteve1101@gmail.com?part=3D5
