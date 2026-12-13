Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156273;
	b=tIQ4ffQHkNh1kliOJA9ippWg82DYhzC2mrYN7mInsHJfBQ8Exx3elamgSGztZpQAdxwi
	 wYitetV5z2axpakp6SW2g83SM6rhyBarawXH+/Kf+O9Yf9Q9GmzdTJ7atSEKmNTV5orqk
	 KvNGObDCRfvCC2iEWhxQTr+H7jBmmXfqGdhZysdi7kEpCgCUnTW2f6n01IeEMAv/2szWb
	 RGAZEVarsoGm5mqy6i4Nqm1K66rUioH9HpLnK9IW82aDqdb66ZCAwNHZgYmQXpsPxLMWT
	 wP1ylNER4ohdLOCZKU3ogd/wmWJVQgh6tQL8lZ3jwjFn39muqNd/Ec2hxDxzUkwmdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156273;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
	b=T5uEVjMTgs8x7pNVrjCMIFscNwYWsRlv7vbt6LYVrGmc88Xq8PlwCVh/Ue2ziu1v/ETU
	 YuGWJO3ngISI6uUS6ankq/SZREsR6Ad3wQZtdxmH459CQb84sN2OK3p5XMAqkBFPvmLDw
	 3uoIaAeipMz5s+kFX1VCcb43gySTUWXfh/IGj6P/qy93zwven0ETyxyraYbZx5L8ej7Jc
	 fVF2BYFmGVY3kNwZ0szTBV9x4P9YVFgDi5Uglut+3YFHSWptXR+1/+ZNnobDwE9c1QRoG
	 IDxduIRiwH/Qi6bkROapOorMxf63+k44cfbXeuYRMkG66GXlfzYjuV3WDg7rr993Hxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D23360A262C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D23360A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so24638095e9.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156272; x=1797761072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
        b=hAeqPGah4a7QMP43l+O3m0WTSNiwh2wN8z4m84zlOV//x0xl0S2GqIZWcBhsNHmKiU
         he7V9FyY/hLxwJmYcj1zNNbHGBuZqfv67xJHTmRA2XojHkfgSPkgNOIlIpwxcDg23aM4
         b/AuF+wL72NjIj8QMlFE+IrPxHl/GTCsgO9WmI99pOBx0AiDGNLg4gcQxqp18NRYdl3W
         z4UKPuCrlHq1nEhmW8MggannzRXCm3BH8GKkyO/4VYJzyysW4xHKRtBLLrAk574sfa9C
         ST2pTIVYpObOzlgcU8tWDpQA0SY9UqmwO2PeY6qSxVngHv0aYm/vK03b9BLo5cPHDSu4
         a9/g==
X-Forwarded-Encrypted: i=1; AL+hErG4VG22FQ9xiCmWI952fMZ9w1q/mGaPIj1G/WFGBX9KpBogHIQldfxQCJ5ZkaPw8iamGI8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8ECN8+5BetlodARUaNB49tRQFYedmd5TDDJGpaPgwvJiNQp5MA
	F4aNF1SfLchODKit1xqRR6QEPMgk36SG3fuvMTdnSdUTjT0YTOKMUuA8
X-Gm-Gg: AZFdTZd5nVvpnLhLFhX+TzY+3qRfXKFRJguyICRvm5FnND399ij32yBiI7afzUpOFyO
	Tyo2ZtgS28RI3pzTn2BR7m2MIztN/CnBEpOytfswsaNS6fwLaDm0aIyp1FV8AdU6Vy5S8DIPJ90
	8UL3GJK/aGhC4TQJoR/C5BdGdJ9bhPm9aj05i/ns+B4mkMa0p3/3Oqt9LTUxEQPpwJuEiZkgXCS
	HijxnWE+M6I8dc8sUsM6l2+pP5Dt0BAnMZiBHz7oGxk6SvChA2VhH6D9tl3rCKLtSbkWdV9+q/o
	bL0B++YtarBvAnQMmG+zWHRCJEksk161EcClWoByZK3plKPkyMZidIDUnLR/P1P0G4ZeYIquwwy
	fH/ailNTr3TiJsN5UHBrNaUBh0eCnXHBVJrCYBC/yM5nEXG/xX+jxcy3lxnOGsWwyVT0/hz4nS6
	E3dG+1CzVbkPdVV9Nrt7EWvKHiUBcqRJ/h1N/Z6tp567Tyw0R03hphz94CozBkRsfLpHqK+jhS+
	WCZa7GbvBASjL9srXHiLlOO1eqc2/xLkHj43cnAUdd/8YVFSVHPe2IdcDbTLP6D8BMQfrB3ezEJ
	VF6xZVsScuuLxfgydc5zdpAA6onywebAwsNP32xeA1gkca4M9Jpe+QTgxaB7MO0EJCOvHxs8QAY
	2mdUgEj7/EOMg6rku6/aBeITjcRweC1dkWNYd8YK37gLdBw==
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc368b7d77mr58768865e9.26.1797156271821;
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Date: Sun, 13 Dec 2026 10:04:05 +0000
Message-ID: <20261213100421.907799-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
data, and there is no driver for it. The PHY registers sit in the
analog control block, next to the HDMI PLL registers.

Add a PHY driver that switches the transmitter on and off. The register
values are the ones the Amlogic vendor U-Boot uses for TMDS output up
to 165 MHz.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/Kconfig                |  14 +++
 drivers/phy/amlogic/Makefile               |   1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e..a5bb4485d69c 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
 	  Meson8b and Meson8m2 SoCs.
 	  If unsure, say N.
 
+config PHY_MESON_T7_HDMI_TX
+	tristate "Amlogic T7 HDMI TX PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on OF
+	select GENERIC_PHY
+	select REGMAP_MMIO
+	help
+	  Enable this to support the HDMI TX PHY found in the Amlogic T7
+	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
+	  T7 display driver needs it to send a picture.
+	  To compile this driver as a module, choose M here: the module
+	  will be called phy-meson-t7-hdmi-tx.
+	  If unsure, say N.
+
 config PHY_MESON8B_USB2
 	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
 	default ARCH_MESON
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03..cade5cb44005 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
+obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+= phy-meson-t7-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
new file mode 100644
index 000000000000..687823adb97e
--- /dev/null
+++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#define T7_HDMI_PHY_CTRL0		0x00
+#define T7_HDMI_PHY_CTRL0_ON		0x33eb4252
+
+#define T7_HDMI_PHY_CTRL1		0x04
+#define T7_HDMI_PHY_CTRL1_CFG		GENMASK(31, 16)
+#define T7_HDMI_PHY_CTRL1_CFG_ON	(0x0390 << 16)
+#define T7_HDMI_PHY_CTRL1_ENABLE	GENMASK(3, 1)
+#define T7_HDMI_PHY_CTRL1_SOFT_RESET	BIT(0)
+
+#define T7_HDMI_PHY_CTRL3		0x0c
+#define T7_HDMI_PHY_CTRL3_ON		0x2ab0ff3b
+
+#define T7_HDMI_PHY_CTRL5		0x14
+#define T7_HDMI_PHY_CTRL5_ON		0x3
+
+#define T7_HDMI_PHY_RESET_CYCLES	2
+
+struct phy_meson_t7_hdmi_tx {
+	struct regmap *regmap;
+};
+
+static int phy_meson_t7_hdmi_tx_power_on(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+	unsigned int i;
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1, T7_HDMI_PHY_CTRL1_CFG_ON);
+
+	for (i = 0; i < T7_HDMI_PHY_RESET_CYCLES; i++) {
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE |
+			     T7_HDMI_PHY_CTRL1_SOFT_RESET);
+		usleep_range(2000, 2500);
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE);
+		usleep_range(2000, 2500);
+	}
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, T7_HDMI_PHY_CTRL5_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, T7_HDMI_PHY_CTRL0_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, T7_HDMI_PHY_CTRL3_ON);
+
+	return 0;
+}
+
+static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
+
+	return 0;
+}
+
+static const struct phy_ops phy_meson_t7_hdmi_tx_ops = {
+	.power_on	= phy_meson_t7_hdmi_tx_power_on,
+	.power_off	= phy_meson_t7_hdmi_tx_power_off,
+	.owner		= THIS_MODULE,
+};
+
+static const struct regmap_config phy_meson_t7_hdmi_tx_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = T7_HDMI_PHY_CTRL5,
+};
+
+static int phy_meson_t7_hdmi_tx_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct phy_meson_t7_hdmi_tx *priv;
+	struct phy_provider *provider;
+	void __iomem *base;
+	struct phy *phy;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->regmap = devm_regmap_init_mmio(dev, base,
+					     &phy_meson_t7_hdmi_tx_regmap_config);
+	if (IS_ERR(priv->regmap))
+		return PTR_ERR(priv->regmap);
+
+	phy = devm_phy_create(dev, dev->of_node, &phy_meson_t7_hdmi_tx_ops);
+	if (IS_ERR(phy))
+		return dev_err_probe(dev, PTR_ERR(phy), "failed to create PHY\n");
+
+	phy_set_drvdata(phy, priv);
+
+	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
+
+	return PTR_ERR_OR_ZERO(provider);
+}
+
+static const struct of_device_id phy_meson_t7_hdmi_tx_of_match[] = {
+	{ .compatible = "amlogic,t7-hdmi-tx-phy" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, phy_meson_t7_hdmi_tx_of_match);
+
+static struct platform_driver phy_meson_t7_hdmi_tx_driver = {
+	.probe	= phy_meson_t7_hdmi_tx_probe,
+	.driver	= {
+		.name		= "phy-meson-t7-hdmi-tx",
+		.of_match_table	= phy_meson_t7_hdmi_tx_of_match,
+	},
+};
+module_platform_driver(phy_meson_t7_hdmi_tx_driver);
+
+MODULE_AUTHOR("Lucas Tanure <tanure@linux.com>");
+MODULE_DESCRIPTION("Amlogic T7 HDMI TX PHY driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

