Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840864;
	b=cjMPyHiaoaJP/gG747PvrULoTxRxgITyd8SQU10MOpZd13T6zq+t0updKLi7IvQa9JyN
	 QoHnIAP76dkbnrUI854I7QAwm4/PNCOXbKda7ut4PGyOR5P2hq0HZMMrGqF4ZcbLYnSXQ
	 b/PeiFKhrHL24BVzQNSyyegYLjVlu4G2grM6yIK1H6Gd45NO7XdTjXrrDYXy0iJr8XR/l
	 z79JC7a2T+IxVUDJI15lLcqY6XDsl4rY+3z6fwsdisO2aRTyiMX6tybiUi1zweB5+NDRu
	 yL9H35sxO+av8ctk5ny/97TRDQ7tkwa3XGzpQyKL15YfnnnhFRYok6FkZgF202AD0UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nSbTa1cNUsqzS5V1U5rBieCtUP+3nscWy1s0OK01jqc=;
	b=VjekDynEgnpEMTFIo3n/ao2ZbhAUWsGzbLatgpjgjJ61hFo2CNMGDNZYXmLs1JJZw0pO
	 FZCC46Zxv/nG4VR2A8CzwEqLPo9QEyFljuIiGGHrYKta/nAR6c55LJEPxQI67S3ZgJ5f3
	 v2FmnXapK3yqstMA6tyCOM5TATK/YtPbwG75GHdeJxN5SjmeQlcJg6D8GIYvZAnFW89bB
	 X7F4eBWb40vUxs0/driMz+orLaXP6/g1jytCNnla4eWke5qzYvPKjxKiOiOEjbckJXvC4
	 yUN5fvG6pmaOiV5pTJZvxexu8BsdB1GVEFmCqRmFAyj7CUKHtl3d+wFVZDQmFeS+shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6wIk6NP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61274606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6wIk6NP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C82B11F0092B;
	Wed,  9 Dec 2026 18:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840863;
	bh=nSbTa1cNUsqzS5V1U5rBieCtUP+3nscWy1s0OK01jqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P6wIk6NPt87q8mKftikkaLpG1idfIabt0N3MR0XAWBb21bxWwQtulb4JNw/zRqHJK
	 fb8K3px+kJ3IuJN2e1vHC1jUG/OK7KgasElOxPCsIkSNQxhz3cNTXhmwMhaaJ/wzjc
	 7Exx6Z38odph/6CEs/hHuPJm8QzTvWuKBwq4rsBp1jOlr96KluOVlq6bSKT/TfoP1E
	 +cndWBUfNBzhXPrMWcBrqeS5kAFcnSEd30AYdbQAstzinPPScRbLfOR80iq0V6f+fq
	 jLFUTb2tYGpNvz8XoZl/fj59afBC+/4QpOSB7D/9wxnvmnATCmuopjBWKDgAeMztH5
	 uIEu7rK1+HJ/A==
Message-ID: <sashiko-outbox-259362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] mfd: max8907: Add ADC client support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209180645.22996-6-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
 <20261209180645.22996-6-clamor95@gmail.com>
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
Date: Wed, 09 Dec 2026 18:27:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mfd: max8907: TSC result regs omitted from ADC
  volatile/writeable checks
- [Medium] mfd: max8907: ADC measure trigger regs cached as non-volatile
  and readable
- [Medium] mfd: max8907: regmap_adc devres bound to dummy client causes
  UAF
--

commit f7b3cfc74e26c5ae4d2220c7caefcc0ff5e50309
Author: Svyatoslav Ryhel <clamor95@gmail.com>

mfd: max8907: Add ADC client support

This commit adds the MAX8907 ADC dummy I2C client, its regmap
configuration, and its regmap IRQ chip to the max8907 MFD driver.

> diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> index 12f60b968cc63..5ad59fe705200 100644
> --- a/drivers/mfd/max8907.c
> +++ b/drivers/mfd/max8907.c
> @@ -113,6 +113,48 @@ static const struct regmap_config max8907_regmap_rtc=
_config =3D {
>  	.cache_type =3D REGCACHE_MAPLE,
>  };
> =20
> +static bool max8907_adc_is_volatile_reg(struct device *dev, unsigned int=
 reg)
> +{
> +	switch (reg) {
> +	case MAX8907_REG_TSC_STA_INT:
> +	case MAX8907_REG_AUX1_MSB ... MAX8907_REG_TDIE_LSB:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
> +static bool max8907_adc_is_precious_reg(struct device *dev, unsigned int=
 reg)
> +{
> +	switch (reg) {
> +	case MAX8907_REG_TSC_STA_INT:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}
> +
> +static bool max8907_adc_is_writeable_reg(struct device *dev, unsigned in=
t reg)
> +{
> +	switch (reg) {
> +	case MAX8907_REG_TSC_STA_INT:
> +	case MAX8907_REG_AUX1_MSB ... MAX8907_REG_TDIE_LSB:
> +		return false;
> +	default:
> +		return true;
> +	}
> +}

[Severity: Medium]
Should MAX8907_REG_X_MSB ... MAX8907_REG_Z2_LSB also be included in
max8907_adc_is_volatile_reg() and max8907_adc_is_writeable_reg()?

With REGCACHE_MAPLE enabled, omitting these touchscreen conversion result
registers causes _regmap_read() to cache the first read and serve stale
values on all later reads, while allowing writes to read-only result
registers.

> +static const struct regmap_config max8907_regmap_adc_config =3D {
> +	.reg_bits =3D 8,
> +	.val_bits =3D 8,
> +	.volatile_reg =3D max8907_adc_is_volatile_reg,
> +	.precious_reg =3D max8907_adc_is_precious_reg,
> +	.writeable_reg =3D max8907_adc_is_writeable_reg,
> +	.max_register =3D MAX8907_REG_TDIE_MEASURE,
> +	.cache_type =3D REGCACHE_MAPLE,
> +};

[Severity: Medium]
Are the measurement trigger registers (MAX8907_REG_AUX1_MEASURE through
MAX8907_REG_TDIE_MEASURE) missing from volatile and non-readable handling?

Because they are treated as non-volatile writeable registers under
REGCACHE_MAPLE, regmap_write() caches them and a later regcache_sync()
replays those writes, spuriously triggering ADC measurements.

With no readable_reg callback (and without marking them precious), reading
the regmap debugfs registers file also issues I2C reads to these write-only
trigger addresses.

[ ... ]

> @@ -227,6 +283,18 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
>  		return dev_err_probe(dev, PTR_ERR(max8907->regmap_rtc),
>  				     "RTC regmap init failed\n");
> =20
> +	max8907->i2c_adc =3D devm_i2c_new_dummy_device(dev, i2c->adapter, MAX89=
07_ADC_I2C_ADDR);
> +	if (IS_ERR(max8907->i2c_adc))
> +		return PTR_ERR(max8907->i2c_adc);
> +
> +	i2c_set_clientdata(max8907->i2c_adc, max8907);
> +
> +	max8907->regmap_adc =3D devm_regmap_init_i2c(max8907->i2c_adc,
> +						   &max8907_regmap_adc_config);
> +	if (IS_ERR(max8907->regmap_adc))
> +		return dev_err_probe(dev, PTR_ERR(max8907->regmap_adc),
> +				     "ADC regmap init failed\n");
> +

[ ... ]

> @@ -245,6 +313,12 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
>  	if (ret)
>  		return dev_err_probe(dev, ret, "Failed to add rtc irq chip\n");
> =20
> +	ret =3D devm_regmap_add_irq_chip(dev, max8907->regmap_adc, max8907->i2c=
_gen->irq,
> +				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_adc_irq_chip,
> +				       &max8907->irqc_adc);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to add adc irq chip\n");

[Severity: Medium]
Can unbinding the dummy I2C client cause a use-after-free in
regmap_irq_thread()?

devm_regmap_init_i2c() attaches the devres cleanup for max8907->regmap_adc
to &max8907->i2c_adc->dev, while devm_regmap_add_irq_chip() binds irqc_adc
to the parent dev with a raw pointer to that regmap.

Because dummy_driver does not set suppress_bind_attrs, unbinding the dummy
client via /sys/bus/i2c/drivers/dummy/unbind frees regmap_adc while max8907
remains active.  The next interrupt on max8907->i2c_gen->irq then hits a
use-after-free in regmap_irq_thread() -> read_irq_data() -> regmap_read().

Tying regmap_adc teardown to the parent dev (for example via
regmap_init_i2c() with devm_add_action_or_reset()) would keep its lifetime
aligned with irqc_adc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209180645.2299=
6-1-clamor95@gmail.com?part=3D5
