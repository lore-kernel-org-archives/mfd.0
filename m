Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612965;
	b=PU/CYyCSJl915iyiHv4zEk2QQP5P4wiML9PxEoyVeZrPN5gq0Q6BU0CAqtEvV/aHso3w
	 YgkaEjYAyE5JjE5D/vzx4LTGeeSdUC7vG9af1QLCvf8IYmqOGX5Fu+3r5V5AcuwEayeeq
	 XNE2gW5swHED0JT+PsH2TENjqW44g75aVx5UmRjm6GqeHEMHQBe4xSbhZs72QtLfy7OPI
	 tZdMxOhutIG/24wj71mK8OWxFzRg+ODC2WimGgAnaDFGZLvIC6oGhCTRfcUD4kCzxjXBH
	 I3h77VsK91OAr3VrgpTomP9HsgFcmPlGIfcp/5nke4o0V20krj/Qj//ErwfhQ+WQbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0MxFFzMBjDlFnKOut5xctJ1YXGhVC6XUkbZfKPSoPSc=;
	b=NAF3+4lB/TAkJKD0tZ3usZNGG/EVOR0/6tuHwI94uhBa6PzHLiIDnnP0fx2lHHl8owC9
	 E3HjA1dTmUgI+jllitRqu7MShBjmnM+CuR/AlypRPNP21c4QDCrsifov0BBEreTK69nNI
	 463ULV9mAfFc4ZDC0aw/Rw4R6ByBBzG96hghhgKzKMhZm3JXRWaTIs0EIhnwuXlXtkptc
	 AkcVBnGlDcoA4NHC5WFnkbcpzb2YanT7bwiQG0m9O8iVCPmfxvhMYTQt0dI04+hPc/1tB
	 mnI1vZHxTVHdRNbXUvEJEdsnBgAyh9arJUIbwPQ8gUBDDomX0uPfSsjXkFOHjwt05YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5pzSO3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BA3606A32D;
	Fri, 18 Dec 2026 16:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I5pzSO3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DDED1F000DB;
	Fri, 18 Dec 2026 16:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612965;
	bh=0MxFFzMBjDlFnKOut5xctJ1YXGhVC6XUkbZfKPSoPSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I5pzSO3+E/ZwOi5xBzFKVSWXmPMFWEnerHKg4NLidHXbY53a7lQB/ojRdujhHtyoK
	 loVIzut75W18mwk4iJ9bZAwohxlNkWge7wwtWcpSFElJn7quQZazMQnk6WECQt/EY9
	 ZARRPmH8nHt7WGxuNSWB7hlh5uA7xrvPEmIRn99udzdAoKOgdOwYcjHIJZV5e5/qZB
	 RQxg0eeNO+yPkx+5h1UKEp7xQN8ffApK/2iVJuuxzBsX5DrwkOr5vVRA4LNXe2MTqd
	 cFGL7DUysGUP8X1si7vQOezjxuIvA/TJ+S9UWznwgCAi9sSkt3T3wymZ+Yl0gy+gOm
	 ANVfPQgJVGR2A==
Message-ID: <sashiko-outbox-278213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261218-px8618-v1-5-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-5-ec6569ea3b1c@fairphone.com>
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
Date: Fri, 18 Dec 2026 16:56:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/bridge: px8618 UAF of devm resources on unbind while bridge
  is attached
- [Medium] drm/bridge: px8618 unbalanced clk and regulator disables on
  pre_enable failure
- [Medium] drm/bridge: px8618 leaks regulator and clk enable counts on
  active unbind
- [Medium] drm/bridge: px8618 missing reset assertion before power-up in
  atomic_pre_enable
- [Low] drm/bridge: px8618 gpiod_set_value_cansleep() fails on
  GPIOD_ASIS reset_gpio
- [Low] drm/bridge: px8618 readx_poll_timeout() masks negative
  ready_gpio errors
--

commit 6a574ab6a58bb671eeaf4dd98fbab9211066d9ab
Author: Luca Weiss <luca.weiss@fairphone.com>

drm/bridge: Add Pixelworks PX8618 bridge driver

This commit adds a basic DRM bridge driver for the Pixelworks PX8618 DSI
bridge chip, managing its power, clock, and reset sequencing so the chip
can be powered down when the panel is off while remaining in Analog Bypass
mode when enabled.

> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm=
/bridge/pixelworks-px8618.c
> new file mode 100644
> index 0000000000000..eaed9daf24160
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c

[ ... ]

> +static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
> +					    struct drm_atomic_commit *state)
> +{
> +	struct px8618_bridge *px =3D bridge_to_px8618_bridge(bridge);
> +	int ready_asserted;
> +	int ret;
> +
> +	ret =3D regulator_enable(px->vdd);
> +	if (ret)
> +		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
> +
> +	ret =3D clk_prepare_enable(px->xin_clk);
> +	if (ret)
> +		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);

[Severity: Medium]
Can a failure in regulator_enable(px->vdd) or clk_prepare_enable(px->xin_cl=
k)
leave the enable counts out of balance with atomic_post_disable()?

Because atomic_pre_enable() returns void, px8618_bridge_atomic_post_disable=
()
still runs on disable and unconditionally disables xin_clk and vdd, trigger=
ing
WARN splats in clk_core_disable(), clk_core_unprepare(), and
_regulator_disable().

Rolling back on error and tracking the enabled state so atomic_post_disable=
()
only disables active resources would also avoid driving reset_gpio and poll=
ing
ready_gpio on an unpowered or unclocked chip.

> +
> +	fsleep(3000);
> +
> +	ret =3D gpiod_direction_output(px->reset_gpio, 0);
> +	if (ret)
> +		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);

[Severity: Medium]
Does the first atomic_pre_enable() after probe skip asserting reset_gpio?

px8618_bridge_probe() acquires px->reset_gpio with GPIOD_ASIS, so on the fi=
rst
enable reset is never asserted before vdd, xin_clk, and the 3ms delay.  If
firmware left reset unasserted or the chip outside Analog Bypass mode, it
misses its power-on reset pulse until a full disable/re-enable cycle occurs.

Asserting reset with gpiod_direction_output(px->reset_gpio, 1) at the start=
 of
px8618_bridge_atomic_pre_enable() would preserve splash during probe while
ensuring a reset pulse on the first enable.

> +
> +	ret =3D readx_poll_timeout(gpiod_get_value_cansleep,
> +				 px->ready_gpio, ready_asserted,
> +				 ready_asserted > 0, 500, 20000);
> +	if (ret)
> +		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
> +}

[Severity: Low]
Will readx_poll_timeout() mask negative errors from gpiod_get_value_canslee=
p()?

gpiod_get_value_cansleep() returns a negative errno on read failure, which
fails ready_asserted > 0 and stalls for the full 20ms timeout before logging
-ETIMEDOUT.  Breaking on ready_asserted !=3D 0 and checking ready_asserted =
< 0
afterward would exit immediately and log the real error.

> +
> +static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
> +					      struct drm_atomic_commit *state)
> +{
> +	struct px8618_bridge *px =3D bridge_to_px8618_bridge(bridge);
> +	int ret;
> +
> +	ret =3D gpiod_set_value_cansleep(px->reset_gpio, 1);
> +	if (ret)
> +		dev_err(px->dev, "Failed to assert reset GPIO: %d\n", ret);

[Severity: Low]
Can gpiod_set_value_cansleep(px->reset_gpio, 1) fail with -EPERM here?

Because px->reset_gpio is requested with GPIOD_ASIS, GPIOD_FLAG_IS_OUT is n=
ot
guaranteed to be set if gpiod_direction_output() in atomic_pre_enable() fai=
led
or if atomic_post_disable() runs first.  gpiod_set_raw_value_commit() then
returns -EPERM and leaves reset unasserted before xin_clk and vdd are cut.

Using gpiod_direction_output(px->reset_gpio, 1) here would guarantee the li=
ne
is configured as an output.

[ ... ]

> +	px->bridge.of_node =3D dev->of_node;
> +	px->bridge.pre_enable_prev_first =3D true;
> +
> +	return devm_drm_bridge_add(dev, &px->bridge);
> +}

[Severity: High]
Can unbinding the I2C device while the bridge is attached cause a
use-after-free on px->vdd and px->xin_clk?

Bidirectional OF graph links between the DSI host and bridge are marked
DL_FLAG_CYCLE, so fw_devlink does not unbind the display consumer before the
PX8618 I2C device.  On unbind, devm_drm_bridge_add() only calls
drm_bridge_remove(), which leaves px->bridge on encoder->bridge_chain.

devres then runs devm_regulator_release() and devm_clk_release(), freeing
px->vdd and px->xin_clk, and releases the GPIO descriptors.  Any subsequent
px8618_bridge_atomic_pre_enable() or px8618_bridge_atomic_post_disable()
dereferences those freed pointers and released GPIOs.

Implementing .remove to call drm_bridge_unplug(&px->bridge) and guarding
bridge callbacks with drm_bridge_enter()/drm_bridge_exit() (as in
ti-sn65dsi83.c) would prevent callback access after unbind.

[ ... ]

> +static struct i2c_driver px8618_bridge_driver =3D {
> +	.driver =3D {
> +		.name =3D "pixelworks-px8618",
> +		.of_match_table =3D px8618_bridge_of_ids,
> +	},
> +	.probe =3D px8618_bridge_probe,
> +};

[Severity: Medium]
Does unbinding the I2C device while the bridge is enabled leak the vdd
regulator and xin_clk enable counts?

Because there is no .remove teardown or devm action registered on enable,
unbinding before px8618_bridge_atomic_post_disable() runs leaves px->vdd and
px->xin_clk enabled when devres releases them.  _regulator_put() then hits
WARN_ON(regulator->enable_count), leaving both the supply and clock enabled.

Registering a devm cleanup action on enable (released on disable) or tearing
down active resources in .remove would keep enable counts balanced on unbin=
d.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-px8618-v1-=
0-ec6569ea3b1c@fairphone.com?part=3D5
