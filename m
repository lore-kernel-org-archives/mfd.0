Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890451;
	b=cK67h3RLMu8T/68xVWDS9xFFaPQJ6+bRRb472fmGopNW78Sb9kd6bISGQkvLlaqIk4Fv
	 DxfNyI4+5PuFaSAuILW8bvTED0FsUFu0UKhoDqIAdJCfe9g9oaVe4AEm+8F9WJf6nQWtk
	 iV6bi2KO0X02/yLBSFwuo08Cj8rd/09jc8/R9lbPIK4KkeSl/B3iO+IcjtxecVyDKW1q5
	 H9RwLU1e9A9tcirQG/vSfTLT6PdgLM9QX1AqVAvx7ErGBKkoBlO0yGP4JpqVCcRZWN8l/
	 GEKWmPhWkTMHez3XQLB2aQuFPYc8W8oe9LW1TcPWYo4wp5qySVLOfPwusU+TDlmcr3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890451;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XPxIbcjJ3Tcjs6iq6RMAlVhZeyK6uK6yVyiL5kGEPsI=;
	b=3+OECqxY1mhh4sUDIRVbBeQgsmeOST7krs3X2ZAxnlHEUnIE+dzHYtvuNqe0+vLGg810
	 L2KvIYqAi4HLYoeXOgJhJ8LOiQCfiJSumMb6COSy5M3z7fZWnaicXF290uCqLBe6cVFAd
	 5WFkoPpAPt1mQk/fN5Uvx3Rr+af0zvtWZxRK7Tqqv7xfEvOy/9qUobvJj/e/02ALaRUcU
	 vAv33x2dtHroyFETaOTHR7559Pyt0ohrIxHtUx8rn6wjvTPVG8o7LpkqQflSjTSfNSKud
	 8bSpXvoNQPAsXzNtCYz4JeAXn/Iz0HZVJcvzrxRtNGhcny2Pyt4aveGsoYpbUlLOx2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHnRm4KC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6467606A31A;
	Mon, 21 Dec 2026 22:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHnRm4KC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2751F000DC;
	Mon, 21 Dec 2026 22:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890451;
	bh=XPxIbcjJ3Tcjs6iq6RMAlVhZeyK6uK6yVyiL5kGEPsI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SHnRm4KCY+fYyxXMOcfeVVSp2wUiD0MwCSYM1QncOxYdnCoyPd5LxRglCBNe8i68j
	 9t5ThrYC1XXcQKesdqr0R85YBUA/o+R0VptPfYXdV5Ghvv598svc3C0i3jdbGZ30WD
	 ewuuZZfQ63CL9SlB+hp8nVfXUWf5CaxGln/T6y8mHBRmy7lQFHU83A+9rwyO0/mg8G
	 1CqKdw4a8Alv7SdqJkUxQkNvx+korKfQnHd1M72ebSNPS5u9G6KFssXH0rgqYvdlc6
	 N/Dw6tvc/bB5bPzJX+IHalHwf4w5zfPua5YKBH09ykWsI72yfMpxCkCl85h56lWDEl
	 V3aeM3L5Y3WMA==
Message-ID: <sashiko-outbox-283380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/6] phy: zte: Add a zx29 USB PHY driver.
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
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
Date: Mon, 21 Dec 2026 22:00:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: zte: lock inversion from syscon_node_to_regmap() in
  phy_zx29_probe()
--

commit 43cc7e52e764ce71fb84e87ffb71eb408b8be9a8
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

phy: zte: Add a zx29 USB PHY driver.

This commit adds a USB and HSIC PHY driver for the ZTE zx297520v3 SoC that
handles PHY reset sequencing through the topcrm syscon regmap.

> diff --git a/drivers/phy/phy-zx29-usb.c b/drivers/phy/phy-zx29-usb.c
> new file mode 100644
> index 0000000000000..788e4796ec7ab
> --- /dev/null
> +++ b/drivers/phy/phy-zx29-usb.c

[ ... ]

> +static int phy_zx29_probe(struct platform_device *pdev)
> +{
> +	struct phy_provider *phy_provider;
> +	struct device *dev =3D &pdev->dev;
> +	struct phy_zx29_drv_priv *priv;
> +	unsigned int i;
> +
> +	platform_device_set_of_node_from_dev(pdev, dev->parent);
> +	priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +	platform_set_drvdata(pdev, priv);
> +
> +	priv->regmap =3D syscon_node_to_regmap(dev->of_node);

[Severity: Medium]
Can syscon_node_to_regmap() cause an ABBA deadlock between the shared topcrm
regmap spinlock and the common clock framework enable_lock?

If phy-zx29-usb probes before topclk and topreset (for example when
built-in while topclk is a module), it registers the topcrm syscon first.
syscon_node_to_regmap() passes check_res =3D true to of_syscon_register(),
which attaches topcrm's first clock (osc26m) to the shared MMIO regmap.

Every regmap access on topcrm then calls clk_enable() while holding
map->spinlock, whereas topclk's gate and PLL callbacks access the same
regmap while already holding enable_lock:

CPU0                              CPU1
----                              ----
lock(&map->spinlock)
                                  lock(&enable_lock)
lock(&enable_lock)
                                  lock(&map->spinlock)

 *** DEADLOCK ***

CPU0: phy_zx29_init() -> regmap_clear_bits() -> regmap_mmio_write()
      -> clk_enable()
CPU1: clk_core_enable() -> zte_clk_regmap_gate_enable() -> regmap_set_bits()

This triggers a lockdep circular-locking splat under CONFIG_PROVE_LOCKING
and can deadlock under CONFIG_PREEMPT_RT or SMP.  Using
device_node_to_regmap(dev->of_node) here, matching the sibling topclk and
topreset drivers, avoids attaching osc26m to the shared regmap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-zx29usb-v2=
-0-24b72874c3e5@gmail.com?part=3D4
