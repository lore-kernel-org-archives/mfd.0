Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914838;
	b=dnVZQzGqKwuU26KDELFtaeKkmrA7hpQiocPYhQybdp1HXZcse5ASRQCXnPBlAR0o3apl
	 /RTHgjumVftLjYzTjFSLHyGoDneyTnuyPmFu3Jnt4XpL7GD6hEgXixcw6/mUmZ1M8Sy7S
	 /y1cnavMGNSsal7woYH3/u+ZIRDQuTz8BwCmG+BO2jZbPVOdmlxGYRlR3dQEVYs6C+aMl
	 ksObts6xZrSZtojZ6FWjcFMjjtNArMtfYTJDjht6Jg2XWQGQ5FwhrbyaB7FJo2O2LtzdB
	 h+GH++HTj6enOJl++ezw5clQFRea3saf+ieWlJ5fgb4tWqJbYjzGYKKji3BnlkiYeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=u+AbJqPmLk8ySyqLKtR/YfAy29NPHJXWtqb0aHe6MmmgEGI+S93rknYMzbzw1LxuaVxl
	 CGI/ucMlixImVuaT1QHREGBKtDu6O3p1/sIo2xHdN5GXcKhvH7nHouDJ12M3dir/92jwz
	 EnCf2Y8it2nReaUqHmf1zEtsJFjFQYu3Ul3GF1FrpmzO15BPri+HVdMuNQs9USdeYL4h5
	 qgyK3Et0qTJf61bbAmfc32GjHIuaNMvtWO2Ps0aytYmKBH/L9HvGhLRjDBulrR9ONuA+v
	 dIWTY6Rm1PXEoCeqvef5Ztci/B6iX+cte3yyZXEyHnFkzHMkP2pLImDZzqE29qBEpIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5SKbOzN;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AFC60A2604
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AFC60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o5SKbOzN
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso314736a91.3
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914837; x=1797519637; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=o5SKbOzNrL/43lBqGqbq+zWpGdUu8LChSNP/LAXhez5i6kjy3gMI27SKQ4TfxtRsha
         VQlZ9u/8rNzM4Ogz9jpF73xqtSECW8pztwN1eazUCOvBVGi580XYCOX2V8npKmMZ4avE
         Of+n5SEqwCtwhoZ6dxPebXNDvVPk3yZ+YNObFnUZ8YPHN0v3LOibDQEQ6DEhFrf5v4l6
         iQEDY2xYYvU8Nng4eWB5pAhbkWBn3N9DibrDVwth918iExoAc49lWcaP2vtJoQUoNBQ6
         4n/ibORNmQyNz8GDY+voRMX9LobWCqsdMXkAh4CC8xJHDdfC+tGFwhWbT9LyVNC75PET
         NDFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914837; x=1797519637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=p2Rcc2sjwfx9mnvLckt4AvJMAgIzgLwb/U+S5YGkDcuRVdzPsA6e0wK0Gpi76UKWCU
         TlWWh8a0JojT4r3gTMoPaXywUDl9e89XLXf3E/G8HnE+Q0XZyxdoL6NGDJFi4P47Knrf
         ZJverTdMYOON0b+q8/uO5e/WZSiYTg+/8N8QiAIsWTNy6u5NhXg+WuQ1vZnyjC0Tt4lV
         GeNDlnXPUxiw4ZQOv2jHQnKNBFRzueyljaemceQPMLTgRtsE/ffV5cpK8uVSo/jw9WKA
         q0RbiiDSBxCwGCjYXurcmoQrIA5PQsueBJgDVIQEltytSJDAoLZIvL1zWxbH56ucXTSS
         BDSQ==
X-Gm-Message-State: AB4q+uH1N8+Yjm7BcRMzXMi+XfGuxO0RRcNVojFWuGR0awLrv70j+dah
	d6mjVlFPQSmAZC/7h/ai78Ev1j7S0qxhxgIlHqqx6a2QA5CauOCEdxUv
X-Gm-Gg: AZFdTZfWY0g5clz7oGTMokaptAWQrNb8wJaIY2jFhxaLnWK0y0YZ+eL9LGG0hKsgifI
	3pE1dNPLMs2/vEI/AfjGcF/wQq9w1afLgjTM1onscbIVm/Sc73AYwgpCu0KnnKJIWbcPDxfFox5
	Hq7+UbRAF16SQUQhYvSjN4Ox/08bq8x7jFau5AmWPLX5w6SDHL7t3u/JwOxp6BgwKErZ8Lf08F+
	QA8wmQQ8SYbEXi8vXWHiwPRIXh8W5PIf87owJWUmxgOAHo5+EiJah3D6eWfcM3ET9fMb4f00Vzb
	I8HW9DvG/kthNR+ax+vRVz770svfGBh/V2XJo35fChUck7Lct1g9T5MNliexLMDmcJjGVmY/IYe
	bhbpe7MBT+jgWVPBq8OX+s778VrEvviGre7xAS03qVqAhUf0ljJZMzTbQaW2XqlHazqcxeN03EJ
	0sbABI50XZuGIbaK3ZfcqOQ7L3aUeOn27fZnpgQsadmqf/ANW2HUNn8MvmkaaZBlivcz2B+8pQT
	om2rhMXhDXM9Inx4nmEiuka2e9Pb/+DOjJXB5d8clT/jHxZyKZu07L7vJ/fiOoVI2epI1l/NHr8
	AjLjryHpZqKTRqZ6z+Wtvff+YlLIVdInb9e0N9aDWaX1jzgZqs8Gv1Fo+CIgnzodTffWxdqYJNl
	/1dnPY2kRA9BGHcxvDOI=
X-Received: by 2002:a17:90b:5610:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b86f30a65emr6552280a91.14.1796914836829;
        Thu, 10 Dec 2026 07:00:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 4/8] power: supply: bq257xx: Add SC8886S support
Date: Thu, 10 Dec 2026 22:59:59 +0800
Message-ID: <20261210150003.853955-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S reports a Southchip manufacturer string instead of the TI
name, and its charge voltage DAC is 12 bits at 8 mV per LSB in bits
[14:3], while the BQ25703A uses 11 bits at 16 mV per LSB.

Select the manufacturer from the device type at probe, and add the
SC8886S chip info with get/set selectors that program the charge voltage
using the finer 8 mV step.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 67 +++++++++++++++++++++++++-
 1 file changed, 66 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 36e675237f97..373e1c8dccb1 100644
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
+ * sc8886s_get_chrg_volt() - Get the maximum charge voltage
+ * @pdata: driver platform data
+ * @intval: maximum charge voltage value
+ *
+ * Return: Returns 0 on success or error if unable to read value.
+ */
+static int sc8886s_get_chrg_volt(struct bq257xx_chg *pdata, int *intval)
+{
+	unsigned int reg;
+	int ret;
+
+	ret = regmap_read(pdata->bq->regmap, BQ25703_MAX_CHARGE_VOLT, &reg);
+	if (ret)
+		return ret;
+
+	*intval = FIELD_GET(SC8886S_MAX_CHARGE_VOLT_MASK, reg) *
+		  SC8886S_VBATREG_STEP_UV;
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
+ * sc8886s_set_chrg_volt() - Set the maximum charge voltage
+ * @pdata: driver platform data
+ * @vbat: voltage value to set in uV.
+ *
+ * Return: Returns 0 on success or error if an error occurs.
+ */
+static int sc8886s_set_chrg_volt(struct bq257xx_chg *pdata, int vbat)
+{
+	unsigned int reg;
+	int vbat_max = pdata->vbat_max;
+
+	vbat = clamp(vbat, BQ25703_VBATREG_MIN_UV, vbat_max);
+	reg = FIELD_PREP(SC8886S_MAX_CHARGE_VOLT_MASK,
+			 vbat / SC8886S_VBATREG_STEP_UV);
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
 
+static const struct bq257xx_chip_info sc8886s_chip_info = {
+		.default_iindpm_uA = BQ25703_IINDPM_DEFAULT_UA,
+		.bq257xx_hw_init = &bq25703_hw_init,
+		.bq257xx_hw_shutdown = &bq25703_hw_shutdown,
+		.bq257xx_get_state = &bq25703_get_state,
+		.bq257xx_get_ichg = &bq25703_get_ichg_cur,
+		.bq257xx_set_ichg = &bq25703_set_ichg_cur,
+		.bq257xx_get_vbatreg = &sc8886s_get_chrg_volt,
+		.bq257xx_set_vbatreg = &sc8886s_set_chrg_volt,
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
@@ -1239,11 +1298,17 @@ static int bq257xx_charger_probe(struct platform_device *pdev)
 
 	switch (bq->type) {
 	case BQ25703A:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25703_chip_info;
 		break;
 	case BQ25792:
+		pdata->manufacturer = "Texas Instruments";
 		pdata->chip = &bq25792_chip_info;
 		break;
+	case SC8886S:
+		pdata->manufacturer = "Southchip Semiconductor";
+		pdata->chip = &sc8886s_chip_info;
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
 	}
