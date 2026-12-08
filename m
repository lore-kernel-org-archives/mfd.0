Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742144;
	b=ZVNmfk8qtbbOuWjjRx5PV8L/f3Q6n71Md9+pOKVl4AfQ2AeOhZ/QrvKHF6UDkeUXtftU
	 QV5o8YiazTd5snoz2Nn0PQqZ6V/v5LVy2AOSUsivvy/pgiEwtOhvrlFmuPGfM8zLpw8Wa
	 Rj8ItAkoOef0JhvxB6xuL6QcMmTOsiw+B7nvTCARWursy+z2cObVvgdh2zJR31c/TNCod
	 qs+x1HrnGqG2AakNyQja4tn8bNqkBsUi1IBnvK1RbqvgO1fny0wqtbJpLjeqr2o78YX7r
	 jwYgFNYL3U/MaUJlm7SVrPtuJyYu/vO9WKCPKYETuFfEuP8WtRrOpz0a/xklRjRzWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=jd6ZccZJDRqePHsGAouR8kf5Sfciiwob8Qdk6VDfTFhzWr0aDCitMRta9nGlQ9/6HxlX
	 NFUzR5e94Zzh06QF7sOczMapo6cD2NCg36VowCaXT/lSZGw6CwkPeFYXAeVmFmG9Kf0JL
	 eCdLr+FMO8uI25vZn/M8jF1jSlVgTprdXDTtrDKsUYZsoqMzitwur2N/0RqGworMY3rvY
	 WSzkUI04eXBYo04MQwMKfx6KLV4mPN8b1+o22WkuuSnNQ7+HpvqjQuzZZBq4puMTcXXSl
	 VAoVeyn3WsiHFaVqkXG45OwoIllYc92dnUrkV0FSv0zjCVuupCA3MbjzWwOkKscgG9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dlAry/IR";
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9A1606A68D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9A1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlAry/IR
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1418807b3a.2
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742142; x=1797346942; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=dlAry/IRYNa77MS7UaBJGu44zpjw8XFrKLAIvg5yW05FJteoa+Rj0/YoguTVkoTo0b
         SJCnQI9Kk4UsxEckSJk6AegvCdJibv9jd6iUuKIpyXOK2MD56mNXHfK6PEbgyHvP78iU
         ecICv3R7/kLgouSspbyfb7gbj6Eh+/moH9QMXxQztgW9zSBmhn8sbBZnkTZbOx2AQVAb
         hWCfc3TIHLLFTNshL4QXUrQcZXtB43uOeN8BYlwva3kr++bFgmkwu/UEbFWQwuekSxRC
         ATtkiSvnLyiYhVWbewjX0DldWdkSUM1kYO2iVb37RCCZ6YzsOz+PsR7hj7QZgMAjUsQO
         I20g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742142; x=1797346942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=mWLXO1Ymby7CmOH9zSJ8PCUkedNJyMePG/kEMNtp8QjRHW7QBCGYWZnvb53MM3t23O
         bk0TKx8Zv5OEQbLYVlj5TGdzFtCrtL2i2kH6u+o3c582CkJPsiAFgU6/PH7fRXJniGET
         /V3bwExUovBXiS63oG9WsWuyoWAYCjIdNlVXKDlMXYgkcSLOfGp3tpKIwmXFHvC8Q3x3
         7me8YT/iuqFWKReSVFGrXW9zF3nV+Iq6l8hKf2+WyRaMkHQED8tuwD1RLYeA2GpwD4XM
         PLL0jeu99MRmiOM3HAe9L6KpmNzxhWeq2qf8aY6qtMvH144QuXfUz446CfVjAKH6atxo
         GgcA==
X-Gm-Message-State: APuU4Z8TE42fSsqUuDcHSo6B8733No01s/wobZCc12YsuJX+nps3voWS
	n1V/jUjZ32rUrpJQBsqhDebnFQ3/0F+tUAmiYeGnXsEWa3vg/hmJyWegFkrsy3Wa8eA=
X-Gm-Gg: AZFdTZc8b7CHNpiliVhNrtVUPby/+EAe4Duu3RSh8nQPB5IRNE/xF8pl1Ldw1eaKwBq
	u2yJWLtfNYTuNVShghI41h5rRttQ15MSYjDAvMzgpbeXttZddsRY977O0E9rID2lusfSrog6juX
	uqQvzwpfnP6mM0A8oIiJJlk5tYZQ5qftKKUJDd4jcbXbh+Fl1QP4r4xWemIBtj+rUJkj2tRamYk
	9/dlvsDQMF+dIasbVHdmeuNcDAGxuPMRFqtiGsuBRSYO6E3PBBsESosA71iLU+2ZLLHQyTvNFXe
	vpfdWP8+U3RB/AopfrZlihGV+91TUroCfaHDOlkECzvOcG4pgle2yTxF0oGQ2LttVsplJjXAW/l
	LUrB4EuqhKW1H8XdVTSPBpeOy27+b+X/lBczaFymvfRL7rP9TG/3f3/7/eJMlIkNsj3SugsBHAx
	mpw8jZSIcTeEwGIzG5CrU379mVsgerRkNHgNqY9naACpL5OK4y6sYYPIyAk50Xq4+aKowBoVxFJ
	qdoBSvXQyEYAEjQcIQd8LAPaY1xtk4eIM5ib4jRnZFt77xgwoMch4ReWb5fVIqlfcXqpOlqZ6Rs
	quUKmMZ28XAhpBVhvuXY8lP7HoXud0DNo4IjAofTTtjl0DG5VUAfFuhqd+CMJjV6EEayVWioSss
	XszUNs1VuJtFWx6l84A==
X-Received: by 2002:a05:6a00:8d6:b0:8b6:54c2:a752 with SMTP id d2e1a72fcca58-8de2ca5161bmr10957581b3a.12.1796742142363;
        Tue, 08 Dec 2026 07:02:22 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:21 -0800 (PST)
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
Subject: [PATCH 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:44 +0800
Message-ID: <20261208150146.591931-7-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map, so it reuses the
bq25703 regmap configuration. Register it in the I2C and OF match
tables.

The SC8886S is register-compatible with the BQ25703A, but some registers
differ, so the two parts must not be used interchangeably and need to be
told apart. Read the ID registers and verify they hold the Southchip
values, failing probe otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/mfd/bq257xx.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
index 80811890ad83..d5d80bdbcd2e 100644
--- a/drivers/mfd/bq257xx.c
+++ b/drivers/mfd/bq257xx.c
@@ -4,6 +4,7 @@
  * Copyright (C) 2025 Chris Morgan <macromorgan@hotmail.com>
  */
 
+#include <linux/bitfield.h>
 #include <linux/device.h>
 #include <linux/i2c.h>
 #include <linux/mfd/bq257xx.h>
@@ -87,6 +88,40 @@ static const struct mfd_cell cells[] = {
 	MFD_CELL_NAME("bq257xx-charger"),
 };
 
+/*
+ * Verify the device ID matches the type selected by the compatible string.
+ * Only the SC8886S is checked; the TI parts are not.
+ */
+static int bq257xx_check_dev_id(struct bq257xx_device *ddata)
+{
+	struct device *dev = &ddata->client->dev;
+	u32 manufact_id, dev_id;
+	unsigned int id;
+	int ret;
+
+	if (ddata->type != SC8886S)
+		return 0;
+
+	ret = regmap_read(ddata->regmap, BQ25703_MANUFACT_DEV_ID, &id);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to read device ID\n");
+
+	manufact_id = FIELD_GET(SC8886S_MANUFACT_ID_MASK, id);
+	dev_id = FIELD_GET(SC8886S_DEV_ID_MASK, id);
+
+	if (manufact_id != SC8886S_MANUFACT_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
+				     manufact_id, SC8886S_MANUFACT_ID);
+
+	if (dev_id != SC8886S_DEV_ID)
+		return dev_err_probe(dev, -ENODEV,
+				     "Unexpected device ID 0x%02x (expected 0x%02x)\n",
+				     dev_id, SC8886S_DEV_ID);
+
+	return 0;
+}
+
 static int bq257xx_probe(struct i2c_client *client)
 {
 	const struct regmap_config *rcfg;
@@ -102,6 +137,7 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	switch (ddata->type) {
 	case BQ25703A:
+	case SC8886S:
 		rcfg = &bq25703_regmap_config;
 		break;
 	case BQ25792:
@@ -119,6 +155,10 @@ static int bq257xx_probe(struct i2c_client *client)
 
 	i2c_set_clientdata(client, ddata);
 
+	ret = bq257xx_check_dev_id(ddata);
+	if (ret)
+		return ret;
+
 	ret = devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
 				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);
 	if (ret)
@@ -131,11 +171,13 @@ static int bq257xx_probe(struct i2c_client *client)
 static const struct i2c_device_id bq257xx_i2c_ids[] = {
 	{ .name = "bq25703a", .driver_data = BQ25703A },
 	{ .name = "bq25792", .driver_data = BQ25792 },
+	{ .name = "sc8886s", .driver_data = SC8886S },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, bq257xx_i2c_ids);
 
 static const struct of_device_id bq257xx_of_match[] = {
+	{ .compatible = "southchip,sc8886s", .data = (void *)SC8886S },
 	{ .compatible = "ti,bq25703a", .data = (void *)BQ25703A },
 	{ .compatible = "ti,bq25792", .data = (void *)BQ25792 },
 	{ }
