Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951820;
	b=2YU9oq8BqLRkLib1gcmeuC/EmI4S6S8CrK36qfgmSiXGJZgIAns/IoeWlkzrEC2ytkbu
	 Wq75NlyMFXtdV2Hnrj8w85liebxrqtI7JYpHMt6/gsZ1iXYE8f5pjhyFVC86ZoMzS7sPN
	 Pc0c+MDBcWCurwSKS2yBn3o6MdZfoSUZtZ0cj8krPmQy/psKuIr0WnRIdCvdhFJi8K7T/
	 Nq2Kl53q3MsZ09PzGK8g9eqJ6gm6Way5ve+IZ7B2jZbrFcIqwhm+LLhTnmeIG8zm51zFX
	 s8SDacMGMNDYeqZyr2qAm6qhWW+H9PDGSyRyD0Sl0q2eOgy0OQOSPnby3lKkbQ1NBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
	b=RTsK4cBB7nZd00efmdE7rBKxxLUMCM8BYQtGY/I3qKzaTO8g9Lv4+Pip2QSyJAyGF2WC
	 ItD4jPBqx56EUqMSBUXTKjk8QqZtPM+OlWCbycPjapAJg9gHG3Qmr5fkaleb6UY7doNN0
	 HU8IjUX1JMMFGyM2zHffVDlj0LclQev23LLb4/2IoI3PzY5KuCZU+8H+v3xq6QjAxhCNl
	 +wwR9IdRqzGgT/0Y4Om7GtGrJS97eO65s9Sf0CUZDxP3xPD8dFLgm1rRMT6l72Na/xGMh
	 Uh2AusKdEEF1pOEgGFyiqGnhXfSN8UEGgKUxJeTCvDqT3vCXRdT8uzDvNywT5FbNZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ccnN2nd6;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF62606A684
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 15:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF62606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ccnN2nd6
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5690bc00e9so156126466b.3
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 07:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797951817; x=1798556617; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
        b=ccnN2nd61BWAae5Yj11z7M4aa5OAJ40Kkq4F5JY3W6NdkzyY8DJnKFnqi/maoZG1QO
         w4BBs0My1djpWv3JWwyYO1thwCUmMqhD/xuHtPNgjU6H/oAZV3zbDbIRPvstuFKmnkmb
         +ANWvNxn9sNJj00xn0biVgnnENhhUiNCETt4WS6EpbnKBdX3prPHRLCgCISCHIIQEeD1
         cVv1iesOwQBdE5Wc77D++1Gch39KHJpI396KkDv1APJeklZCKB4HMg1/S1QqfONNCr7B
         dW81bIFN3ryv4EZ/cVciopAKaKId6LCulWtY0AnUlRX1so17Nq/WLZhVVIX5uSroRsWd
         9FIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951817; x=1798556617;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NwH45gmzGAloQP2Q1TxTfS8Gvq2x1bMFAbaymZxGTTg=;
        b=hN9ualS4IX+OHpUMNwk4dAr7sXuSt2ZIro3Ad1hMj+FUv47BQryvUSC4NYpC2L3XyC
         NSDg8SDNpcgqhvb8cm6U8kNurKd9pUfS0PSbeGnhNqjQ1tBPWVDkkImzWUY5yZ1ySjgr
         ZdNhDOL5lbnNxwz61BDMi5jQWEe9Lvfy9KFLRJsPC2wSVB1jkOl8an0m0pcMeFaOll2z
         jMS7e4OihPCoUq+PA8IGRqP8Dh/95No8sXpncDPAkDLLE3xTGJjnYvtVfLCKzIi5jUdP
         a7vjaxFVBAEyxjo7DYoY09etMHvqMj/Efp7JiSOpc0rNAy9S4bQUZ8z0meRLO/Eus/LI
         /brQ==
X-Forwarded-Encrypted: i=1; AL+hErHa79ZJ+yvCY4LIoohYeN7d/Mb+CqKBK2BzdlD5c5DBnkoDdi8uZjXuUW0TjYrCOijDqI8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHCuPdeKkr6KpRT8hJNs1fGXC2MAeXWQ4oDFnef75IwQ8WncjL4
	Si3kOr2C5KY70N7YySanGG6wmfBKEgLqcV5pwP9H4+dZCT/GCWhMn9c1UOjpkf3f6Eg=
X-Gm-Gg: AZFdTZfvzG6weCmE7yBqmQJQV0by/0t+YuCaoo9y+gfNS0YEuEkPibWQ207xYWB/Vo0
	22zmjNZLX3/OLMYQ74zMYKMBw1Aqtd5TuMCp9p9Y5BOmXN/E8cnBBvNiYi2p9NN7V3Cj0438Uey
	CO+mw3ye6NIuNygRa31osNgPsw9b6wDLDS6+tjY1ryIB3MQobJ36fNg/Xxev/8WulDVp56PpIZm
	hnOaWKIdk7SwQoXpu9W6ec6my5MzK4uG4aD5D96hhOBlTSxSrN2C/R6EMEB/TurS/1YDtM2Ym+E
	ZfYh0S2H6Nm3qQHlvKpG1xJ25/F477Wd5JpbQpqdiBMwZ8B3jB2GvU/RK8mCtgXpjOKrjSFcPoR
	+1UqAnFKi9TlNQw2lD9U9QqGMr4Q/YPl5gXHO75peHU3KMiZIT6Y5PnYqEmNumNL0pe5pufJ+PA
	7VpQAadmZ+kGD69Q2Ew4BBv5G7QASl1Z5TOZzTQYSuzcLYC2k7SplvsM/fpMcz1T2kODReLZgMg
	ox+A774M/jf/bqrM047myRbTJHg8vjBTnOJ2XaKjlGtygRHUn3VlHTjJgmAOUEHiZQVxC6mXpNs
	LDdlmk0QzpQ3O3Yt/MCwI++IFPecCW1ot3Cr2EVpU3kW6GGcsMMdMNWzwaC/Ef/m9C6ev2MWmwk
	YgxlCYJWe6ukjPAOYv4wSaU6YsALw/xoNW2RqmJmDmQ==
X-Received: by 2002:a17:907:c28:b0:c56:b3da:c0d1 with SMTP id a640c23a62f3a-c59ea7f8808mr166361666b.19.1797951817212;
        Tue, 22 Dec 2026 07:03:37 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca64dsm249316066b.15.2026.12.22.07.03.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 07:03:36 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:03:36 +0100
Message-Id: <DNRCQ5Q4MMKY.38LNYYTQSFFY@fairphone.com>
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
Subject: Re: [PATCH v2 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-5-5b8052d07339@fairphone.com>
 <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>
In-Reply-To: <iahijfcpvnsszhovbcptezwluxd6w3eyo4rpmejbfin7oshw6w@4lxl5ksvnehe>

On Tue Dec 22, 2026 at 3:51 PM CET, Dmitry Baryshkov wrote:
> On Tue, Dec 22, 2026 at 03:32:20PM +0100, Luca Weiss wrote:
>> Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
>> and the display panel. It can support lots of functionality for various
>> kinds of 'display enhancements' and can be controlled via a one-wire
>> protocol (via the 'wakeup' GPIO) and via I2C for different
>> functionality.
>>=20
>> The basic version of the driver makes sure the resources are managed and
>> the chip gets enabled and disabled properly when the display panel is
>> turned on and off, to make sure the IC doesn't use power unnecessarily
>> while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
>> without further configuration.
>>=20
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  drivers/gpu/drm/bridge/Kconfig             |   8 +
>>  drivers/gpu/drm/bridge/Makefile            |   1 +
>>  drivers/gpu/drm/bridge/pixelworks-px8618.c | 227 ++++++++++++++++++++++=
+++++++
>>  3 files changed, 236 insertions(+)
>>=20
>> diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kco=
nfig
>> index 43f4e0cc9bd2..e970614e523f 100644
>> --- a/drivers/gpu/drm/bridge/Kconfig
>> +++ b/drivers/gpu/drm/bridge/Kconfig
>> @@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
>>  	  The PS8640 is a high-performance and low-power
>>  	  MIPI DSI to eDP converter
>> =20
>> +config DRM_PIXELWORKS_PX8618
>> +	tristate "Pixelworks PX8618 DSI bridge"
>> +	depends on I2C
>> +	depends on OF
>> +	select DRM_KMS_HELPER
>> +	help
>> +	  Pixelworks PX8618 DSI bridge chip driver.
>> +
>>  config DRM_SAMSUNG_DSIM
>>  	tristate "Samsung MIPI DSIM bridge driver"
>>  	depends on COMMON_CLK
>> diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Ma=
kefile
>> index 15cc821d85b7..597c443da235 100644
>> --- a/drivers/gpu/drm/bridge/Makefile
>> +++ b/drivers/gpu/drm/bridge/Makefile
>> @@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) +=3D nxp-ptn3460.o
>>  obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) +=3D of-display-mode-bridge.o
>>  obj-$(CONFIG_DRM_PARADE_PS8622) +=3D parade-ps8622.o
>>  obj-$(CONFIG_DRM_PARADE_PS8640) +=3D parade-ps8640.o
>> +obj-$(CONFIG_DRM_PIXELWORKS_PX8618) +=3D pixelworks-px8618.o
>>  obj-$(CONFIG_DRM_SAMSUNG_DSIM) +=3D samsung-dsim.o
>>  obj-$(CONFIG_DRM_SIL_SII8620) +=3D sil-sii8620.o
>>  obj-$(CONFIG_DRM_SII902X) +=3D sii902x.o
>> diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/dr=
m/bridge/pixelworks-px8618.c
>> new file mode 100644
>> index 000000000000..eb0ca8941a83
>> --- /dev/null
>> +++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
>> @@ -0,0 +1,227 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
>> + */
>> +
>> +#include <linux/cleanup.h>
>> +#include <linux/clk.h>
>> +#include <linux/delay.h>
>> +#include <linux/err.h>
>> +#include <linux/gpio/consumer.h>
>> +#include <linux/i2c.h>
>> +#include <linux/iopoll.h>
>> +#include <linux/module.h>
>> +#include <linux/of.h>
>> +#include <linux/regulator/consumer.h>
>> +
>> +#include <drm/drm_atomic_state_helper.h>
>> +#include <drm/drm_bridge.h>
>> +
>> +struct px8618_bridge {
>> +	struct drm_bridge bridge;
>> +	struct device *dev;
>> +	struct gpio_desc *reset_gpio;
>> +	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
>> +	struct gpio_desc *ready_gpio;
>> +	struct regulator *vdd;
>> +	struct clk *xin_clk;
>> +	bool enabled;
>> +};
>> +
>> +static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge =
*bridge)
>> +{
>> +	return container_of(bridge, struct px8618_bridge, bridge);
>> +}
>> +
>> +static int px8618_bridge_attach(struct drm_bridge *bridge,
>> +				struct drm_encoder *encoder,
>> +				enum drm_bridge_attach_flags flags)
>> +{
>> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
>> +		return -EINVAL;
>> +
>> +	struct drm_bridge *next_bridge __free(drm_bridge_put) =3D
>> +		of_drm_get_bridge_by_endpoint(bridge->of_node, 1, 0);
>> +	if (IS_ERR(next_bridge))
>> +		return PTR_ERR(next_bridge);
>
> Should it be using bridge->next_bridge for storing the bridge?

I'm really not sure what would be better.
This at least doesn't seem to be a requirement from the DRM core since
this works totally fine.

I also used this initially, but my clanker said the following:

> There is one refcounting subtlety to watch with storing the result in
> px->bridge.next_bridge inside .attach(): drm_bridge only calls
> drm_bridge_put(bridge->next_bridge) once in __drm_bridge_free() when
> px->bridge itself is destroyed, whereas drm_bridge_attach() already
> takes its own reference on the downstream bridge while attached. If
> .attach() runs more than once during the lifetime of px->bridge=E2=80=94f=
or
> instance, if a later MDSS component returns -EPROBE_DEFER during bind
> and unwinds the encoder chain, or across component
> unbind/rebind=E2=80=94assigning px->bridge.next_bridge again overwrites t=
he
> previous pointer and leaks that reference.
>=20
> Because px8618 does not use next_bridge outside
> px8618_bridge_attach(), keeping it as a local pointer with
> __free(drm_bridge_put) (which ignores ERR_PTR values in
> drm_bridge_put()) avoids any leak on re-attach, matching the upstream
> nwl-dsi conversion:

Regards
Luca
