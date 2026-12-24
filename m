Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097675;
	b=Owr7FyBuVF6gLPBFFiVupvxSjlTSuj7WiR4YhvDo9QPGvTU82gdJasCC4t0LXoxc+DeF
	 4cP4hMoErGKGIPSU14IdJxavkahwv+gb6TqiXXisapuafXiL4Js3c1gMIrFYFu+mP4iR8
	 G3XlDdD5AWo/0uahqzv9GIQah0FZvtoUf/T44BGFaulwSaU86zAo78PdmZz+S2ZTEwmg7
	 1SR5qo9OtscMR5Xo1rhBgUSAhrbAgraRVHkWyFJvdm8krYy9Q82+90jB6CNXBNXWPl4d7
	 wUML2G0zWFfHJKP6ldm9R2QOSsp9F0x70+LWs0A2fLj2AhbYq1hLd2xFyick6dZ6A6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
	b=JhxatagSVKrPFc0ctlHW3qnztoozciL9AAagY+Cv4uNhuvwF6CxLRLHN8EYLkswbOSvU
	 EZpG41+UnnzkQBOrZ+jLjMRnm8jqlfFjLAqkb63QLTTpb/Ojn0XJ8pyfPuA31EAMzfqzR
	 99gpRk/LniiDlkUF3eHYYTHiSSA7T2AT7+LjcGD2yaPMO5smqxMiHQWzNxLQz83kPFQOd
	 nKXbCorE5B38rgRe2ogZkpKXW1LWY8AbfBjaSpWHXxU2mjV5okzTQoFfdxI7BLdejymg8
	 9ryAGZ5E+6nCA1JKo31syvPWgLoa+/a92TD2mGLBHBy1wiZVkybGGY8jGypyleqM9cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlChzlS2;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93042606A336
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93042606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NlChzlS2
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3302067eec.1
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097674; x=1798702474; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=NlChzlS2SNoSBRmmluWJo2yGDAvvvm3lGy2cuevZbC5C/tFZn9r0fwB5NzFN3F0vWe
         IG4YH4m0Ph/w4n+DDS7CHRyQj7nftg06jsOmIl1huNs6d8OIoy5WmtV+9lp2TQbPB1yE
         xQm2+9y6Sn4qTqsfug2PRtX4KK1rYnKNX9lZTv2CH0glGBewFy1NgOaI+ewBhcan115S
         aVHdHmx5iVAtgP/imAcZmdWGOrz9N0/8LIOpgCNNRn8/1DB4sjiuFoGLGP8Q8qaaBHVu
         WUxb9bfcg4+4gvp0A5DcG+GqQgAWr3anJvbCVKdXZ0mPQIS7VXxR1A2anQ3hXSOLw9ed
         N8XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097674; x=1798702474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=j7GHLJfXxhGvAesq7aB6hNFv1cJ1wYqMdp/tti+bjar9C5wjafZj+mo5B5KxThonio
         JvORwPri2l9mmUhNn8F8RM++EldUXpAe+Ixx6WBJgQowMXJKOVZvot1XByDABeo5Dja5
         GNizmZRNGwwZSF2lJGO09wu+0jrO75rpbwWiEkA+aw1tofse3V/YGNT6Uq/fadMUpxCm
         ybt+adIzzrD45N6lkQBLj0YEy/LVDhCXDM7gILujt8qFpmN+TfaEqDSCX8V5uklCssoO
         rmtsgP7R8Zaxl0Oh+jyZrYf6PixRbMbkZiM8zvAx8jKt48LscozhysDzOqYa1DKJNs3N
         xFsA==
X-Forwarded-Encrypted: i=1; AL+hErFaXQLz0HCzz4H4vCyQmG5dftRtjdEydkAsKMWoqPvVMOfzPFYZG2YJeZZ7sra/7nUIgw8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHaVsOaF8MHlQfKivRrFUqPRqYc+RuOmd6FiY1lwr2jEq5SxLZr
	awz+5QyaA80H9VGeBKhyRAlIlmOIA4xjq5MQM/v7fNWhl5JNrqL4jv9m
X-Gm-Gg: AZFdTZdWANz1LdgqS1/O8FRjXJUpANSSyNtihqAThB+IsrNfH4SbvgVPzJgPJFJc1IE
	5m+Gt7uo2l86JbHowACjv8P/WLyqJGPVgcO5qBBPPL6d4+RuBqXkZzqVzKiiVKgjtvvOEFmyc6Q
	+OCnfTJh0o6VXSiuTmhvGBa5Ppo5pWgoOa6adfkfiLRv5UTI6BB5NHQJFfReXa6D8IhVEkCb8Nz
	Wq5Kpr0xnRQ+m5Ob6yIR3MYpdp5ZLQir60uye9Uf4oao80pSOwlOuT4zwaIcpMvC/jRZAvNNc1p
	Wox98bHQPr01PAbzWjFZMALRuUeEKvGDZepgChp2ajR3wjEyW6GaTs3F1okZZf/GAbeIntK0WoH
	NIgDw4UVLiwcTqa/6RW/PQcBbWMxwGJkVyerpE4cqeVNB5RdWSQ+HBJ9xWZ0pL5qWohII3210Gu
	2gGFqCLr1ejc7UFsGoNo3i8/276+o484PbgMGODOBdlQQHK5iRjiucBs1ZxVeHFL+waghuqKZuc
	pzGrUOH4rk7obcPWh8I5p1WsnWkRBlvJfSxn/JJ6Q0RKbix0/9wzd3dYpfeK5O4rcsCAbyApd0+
	LSB9N4UvdjdAyU9QVZk1oeMGO8lXbg5iIwEr1Z/LAVX1q/23mFfMYQbZ3gBQI7J0JdLhnoLfIIk
	+p3RW1uaj1gGpltWnx/BEiFgT3ibcfHZv1Ns6kY9WXtf9aJj22XnMlO14pDlZLJg1Pw==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr11652477eec.20.1798097673576;
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:58 +0800
Message-ID: <20261224073316.285601-7-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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
2.53.0

