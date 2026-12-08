Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742135;
	b=2ybjkwEdObhgKjQrGxlJtGWt3DOg9Lsi9GL3zu7LZUDjng9DK6JuqSwRvB/1VjIInmw3
	 E4jzgdK8n8T/cj8YMgS0jZVGI6ezU24VPzSe30IqLsWlPjMJ8BgDx71a0coxg4kqbvi4X
	 9euasST1oprq/lwIE2SJn8Mk7dN68Z/97nwD+MoLBW2QPCbVkD1YhdyKvkehWIGSshwxC
	 3v8j2yfgbEary4mQfqNRlb8G2kspQMqULSUygQXT5OTDdQjEjluFgg9CDl7iWdW+sn8DR
	 zN1LSUjEhiYIvzoqRJHpHe0X7sekMAqELdUvKqeQ7ytlmXdhOtzaiF0v2bhDhP4dk1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
	b=aUNPLgNl+HN5sNQz9l6UbjfTp7OpnGen1u5ALOFH9k1Beua0gZmaNqVZhLwaDFM7cyYv
	 HSyTie9pCLQz0KlxNDV09zA74sU2pTdQi+MVzj9tMDP54zNPaN8WbGGYedRVIxM8ZvYB8
	 xU/+QvuNdkjx9Ue1BF0oo6v/tDr0Mu2+fLkvUHsYdzln34RdohvyFQfBoP8wFkwKXMAFN
	 zN/Sx6Cbi/9fOfrRzlqFLXqDYB4BkYLMTJGIsDdxIIPxXY2YCfdNCe4MdA0I5ugCQZSFA
	 PIU3VsMu/INVXvUC6gTyXw3YiElik39EWt1YOtbnonKotOXRxJXtoFOukJsMZPmJbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+p9+3KY;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4466606A68F
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4466606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+p9+3KY
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1205419b3a.0
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742134; x=1797346934; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=g+p9+3KY3FhviG2BH6MAzGsonWGYsbyjE7k3brJVjaRYijmUvuTADHGawn+z24htbT
         90PTEuhGPlBItOV1qRPl8/AhfbT1WTJhxjjmSYCYZ7ScJ7b/waFksSjqOL0UqdBRK4SE
         RjciLLy+7ddSuCe8xLE4jLxYUIqqXzFszQ/BvR246GThzPh1dxtXyZJA1OhUVxli4ijL
         We+T/TF169uOlxP3DqQiqPh1ZpoF/uJMnaDD6weIZ1FiMhTt4QmAW+DdFtCLax6qaAVr
         FTfTw7I9xELA3K5fxvPI8Ddnywu2u0juI/DKn7mt9gCTUaXJxBkwNwNSmq6e7RvzOKmg
         Yt5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742134; x=1797346934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tEJZIQB1zYy4JnkTmWScVbwSXHVlMh2Cr77h9W3qWP4=;
        b=uwqywTuFvdh+OoJQr6zVzg6dvRwcDFCE835S34Pr41g5ZZ2jhMudYHOOJn5tKrslfo
         iJ8Lkhxd96Yq+ID9RfaObX9s3Bd1j4W2rmAyoGghhF2MiPyVqhWMj+zes0X8DG2sjyUV
         5MuvYuCp8gfx2HVjuleapBqGezO9LGGKMtgPVbwZWmwKR5lxBiT1yEc9JCQctCQ2hSAZ
         KoTBXbnyAta0mHc+JlpSrdnucFqLM81x83teh7TRvICKdQ4hNfv/FbjAd9N1JE9VwdZ1
         cHbwjT/RCHoEt7cED5G3Oi9o1f7/0bAOD/wktP64FA/CK57h1v4H910YVqHymR8+qWit
         v4oA==
X-Gm-Message-State: APuU4Z86z9GExvecpLkaiWVInnsnJuO2psRSMJlbJXxPwkC359hL72c2
	eY82cgWJUWHqW6zG/GH9ALLSbv4tO8aCIGAr3MxHgOHe2pazJgO9uLnk
X-Gm-Gg: AZFdTZexPDPe1uZRW+Rhg7dFPJIpzVdsfrhYMmiCXMiBjsU3ymRDQuC8ncd9y53tZUl
	sKQQoqvXpfDQH9xt5ZE3cklDDj1yCZw++9teETYnhhKnQjVpbFfCjaRgJzR+e8Hdw3rV6AVtZdE
	jzvN4xDVvgRr+I1PXTPdbIpri4coFNn328TDdm5MMgjC5iE0653pbcYQ2ZxC9UIHvWe7//B/flv
	+qI+s93Layv2AS/JJtRJz/aI5L4Bg1A4ykJSwPCK2AN5sXhR0n1JREwriNyx/KHHxkOVeOnlfxw
	K8Fq/UB3qJMymQQbstf7pKbW0ynq6DbD/ETzaVJN0DlOQkuDgzFR8Rwtis+rj5/YVsg4j6FkcKw
	TNmG7SKlvRAw8exz4YordpvqkhnOJgU9pPrmfm+CDOz48TODlHgjj24S4kB/5kfn2eKz4y8sfyv
	gz7IAIDtehfIlT3mlMs7wOKuNgHTnFqz/gCQhvWVKL3dqApZyea3YtQieEjnT2iOS5uF/S9fYuw
	BbnqH0TLQ+Cx4nQ4uqDQJ0egRxGrtM9tMPkPWfNzkBnGeyeyp326vgQEu2try7MeRGlGzdBgj2P
	4qL+2B7VXutoBmZMI8SMuLDQyusmVVWjbWU0gqOuORxEFhHZsmBYZaRJJk1ZR6ppKJyVhkyCO56
	G7ets9z17PIKWWm1x+g==
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr8626937b3a.22.1796742134138;
        Tue, 08 Dec 2026 07:02:14 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:13 -0800 (PST)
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
Subject: [PATCH 4/8] power: supply: bq257xx: Add SC8886S support
Date: Tue,  8 Dec 2026 23:01:42 +0800
Message-ID: <20261208150146.591931-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
