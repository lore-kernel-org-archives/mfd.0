Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343968;
	b=dAskV19J4NKx0gNfp8ghHcAYYHE4tciEVE+qRRfl5uZ3J1TRmDpwujENrHr01qfuS2ln
	 dfSkIYaiCbb0grWWnFGhr7Qvf3kEme7MEW31GQbUx3i20AzIY0IXWSPSPg1fEZTiGPddB
	 7oPdIdMX3qM3/HaFFHxzkl+dFa1IUoWt1PNRb5fvqdH1XkxDvFCTcOMTOnW5TxKUG/nRN
	 JADs2kvCtvAcF7ps/ckYUalIMtTJJIkO2IKcxQ0zquYIUV0g4L7imFqdI42BArB8DAaOe
	 BPXz6A3saXDnCQ5L8IN77aD6YkV0dWZczuephgL2tUqcmJKexKr2N9ZiwHVD2L20auA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
	b=3TRvrA/Pm12jYl7EQFNcOBf87J8JN+0DUMQp/PxMT/mTfqvT99XPejp8Poucgm44zmhf
	 X1uALXmTrs4IbLqpgpKRAJMhUIDdx/sily78KES9B6P1kqYhUQS/CXDsvqkT5I7K5wLPn
	 HhIzUxLJCuM+Tfkg9wpwdSgItD+x9nA4zLtdkKA8Lpb8SQP5YcLoZ4rObgxCYReLOkvXu
	 w4ndWhwIZAeE0ljm9EUTVX7YtOM9b47KT9w2FXvH7oWiROupw0V96OrtqczOwojlEclSQ
	 Exe1GHKE0tFysYfK06sq2Q+q+hCVZ8fuBa7kN92BZTW0sME6owQPGiFp9agEZ6JcqGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re8GcxFg;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6A1606A326
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A6A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=re8GcxFg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso409734a91.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343967; x=1797948767; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=re8GcxFgon0ojUeNjBujpiSz9SB9lnzgUw4VGTBGzP2YVT1az2D/TLmLB9YWvkyv+I
         Wf74Yd8S+TBQxnCTLx/cZ/tYSog2ABLiihcXqlZLHrl6IQ9TuGvVUAWMUPP14Puncddx
         qfX3HyhVNpqQX10Mt4IavWRhxlyONC34vDuy2skeCYQtAiJ+MFCBvfHGUptxzmPRW2Mp
         rwSEm2j6kdEDgydFLcEGmdfNRQ/exCqDazX/yFAY5di9EebFVHsl/wpo4licuZtbhpKH
         gXtQzhjGO2iV0H6inz84w7hqXYTAC966nSRNFbH9YhwCye2ZCrrUl9LCJhYwA1BbF/kp
         C/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343967; x=1797948767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LdRGna1zq3iTM0dfVbmEvpd7yfGzWk03lNS8g3/qHsc=;
        b=SVIMitq9+R51Yrd8T2CawdV9lYamPVg1+PBkQXTnWAnVE4btbcLckhXIfzBBSyJTos
         NRgip3eF9w8mZK5rgKx4cyNv6C4KHwxmZPLwvjVLw0IdiJwoNnVCn+/Fvwht5jYXbXrK
         r+8KuKqQAq0NbDkAmrlUnra8CZ356AsHn9e5aQWQbaMH6suvzr7ssLgotpx5n7hedXRU
         l5XXeIzsXG4CjIvtUkHbT5V+9lqpBquOgZ9OpO3DVhMqmzJyQzSp68vKlXg7pQn9SS9O
         RBLSFbcy4135OWSkgBjcYVxf2TYRrX8OW9Ac0MQdYq70YiSfWfCKGDRPOYceKjEspsH6
         Pujg==
X-Forwarded-Encrypted: i=1; AL+hErGn9AOIJxAAIyVij1FtqxqeWzokNq2TQXg6NVKJieng5tWp0TNi1F0o38bHLovMnF2CHf8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGa/D9iTopeXgRoiw+jLZ/AwyZM02jbdpsu+IwIXcsfo/Y8GbiK
	6gwAZj/QvsoakbUo7vXMbgO1vH9DlxxoChQR6GF6Bo5iR59C+U1hck8P
X-Gm-Gg: AZFdTZeXHUYqac09D9Z/qV0n4ifn4MgI5cc77NREKz3KFDKE/V+livwKr723UEQ95Vf
	fAIcKb+1HQ1n4x+5NUAmRdb+J2+WaUvWDRhBxvCC5TBWIxjAOSZTlmnAXg0utbbfGlA2VzyviYx
	WNefxASHsSmCJcmg/3HVMpMvsjFZOs+DTo22j/HfPaG0gnwlsPL/JgNxWT7DbNyCDBjbdvmtab9
	g4qg47o/1dB2DAhkpwwmpAAaiArjqthQqAXcwb6fIrLwp8VUT3aRhOaB81H8MHhlbvFs7wyJGgE
	/idXnK1EGGDUayCa60Oi/xdleStCshsTGE04Bj5gpPkbztlIAaFVVP62wD2cNXXmJIGlaxgv+QQ
	8iUtu2EreSh4L1q2Zb51tZ6tfc+9kxYYA2jZTMVeA+SvW/E8/w54xXB2inVsJH4cjz6UhfDpylS
	VDBOkAmKWMF64EwSa+VxvNLo0y0i/g5cgtPJ3uflt9F1tFql+9yXfnDYQ9A4B7Q5YsU1HCrMWhw
	HS9R2rvcKTCqUO8VRwD0MYoHe6We4HWeQPHLrNB56jKjanbDf1IwoAABMy3lP9ddkYhhr8voisE
	5moqTHHvMA5bdas2P8be9jZEnitHWfFUhj0C7Th/pRxJ/SqFGQk4nHf9fPIX9KDCHNYpKDL2DdT
	KbA==
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr8138910a91.35.1797343967301;
        Tue, 15 Dec 2026 06:12:47 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:46 -0800 (PST)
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
Subject: [PATCH v3 4/8] power: supply: bq257xx: Add SC8886/SC8886S support
Date: Tue, 15 Dec 2026 22:12:05 +0800
Message-ID: <20261215141210.617139-5-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
