Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577641;
	b=PL5BPlik05aXblLviNWqc+9JC+hCEN9fDzghkbRJTrnqdl4A13/uEOweHWVIyxtuY6iv
	 OpK9sRZMEi8f1zl3TUEzihbWGQc35bTMtq/0vp/X4oHgpgJyjYcjJfeX7BFIgOhNDunLG
	 PCab95KqXAO/i4ZMOtoyerbUdPoG8x7zqsNyeD0tnoHjyGUoJgbcYSZBPRc/uLB+4mw5R
	 EHBrr1c3+Q9hwKkNcSuYiovoWGRPQNKlMquac4JVIxz1jj6YsGVH/5vVwtlZcZ7dPrSVd
	 1OnzfXggB3C4Fl1ZNysDZH0tuC8yJFT1w78CC+Fr/2eQqgXduwduwZ+orC5WgIFXcsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mWrrACVyHLEmwIB3+mj6s9sxTFrNeXNjIEpUx1VPwM8=;
	b=nVg6hZl6h6KoZ/RFjVyvh0WALkY38mHXzuLJOrQI8WE3D5EfWoRSDV576EhTEzEJm1q/
	 DDNcldpmf/8jnXxIW20GQvGjgsnjHYtsPpOKyQ6i+Jz7uKeKzjVUzhYN1ee6jZBIrqTNU
	 TY8OBrN2yUcfOCbvcGyeQUWIdq77hZB8f17tmCC6tVLua7kkLQj2mQzRbol35qhZ/4q2j
	 vu2S4l8jKrktoHg5pQi5uDa7yuIYUC/ZjHoTKQsuRhN7Pu1DGFSG2mBmE8ZGld/8+oT50
	 4mugVTPPWhtQ//E6l4A9Q3JuD6XhVUQ/mTkjw0oXvzhZzhFNG9QZn9gJWAib8fKINVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHOdChJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530AF606A32D
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHOdChJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6CA01F000D9;
	Fri, 18 Dec 2026 07:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577641;
	bh=mWrrACVyHLEmwIB3+mj6s9sxTFrNeXNjIEpUx1VPwM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UHOdChJqeQMCr7YgrV5TzbtAUgg82aKKO7ndGDFDY3Su1JE5uMIpeqmvhegR0MeZK
	 syYEkauryRw/9dpDvRXypoQh/iTKFGoH2vJCvS14IfS4xmObloILWX8e6dvUBvs0ip
	 nzRX7E/BtxMgssxOqW74LhOIRVX4q9ghvq1/BJQn0RiDDFjgxiQq1bLRcO4ECFRF29
	 3nasK4GuzryGc0F/df+amrRjnObzgSO4JUd+BH0RwJb9WS6dRMeoBF7gw/V84FAg98
	 WsvaopBXyLdsIxVLNIVDEkT9gfpz2unrvwZ5IdNh4TdpglRLLMIRh0uI9oar4URiK0
	 aarmH8mFlTzDA==
Message-ID: <sashiko-outbox-276869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v24 09/11] regulator: p3h2x4x: Add driver for on-die
 regulators in NXP P3H2x4x i3c hub
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, linux-i3c@lists.infradead.org, mfd@lists.linux.dev
Cc: Frank.Li@kernel.org, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, lee@kernel.org
In-Reply-To: <20261218065004.3915317-10-lakshay.piplani@nxp.com>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-10-lakshay.piplani@nxp.com>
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
Date: Fri, 18 Dec 2026 07:07:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] regulator: p3h2x4x: clobbering fwnode in probe() leaks ACPI
  bindings
- [Low] regulator: p3h2x4x: missing lock context annotations on guard
  helpers
- [Low] regulator: p3h2x4x: unused macros, struct fields, and wrapper
  boilerplate
--

commit 23f7045be246492a8f06f904779b3a508477219b
Author: Aman Kumar Pandey <aman.kumarpandey@nxp.com>

regulator: p3h2x4x: Add driver for on-die regulators in NXP P3H2x4x i3c hub

This commit adds a regulator driver for the four on-die LDOs integrated in
the NXP P3H2x4x MFD I3C hub, registering them via the regulator framework
with register-protection locking.

> diff --git a/drivers/regulator/p3h2840_i3c_hub_regulator.c b/drivers/regu=
lator/p3h2840_i3c_hub_regulator.c
> new file mode 100644
> index 0000000000000..111bf1c522c63
> --- /dev/null
> +++ b/drivers/regulator/p3h2840_i3c_hub_regulator.c
> @@ -0,0 +1,289 @@

[ ... ]

> +#include <linux/bitfield.h>

[ ... ]

> +#define P3H2X4X_LDO_AND_PULLUP_CONF				0x19
> +#define P3H2X4X_LDO_ENABLE_DISABLE_MASK				GENMASK(3, 0)
> +#define P3H2X4X_CP0_EN_LDO				        BIT(0)
> +#define P3H2X4X_CP1_EN_LDO				        BIT(1)
> +#define P3H2X4X_TP0145_EN_LDO					BIT(2)
> +#define P3H2X4X_TP2367_EN_LDO					BIT(3)
> +
> +#define P3H2X4X_NET_OPER_MODE_CONF				0x15
> +#define P3H2X4X_VCCIO_LDO_CONF					0x16
> +#define P3H2X4X_CP0_VCCIO_LDO_VOLTAGE_MASK			GENMASK(1, 0)
> +#define P3H2X4X_CP0_VCCIO_LDO_VOLTAGE(x)	\
> +		FIELD_PREP(P3H2X4X_CP0_VCCIO_LDO_VOLTAGE_MASK, x)
> +#define P3H2X4X_CP1_VCCIO_LDO_VOLTAGE_MASK			GENMASK(3, 2)
> +#define P3H2X4X_CP1_VCCIO_LDO_VOLTAGE(x)	\
> +		FIELD_PREP(P3H2X4X_CP1_VCCIO_LDO_VOLTAGE_MASK, x)
> +#define P3H2X4X_TP0145_VCCIO_LDO_VOLTAGE_MASK			GENMASK(5, 4)
> +#define P3H2X4X_TP0145_VCCIO_LDO_VOLTAGE(x)	\
> +		FIELD_PREP(P3H2X4X_TP0145_VCCIO_LDO_VOLTAGE_MASK, x)
> +#define P3H2X4X_TP2367_VCCIO_LDO_VOLTAGE_MASK			GENMASK(7, 6)
> +#define P3H2X4X_TP2367_VCCIO_LDO_VOLTAGE(x)	\
> +		FIELD_PREP(P3H2X4X_TP2367_VCCIO_LDO_VOLTAGE_MASK, x)
> +#define P3H2X4X_LDO_COUNT					4
> +#define P3H2X4X_LDO_ENABLE_TIME_US				5000
> +
> +struct p3h2x4x_regulator_dev {
> +	struct regulator_dev *rp3h2x4x_dev[P3H2X4X_LDO_COUNT];
> +	struct p3h2x4x *p3h2x4x;
> +	struct regmap *regmap;
> +};

[Severity: Low]
Can the unused register/bitfield macros and the struct
p3h2x4x_regulator_dev wrapper be removed?

P3H2X4X_LDO_ENABLE_DISABLE_MASK, P3H2X4X_NET_OPER_MODE_CONF, and the four
P3H2X4X_*_VCCIO_LDO_VOLTAGE() macros are never referenced, making the
linux/bitfield.h include unused as well.

In struct p3h2x4x_regulator_dev, rp3h2x4x_dev[] and regmap are never read
after probe and platform_set_drvdata() is never retrieved.  Passing struct
p3h2x4x directly via rcfg.driver_data avoids allocating this wrapper.

The custom p3h2x4x_reg lock guard can also be replaced with standard
guard(mutex), and the repeated unprotect/op/protect sequence in
p3h2x4x_regulator_enable(), p3h2x4x_regulator_disable(), and
p3h2x4x_regulator_set_voltage_sel() can be factored into a helper.

[ ... ]

> +static void p3h2x4x_reg_guard_enter(struct regulator_dev *rdev)
> +{
> +	struct p3h2x4x_regulator_dev *priv =3D rdev_get_drvdata(rdev);
> +
> +	mutex_lock(&priv->p3h2x4x->protected_reg_lock);
> +}
> +
> +static void p3h2x4x_reg_guard_exit(struct regulator_dev *rdev)
> +{
> +	struct p3h2x4x_regulator_dev *priv =3D rdev_get_drvdata(rdev);
> +
> +	mutex_unlock(&priv->p3h2x4x->protected_reg_lock);
> +}
> +
> +DEFINE_LOCK_GUARD_1(p3h2x4x_reg, struct regulator_dev,
> +		    p3h2x4x_reg_guard_enter(_T->lock),
> +		    p3h2x4x_reg_guard_exit(_T->lock));

[Severity: Low]
Do p3h2x4x_reg_guard_enter() and p3h2x4x_reg_guard_exit() trigger lock
context-analysis warnings?

p3h2x4x_reg_guard_enter() returns with protected_reg_lock held and
p3h2x4x_reg_guard_exit() releases it without holding it on entry, while
neither carries __acquires()/__releases() or __no_context_analysis.

The __no_context_analysis attribute generated by DEFINE_LOCK_GUARD_1()
only applies to its inline wrappers, not to these static helpers, causing
Clang -Wthread-safety (under CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3Dy) and
Sparse -Wcontext warnings.  Using guard(mutex) directly avoids this.

[ ... ]

> +	platform_device_set_of_node_from_dev(pdev, dev->parent);
> +
> +	rcfg.dev =3D dev;

[Severity: Medium]
Can calling platform_device_set_of_node_from_dev() here clobber an ACPI
fwnode and leak ACPI bindings on device removal?

When the parent MFD device is enumerated via ACPI without a DT node,
mfd_acpi_add_device() attaches an ACPI fwnode to the child and
platform_device_add() -> acpi_bind_one() binds it, allocating a
physical_node and taking references on acpi_dev and pdev->dev.

platform_device_set_of_node_from_dev() then unconditionally overwrites
pdev->dev.fwnode with NULL.  On removal, acpi_device_notify_remove() sees
a NULL ACPI_COMPANION(dev) and skips acpi_unbind_one(), leaking the
physical_node, sysfs symlinks, acpi_dev ref, and platform_device.

Setting rcfg.dev =3D dev->parent while keeping devm_regulator_register() on
dev lets regulator_of_get_init_data() look up the regulators DT subnode
without modifying pdev->dev.fwnode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065004.3915=
317-1-lakshay.piplani@nxp.com?part=3D9
