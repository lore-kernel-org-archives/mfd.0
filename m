Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649439;
	b=mycksEDtiuzE+acgta3hX2z8ksXegnPxQc4SlCfD+vO5k8TCMAZ6Vc6DrZE9F/0qRcFZ
	 vi68SfNbBbHjWICqJMG3OZaCx+sx0W1PgIsaeLrwXY4CHSBZNS0NH1Zk8ub2vxAOyS7dT
	 zz7qNaHnpiPFSf2Qta7el5M+At95kduDJOj4cpkkvBJJ0gPNp7af9tmpKbT2Ad6nUysmJ
	 wKLQdpquCJfxE0tOawSMp7iJD3Oa/35L9MtpfU1lJqMWbVp3OmvY5F7Aara6yYVyfdLs2
	 PA39owxquPNm5jog1U1/23rjwA+snCzwwDYRgjlGxmFcOFzvdjcPu7qabmyvWRqFwOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Fajhj9C0o6Am892z+gO9fzfCKVejIsWUW7z8gNY6xWA=;
	b=efg7OsFoopiAkj08rB10aTMJd5jHZ3M2loYcnQbWPfEBEccJyVKfRJxyqEVyM9F4370F
	 PuXE59OatB380bkC6cM8iaGcmAJMNiUhs0kAEwr5Pj21d6nb3vSeBokAPoNA9wUPR+89x
	 c9NQVZcvof5pv6rq3O64/949RnPThuHOmyNxnaeZsqx9QICNg0xiewjV94EeEo0zbBWjl
	 tqxO9I8uUTbWRPKNMtfHLjYcynoDN+Or68484oHshOfzojuaSqKBmlAC7qegNeTs2yUyC
	 oMF32EzIlIiHJVcggqqR+j6wUfguqU0Wt+XhoSGB1NBIV2RaS4P3mWcVHZxiGuPyVHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcr1rfid;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C3B606A31D;
	Mon,  7 Dec 2026 13:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hcr1rfid
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025951F00936;
	Mon,  7 Dec 2026 13:17:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649439;
	bh=Fajhj9C0o6Am892z+gO9fzfCKVejIsWUW7z8gNY6xWA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hcr1rfidVVebTWV1Anpn2UpybAwnyZKTfOzaCsiUO3971dj5QXZaob4SommkWTYl+
	 ob95w5nDOeWNN8u/wMsui6TegF1cC8etgs9IUMHGJeWH6b79tqAhm7Vjw8btBkO4s8
	 Xr7bzRxfdDdBhnYO78/iXNpRQlUMP61Iur658mS42q59ytzuwysVqq9hIFpINI0o4k
	 sIIm4/uKlD/wBJIDpcvFMbFCETlp3yPgmAG8g7tS82ly+hWlKf2VtIvDxOowezm0jX
	 zjb/fDEOf0FRTaGiiDhaQ1A3AUWwJJA5RmAmv2EHxuR/oczNorPjZ+pj86rHYrm8YN
	 VxDQwTvbxr12g==
Message-ID: <sashiko-outbox-254114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] mfd: Add Rockchip PWMv4 core driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261207123026.2491912-3-damon.ding@rock-chips.com>
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-3-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:17:18 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] mfd: rockchip-pwm-v4: missing select REGMAP_MMIO in Kconfig
- [Medium] mfd: rockchip-pwm-v4: unclocked MMIO mux ops and missing
  NO_REPARENT
- [Medium] mfd: rockchip-pwm-v4: partial enable mask check in
  rockchip_pwm_v4_is_enabled()
- [Low] mfd: rockchip-pwm-v4: hardware mux programmed before child-count
  check in probe
- [Low] mfd: rockchip-pwm-v4: unnecessary bespoke parent accessor
  rockchip_pwm_v4_from_dev()
--

commit a5982e3a453267799322896ebc33fd493a1cb8d6
Author: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

mfd: Add Rockchip PWMv4 core driver

This commit adds the core MFD driver and shared register/state header for
the Rockchip PWMv4 hardware block, owning the shared MMIO regmap, clocks,
and interrupt and populating a single enabled child function device from
device tree.

> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f03..d577e15fd259e 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -1433,6 +1433,21 @@ config MFD_RN5T618
>  	  additional drivers must be enabled in order to use the
>  	  functionality of the device.
> =20
> +config MFD_ROCKCHIP_PWM_V4
> +	tristate "Rockchip PWMv4 multi-function core"
> +	depends on ARCH_ROCKCHIP || COMPILE_TEST
> +	depends on OF
> +	depends on HAS_IOMEM
> +	depends on COMMON_CLK

[Severity: Medium]
Should MFD_ROCKCHIP_PWM_V4 select REGMAP_MMIO?

rockchip_pwm_v4_probe() unconditionally calls devm_regmap_init_mmio_clk().
Without select REGMAP_MMIO, configurations with CONFIG_REGMAP=3Dn,
CONFIG_REGMAP_MMIO=3Dn, or CONFIG_MFD_ROCKCHIP_PWM_V4=3Dy and
CONFIG_REGMAP_MMIO=3Dm fail to compile or link due to the missing
__devm_regmap_init_mmio_clk() symbol.

> diff --git a/drivers/mfd/rockchip-pwm-v4.c b/drivers/mfd/rockchip-pwm-v4.c
> new file mode 100644
> index 0000000000000..b861e67fb6b39
> --- /dev/null
> +++ b/drivers/mfd/rockchip-pwm-v4.c

[ ... ]

> +	parent_hws[0] =3D __clk_get_hw(ddata->pwm_clk);
> +	parent_hws[1] =3D __clk_get_hw(ddata->osc_clk);
> +	parent_hws[2] =3D __clk_get_hw(ddata->rc_clk);
> +	mux =3D devm_clk_hw_register_mux_parent_hws(dev, mux_name, parent_hws,
> +						  ARRAY_SIZE(parent_hws), CLK_SET_RATE_PARENT,
> +						  ddata->base + PWMV4_REG_CLK_CTRL,
> +						  PWMV4_CLK_SRC_SHIFT, PWMV4_CLK_SRC_WIDTH,
> +						  CLK_MUX_HIWORD_MASK, NULL);
> +
> +	clk_disable(ddata->pclk);

[Severity: Medium]
Can CCF access PWMV4_REG_CLK_CTRL while ddata->pclk is disabled, or
reparent ddata->core away from rockchip,clk-src?

Without CLK_SET_RATE_NO_REPARENT, clk_set_rate() or
clk_set_rate_exclusive() on ddata->core evaluates all three parents in
clk_mux_determine_rate_flags() and can switch parents.  clk_change_rate()
then invokes clk_mux_set_parent() with a raw writel() to PWMV4_REG_CLK_CTRL
while ddata->pclk is disabled.

On RK3576, pclk is a gated CRU clock, so unclocked MMIO access can stall
the bus, raise an SError abort, or silently drop the write.

Additionally, if PWMV4_REG_CLK_CTRL initially holds the reserved encoding
0b11, the mux lands on clk_orphan_list and a concurrent clock registration
before rockchip_pwm_v4_set_clk_src() calls clk_mux_get_parent() with pclk
disabled.

Since the clock source is selected statically from rockchip,clk-src,
programming PWMV4_REG_CLK_CTRL via ddata->map (or using
CLK_SET_RATE_NO_REPARENT with pclk-aware mux ops) would avoid both
unintended reparenting and unclocked MMIO accesses.

[ ... ]

> +	ret =3D rockchip_pwm_v4_set_clk_src(ddata);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * A channel can only run one function at a time. Refuse to probe if
> +	 * the device tree enables more than one function child.
> +	 */
> +	if (of_get_available_child_count(dev->of_node) > 1) {
> +		dev_err(dev, "only one function may be enabled per PWMv4 channel\n");
> +		return -EINVAL;
> +	}

[Severity: Low]
Should the of_get_available_child_count() check happen before
rockchip_pwm_v4_set_clk_src()?

When a device tree enables more than one child, rockchip_pwm_v4_probe()
still reprograms PWMV4_REG_CLK_CTRL without restoring it before returning
-EINVAL, which can disrupt a bootloader-configured channel.  Moving this
check to the start of probe also avoids unnecessary resource setup.

> diff --git a/include/linux/mfd/rockchip-pwm-v4.h b/include/linux/mfd/rock=
chip-pwm-v4.h
> new file mode 100644
> index 0000000000000..408ebe6906c9b
> --- /dev/null
> +++ b/include/linux/mfd/rockchip-pwm-v4.h

[ ... ]

> +static inline __pure bool rockchip_pwm_v4_is_enabled(unsigned int val)
> +{
> +	return (val & PWMV4_EN_BOTH_MASK);
> +}

[Severity: Medium]
Should rockchip_pwm_v4_is_enabled() require both bits in PWMV4_EN_BOTH_MASK
to be set?

Returning (val & PWMV4_EN_BOTH_MASK) evaluates to true when only one of
PWMV4_EN_MASK or PWMV4_CLK_EN_MASK is set.  If bootloader state leaves a
single bit set, callers treat the channel as running and can skip
clk_enable() on update, then underflow it on disable.

Checking (val & PWMV4_EN_BOTH_MASK) =3D=3D PWMV4_EN_BOTH_MASK would match t=
he
sibling check in drivers/pwm/pwm-rockchip.c.

> +/**
> + * rockchip_pwm_v4_from_dev - get the shared PWMv4 state for a function =
device
> + * @dev: the function device, a child of the PWMv4 core device
> + *
> + * Function drivers obtain their shared resources through this helper. K=
eeping
> + * the lookup centralized makes it possible to support layouts where a f=
unction
> + * no longer lives below a core device, as is expected for later IP revi=
sions.
> + */
> +static inline struct rockchip_pwm_v4 *rockchip_pwm_v4_from_dev(struct de=
vice *dev)
> +{
> +	return dev_get_drvdata(dev->parent);
> +}

[Severity: Low]
This isn't a bug, but MFD child drivers normally obtain parent data
directly with dev_get_drvdata(pdev->dev.parent) rather than through a
bespoke parent-provided accessor like rockchip_pwm_v4_from_dev().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207123026.2491=
912-1-damon.ding@rock-chips.com?part=3D2
