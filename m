Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607262;
	b=rHMkdOmXPMUCIRDUcsa7OeI8ZvsPYtjIt2St6kt71tG9tiA94DJQNmTzt669p4WgcKNb
	 73XuVEHgH9dbm6P4ACueyopx9tX3idVDz/unRAsshVJnzv2wd3/XoZEBIIwgzHsPuIPsO
	 OEpimBXRdgWnBLxFuDfT+/Q+cLdhy3Gz05i5G6sQq77XiWXjtN8TeFLGaX74STneyEL9W
	 j7Xdlay0nA8o41gk3T8YCyPgF70FYfzlfozxVLJw+pjYj786ZhS3eSAPjN2jtj8aR1qtw
	 rqXJwmPHFi+f3NoK0IUvTENmfSENidO6ys9CErzKgSp05ldrZjRfnUcIOprzo7b4gPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
	b=gaim4auUY4YUoj7mtuRAYgO7SBYisC1Qtu85MuwgM8L2ohwD6RCk3fpE8ZJmXJih/mgX
	 JOdYe2jxYyB4rYzGPX3B8T+MeQcw9M7V/foVo0Zr9bAGlaJjvbIZRfpmpVgc2JA1HRrhH
	 AyY6DPkfVWCzCO3e3UpcYI00s1AHt9NsTegmQyZdkCFesvE//gVCedD7qDucvjjao3zmB
	 XeUSqyLf93PPK9KRYwitYhAhVY95xe7bT7ss14LRxh4zEzlbmlUTvigYvTpi2ILRr4Ei1
	 WalHiHc2w5CNVbL0zD6O4DOn9t9wq1upf/Q5wMWxgrgY9WkDAtyz2AWNkfTIaPOyl8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x114I6uT;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A06606A680
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A06606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x114I6uT
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f53ed6a424so13732975ad.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607261; x=1798212061; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=x114I6uTCOTBoPLoJxS1k4mkyoumrVfa0KsHI5eI1yJXQExt+2aufgERN284NGziZO
         FtvfUcBZTs8LsPlJRv0mSmSWMhNKFtBDWcLPNr4InGZs3jmlMt5AAsi0ggV9MZ3mypEK
         rSNxWPhwLcx54/1MfddZcCm0uy3zuBrx1YAazIfCu56AnL5q8P87vaZQmKUjp6+S2Ygt
         miAp2IJ/Xy13DurMUJ3hb1mi5B4YDgBWXswWznef0ipyx8LqCLNE4ARCkLDamNRvaLKb
         iOGIZJ53R3csMisdzABC6SBA/3iwhUNFTLH7MoO9W5iSoTzY4LGB+Jfm+FStLYrhnli7
         m7hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607261; x=1798212061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rac3vc82c6ZNFXoEuleO3kgAR2QGO3LdzDOl902ECqM=;
        b=VzkzO+aMdZl5bVLHLfxmXA5HEajH2COMCiwr1WMi8TFrD36W4AqQm7X0BInHRihWNh
         l3JXPh52AyC30KnMQEqm1MnNMx5Kc8CV9yhmOR3RwEBZLJuakYZc9xXSM3OuZFxhnrTC
         DC2I1jbAjUV9hihk5m4iBv8weOhfaZ49Arv3CDEaGoqQnBc1lxFhDnK3bxwTAN0NotI/
         9lJmTJnE+SqvWF7SPop2EN6r0eZKb0ZDnDIp0MeRbsJ3KNApC4LQmqUA7Gw1StYlOQxJ
         ADW2ebsYZ+DeIUJdOHMTCGxm9uAdvmjCtsZtX60nrNLoCGuUaH3v20Jt864CSgWVQGq6
         JPcQ==
X-Forwarded-Encrypted: i=1; AL+hErHACabGa8OE+z4dvnZvUyW+SkVuMBjZH7tXak3jQvWpIm2BJV0nazYNXAo8hKcJzGaohaE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHPsWl34APWo90hpVCbzd0JTKZYLq08AohjGLts2Dn++2yZXZGU
	gROZC6Y9b+2Fwlsb7QWZ/RN6x0+wN42YknaEKmUtfcbZ2W64qTgQweRsP+lVjC5HLjusjA==
X-Gm-Gg: AZFdTZe1nuzgWHaCTSORll8SRwIrQtDQCGAemoo+QzJ/6h0GMSZFC/6xM0jWv78At45
	d3PtNLiVZYJYUPbU6TYYmC6+vO2xoMRmaznIpSxzLErU5ucRv9iaLMmoN/YLuGCVeFhq56lyj4T
	MEONRoz27jM3G9A+ADiBYDzEqPE6ZgBcXDZenxCL6hb+os3y8VQ6CXE8dLW5CVpzJz24KiC+K2z
	Zu9xnvAsnMCYHvs9K5fdk9MLgCV2JvPaU3ydfe5o4LwLLGDHy0FlsyLoqdfQY0/7jxTQA7Ic+kG
	KFVOvI30dT/jdky765Ugr24h8lZEdW4bggZwXnJVQnSxaD9TlD9S/A3gr5XCememgVOZI9AY+O0
	eniheeKWj3pX+aud4OOCZfB/7qYL/Em0xLSRL8CXVk3RAOeEGivKIrS/y9J6LZURGn+7qmDupAG
	sa3FokaNvVkYS9Ef2TmLFUin9oeJpG1c6HT8ok0obRCWgCSxJ1g4CCjYN+3lBcnwsA+1/AetlMj
	I30j0KREabGS/z3TFVdx38bVqWsPQIpTjf0Tt4p4a4YkXT9mX95fPjvDmF2jQqmHPZrKtUNWZDt
	X9JewMwl3PcyRFW2eoQ80tFjKyA82cZ333ElQUxMuTAd+mg4l230/FRG8cvByS9y7QUfMIaHjsP
	9Gi6qehLul8rJiof/KUBl1H006MSRd1w3kWXT6jwV9gwZ0JyVR4c42GW7wPjJo2pO94BQ7tHdHM
	Sp
X-Received: by 2002:a17:903:36d0:b0:2f1:2761:b2d4 with SMTP id d9443c01a7336-2f5488dc906mr52994095ad.1.1797607260656;
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:00 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Fri, 18 Dec 2026 23:20:18 +0800
Message-ID: <20261218152022.13561-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S report a Southchip manufacturer string instead of
the TI name, and their charge voltage DAC is 12 bits at 8 mV per LSB in
bits [14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886 chip info with get/set selectors that program the charge voltage
using the finer 8 mV step. Both parts share the same charger
configuration and differ only in their manufacturer ID and OTG voltage
range.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/power/supply/bq257xx_charger.c | 68 +++++++++++++++++++++++++-
 1 file changed, 67 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 569608bc0d6a..0876886a0b10 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -69,6 +69,7 @@ struct bq257xx_chip_info {
  * @vbat_max: maximum charge voltage (uV)
  * @ichg_max: maximum charge current (uA)
  * @vsys_min: minimum system voltage (uV)
+ * @manufacturer: charger IC manufacturer name
  */
 struct bq257xx_chg {
 	const struct bq257xx_chip_info *chip;
@@ -89,6 +90,7 @@ struct bq257xx_chg {
 	u32 vbat_max;
 	u32 ichg_max;
 	u32 vsys_min;
+	const char *manufacturer;
 };
 
 /**
@@ -494,6 +496,28 @@ static int bq25792_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
 	return ret;
 }
 
+/**
+ * sc8886_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886_VBATREG_STEP_UV;
+
+	return 0;
+}
+
 /**
  * bq25703_set_chrg_volt() - Set the maximum charge voltage
  * @pdata: driver platform data
@@ -543,6 +567,25 @@ static int bq25792_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
 	return bq25792_write16(pdata, BQ25792_REG01_CHARGE_VOLTAGE_LIMIT, reg);
 }
 
+/**
+ * sc8886_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886_VBATREG_STEP_UV);
+
+	return regmap_write(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, reg);
+}
+
 /**
  * bq25703_get_iindpm() - Get the maximum set input current
  * @pdata: driver platform data
@@ -962,7 +1005,7 @@ static int bq257xx_get_charger_property(struct power_supply *psy,
 		break;
 
 	case POWER_SUPPLY_PROP_MANUFACTURER:
-		val->strval = "Texas Instruments";
+		val->strval = pdata->manufacturer;
 		break;
 
 	case POWER_SUPPLY_PROP_ONLINE:
@@ -1211,6 +1254,22 @@ static const struct bq257xx_chip_info bq25792_chip_info = {
 		.bq257xx_get_min_vsys = &bq25792_get_min_vsys,
 };
 
+static const struct bq257xx_chip_info sc8886_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886_set_chrg_volt,
+		.bq257xx_get_iindpm = &bq25703_get_iindpm,
+		.bq257xx_set_iindpm = &bq25703_set_iindpm,
+		.bq257xx_get_cur = &bq25703_get_cur,
+		.bq257xx_get_vbat = &bq25703_get_vbat,
+		.bq257xx_get_min_vsys = &bq25703_get_min_vsys,
+};
+
 /**
  * bq257xx_charger_probe() - Probe routine for charger platform device
  * @pdev: platform device
@@ -1239,11 +1298,18 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886:
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
