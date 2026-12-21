Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891063;
	b=rEv8GPrDzth/T4jl+8PpCLjIu+nQqkMYJsT6aZvH+nMABvAlQpo22De/9QGAxOH4JNWS
	 /bdTf/ZANHifuRpX1o4BOV8nF/gpC0y/FkiPtsBn0dvxwRAij/RXhavIbQFkgzOmgkm9Z
	 gu5IESJHxTwbUr9/BkmU1vbXi/njRpsdYEL9sHpEz824lZGkZvNs1QL9JxeH0oaFqm4v9
	 e32e+jy0U9Sil/EL1tqJvxmiEjPeHM318olU5skXWhyqCA9T6HtyZh3L2Kud/lJXRoreZ
	 AtvHUx7NmrJwSvEYUmFbaE7OLCKPKr9pka+0fKfDRRUEs9T4tX5DJ6CcHoIhbMPiSQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dAt4G6cfeH2SO0etEq+CvsAMzMKvAjsJbO7v3wzvolE=;
	b=teyBK2fHtscd6MkePeOU/VIcupaCT21kgemtitZZPQSwho4MTcy8kHriJjniuKXJK3Hn
	 aD/hjuUwzIGFUUprZsKOiOYZCIaHqRAHKyYkpCyu70SLfklbkQRhpkgHbvdlF/Us49wZ3
	 ATr70dZwWE3sktAfVBgaK9LW7gFK6zan5PXVUShAg+yzk93RP3/rFdG7D/4THDy4gzwKt
	 mk7+LX8HL0dXjeaWUkuV4ybaj7LSon/Y7Yz2SiOHZAKnqvmWm76zyaO65on2icmg6bybh
	 GO8MevJ+M40ImrfWiJT08sIRtWXOuFER3tNla1juf8/Tn4BN4zddTXPBAX0jxDC1bGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3lb7n38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96EED606A31A;
	Mon, 21 Dec 2026 22:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3lb7n38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC0C31F000D9;
	Mon, 21 Dec 2026 22:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891063;
	bh=dAt4G6cfeH2SO0etEq+CvsAMzMKvAjsJbO7v3wzvolE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3lb7n38ZaVy4LzDAHYXoXO8ZEi3lziqRJndVkSrakSN4oWasOjGtHfKmLGjISHtx
	 +Sxlgnwp/xvQ1CnzTSoOaiEDto4SRaQ0RcvJrh15tqbIJ9T9pZ2onnuHhhDuajgMB8
	 zg9SL7OA3OHQI3PAMq1UK2OpXVUX6C0MyEm0R809aF8ZgAIjYKeYs6ydd2ede6CSN3
	 PltvlBdbrbUwRGu8fOjqSH1eyEnCMQhHz3aZlvD/gtIIxapduQqtLYV/sEq0mmmrD/
	 Gw+Ys0QpkbM2N1WTl0cDuM8YPvfLyX/BupNqn7e3bKY9yutWSRgEpdytjbCvtRX3+h
	 7b5C2oAwucMzw==
Message-ID: <sashiko-outbox-283386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
 <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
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
Date: Mon, 21 Dec 2026 22:11:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: zte: use-after-free on unbind or rmmod in
  zx29_pd_remove_domain()
- [Medium] pmdomain: zte: parent of_node in zx29_pd_probe() can stick
  stay_on true
- [Low] pmdomain: zte: unused dev field in struct zx29_pm_domain
--

commit ea1ef4e973568da14a8808442e3b16878cbb20d1
Author: Stefan D=C3=B6singer <stefandoesinger@gmail.com>

pmdomain: zte: Add a zx297520v3 power domain driver

This commit adds a generic power domain driver for the ZTE zx297520v3 SoC,
exposing the USB power domain backed by the parent socsys syscon regmap.

> diff --git a/drivers/pmdomain/zte/zx297520v3-pm-domain.c b/drivers/pmdoma=
in/zte/zx297520v3-pm-domain.c
> new file mode 100644
> index 0000000000000..f1958a76b07a4
> --- /dev/null
> +++ b/drivers/pmdomain/zte/zx297520v3-pm-domain.c

[ ... ]

> +struct zx29_pm_domain {
> +	struct generic_pm_domain	gpd;
> +	struct device			*dev;
> +	struct regmap			*map;
> +	unsigned int			domain;
> +};

[Severity: Low]
Is the dev field in struct zx29_pm_domain needed?  zx29_pd_probe() assigns
it, but nothing reads it because zx29_pd_on() and zx29_pd_off() log through
&domain->dev instead.

[ ... ]

> +static void zx29_pd_remove_domain(void *data)
> +{
> +	struct generic_pm_domain *genpd =3D data;
> +
> +	pm_genpd_remove(genpd);
> +}

[Severity: High]
Can unbinding the driver or unloading the module while a consumer is attach=
ed
cause a use-after-free on zx29_pd?

Because the provider uses dev->parent->of_node, fw_devlink links consumers =
to
the parent socsys device and does not unbind them when this child unbinds.
Since the driver is tristate without .suppress_bind_attrs =3D true, sysfs
unbind or rmmod can run while genpd->device_count is non-zero.

pm_genpd_remove() then returns -EBUSY without removing genpd from gpd_list =
or
canceling genpd->power_off_work, and zx29_pd_remove_domain() discards the
error.  Devres frees zx29_pd anyway, leaving a dangling domain on gpd_list
and on the attached consumer, and rmmod unmaps zx29_pd_on() and zx29_pd_off=
().

Making the driver built-in and setting .suppress_bind_attrs =3D true would
prevent tearing down an active domain.

[ ... ]

> +		res =3D pm_genpd_init(&zx29_pd[i].gpd, NULL, !res);
> +		if (res)
> +			return dev_err_probe(dev, res, "failed to init power domain\n");
> +		res =3D devm_add_action_or_reset(dev, zx29_pd_remove_domain, &zx29_pd[=
i].gpd);
> +		if (res)
> +			return dev_err_probe(dev, res, "failed to add pm_genpd release callba=
ck\n");
> +	}
> +
> +	zx29_pd_data->domains =3D domains;
> +	zx29_pd_data->num_domains =3D ARRAY_SIZE(power_domains);
> +
> +	res =3D of_genpd_add_provider_onecell(of_node, zx29_pd_data);

[Severity: Medium]
Can registering the provider on dev->parent->of_node without
GENPD_FLAG_NO_STAY_ON leave genpd->stay_on permanently true?

When this driver loads as a module after zx297520v3_crm has bound to socsys,
socsys had no sync_state callback at probe time, so state_synced was never
created and sync_state was never queued.  of_genpd_add_provider_onecell()
only writes dev->driver->sync_state via dev_set_drv_sync_state().

If the domain was powered on at probe time and no consumer of socsys probes
afterward, of_genpd_sync_state() never runs and genpd_power_off() keeps
returning early because genpd->stay_on stays true.  The same happens after a
child unbind and rebind once socsys has already synced state.

In addition, dev_set_drv_sync_state() performs an unlocked write to
zx297520v3_crm.driver.sync_state, which is shared across sibling CRM
instances.  Setting GENPD_FLAG_NO_STAY_ON or handling sync_state in the
parent MFD driver would avoid sticking stay_on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-zx29usb-v2=
-0-24b72874c3e5@gmail.com?part=3D3
