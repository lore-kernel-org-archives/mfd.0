Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607271;
	b=W5ET5qeSiJhEVZ0P208KEFWz859ZRyLhDT6WSPkz2XJDfg4YgJBeA5o3HLQ7GPkPy7X8
	 9wARL/lUYPLHP2fBarqFwswOSAvllUCIZJ5nXS1LWgvNT5PAmo1zDmvR8644EDIEdvAPI
	 3yj1WdLearQ++Kt78f06rsnvS0isCOXQkWD6tYx2pus/CnriR4WfON0PaH2p1XickTr3i
	 kTC3ceT1PacNk3f594I6L+zyKf+unfB8fizluTyjJXNJFMrpR1GgzsZOps6TQVLzYVCF2
	 4DyHT79OBDApLwPgTH3Nc99pENvbIjG51FfXi1xEJTXsMyDzCzsMOYQcNEvhPAhAebw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
	b=NMdGEFTHElTNGMYFvQDUAL4LSAcapm8CAjKrj+GXeGek4SJRQ9jrTEc8LazGe95qPxkX
	 Ip+jJdOkBlQF+WFNxWkx8dXTINR4pDhLDCCzbw4+5efWjIF5rYO+e9XtogXucOyjG1PY5
	 2u5j/UotwBKV+H8rypD6D6CvHPkYYaCqjgDxSkVNmRNkhOmcBikEWXDrLbQmCq8z/LvAl
	 JbbRD3DYhlefE9KyJvmqnWhvWPe+ew/UNiaQ7aYPkF+DI92FyuoLN2wXVT1Nw0yuSD/ye
	 KV0N+lZwZRkE3cC6ZVh5JVgl8G0doCo+qe+cU4hXCoaJcKxyUEX4xXhlCYn8b2iTLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUohvJsy;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72902606A6A6
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72902606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MUohvJsy
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4f5bf835dso15652565ad.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607270; x=1798212070; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=MUohvJsyMnV9xAa1Pt7SkO5M+D1CRhfcM1FOdsLEXYR4Wk/mcushBWYDxJor4ZEzgL
         WfaspDHnX3Fo/UnU/yxRKRmfcfGAP4+EEqNKJSnxrAQtRKUMNfwrpaSJr/8XMyTBqzMC
         Frdd60RoOfHatCXMTUG/wTZbRdTMd7Jcj/z3FTqU/uZZ+DDn6SSL1a+lVqGu/dLnhDT8
         RwMzNi0I4uy34HsT0a0bEaJ3XuwibPxTa11tXSMnztLg6IyNYE49N4lwDG2kRhCBj2z9
         GJdtXRjTlADfjH+mX4CxxpMTWhkm2V7ewQEDFmF4bCWl6mLbkPMQ/19HjvzGEbnATI2K
         jQjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607270; x=1798212070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARaVpLDPpBDBUdMfTzOkhtjlTHYUOstc56pSAWHXzfw=;
        b=RT1i4SfIsSR8eSAOPJNnOR3QtVvLW2mzbnL1SfD1SPhZ55O0vOeC3SNovUTyz6KVNd
         DUdP9yjmIGhdMQK9VtJR4IDrutgjhSUEVOPXNAejuxV170MrAig7ZcN68h/ZXc/worsC
         yhv/Vq3L9/oZZdnyPLJ+H7jUOZj8MJEzF1GwdsSyVGNYhl4eWnMdUW/3U6qmT82aDuY5
         L6snyfMHwmvHv47Cqpvhw4G13Uwp23hY5l6u6zG1tqR/slGWelUrPO5QvCWmaOo6p4NW
         403GBnyi1tk9P1UYeRupbOJqxN49WoMx8jAK0cXqW/j18Dh9r58iM6TgqrkYpva1zLjv
         SZEA==
X-Forwarded-Encrypted: i=1; AL+hErHJe58p8Tqd1y9DvoCYzhxyEzoILcraV8quXOv5atcqVHk7ZFk7x/2A6tlq4D6f2I+YA/Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVIe5irJZKOD+Wdm3xFJyXEXucWYa7ahRQf3dJ7PRBSpu46EmP
	oJW+BTjZjARsw6GQD3iuDe3s8dRGBI5bA/YMf+gjNBAm0/YdGkHu4ZMq
X-Gm-Gg: AZFdTZegY/Fc1zet7KIVGCd2mTXySBewIRP8L2zNQREpsldeqmFLTxIOZKBKwwr7J26
	9BHeJ2psJPVhR1oSs3gIpqg9Z7wibQkCrOSxBdgRBqOqIAL+54EDwBEVdxNvCjBVh9bgMtEugoA
	hTViFy67LHOUQAZ/UVIAz8Ot2gKLvV4lGFjin96P7ubsUAiKHW/84i0fp9Kv2gv3bQgYP6I/Uuc
	/tcPXXpJbo8HXm2NQoC93LrxRwSUsl3EQBJVGawhl1XnUAabDS5MRV1RFXoHYdskZl1gxu7bPLq
	eL0nCST/T1X3BJNFlbE0YGWf5H7GZGkzk+1YJgDwLT1Gyivf8+LdB3bQfKTMhTJXyw6oJTJxVE5
	ctSmC9Qe1NcP8Yu5MJl3fQ4ZW0YHno2+YcgNWQqV+kL56mwq41V0xzA1Pquz3YQ8/vLNIY6SYxv
	F1l01flb0J5ECunJGOLDqs3qvoSTilZAd9VYCF2I4i02nD0NdaFkWAOnGA1n5XBAR/vZo+6/ckc
	vTXBwQEl2nv+N5DmdTReTXhknXro8sEUjeoA/rqS7DklAE+qTA403hUAmdrgYr/0Vqu01i5L8tZ
	xcqN+bm9gD4KuUWDWs9xDIA8scspPjPQxNupsLSLo91SzFJdWVQmTB0jSqbVl9KGL8832FGW/DT
	uWFk3Dxv/QHaCtfiR8Z1gPhuCLfwKlyn4B7VzzFsSir+D9Ovmkp1ARog5zhjUSio4Z7y2BMtF2M
	I=
X-Received: by 2002:a17:902:cec3:b0:2f5:63ca:fd98 with SMTP id d9443c01a7336-2f56b6c1163mr22685345ad.65.1797607269666;
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:09 -0800 (PST)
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
Subject: [PATCH v4 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:20 +0800
Message-ID: <20261218152022.13561-7-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A, so
they reuse the bq25703 regmap configuration. Add them to the I2C and OF
match tables.

The charger and regulator drivers select their register layout from the
compatible string, so a mismatch between the compatible and the hardware
would program the wrong registers. Verify at probe that the ID register
holds the manufacturer ID of the selected part (0x01 for the SC8886,
0x03 for the SC8886S) and the shared device ID 0x66, failing probe
otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/mfd/bq257xx.c | 52 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 8fd3c859550f..8baeaba9845e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,47 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886 family is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	unsigned int expected, manufact_id, dev_id, id;
+	int ret;
+
+	switch (ddata->type) {
+	case SC8886:
+		expected = SC8886_MANUFACT_ID;
+		break;
+	case SC8886S:
+		expected = SC8886S_MANUFACT_ID;
+		break;
+	default:
+		return 0;
+	}
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886_DEV_ID_MASK, id);
+
+	if (manufact_id != expected)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, expected);
+
+	if (dev_id != SC8886_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +144,8 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +163,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +179,15 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886", .driver_data = SC8886 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886", .data = (void *)SC8886 },
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
