Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313446;
	b=bQVxv7t3EJTUNf1eLDaQOBOSXnJ1BGvFHtLYnTl3X82pzsp02bFGexufuNeVXZ0X441Z
	 xIZVEzwxKVt3uGml0Rfq4yfn7Z+s/A0kWlSkoE8fhAvRu34vTFi/5MvSf2wbqoTU1HjN5
	 xWJ2ePfHRwHNcx3lgkz54IZXf2O0ARmoZ6gaOXjBqYWJ/vzyboHMWyRS6OZXw4SZFnAwa
	 vi9XEGg8aya6oWODGvVlRy7przZINP8OsuLUFHpvs2GfJzODceHaRbNAZ5XFBckaeT5fy
	 XJBOsNaaZdP8B/Qan7U1eD+B7DiXKgY6QGOCjv7u0gkFvzZyAycPScHXfH+cw1/gqTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313446;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K6A1AUnJNMa4usILQzvvROJ8a3LHFA3QTsXpc2tdQtM=;
	b=f/BxzHQBbe7M2NcvJH7f/IR62rEJ4hrigvjQxiJrTGYPHk5PufaAtxbEzVM+zW6a53l6
	 AWZnc58MWfTD+6VJOKwsvbgKie3wR5j2UCvGvkkXwV6cjql2Lt4aXaHoTyAimMByuE/9C
	 zZaP9iS9p6KHhEJieH0/TEBQRFAFdvET7y6T6+ZmGWN5QX8PTu52rdR3AsmWoekFkJh9/
	 MbavKAKwDOTc9MVsuKZNOlLTyfZbLKINJiknTfK8wqh/cU0JBb2xMZrN9uwRL6dpp1DW3
	 XIrFptMRE/OAhw9J953HVIgVff8xmRnCUmwGpQIeLJttU5awIidnDTeH84KiNDz5Y/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxtgNarQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044CA606A32C
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 15:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxtgNarQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 958361F00896
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 15:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313445;
	bh=K6A1AUnJNMa4usILQzvvROJ8a3LHFA3QTsXpc2tdQtM=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=jxtgNarQHwj5LEi5HLCYVOm+mrkjPVG2Y1e2YwJrsUc9ZOYkzvFJuY3Sh8jnFYrBZ
	 cqOB0vOutCNiesuD+DfNO4YpRMIDi4MS06fb2vei8XlTwqiQmXV0Mm9B/OwrcoBZlR
	 nb44TaHEdhauP4g48BMv6p0SpU2ye3ScTqH7pnL4MPYUFVhMvZTt5xUS/U8Cby6kyH
	 taXGmW/Ms3LOlUeAcVegE/JspEe4XbLftQIM1TF/Rzw7+IQpWk2IzBbrD2wM471zXZ
	 qfExtkY83KG8Wc08uMZncxwiFx2RPo0g8+ja8dp56RtsEphofMU7txnoa8j223WLpQ
	 pRyIIOwCpevYw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3aff917a861so4929751fa.2
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 07:57:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHwLqx5x8DgrKdKNlMsLnvJf7ptiw4FRKTIA51F00i8ecPBLtqczIXgP3Nf2WgM/tdcf6I=@lists.linux.dev
X-Gm-Message-State: APuU4Z/Lm2T62wrO4FejyowEZrKOapgWNKuiArUT2hl8EY7RWNgyFjxI
	x4sscVuHTmEyYKaUhm1z5kbL+AKW2Yc0GMgRNx5uqnyjzPZ9OlWRjjcvhLYX8vaV/OXtQN/gPDc
	5j9OgRyMSXvLf1+A3n01qxF9lLGDtjV0=
X-Received: by 2002:a05:651c:2127:b0:3ae:5909:3c47 with SMTP id
 38308e7fff4ca-3ae7fa64618mr132693321fa.27.1796313444043; Thu, 03 Dec 2026
 07:57:24 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261115171150.64431-1-olivier@mgcrea.io> <20261115171150.64431-3-olivier@mgcrea.io>
In-Reply-To: <20261115171150.64431-3-olivier@mgcrea.io>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:57:10 +0900
X-Gmail-Original-Message-ID: <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
X-Gm-Features: Aa3M54o6xqoxNZcESPjHHtp2pIl9Beb12A-pnoLar3WT11VpAK0FN2cQUUCcxW4
Message-ID: <CAGb2v66t9kHLNdp4PkOrtVWr0qWF_PU_5TPUL7+06MhRRjun-A@mail.gmail.com>
Subject: Re: [PATCH v2 2/7] mfd: axp20x: Add support for the AXP2101
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Lee Jones <lee@kernel.org>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 2:12=E2=80=AFAM Olivier Louvignes <olivier@mgcrea.i=
o> wrote:
>
> The AXP2101 is an X-Powers PMIC with five DC-DC converters, several
> LDOs, a charger and a fuel gauge, used on the HiBy R1 among others. Add
> it to the axp20x core with its register map and interrupts, and cells
> for the regulators, the USB power supply and the battery charger. It
> powers off through bit 0 of COMM_CFG (0x10), not AXP20X_OFF_CTRL.
>
> There is no datasheet behind this: the register map comes from the

So I actually found datasheets: https://github.com/eggfly/AXP2101

And there are two variants, a linear charge and a SW charge. So
first you need to say which variant you are targeting. From a high
level it seems the major difference is whether one of the DCDC buck
converters is used for the charger or not.

This is also seen on the AXP717. However we didn't really model it yet.

> GPL-2.0 AXP2101 driver of the hiby-custom-kernel project
> (github.com/Jepl4r/hiby-custom-kernel), an open replacement for HiBy's
> closed module, and was checked against the chip's state on a running R1.
>
> Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
> ---
>  drivers/mfd/axp20x-i2c.c   |   2 +
>  drivers/mfd/axp20x.c       | 107 +++++++++++++++++++++++++++++++++-
>  include/linux/mfd/axp20x.h | 114 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 221 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/mfd/axp20x-i2c.c b/drivers/mfd/axp20x-i2c.c
> index 5c93136f977e..c1f7bb8e3a14 100644
> --- a/drivers/mfd/axp20x-i2c.c
> +++ b/drivers/mfd/axp20x-i2c.c
> @@ -69,6 +69,7 @@ static const struct of_device_id axp20x_i2c_of_match[] =
=3D {
>         { .compatible =3D "x-powers,axp717", .data =3D (void *)AXP717_ID =
},
>         { .compatible =3D "x-powers,axp803", .data =3D (void *)AXP803_ID =
},
>         { .compatible =3D "x-powers,axp806", .data =3D (void *)AXP806_ID =
},
> +       { .compatible =3D "x-powers,axp2101", .data =3D (void *)AXP2101_I=
D },
>         { .compatible =3D "x-powers,axp15060", .data =3D (void *)AXP15060=
_ID },
>         { },
>  };
> @@ -86,6 +87,7 @@ static const struct i2c_device_id axp20x_i2c_id[] =3D {
>         { "axp717" },
>         { "axp803" },
>         { "axp806" },
> +       { "axp2101" },
>         { "axp15060" },
>         { }
>  };
> diff --git a/drivers/mfd/axp20x.c b/drivers/mfd/axp20x.c
> index 4d770e718716..2d2c5ded02c3 100644
> --- a/drivers/mfd/axp20x.c
> +++ b/drivers/mfd/axp20x.c
> @@ -48,6 +48,7 @@ static const char * const axp20x_model_names[] =3D {
>         [AXP806_ID] =3D "AXP806",
>         [AXP809_ID] =3D "AXP809",
>         [AXP813_ID] =3D "AXP813",
> +       [AXP2101_ID] =3D "AXP2101",
>         [AXP15060_ID] =3D "AXP15060",
>  };
>
> @@ -218,6 +219,34 @@ static const struct regmap_access_table axp313a_vola=
tile_table =3D {
>         .n_yes_ranges =3D ARRAY_SIZE(axp313a_volatile_ranges),
>  };
>
> +static const struct regmap_range axp2101_writeable_ranges[] =3D {
> +       regmap_reg_range(AXP2101_COMM_CFG, AXP2101_LOW_BATT_WARN),
> +       regmap_reg_range(AXP2101_PWROFF_EN, AXP2101_FAST_PWRON_CTRL),
> +       regmap_reg_range(AXP2101_ADC_CH_EN, AXP2101_ADC_CH_EN),
> +       regmap_reg_range(AXP2101_IRQ0_EN, AXP2101_IRQ2_STATE),

There are holes in this range.

> +       regmap_reg_range(AXP2101_TS_PIN_CFG, AXP2101_BTN_CHG_CFG),
> +       regmap_reg_range(AXP2101_DCDC_OUTPUT_CONTROL, AXP2101_DLDO2_CONTR=
OL),

And this one. Please split them.

> +       regmap_reg_range(AXP2101_GAUGE_CFG, AXP2101_GAUGE_CFG),
> +};
> +
> +static const struct regmap_range axp2101_volatile_ranges[] =3D {
> +       regmap_reg_range(AXP2101_PMU_STATUS_1, AXP2101_PMU_STATUS_2),
> +       regmap_reg_range(AXP2101_PWRON_STATUS, AXP2101_PWROFF_STATUS),
> +       regmap_reg_range(AXP2101_BATT_V_H, AXP2101_DIE_TEMP_L),
> +       regmap_reg_range(AXP2101_IRQ0_STATE, AXP2101_IRQ2_STATE),
> +       regmap_reg_range(AXP2101_BATT_PERCENT_DATA, AXP2101_TTF_L),

Missing AXP2101_COMM_CFG, AXP2101_GAUGE_RESET, AXP2101_WDT_CTRL, and
AXP2101_SLEEP_WAKEUP.

[...]

> @@ -1325,6 +1422,12 @@ int axp20x_match_device(struct axp20x_dev *axp20x)
>                 axp20x->regmap_cfg =3D &axp717_regmap_config;
>                 axp20x->regmap_irq_chip =3D &axp717_regmap_irq_chip;
>                 break;
> +       case AXP2101_ID:
> +               axp20x->nr_cells =3D ARRAY_SIZE(axp2101_cells);
> +               axp20x->cells =3D axp2101_cells;
> +               axp20x->regmap_cfg =3D &axp2101_regmap_config;
> +               axp20x->regmap_irq_chip =3D &axp2101_regmap_irq_chip;
> +               break;

Please stick with one ordering for all the objects you add.

Either it's between AXP8xx and AXP15060, or just before AXP717.
Pick one. If there's a reason to have different orders for different
types of objects, explain it in the commit message.

>         case AXP803_ID:
>                 axp20x->nr_cells =3D ARRAY_SIZE(axp803_cells);
>                 axp20x->cells =3D axp803_cells;
> diff --git a/include/linux/mfd/axp20x.h b/include/linux/mfd/axp20x.h
> index b352661d99a1..21db12a4156d 100644
> --- a/include/linux/mfd/axp20x.h
> +++ b/include/linux/mfd/axp20x.h

[...]

> +#define AXP2101_DCDC_MODE_CTRL         0x87

> +#define AXP2101_TTE_H                  0xa6
> +#define AXP2101_TTF_L                  0xa9

Datasheet does not have these registers.


ChenYu
