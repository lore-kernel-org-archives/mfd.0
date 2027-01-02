Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898763;
	b=AHcq6WWpxy8j72uHbfX/f7AcXadBArix4akfeRAe2xL7c9Dv8K+ATIoOX9opSqJeKXFM
	 875fZwJaUnVf7cboCLcykrzx7P7K+NX60eJtxnoYkoOkf9zZJPTPA++JVCsfoGnOLDTXA
	 MtAV69AkD73pSgKTcJwa0PaA9V0hHH7N+hv9P+8fJkRxp1ROi035N2Rlrx7oXxDojSfYM
	 MkNmySAdxLq8lEMzTAkN2HP8LIzE3qhG9rMYAymXlm/mwXQgX8cybFPtPCIOaZfIFVkF3
	 1gVYPp91A1wlzo0HyRuAsfubVaZ4W2o8bl4Ku7sqH00hiwZjS0WcCfvxgH+k2cer5Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=;
	b=oq9KoH6rA59pBnomj55337CHL8PcKPbpdEtsB3a3vo6E0iIGNgnFauPcaHd71Wgisuzp
	 GUKft494aAzin0Zi/8DgwCLrPh0ycp23V43ad1pmtks79sl9DbIln3JC+zYHRHR8fwGf0
	 T9Nwx/9v8fs+vFN4emlBiECCT2ZL8aspyO4uSSE55yvSMPahMpA51SO8r/uIR5MUy479b
	 8uWNj5GarOeyixgOOPUBorPH5urbQHlOITbCbgwFkSvdvpj9EtCWdJA3XRlxKIK1ByW+h
	 hKE1sMLa4tJbQ5UN5+TD4NPyPOd8Cd3x09GyZFbHsTt98TIRdiRDoj1tCLmg3XiLfkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wVh/sLrI";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D8E606A688
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D8E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVh/sLrI
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f77259413aso48803305ad.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898762; x=1799503562; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=;
        b=wVh/sLrIxn7LC92fWOgh0sAPdg5c4mteipxBcX7s7bezT1F8/Q49mLtNu/+YU7Pk8a
         MoLNNIkzFppDdOh+nchgQW/+Em/XbIi/12WqjnLX+qf5cClD0LjaYctFoMw1hSBR75YZ
         Oh018KG52L35MvK3H660+VUsv75DadlFYm/nDy0EfUMoXrjsTj9QhM9AgXNFBFbE4VjC
         qBpjvtbx+hlnmAyuuvaGUm8qwEnbSKOoeKHXbeYSWQFPPSDi0FPz/xqgExUtLlF1F1tq
         iA+kD6AjeSOC2X3yYCNdFMl3B9tDmxX5HghGLV968oyuDRgR+10oSxn8s2V49jM4CO+w
         xj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898762; x=1799503562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRXhixYboI44R6SpGst3pYfucvwn0nSAXSl3Hxr5UqA=;
        b=g6KNmYriB0HspGvYNhTR7lfpq65XFuA8YH1NSh6/xqiNej4+owr2RD4Dy2xxKw/z05
         pXh44vD7AJbB5Z3JivpgTOO7cYTVG9ptzK/IEnmDzf2hf5cssgEqMDCngCF6waHt7+XR
         9bHaLUZHsmI+h0nnxzrSJnuhdMC3d1zKM3ISE+GK34/s+XgQ+ZxrRQzSbhSETfILyWkn
         XIlAQhs5cjXP687ZPUdvBpN6iJKYfov40HEXRlk/H/XrCLlADIwDCqmVOykWyp0J5Bj6
         ZEmQqPDLPAx0rH7Nq4JCNHCpNUMbBmN/PD9c+0RPWtsLqE7HASpn8/DlgqJgdkxW7SxV
         tV7A==
X-Forwarded-Encrypted: i=1; AL+hErE/FKJg7mhxH8E6Or9hNYRGKnEXf7dXami4kKwFHyJeG5Lot28f9+jGfb2Q8ZOaEJ5HbRM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFZ78WCgR+fFjuP954tK8/n7Lco5BKiCWJe7AACek5454x5lJpE
	qwLJhdt6gAtz0qKuNCPdgD/Bt8EDEx9IygnhVhhWYjKCjiZYc1qELSfL
X-Gm-Gg: AZFdTZcvK1UgIvTLRMF27ysAnLUlshwTJRDj/DszA8uM69GoMWZLoGuKB06SkPPEBQl
	EqgrJB9Agg5q7jPGIu1cJdGZ9yicZ+vhCyDuRvMtnOe7AfH3l3b5PXez6o808qtagd9n0s6rQ7u
	dnTxn16RFlrs8uiDjf1QiTnCYzzIFXyH7V+JpnrfD0XUB/9FbPBc8wdYyN9HwoojL4lPGRoi6C+
	5zRJCAZCk8+uKsAWWuUJL6l4/+1JfkJCayUNHEO0bKUoPALD0xPXSwYDRHfsFldm4UvuSVsfE6Q
	83xSFIjvoRxtGeC846qSGaeYcKQFkugm/DxXaOsOT6Dy2mmMliAI7DaVNIraAuFIng3Fu4vw8v5
	/J4vW3kwfer5OzH/15QS9SP1ntPm0UdfTWjc/AxcbnI8WN0C0qcOOga1HIiDP4zO+ZLZd1G8IEv
	gqthjx2jDMnU0PZVNlJJT/N1TEAWwSOO20NkyqA+0naf7Xd6FnOzI7LjQNnbZb3wOJSEf8R1LbA
	xzH7HFwy9zcLjZw7/GTCtQoAXqtlYsaUpYTOg5TslOXW3ocHqWxe360X9GMCdIwp7BvKTgJlaeX
	2Wt16CzzXQNg2cI1p7l/8vB+DHoimLe+xXSGGOY2Efdhzw/BqGvQi1c85PY+0B5cduqp9cqlIA1
	l1sHKqlXu9l01dJNjdFRcTkOse+HKSs5ORV9plw6JAi/rX17K+uVVcnH/XBiiP5aSqsay+w==
X-Received: by 2002:a17:902:e948:b0:2f5:4c9b:706b with SMTP id d9443c01a7336-2f77236f990mr259853835ad.40.1798898762055;
        Sat, 02 Jan 2027 06:06:02 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:01 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:01 +0800
Message-ID: <20270102140417.1204477-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Move the bus and device numbers to match data and
add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/hwmon/bcm_pmb_pvtmon.rst |  8 ++-
 drivers/hwmon/Kconfig                  |  6 +--
 drivers/hwmon/bcm_pmb_pvtmon.c         | 73 +++++++++++++++++++-------
 3 files changed, 63 insertions(+), 24 deletions(-)

diff --git a/Documentation/hwmon/bcm_pmb_pvtmon.rst b/Documentation/hwmon/bcm_pmb_pvtmon.rst
index 8d2412daeed1..1d4bd9175f78 100644
--- a/Documentation/hwmon/bcm_pmb_pvtmon.rst
+++ b/Documentation/hwmon/bcm_pmb_pvtmon.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Access: Power Management Bus (PMB), bus 1, device 6
 
+  * Broadcom BCM47622 (BCM6755) PVTMON
+
+    Access: Power Management Bus (PMB), bus 0, device 2
+
 Author: Linus Walleij <linusw@kernel.org>
 
 Description
@@ -26,8 +30,8 @@ Sysfs attributes
 ----------------
 
 All attributes are read-only. Temperature is reported in millidegrees
-Celsius and voltages in millivolts, using the BCM6846 vendor conversion
-formulas and input-divider ratios.
+Celsius and voltages in millivolts, using the vendor conversion formulas
+and input-divider ratios, which BCM6846 and BCM47622 share.
 
 ================ ================================
 Attribute        Description
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5e42c3dc70f1..94465a8ad47f 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -346,9 +346,9 @@ config SENSORS_BCM_PMB_PVTMON
 	default MFD_BCMBCA_PMB
 	help
 	  Enable temperature and voltage monitoring through the
-	  Power Management Bus on Broadcom BCM6846. With THERMAL_OF enabled, the
-	  temperature channel also supplies the thermal zones described in
-	  the device tree.
+	  Power Management Bus on Broadcom BCM6846 and BCM47622. With
+	  THERMAL_OF enabled, the temperature channel also supplies the thermal
+	  zones described in the device tree.
 
 	  This driver can also be built as a module called bcm_pmb_pvtmon.
 
diff --git a/drivers/hwmon/bcm_pmb_pvtmon.c b/drivers/hwmon/bcm_pmb_pvtmon.c
index 3c58e0be3251..0b7b9ed74162 100644
--- a/drivers/hwmon/bcm_pmb_pvtmon.c
+++ b/drivers/hwmon/bcm_pmb_pvtmon.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 process, voltage and temperature monitor (PVTMON).
+ * Broadcom BCMBCA process, voltage and temperature monitor (PVTMON).
  */
 
 #include <linux/bitfield.h>
@@ -9,12 +9,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 
-#define PVTMON_BUS		1
-#define PVTMON_DEVICE		6
-
 /* PMB register offsets are in 32-bit words. */
 #define PVTMON_CONFIG		17
 #define PVTMON_RESET_N		BIT(0)
@@ -31,7 +29,7 @@
 #define PVTMON_SAMPLES		GENMASK(26, 24)
 #define PVTMON_CHANNEL_ENABLE	BIT(31)
 
-/* BCM6846 voltage channel labels and input-divider ratios. */
+/* BCM6846/BCM47622 voltage channel labels and input-divider ratios. */
 static const struct {
 	const char *label;
 	unsigned int divisor;
@@ -45,10 +43,28 @@ static const struct {
 	{ "Vtest", 10 },
 };
 
-static int bcm_pmb_pvtmon_init(struct regmap *regmap,
+struct bcm_pmb_pvtmon_data {
+	const char *name;
+	u8 bus;
+	u8 device;
+};
+
+struct bcm_pmb_pvtmon {
+	struct regmap *regmap;
+	const struct bcm_pmb_pvtmon_data *data;
+};
+
+static unsigned int bcm_pmb_pvtmon_reg(const struct bcm_pmb_pvtmon *pvt,
+				       unsigned int offset)
+{
+	return BCMBCA_PMB_REG(pvt->data->bus, pvt->data->device, offset);
+}
+
+static int bcm_pmb_pvtmon_init(struct bcm_pmb_pvtmon *pvt,
 			       struct reset_control *reset)
 {
-	unsigned int reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CONFIG);
+	struct regmap *regmap = pvt->regmap;
+	unsigned int reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CONFIG);
 	u32 config, acq, channel;
 	unsigned int i;
 	int ret;
@@ -67,13 +83,12 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 			return ret;
 	}
 
-	ret = regmap_read(regmap, BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						 PVTMON_ACQ_CONFIG), &acq);
+	ret = regmap_read(regmap, bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG), &acq);
 	if (ret)
 		return ret;
 
 	for (i = 0; i < PVTMON_NUM_CHANNELS; i++) {
-		reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CHANNEL_BASE + i);
+		reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + i);
 		ret = regmap_read(regmap, reg, &channel);
 		if (ret)
 			return ret;
@@ -90,8 +105,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 
 	if (!(acq & PVTMON_ACCUM_ENABLE))
 		return regmap_update_bits(regmap,
-					  BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-							 PVTMON_ACQ_CONFIG),
+					  bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG),
 					  PVTMON_SKIP_LENGTH | PVTMON_ACCUM_ENABLE,
 					  PVTMON_ACCUM_ENABLE | FIELD_PREP(PVTMON_SKIP_LENGTH, 8));
 
@@ -101,7 +115,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 			       u32 attr, int channel, long *val)
 {
-	struct regmap *map = dev_get_drvdata(dev);
+	struct bcm_pmb_pvtmon *pvt = dev_get_drvdata(dev);
 	unsigned int index;
 	u32 value;
 	int ret;
@@ -122,9 +136,8 @@ static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 
 	/* Release the PMB between samples so other clients can make progress. */
-	ret = regmap_read_poll_timeout(map,
-				       BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						      PVTMON_CHANNEL_BASE + index),
+	ret = regmap_read_poll_timeout(pvt->regmap,
+				       bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + index),
 				       value, value & PVTMON_VALID, 1000, 100000);
 	if (ret)
 		return ret;
@@ -182,6 +195,7 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	struct bcm_pmb_pvtmon *pvt;
 	struct device *hwmon;
 	struct reset_control *reset;
 	struct clk *clk;
@@ -190,6 +204,14 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
+	pvt = devm_kzalloc(dev, sizeof(*pvt), GFP_KERNEL);
+	if (!pvt)
+		return -ENOMEM;
+	pvt->regmap = regmap;
+	pvt->data = device_get_match_data(dev);
+	if (!pvt->data)
+		return -ENODEV;
+
 	reset = devm_reset_control_get_exclusive(dev, NULL);
 	if (IS_ERR(reset))
 		return dev_err_probe(dev, PTR_ERR(reset), "failed to get PVTMON reset\n");
@@ -198,11 +220,11 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable PVTMON clock\n");
 
-	ret = bcm_pmb_pvtmon_init(regmap, reset);
+	ret = bcm_pmb_pvtmon_init(pvt, reset);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to initialize PVTMON\n");
 
-	hwmon = devm_hwmon_device_register_with_info(dev, "bcm6846_pvtmon", regmap,
+	hwmon = devm_hwmon_device_register_with_info(dev, pvt->data->name, pvt,
 						     &bcm_pmb_pvtmon_chip_info, NULL);
 	if (IS_ERR(hwmon))
 		return dev_err_probe(dev, PTR_ERR(hwmon), "failed to register hwmon device\n");
@@ -211,8 +233,21 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct bcm_pmb_pvtmon_data bcm47622_pvtmon_data = {
+	.name = "bcm47622_pvtmon",
+	.bus = 0,
+	.device = 2,
+};
+
+static const struct bcm_pmb_pvtmon_data bcm6846_pvtmon_data = {
+	.name = "bcm6846_pvtmon",
+	.bus = 1,
+	.device = 6,
+};
+
 static const struct of_device_id bcm_pmb_pvtmon_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-pvtmon" },
+	{ .compatible = "brcm,bcm47622-pmb-pvtmon", .data = &bcm47622_pvtmon_data },
+	{ .compatible = "brcm,bcm6846-pmb-pvtmon", .data = &bcm6846_pvtmon_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcm_pmb_pvtmon_of_match);
-- 
2.98.0

