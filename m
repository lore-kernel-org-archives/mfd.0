Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343981;
	b=mFWJm2YCSS+QPNJVcsenEzKQKhj/YEzbqdzYl+gA/RxHvaOqwBPhp4MwJxFPIH9KmCMb
	 c60ZffIO8QEnLe3W5+pv7UNwDAdteiCwS8HJ2AjTd5OwYIgjzEbAElkGy379zRwGryZU5
	 M/KrCnShbgyIdGwL4k2lvtLeVavuhW+kfrTVlRuwohK2MZdM0JM54vy6GPQMx96Bucx6w
	 cO5q7TW4CcK2FrnN/k6B/LLCdH+Fk8M7tuwjFFYCCxLONfcfcXwMvghpzkO78HKzkTRoK
	 COF0zPLcbaN3QhHq+ttPGDTUWsaGiNRTD1V3n7YLJN50m/LcDIdqy4aTWsygvXayy7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
	b=k9eqZ5t+zNg3Bcx7jgbLP+gvfQ6U40E8A1ilIUP7bxgfkyT6Ma9xXULYUjgtlcKBj4AX
	 +AOdjV1Jw9xYG4uNoWh5LISPt9JeEcpl+zvLdD2Lgmtf81wEzfPqd+VI/bnfu7gu1Ud+U
	 B+cXTWATPj/iVD6+3ri2Q5oNrbSYNv7L6F0AlsC07O4rn9pztBE2YPBUnJKnTCGFRloyc
	 NaQo7EqXdc63zRMGcHGN62suj8Q7ITDQJ+I/U7xuzLkCtYm4K9UN95N41PBkIEXDhHl5Z
	 CFJi9LHzzhizQ6ZaaMZp4ykmc34rwu4TiEdl3rgHYCL0crN61o9Jd+ZuwfZsplsnTAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgR7C0D9;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33375606A326
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33375606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pgR7C0D9
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso505289a91.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343980; x=1797948780; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=pgR7C0D9TtXzozVKznUNLQ9AWLjtzVEJRRhCprqsHP+CYnnLzhR0l7ZKQoVVZO/1Kr
         dpNx5F86VXWxnUcBhouMLcO5l7/I7TYnwuQIWkLJTDNVb2eF4cyEzeRrNaqv8Q3j56X2
         3/DQlwYLfCGrKBscg1kQKsGqkhGHDXXfJRb9LHa7Rz6+Od018OU93WIcjCgjPNv3isxc
         KdVilqz/Jt5G/jdPPF6wFfyWFMjR5DAJHVoce4oitmsE+2TennMcIdJihf22DBBt131/
         HskneHXSGjHDIv8jgie8pcmVyJ3KdrPVQBsKCq68JdeDqZstDML128zrraco7C4Zrq5i
         paPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343980; x=1797948780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmcOnpicyz8WtEIf3qOntfObipmpmlhNju8wFELpCSI=;
        b=CEqMdcZxmQTvkxC0xrfYbTZVnBkfp8BsS3OrNl240YF9aRdTDzOTo1+uhbZp74sz0m
         QMzUzbzs6oCf5zCG2mdYsqhHNi7OPDEtaIuYijZd1TkYDowbhhJUUa89OkQ9QQP53Cs8
         2HTME6spn5EyGSR4ACNTqAWASyGiak+nmVWQW7CoOsyCbLUWhUJE7pL4YjwHyP+N8qEp
         4tCIGCrQV0zUzR1HWCcKmI7O5zmXKZjuiHskbHfneqeJKZQ38vRg3KglA7SgguXetl+G
         dxxxUXLcJxpItMktYhvr054WfjZd8N5LmMSIiSeYs+xx2iGGN5c4+TNA0BqV+naQ8EIS
         SeGA==
X-Forwarded-Encrypted: i=1; AL+hErFEdX+Y3YcfoXo/vogJ6vGqDUiYYWzV/wnU+AMW+zP2DSLRpae5WtlYo1f0ZiH5md36aPg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGCFsZLId+Q6b5ScMPO9OYoYB1HynQEaJd9wVXoiuDyUHWwyLiy
	w1QLLok+Cs3nHJ3CuqN8gjjUYOeZKNbM/f63v9h676TWMpks3nASRAii
X-Gm-Gg: AZFdTZc5QwrOZGmJHTfVMCESKgHjJqqIZWC1iWjJG3AH0cHyv3r63+ZPZJcgWh1Svzt
	Enhv5X54PL+7TME/eCG1BrI+2qalFqld9b1nxl7wAG0AHTnTfbudB1mu950RnUnJs6lsXGnXxVI
	qV1AgcZ5E1FGgXgec8jUeEctvCotnHRtMjSGDWlNthsvBJg5Sj90d1YrczLoJxlpOwmGTaN/khS
	Ce/d1pVAvPchle4JOeHsa5iGCy8dniy0P3PsdOGk0RPHI2ixJUg/vKPwpYVOdVq8bkWh4VHOkxR
	2w5vEViF2ydBp3LE4N92UsyLOstRjMhKYg1jqojabLbUhkCE4IgTiBdFbiI7IG9uEFKx7R1w4wQ
	0FPpY6wzJZvftn84TZznyAzZju7cz4IeYNzyoj6RQfOMjEKmXfH/iYRqMQuDqoBniTm/tapHL1o
	Ibj6KAxgCJunv640SRMLdMPL8uKMAfZ2RgSicSpipKBKKdxtgchsxotMijqnzTOMH2yBkR///PM
	+DvKgSTCqhcJ+Zg3JqACq/zK/LH9UzdMCruvlT2OIzC1wPFK2CCbTnMNZs48gVnoie8zS3k9PVI
	L/KuDWXWcX3i8QWFiUl2Z1GYQ/gXsihjUgQ0QskeFUApC8/v4ha7s8+3/2NtVTUtbWc/QmhRqIL
	yDg==
X-Received: by 2002:a17:90b:398f:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b9312e9baemr2647737a91.22.1797343979532;
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:59 -0800 (PST)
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
Subject: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:07 +0800
Message-ID: <20261215141210.617139-7-jerrysteve1101@gmail.com>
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
