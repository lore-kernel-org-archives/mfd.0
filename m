Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952638;
	b=JfyaLTKaXJiOhmPmP1QyxZFhDHl+yezHN4VHdKer+iB+4rIBHbojcErx07/I2GmjqXo7
	 zplcqxP0kk9gDe/Q2147ZxiSuSc6qx2ytMPckUMO67PY+apNYDCkVGDfDHEMa7/e3oQQt
	 GxrC8XvOfgzFxXtBDlqfDCbg9nIaIfcc+wR5NQHfpgi7jjD9YLITZ34sFW1Cp8WAMFoPj
	 ozkXc/J8pUKM4fdCBeBzjQZsKbEvI827r+enmMO+qR2jzar7PxAnOQc3/GkLg+Y2qfLyV
	 5lhZywO7FCvn5Lpjy4fXTg9ISUPqPHJlbTJREWL2Fndnq0byeppxDfgUwxp57z+rdPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
	b=KbcDsPN4zaDchUZpiSvDfPXoARymQOaegUMntpWJJhJDJRcnKmBeRsyNVumhlPuS4Hnc
	 K40enqhWCsNt+KH0iBkUaXIu4EDl0rrLriavDuA92XE0xWv17pIGN521udGoUCnZ4DukX
	 brDj8RqnH2hsv6BLH6XgUqZfdKORAYw+ObPJl4VwUVqgxx9CYhhxqDl5vj0QSgWl7Qtho
	 fCiS7s+DTZkJs9Uu7m3hKfCrna/XxZDbrYgipGP43DTw38qE+64YBAOGCrotWX9zmKi7F
	 Dxt134j+ADadk985CXwE5PVY+SZKB2CuphTi5y8WSaltM2oT3oSCUe+Ta1pQ9fGxrbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="3/NCgTn4";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55711606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 15:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55711606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=3/NCgTn4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566cf8359cso153702266b.0
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 07:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797952636; x=1798557436; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
        b=3/NCgTn4gNlFhZKIjycHqpSw3wgtQ8rJkKr4Y1HFYoVUf9r0hvjt3kmWmCbblGrvtn
         /AvNi+IONOauZCON4f3ikgGn/pL3M6Qtbf2v4Fb72+AOcwhk0iOZt3rtgbkMwev2fEFR
         Fr4vSLY4GmuN58vN/mqeKD0y+1UtBcNe5rptP1ftZV3gaVU7OxROYnqRACLJz3Q2qbQe
         0pxgbD46rv93MK8/AUyWv/8F4V3+TU7ulY+YhQ8nBPcwtC1yssoybDKi4ukckRCYDa4H
         oUyISZLo/pAxw7sSvy+dWYranC7a49FO+YbNqLp4kB1J0oSAR2mAVQ8Qn0vN+bhM2E31
         NXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952636; x=1798557436;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHfBm1aoMDjwXJWEZoer/sJ2oDyz2U6dNbh2TMa1Qp4=;
        b=wmJ4Hvvkzf1qqfohPSNEHeSn1hJOp+kByxM/Ucyx5myljy83uYV9KfFg4OIEZw4rJx
         5L56kSOTRZenHirapgPEVMiJRoDbxnKLhZUwSqGPLi6lz57sbgqS6XTc2AZrWixo0zWI
         o7+epGe4FFQ/LgP5IHqu0KBfWkX40gO7wXWt+xqXwFroVIrWujUolkmJiDC/zc+MUli5
         m1wBc+spXRt5q+iFKl2K/Xy0geJLpygEq3aiyJ9TRU/xZqCKrcFh6tJIl1sNF7V/J2Je
         oKPpUtqKCNGZMfmQX5LPuUq+exP2+lxpIqfnLCy+7setzeFBu1iU8Gd4qHzdZMnTMLOI
         YByQ==
X-Forwarded-Encrypted: i=1; AL+hErFohj6cydZ3UZ7og6m5sC0F+ob1gCmq4EMExrhNjhBtNpY+25pfpu4It0oNBhn/18v9KNM=@lists.linux.dev
X-Gm-Message-State: AB4q+uEDkWy6VtoPcR2WbY/yBIH9WXQ91z67Z/cs9vaNaw9TMSUeAdHR
	qwkWCKqOM79hI7LcvedU0/r38IDy/cf+riTJ4g0UF0eYyBrqD+EiqanohJN2uAjf1CI=
X-Gm-Gg: AZFdTZdH7eFPoKlXQJOU82V9TVj1+ZApnF8ByDtaGZG8sYzd/qinrWy3zxf++JO3l/O
	966x6dUUqmSA/sNngpVBorxvdlaYKOXlFYS06mtUlSyTFhLRrfEN/ewMDqUPyhLpF7kdDB4hwsI
	RTRw/ZBuq2UpelzOLiOCUGV65llNNU8pqw4GdRwqLt9KhRn51L3v/BLg8iPcSx5IJoAs4HOXzr6
	KF82jAXLUEIvJ8eyMg8/zRunP2COrEBToSYdqhiMriAduBMqO47CKAuvgmMelMENKd5eHSwiLkA
	YBbCfFagCL6WaedB9rLIB9hbh9YVhd+5nVslIpWtgFlSwU/7WBeGb/wPXetZOJquDKE7zusBIMz
	BjGl/K3uOe7XzLQLp0yjkYj8lMiACKemx5XIM27P3cbhs2E0srVnkVF483R/A5slb517f2qFq3z
	jsRVwh4dQ6cYGSdMlvZjKBzg+yWPfWPYnZjxdqh7sB26zt174eaWJDrhetq9TrPnsxK1/GwkuXc
	iW/kfmHBWY+XWV7NQScuQWL4tWB4llpsKU8K/hmEIJriDlLise6X4g8oSjvkvCVBrrPDMrW45i1
	l//ed+vD2mXG7mx62kUmFRtover0BOF43p19ekVD3fA3JlgvrDsRd8rRJbWfmtkUTkSgGnv7psX
	SGG7alm7Yju1CK0KA1vw=
X-Received: by 2002:a17:907:ea8:b0:c56:710c:8d3e with SMTP id a640c23a62f3a-c59ea80ec85mr168447766b.30.1797952635663;
        Tue, 22 Dec 2026 07:17:15 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm254190166b.25.2026.12.22.07.17.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:17:15 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:17:14 +0100
Message-Id: <DNRD0LNYYSRC.3A2JH6OFHGVWS@fairphone.com>
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>
Cc: "Lee Jones" <lee@kernel.org>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley"
 <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>, "Bjorn Andersson"
 <andersson@kernel.org>, "Konrad Dybcio" <konradybcio@kernel.org>, "Abel
 Vesa" <abelvesa@kernel.org>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Dmitry Baryshkov" <lumag@kernel.org>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jernej Skrabec"
 <jernej.skrabec@gmail.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>,
 <~postmarketos/upstreaming@lists.sr.ht>, <phone-devel@vger.kernel.org>,
 <linux-arm-msm@vger.kernel.org>, <mfd@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
 <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
 <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>
In-Reply-To: <pok3spiklgcyp6j7wrenzhzelnnujmtlthmt3pb25hkr2h7kv3@7eabs3mb427q>

On Tue Dec 22, 2026 at 4:12 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 04:03:36PM +0100, Luca Weiss wrote:
>> On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
>> > On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> >> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> >> and the display panel. It can support lots of functionality for vario=
us
>> >> kinds of 'display enhancements' and can be controlled via a one-wire
>> >> protocol (via the 'wakeup' GPIO) and via I2C for different
>> >> functionality.
>> >>=20
>> >> The basic version of the driver makes sure the resources are managed =
and
>> >> the chip gets enabled and disabled properly when the display panel is
>> >> turned on and off, to make sure the IC doesn't use power unnecessaril=
y
>> >> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mo=
de
>> >> without further configuration.
>> >>=20
>> >> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> >> ---
>> >>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>> >>  drivers/gpu/drm/bridge/Makefile            |   1 +
>> >>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 +++++++++++++++++++=
++++++++++
>> >>  3 files changed, 236 insertions(+)
>> >>=20
>> >> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/=
Kconfig
>> >> index 43f4e0cc9bd2..e970614e523f 100644
>> >> --- a/drivers/gpu/drm/bridge/Kconfig
>> >> +++ b/drivers/gpu/drm/bridge/Kconfig
>> >> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>> >>  	  The PS8640 is a high-performance and low-power
>> >>  	  MIPI DSI to eDP converter
>> >> =20
>> >> +config DRM_PIXELWORKS_PX8618
>> >> +	tristate "Pixelworks PX8618 DSI bridge"
>> >> +	depends on I2C
>> >> +	depends on OF
>> >> +	select DRM_KMS_HELPER
>> >> +	help
>> >> +	  Pixelworks PX8618 DSI bridge chip driver.
>> >> +
>> >>  config DRM_SAMSUNG_DSIM
>> >>  	tristate "Samsung MIPI DSIM bridge driver"
>> >>  	depends on COMMON_CLK
>> >> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge=
/Makefile
>> >> index 15cc821d85b7..597c443da235 100644
>> >> --- a/drivers/gpu/drm/bridge/Makefile
>> >> +++ b/drivers/gpu/drm/bridge/Makefile
>> >> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>> >>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge=
.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>> >>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> >> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>> >>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>> >>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>> >>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> >> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu=
/drm/bridge/pixelworks-px8618.c
>> >> new file mode 100644
>> >> index 000000000000..eb0ca8941a83
>> >> --- /dev/null
>> >> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> >> @@ -0,0 +1,227 @@
>> >> +// SPDX-License-Identifier: GPL-2.0
>> >> +/*
>> >> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> >> + */
>> >> +
>> >> +#include <linux/cleanup.h>
>> >> +#include <linux/clk.h>
>> >> +#include <linux/delay.h>
>> >> +#include <linux/err.h>
>> >> +#include <linux/gpio/consumer.h>
>> >> +#include <linux/i2c.h>
>> >> +#include <linux/iopoll.h>
>> >> +#include <linux/module.h>
>> >> +#include <linux/of.h>
>> >> +#include <linux/regulator/consumer.h>
>> >> +
>> >> +#include <drm/drm_atomic_state_helper.h>
>> >> +#include <drm/drm_bridge.h>
>> >> +
>> >> +struct px8618_bridge {
>> >> +	struct drm_bridge bridge;
>> >> +	struct device *dev;
>> >> +	struct gpio_desc *reset_gpio;
>> >> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> >> +	struct gpio_desc *ready_gpio;
>> >> +	struct regulator *vdd;
>> >> +	struct clk *xin_clk;
>> >> +	bool enabled;
>> >> +};
>> >> +
>> >> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_brid=
ge *bridge)
>> >> +{
>> >> +	return container_of(bridge, struct px8618_bridge, bridge);
>> >> +}
>> >> +
>> >> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> >> +				struct drm_encoder *encoder,
>> >> +				enum drm_bridge_attach_flags flags)
>> >> +{
>> >> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> >> +		return -EINVAL;
>> >> +
>> >> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> >> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> >> +	if (IS_ERR(next_bridge))
>> >> +		return PTR_ERR(next_bridge);
>> >
>> > Should it be using bridge->next_bridge for storing the bridge?
>>=20
>> I'm really not sure what would be better.
>> This at least doesn't seem to be a requirement from the DRM core since
>> this works totally fine.
>>=20
>> I also used this initially, but my clanker said the following:
>>=20
>> > There is one refcounting subtlety to watch with storing the result in
>> > px->bridge.next_bridge inside .attach(): drm_bridge only calls
>> > drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
>> > px->bridge itself is destroyed, whereas drm_bridge_attach() already
>> > takes its own reference on the downstream bridge while attached. If
>> > .attach() runs more than once during the lifetime of px->bridge=E2=80=
=94for
>> > instance, if a later MDSS component returns -EPROBE_DEFER during bind
>> > and unwinds the encoder chain, or across component
>> > unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrite=
s the
>> > previous pointer and leaks that reference.
>
> That was my second question, why can't it be resolved in probe()? I
> think current code would leak references to the next bridge.

On FP5 this does work fine indeed, but on FP4 it got stuck in
-EPROBE_DEFER. Seems because FP5 also has mdss_dp enabled, some piece of
code is letting this probe and resolving the cycle.

Moving this to bridge_attach resolved this deadlock and made it probe on
both devices.

(In case it's useful, again, clanker output from debugging this, I
honestly haven't verified this)

> Why It Deadlocks on FP4 (and Worked on FP5) Here is the cycle
> occurring during probe:
>=20
> * px8618 defers before registering its bridge: px8618_bridge_probe()
> calls devm_drm_of_get_bridge() for port@1 before calling
> devm_drm_bridge_add(), so if the panel hasn't probed yet, 5-0026
> defers with "Failed to acquire drm_bridge" while leaving px->bridge
> unregistered.
>=20
> * hx83112a registers its panel, then attaches to DSI: hx83112a_probe()
> calls drm_panel_add(&ctx->panel) and immediately calls
> mipi_dsi_attach() (or devm_mipi_dsi_attach()), which invokes
> dsi_host_attach() -> dsi_dev_attach() -> component_add().
>=20
> * component_add() synchronously triggers MDSS bind on FP4: On FP5
> (QCM6490), another MDSS sub-component (likely DisplayPort or DPU)
> hasn't registered yet when the panel attaches, so component_add()
> returns 0 immediately and leaves the panel registered for px8618's
> next retry. On FP4 (SM7225), the other MDSS components have likely
> already probed, making ae94000.dsi the final component;
> component_add() then synchronously calls
> try_to_bring_up_aggregate_device() -> msm_drm_bind() ->
> msm_dsi_manager_ext_bridge_init(), which looks up mdss_dsi0's remote
> bridge (px8618) and fails with -EPROBE_DEFER because px->bridge still
> isn't registered.
>=20
> * hx83112a unregisters its panel on failure: That -EPROBE_DEFER
> propagates back out of mipi_dsi_attach() ("Failed to attach to DSI
> host"), causing hx83112a_probe()'s error path to call
> drm_panel_remove(&ctx->panel) before returning -EPROBE_DEFER=E2=80=94so t=
he
> panel is gone again when px8618 retries
