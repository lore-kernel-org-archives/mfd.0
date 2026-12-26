Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798272098;
	b=1akmlynmT20Dh0L1Fb192Ow57++wUXfxia7Yvd80hxTexzPrZr52zVanEWyyPId+XIAy
	 Jp2S8nZ5LV2KqDu4wMJqYe6zi7CAmBniF7YpyR1befFXnUCwnb+Mo6U7P7S1a5XN5jzNG
	 HQsVTPXakTc7OkHhPm6tWg+IYZALFX8G6VaibQ96X6PaxzjeXXDnGwMOdPqbyo0koSTqa
	 KHPFw+FVowiiVI9ax8ucrn/+oE6ZimCF5o56/BiF0/ZkIadIq1rLDi9HBQmgKD6IHNhs5
	 FkKixtFnH8n27xKsHygKbMRnutXIdRU1NWswoNUfOJsdYTjAUsK6gp+rYBd6jzN4vEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798272098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
	b=m1E2wk0AgjF0mEqVELsAZGFnkThDNqwL+xVTsN6wYXT/M1ERAhPSV1y832oERRLX0Q1W
	 HyUrCbXuSZ65vtUu+iLp+Uzqgd4NxtncXIy5nbrRd7pElt0a9faU5104Y6NJGH/mTHmUs
	 aU5YDUnQ1k04OzKiegMlkvl0d/6+J8li9T8visKWmpmExhFFlxR1yWQIzjk2phjIg4HA3
	 pXDJDZMFScnzifnMC6hWAqclV2yjV83kqJ4uCKLY8M0DT+i0mr5PgDZ+Smwd6d6T6U34e
	 nEQqSaFBXl534xy7/QhI2NuXzISG8AW0S9taq9TOegp3m9tdBEQt8lBwnYogGfucEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJuJZQDb;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4490C606A320
	for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 08:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4490C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EJuJZQDb
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2335806f8f.0
        for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 00:01:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798272092; x=1798876892; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
        b=EJuJZQDb7e72xHZOGkzKb1pYyq+wgnb9ZssAq2n+FZoyNa7njlkNJ8aLIW+lNf4SKq
         r1uxQu8IsKhNmqquWH65eeOWU6lEuBJjxLvz33Yxs6DPkeb4fo1/hd+DmpUuSXS8ORoE
         f40v75tgDnaUT1y+kZKZExanOEDR+a5u7aVDblBPGmhddCzKdbfV1zBNN1YQ+DUdSqLL
         541/RalMU9zTapAChQif+8QC24JnEyH5qBUGxGt6Mrtdn2P0IpxqEFKCk4JxVrwatISK
         RORoU7OAwwVEjtC0VtujsKY+incOhPwEp4Lq9DZzBXEEp5LSzq6ERNoX2D1cQ/bytxzl
         qT4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798272092; x=1798876892;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBx00cz++gV/Pyvgzy4Vy4wiW+rdtgyqmEnY7atd/w8=;
        b=iZjeoRaltWTfVyHzoKb0i9+mc1TQIzqYDUm86RH6gPoFCl2oSncR3mB3jWL9tC6buL
         p8DQIkUSIK8RwldtIBiWqIxiCBk79Lj5Gcm5wNQn6qvM9/tU3/9WjBi2AwGwgH2WcYRf
         KNLF343qcnXSCEChAzWalQW/Q3u9DqInWu7OB2yMTAGGdxGu5ar1QbnWVVztMc27RegC
         R6vqDpJaA1lW9w5vXiud1I99RI9CzH+NyvLRi+l26PA8ZN0UXjzy6qeM4I9S2vs4eLHs
         5xnG4Rb5NBxKv4SxomZD59Vc11lA4h9BbtT+cO5Ls3aOR216k+uVhNrsMvThAFnTHP8i
         wxUw==
X-Forwarded-Encrypted: i=1; AL+hErFZBP7Tj361VQp3/Z/5KgjijKuFNySS/3vfMp3jqBC3TNM70w2XP2wZG6vQgzBBn6Esf5U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZ4hUsacGEatKlRxHGZY2cyH+YH1wtPMj+nfn8bgo+8uftuPXD
	gq0hcqCw6u5dTAoiBtgpkIDPAzDhZZPdbV9Ha+v+nHTt/k5T0Ysc9bjqJvYZ0oXpNxtFVcKMXFL
	pbgA5
X-Gm-Gg: AZFdTZdOgmnnOR0MbitMYEYsGHVLWgikYDmwVH8nuQck7lXWAaXl0w7FoKnXd5xPx9H
	ZFn9MBxQuYzVbECvPlJaxUzfV3asmaFiH0U6uVPVaHXIleFRljuWKRyoXQ/XP/LLvnDZ5QPGRbz
	OdLS/n+9C03jQQSJqZFqJOS8z9Awb8AN8jQXCUBdt2rUfs3fujha4KxQ/G47hqNJbaYwewg1ZlS
	Y/Igsh2Nc8jDHok+U6I+l4/ZNBRiZYRVKDpGG5ynwSWUUF97D0NwnSjDuIO3HxcSeHxpVwy/XWk
	YKbvv0IT5zVShFkkDEucGV7ffzGhVpYeXkNZbFMV23M0xFLEPPZzej5zMgJjJM6mwHIFk0EmEJk
	qMoLDmhFBuB1uGs4SWbqunScRtShPSN2I5VPapK1h8m8qgwJO6MVGG23s1LbmArZm9HId3qRbie
	X84xN4NqDjAg34oxMunC2Vj70Zf+xMpQWKbo08EYDnFgTbPPCK72OngGQxL0JakcSwxpRH6aQsE
	9ThlItXDuikNCOxz0OWMD+Z0UUzek1Ksei2Jb5+cB9dX2pCabwHKe2wdAb0u7ckAvx9K2t5ajMf
	+yhryZHZAu0sbna/vLbL8e4put/C/UMvahskqqYPvcxqQnl+N1JxPM2igpr6+jUJh+TxNQlMl58
	Yng==
X-Received: by 2002:a05:6000:4503:b0:4f1:4c52:2738 with SMTP id ffacd0b85a97d-4f14c52296bmr9047687f8f.48.1798272091612;
        Sat, 26 Dec 2026 00:01:31 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm40667064f8f.24.2026.12.26.00.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:01:30 -0800 (PST)
Message-ID: <0ad0867212bc0ce100370cf609603c18a21a10de.camel@linaro.org>
Subject: Re: [PATCH v4 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, lee@kernel.org, broonie@kernel.org, 
	krzk+dt@kernel.org, robh@kernel.org, conor+dt@kernel.org,
 lgirdwood@gmail.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-leds@vger.kernel.org,
 mfd@lists.linux.dev, 	dsankouski@gmail.com
Date: Sat, 26 Dec 2026 08:02:20 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>
References: <20261221-regulator-s2mpb02-v4-0-23b95da1b2c9@gmail.com>
	 <20261221-regulator-s2mpb02-v4-4-23b95da1b2c9@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-12-21 at 13:27 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 83a76b7..b671ef8 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -1480,6 +1480,17 @@ config REGULATOR_S2MPA01
> =C2=A0=09 This driver controls Samsung S2MPA01 voltage output regulator
> =C2=A0=09 via I2C bus. S2MPA01 has 10 Bucks and 26 LDO outputs.
> =C2=A0
> +config REGULATOR_S2MPB02
> +=09tristate "Samsung S2MPB02 voltage regulator"
> +=09depends on MFD_SEC_I2C

Use depends on MFD_SEC_I2C || COMPILE_TEST (all sibling drivers
REGULATOR_S2DOS05, S2MPA01, S2MPS11, S5M8767 allow || COMPILE_TEST, and
regmap.h has !CONFIG_REGMAP stubs

> +=09help
> +=09=C2=A0 Support the two buck converters, one buck-boost converter and
> +=09=C2=A0 eighteen low-dropout regulators of the Samsung S2MPB02 PMIC.
> +=09=C2=A0 The Samsung I2C PMIC driver creates this regulator device and
> +=09=C2=A0 provides access to the shared register map.
> +
> +=09=C2=A0 If built as a module, it will be called s2mpb02-regulator.
> +
> =C2=A0config REGULATOR_S2MPS11
> =C2=A0=09tristate "Samsung S2MPS11/13/14/15/S2MPU02/05 voltage regulator"
> =C2=A0=09depends on MFD_SEC_CORE || COMPILE_TEST
> diff --git a/drivers/regulator/Makefile b/drivers/regulator/Makefile
> index 6aabcc5..25063cf 100644
> --- a/drivers/regulator/Makefile
> +++ b/drivers/regulator/Makefile
> @@ -170,6 +170,7 @@ obj-$(CONFIG_REGULATOR_RTQ6752)=09+=3D rtq6752-regula=
tor.o
> =C2=A0obj-$(CONFIG_REGULATOR_RTQ2208) +=3D rtq2208-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2DOS05) +=3D s2dos05-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2MPA01) +=3D s2mpa01.o
> +obj-$(CONFIG_REGULATOR_S2MPB02) +=3D s2mpb02-regulator.o
> =C2=A0obj-$(CONFIG_REGULATOR_S2MPS11) +=3D s2mps11.o
> =C2=A0obj-$(CONFIG_REGULATOR_S5M8767) +=3D s5m8767.o
> =C2=A0obj-$(CONFIG_REGULATOR_SC2730) +=3D sc2730-regulator.o
> diff --git a/drivers/regulator/s2mpb02-regulator.c b/drivers/regulator/s2=
mpb02-regulator.c
> new file mode 100644
> index 0000000..e151112
> --- /dev/null
> +++ b/drivers/regulator/s2mpb02-regulator.c
> @@ -0,0 +1,214 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Regulator driver for the Samsung S2MPB02 companion PMIC.
> + */
> +
> +#include <linux/bits.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +#include <linux/regulator/driver.h>

linux/array_size.h linux/err.h linux/dev_printk.h are pulled in only transi=
tively
and should probably be added explictly.

> +
> +#define S2MPB02_REG_B1CTRL1=09=090x0b
> +#define S2MPB02_REG_B1CTRL2=09=090x0c
> +#define S2MPB02_REG_B2CTRL1=09=090x0d
> +#define S2MPB02_REG_B2CTRL2=09=090x0e
> +#define S2MPB02_REG_BB1CTRL1=09=090x0f
> +#define S2MPB02_REG_BB1CTRL2=09=090x10
> +#define S2MPB02_REG_LDO1=09=090x1e
> +#define S2MPB02_REG_LDO2=09=090x1f
> +#define S2MPB02_REG_LDO3=09=090x20
> +#define S2MPB02_REG_LDO4=09=090x21
> +#define S2MPB02_REG_LDO5=09=090x22
> +#define S2MPB02_REG_LDO6=09=090x23
> +#define S2MPB02_REG_LDO7=09=090x24
> +#define S2MPB02_REG_LDO8=09=090x25
> +#define S2MPB02_REG_LDO9=09=090x26
> +#define S2MPB02_REG_LDO10=09=090x27
> +#define S2MPB02_REG_LDO11=09=090x28
> +#define S2MPB02_REG_LDO12=09=090x29
> +#define S2MPB02_REG_LDO13=09=090x2a
> +#define S2MPB02_REG_LDO14=09=090x2b
> +#define S2MPB02_REG_LDO15=09=090x2c
> +#define S2MPB02_REG_LDO16=09=090x2d
> +#define S2MPB02_REG_LDO17=09=090x2e
> +#define S2MPB02_REG_LDO18=09=090x2f
> +
> +#define S2MPB02_BUCK_ENABLE_MASK=09GENMASK(7, 6)
> +#define S2MPB02_LDO_VSEL_MASK=09=09GENMASK(6, 0)
> +#define S2MPB02_LDO_ENABLE_MASK=09=09BIT(7)

sec-i2c.c and sec-irq.c will need S2MPB02 register and IRQ constants,
based on the discussion in v3, so they should live in
include/linux/mfd/samsung/s2mpb02.h (and S2MPB02_IRQ_* in
include/linux/mfd/samsung/irq.h) like every other sec-* PMIC driver,
rather than defining regulator registers privately inside here and
MFD registers separately.

Pull S2MPB02_REG_* (and masks) from include/linux/mfd/samsung/s2mpb02.h
once Patch 3 adds it, instead of keeping private #defines in the
regulator driver.

> +
> +static const struct regulator_ops s2mpb02_ldo_ops =3D {
> +=09.list_voltage =3D regulator_list_voltage_linear,
> +=09.map_voltage =3D regulator_map_voltage_linear,
> +=09.get_voltage_sel =3D regulator_get_voltage_sel_regmap,
> +=09.set_voltage_sel =3D regulator_set_voltage_sel_regmap,
> +=09.is_enabled =3D regulator_is_enabled_regmap,
> +=09.enable =3D regulator_enable_regmap,
> +=09.disable =3D regulator_disable_regmap,
> +};
> +
> +static int s2mpb02_buck_enable(struct regulator_dev *rdev)
> +{
> +=09const unsigned int *mode =3D rdev_get_drvdata(rdev);
> +
> +=09return regmap_update_bits(rdev->regmap, rdev->desc->enable_reg,
> +=09=09=09=09=C2=A0 S2MPB02_BUCK_ENABLE_MASK, *mode);
> +}

This hardcodes S2MPB02_BUCK_ENABLE_MASK, while s2mpb02_probe() uses
desc->enable_mask - using rdev->desc->enable_mask would be more
consistent.

> +
> +static const struct regulator_ops s2mpb02_buck_ops =3D {
> +=09.list_voltage =3D regulator_list_voltage_linear,
> +=09.map_voltage =3D regulator_map_voltage_linear,
> +=09.get_voltage_sel =3D regulator_get_voltage_sel_regmap,
> +=09.set_voltage_sel =3D regulator_set_voltage_sel_regmap,
> +=09.is_enabled =3D regulator_is_enabled_regmap,
> +=09.enable =3D s2mpb02_buck_enable,
> +=09.disable =3D regulator_disable_regmap,
> +};
> +
> +#define S2MPB02_LDO(n, step) {=09=09=09=09=09=09\
> +=09.name =3D "LDO" #n,=09=09=09=09=09=09\
> +=09.of_match =3D "ldo" #n,=09=09=09=09=09=09\
> +=09.regulators_node =3D "regulators",=09=09=09=09\
> +=09.id =3D (n),=09=09=09=09=09=09=09\

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

> +=09.ops =3D &s2mpb02_ldo_ops,=09=09=09=09=09\
> +=09.type =3D REGULATOR_VOLTAGE,=09=09=09=09=09\
> +=09.owner =3D THIS_MODULE,=09=09=09=09=09=09\
> +=09.min_uV =3D 600000,=09=09=09=09=09=09\
> +=09.uV_step =3D (step),=09=09=09=09=09=09\
> +=09.n_voltages =3D 128,=09=09=09=09=09=09\
> +=09.vsel_reg =3D S2MPB02_REG_LDO##n,=09=09=09=09=09\
> +=09.vsel_mask =3D S2MPB02_LDO_VSEL_MASK,=09=09=09=09\
> +=09.enable_reg =3D S2MPB02_REG_LDO##n,=09=09=09=09\
> +=09.enable_mask =3D S2MPB02_LDO_ENABLE_MASK,=09=09=09=09\
> +=09.ramp_delay =3D 12000,=09=09=09=09=09=09\
> +=09.enable_time =3D 180,=09=09=09=09=09=09\
> +}
> +
> +#define S2MPB02_BUCK(n) {=09=09=09=09=09=09\
> +=09.name =3D "BUCK" #n,=09=09=09=09=09=09\
> +=09.of_match =3D "buck" #n,=09=09=09=09=09=09\
> +=09.regulators_node =3D "regulators",=09=09=09=09\
> +=09.id =3D 18 + (n),=09=09=09=09=09=09=09\

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

> +=09.ops =3D &s2mpb02_buck_ops,=09=09=09=09=09\
> +=09.type =3D REGULATOR_VOLTAGE,=09=09=09=09=09\
> +=09.owner =3D THIS_MODULE,=09=09=09=09=09=09\
> +=09.min_uV =3D 400000,=09=09=09=09=09=09\
> +=09.uV_step =3D 6250,=09=09=09=09=09=09\
> +=09.n_voltages =3D 256,=09=09=09=09=09=09\
> +=09.vsel_reg =3D S2MPB02_REG_B##n##CTRL2,=09=09=09=09\
> +=09.vsel_mask =3D 0xff,=09=09=09=09=09=09\

Use GENMASK(7, 0) (or a S2MPB02_BUCK_VSEL_MASK macro) for .vsel_mask instea=
d
of the raw value.

> +=09.enable_reg =3D S2MPB02_REG_B##n##CTRL1,=09=09=09=09\
> +=09.enable_mask =3D S2MPB02_BUCK_ENABLE_MASK,=09=09=09\
> +=09.ramp_delay =3D 12000,=09=09=09=09=09=09\
> +=09.enable_time =3D 100,=09=09=09=09=09=09\
> +}
> +
> +static const struct regulator_desc s2mpb02_regulators[] =3D {
> +=09S2MPB02_BUCK(1),
> +=09S2MPB02_BUCK(2),
> +=09{
> +=09=09.name =3D "BB1",
> +=09=09.of_match =3D "bb1",
> +=09=09.regulators_node =3D "regulators",
> +=09=09.id =3D 21,

An enum for regulator IDs is clearer than magic 18 + (n) and 21.

All the other Samsung regulator drivers (s2dos05, s2mpa01, s2mps11,
s5m8767) use an enum (e.g. S2MPB02_LDO1..18, S2MPB02_BUCK1..2,
S2MPB02_BB1) instead of hardcoded 18 + (n) and 21.


Cheers,
A.
