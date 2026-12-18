Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611997;
	b=2i+/OCCwHg3Q/FcSlMlGJMkH1ONCZYYKq9huWrRViowcZIZYgiDBrYa9AE/d3IomNGoB
	 QsGuTSC5px5yDX+nqtGP3CZkS7KUcxkxuwGwAhe9i3qeifY8dmH8aUlM9Nux1K5r7PuEX
	 vmv4pr0U50P6chv+uRlpUUIooh7O5zf0kFKayQKMdW2klkLSrlX2HFA+ADyBmS1rtSh9v
	 FkW9OH0E3cB5v6HgLlloKKDfSsw+oG11KIKoxVoOccYJfUK01rDS51FziHw3337pUYMAj
	 aP4YtfNc5ImS7iRc2At7oPc4ldHL4Pjx7b5Alny7ZnbJXaHe5+6UXL+lT+UG5fDQYmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
	b=HyDiL8XdBjoFU8Nof+QXZtj5Yca7HncaPg2C9YwZIk4tLjRuhFRmYpHdCRLcn64FLntl
	 pFWo9sb2oUxljipALhArLvNhaQ1/uLF96C8rPb/C5ZNj4zmvkDGSRowEmC9vvzVxuuXOu
	 QuuKFtUbSuYKNQJ+diM9tnGhbzDDMp5sOtRqjBpqx8i4Y7LkGvOTBDlzwoOQalaa2xyYy
	 o/mP+J3cbtoyW8KUi8ZoYnb5o9bNKIitjNoQmoaHl2zgxBjEqfSeveX9hhF50an/l3hH3
	 F20XCKqGnodTDeOAN/yy46tgogp9WOcupbtphXoRqUdex7IO66bicGH1bA75M7Pw8JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="n983Ow/J";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A104060A2611
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A104060A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=n983Ow/J
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c598f0c533fso38948566b.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611995; x=1798216795; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
        b=n983Ow/JodNkuUiSXcI9D8dTFOvzdM7d06a1fJnhtNAjIGod9/9GN+dRE0Rg/t4Stc
         s/fO6tVAXP/LidYvNDY+WESg6cPOJKmNuLsg1d3tAYXzodjyEhbZzAt/U/xzUDnn29VM
         PNZLpdYhzDAyZkcQkmUr1Z0vgitHI2X0TLuCdJvmJZvG9muf+/R2flY3O+KkdvK05Ysh
         7YhirZnXkr3G4VVaAWy7ofMyaJwxyn8LfcKG+nINHnRiMxWdztK5fVuOgnV162nnij8I
         q2gnZxq35TeMaq8IgK9+q1puo66GE+7kT/TAyi2hbs/qx4UpTst7dELk10RsbaHHerqV
         vwAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611995; x=1798216795;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1G8fpLDFX8ICrcMJUhjkDHj13rUECj10MKzs+4EzMzM=;
        b=K8C2SeXKRjpa8q89gpbwve5vl/fJWf4lamHOIwK6Ud7PQw1BEetwDtOAnZWhkGpc7M
         THKLAFRbr49WmD7F8itfZlL6Mt1V02NRveFj6HoCGpCLf04o30UIylKAbf7UOjHybLNf
         Yc9OUlahFT5ufSKGvJVdWEc0sZtfZLl6ZCYQk+08F0dxYS4I1+8mPTfVxT+JeU/KpkYb
         IeKTa8O3bcxJLsT+KnsAgePSKitpPs5nA4cWuuGp98uMPs/vn8CZAyfmAUl3Wse+BTay
         6KScuB4LDXC969RBN0ZwRLcARkgDcHpQpfR1iwiGz5ddKBYFZPCW9fzTf3kWLqt2MvXX
         WoNQ==
X-Forwarded-Encrypted: i=1; AL+hErFx43NUyj6bJlB3jN6FIOSHw2X3PZ8oEkBXBJTJLew6thT+M3JNHsjij0mA0L2ocs5t874=@lists.linux.dev
X-Gm-Message-State: AB4q+uGAmrT/M5Vd4FckJVRxvqOTc57TG1zLlhrIhie8JQayGsJ6oZqx
	nVMxfMTy1/MeoHLsunSNNdNfjqJwvL6mCX2P5MRGv+2Ld9CeRhE7ybKsh1yLA4GbOW4=
X-Gm-Gg: AZFdTZd54SO0A5pPedTSoxqlpb+v/D0VyW23MICsgNQ/fVqNhHPZ+ya6k8Bawrkzg8N
	Ibc967qC8EVQcUGA7NSB7FbDyEpsB1PgTWmFSPMoa0ZcX1Agm4pQzjzGd9dVL6qi+OvNA50Ca/B
	AassG5M3dHsLgpvv8L25jJC8/sJV1h9/nsUIVW+Sik76kgP8loxCG0+QdozIJ0sT8WiUhg3afkW
	9bAmLV6m5ooFs9yAB5Ev9ckZYZnZG+V89muKt8fZSzeeg9/V6lxk8wJUltv9IzYnzABsm1oN+6w
	f1RVfg0veQsyJMTO20SvFjWb/XO4bTDAR8MfQxHo7NgW8HPjygDQrhpbo5NUPfadFkM5LR/zAWI
	h0tdkGNYDsmPjo/9GSE/BWHFbc5vGM//ucoDHYJpCt40H/t+c+Hb9YC+CjVsMNu2tEN7YfMArUi
	Ne6e0c2EW0bVnvhtzHcLEnRatEkmJx1dtJAf5D47wkV7ETHsclJK5KvkMuhr2hB0B2WBfgSUcV4
	DeJeW413XIbrb1ZWeWQkJoApn83CELBtfNvwNGOc0yANJFYXC68THh30wcjZa6vbmvJ5OcFGyIV
	Wq1q8BO907Az5ZZUePRkfnCs2vPQd5lNR6m16dJd8xg18UYi8gmljWHeYFum+coMel+hXLG1IGp
	b+t8QsgGj72U90/IuA3/LDxT8BB1R
X-Received: by 2002:a17:906:d550:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c56a307d6afmr467043566b.0.1797611995091;
        Fri, 18 Dec 2026 08:39:55 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:43 +0100
Subject: [PATCH 5/8] drm/bridge: Add Pixelworks PX8618 bridge driver
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-5-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=7580;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=ZFnu/pZ1bTedrI1WbKUvVqYsCCtw+bPmDwBZBDtGh7o=;
 b=n315ixPxWBtGuvlaZtyDHKnn0IFweWBMu/WX7K0mdgEHuLoWE6oarmJa8fG+eqYFFM4uk8r7a
 Bcfyh37IXLyA/BJ1crZ3FZyD97gYsvR7eXIe9yb2Q1J0FvSYXoq6YQK
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a driver for the Pixelworks PX8618 IC, which sits between the SoC
and the display panel. It can support lots of functionality for various
kinds of 'display enhancements' and can be controlled via a one-wire
protocol (via the 'wakeup' GPIO) and via I2C for different
functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/bridge/Kconfig             |   8 ++
 drivers/gpu/drm/bridge/Makefile            |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c | 163 +++++++++++++++++++++++++++++
 3 files changed, 172 insertions(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index 43f4e0cc9bd2..e970614e523f 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -297,6 +297,14 @@ config DRM_PARADE_PS8640
 	  The PS8640 is a high-performance and low-power
 	  MIPI DSI to eDP converter
 
+config DRM_PIXELWORKS_PX8618
+	tristate "Pixelworks PX8618 DSI bridge"
+	depends on I2C
+	depends on OF
+	select DRM_KMS_HELPER
+	help
+	  Pixelworks PX8618 DSI bridge chip driver.
+
 config DRM_SAMSUNG_DSIM
 	tristate "Samsung MIPI DSIM bridge driver"
 	depends on COMMON_CLK
diff --git a/drivers/gpu/drm/bridge/Makefile b/drivers/gpu/drm/bridge/Makefile
index 15cc821d85b7..597c443da235 100644
--- a/drivers/gpu/drm/bridge/Makefile
+++ b/drivers/gpu/drm/bridge/Makefile
@@ -25,6 +25,7 @@ obj-$(CONFIG_DRM_NXP_PTN3460) += nxp-ptn3460.o
 obj-$(CONFIG_DRM_OF_DISPLAY_MODE_BRIDGE) += of-display-mode-bridge.o
 obj-$(CONFIG_DRM_PARADE_PS8622) += parade-ps8622.o
 obj-$(CONFIG_DRM_PARADE_PS8640) += parade-ps8640.o
+obj-$(CONFIG_DRM_PIXELWORKS_PX8618) += pixelworks-px8618.o
 obj-$(CONFIG_DRM_SAMSUNG_DSIM) += samsung-dsim.o
 obj-$(CONFIG_DRM_SIL_SII8620) += sil-sii8620.o
 obj-$(CONFIG_DRM_SII902X) += sii902x.o
diff --git a/drivers/gpu/drm/bridge/pixelworks-px8618.c b/drivers/gpu/drm/bridge/pixelworks-px8618.c
new file mode 100644
index 000000000000..eaed9daf2416
--- /dev/null
+++ b/drivers/gpu/drm/bridge/pixelworks-px8618.c
@@ -0,0 +1,163 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (c) 2026, Luca Weiss <luca.weiss@fairphone.com>
+ */
+
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/err.h>
+#include <linux/gpio/consumer.h>
+#include <linux/i2c.h>
+#include <linux/iopoll.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/regulator/consumer.h>
+
+#include <drm/drm_atomic_state_helper.h>
+#include <drm/drm_bridge.h>
+#include <drm/drm_of.h>
+
+struct px8618_bridge {
+	struct drm_bridge bridge;
+	struct device *dev;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *wakeup_gpio; /* For 1-wire GPIO control */
+	struct gpio_desc *ready_gpio;
+	struct regulator *vdd;
+	struct clk *xin_clk;
+};
+
+static struct px8618_bridge *bridge_to_px8618_bridge(struct drm_bridge *bridge)
+{
+	return container_of(bridge, struct px8618_bridge, bridge);
+}
+
+static int px8618_bridge_attach(struct drm_bridge *bridge,
+				struct drm_encoder *encoder,
+				enum drm_bridge_attach_flags flags)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+
+	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
+		return -EINVAL;
+
+	struct drm_bridge *next_bridge __free(drm_bridge_put) =
+		of_drm_get_bridge_by_endpoint(px->dev->of_node, 1, 0);
+	if (IS_ERR(next_bridge))
+		return PTR_ERR(next_bridge);
+
+	return drm_bridge_attach(encoder, next_bridge, bridge,
+				 DRM_BRIDGE_ATTACH_NO_CONNECTOR);
+}
+
+static void px8618_bridge_atomic_pre_enable(struct drm_bridge *bridge,
+					    struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ready_asserted;
+	int ret;
+
+	ret = regulator_enable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to enable regulator: %d\n", ret);
+
+	ret = clk_prepare_enable(px->xin_clk);
+	if (ret)
+		dev_err(px->dev, "Failed to enable xin clk: %d\n", ret);
+
+	fsleep(3000);
+
+	ret = gpiod_direction_output(px->reset_gpio, 0);
+	if (ret)
+		dev_err(px->dev, "Failed to de-assert reset GPIO: %d\n", ret);
+
+	ret = readx_poll_timeout(gpiod_get_value_cansleep,
+				 px->ready_gpio, ready_asserted,
+				 ready_asserted > 0, 500, 20000);
+	if (ret)
+		dev_err(px->dev, "Waiting for ready_gpio assertion failed: %d\n", ret);
+}
+
+static void px8618_bridge_atomic_post_disable(struct drm_bridge *bridge,
+					      struct drm_atomic_commit *state)
+{
+	struct px8618_bridge *px = bridge_to_px8618_bridge(bridge);
+	int ret;
+
+	ret = gpiod_set_value_cansleep(px->reset_gpio, 1);
+	if (ret)
+		dev_err(px->dev, "Failed to assert reset GPIO: %d\n", ret);
+
+	clk_disable_unprepare(px->xin_clk);
+
+	ret = regulator_disable(px->vdd);
+	if (ret)
+		dev_err(px->dev, "Failed to disable regulator: %d\n", ret);
+}
+
+static const struct drm_bridge_funcs px8618_bridge_funcs = {
+	.attach = px8618_bridge_attach,
+	.atomic_pre_enable = px8618_bridge_atomic_pre_enable,
+	.atomic_post_disable = px8618_bridge_atomic_post_disable,
+	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
+	.atomic_create_state = drm_atomic_helper_bridge_create_state,
+};
+
+static int px8618_bridge_probe(struct i2c_client *i2c)
+{
+	struct device *dev = &i2c->dev;
+	struct px8618_bridge *px;
+
+	px = devm_drm_bridge_alloc(dev, struct px8618_bridge, bridge, &px8618_bridge_funcs);
+	if (IS_ERR(px))
+		return PTR_ERR(px);
+
+	px->dev = dev;
+
+	px->xin_clk = devm_clk_get(dev, NULL);
+	if (IS_ERR(px->xin_clk))
+		return dev_err_probe(dev, PTR_ERR(px->xin_clk), "Failed to get xin clock\n");
+
+	/* Don't disturb the reset, keep the continuous splash from the bootloader intact. */
+	px->reset_gpio = devm_gpiod_get(dev, "reset", GPIOD_ASIS);
+	if (IS_ERR(px->reset_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->reset_gpio), "Failed to get reset GPIO\n");
+
+	px->wakeup_gpio = devm_gpiod_get(dev, "wakeup", GPIOD_OUT_LOW);
+	if (IS_ERR(px->wakeup_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->wakeup_gpio), "Failed to get wakeup GPIO\n");
+
+	px->ready_gpio = devm_gpiod_get(dev, "ready", GPIOD_IN);
+	if (IS_ERR(px->ready_gpio))
+		return dev_err_probe(dev, PTR_ERR(px->ready_gpio), "Failed to get ready GPIO\n");
+
+	px->vdd = devm_regulator_get(dev, "vdd");
+	if (IS_ERR(px->vdd))
+		return dev_err_probe(dev, PTR_ERR(px->vdd), "Failed to get vdd regulator\n");
+
+	px->bridge.of_node = dev->of_node;
+	px->bridge.pre_enable_prev_first = true;
+
+	return devm_drm_bridge_add(dev, &px->bridge);
+}
+
+static const struct of_device_id px8618_bridge_of_ids[] = {
+	{ .compatible = "pixelworks,px8618" },
+	{ /* sentinel */ }
+};
+
+MODULE_DEVICE_TABLE(of, px8618_bridge_of_ids);
+
+static struct i2c_driver px8618_bridge_driver = {
+	.driver = {
+		.name = "pixelworks-px8618",
+		.of_match_table = px8618_bridge_of_ids,
+	},
+	.probe = px8618_bridge_probe,
+};
+module_i2c_driver(px8618_bridge_driver);
+
+MODULE_AUTHOR("Luca Weiss <luca.weiss@fairphone.com>");
+MODULE_DESCRIPTION("Pixelworks PX8618 bridge driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

