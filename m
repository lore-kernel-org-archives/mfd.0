Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914849;
	b=koYLND568lSSckxne782zab2ICsFjxi7Av/ogchb0oWKMB3doj1a6dDlOebWHSGHN+UF
	 VsaZHzTFzV4x70sRLwMIacAgXCxFz2oSRkwFfFxJ1HN024rPjnzMAAnCrPSD8Hf2q1AG5
	 EwUgc4ll1MnF6ARGcqWF5fFnDs+/MpzX5EqE+9I2BVE2ClToaVzjA3PjMe1WHX/BV5gGO
	 a9CI5MpI71aPWYQXV0uqLOb1fuf29Z/1ZLnu6movN/1bMHE+1uv1KZ/DS/zqSPlSD/YlB
	 qToeUtJcZgxTGcARd3ThzqouFVu+sTCUr+3BYPf4/6IPCD2kL03l5sMYBu02ZdXFd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
	b=sQbSap+LGLVdmm8OWg3+QSTrNE1KwjOEva6Yln5yKe4OyqMS2FfM5kTY8iL5XiJFFxpG
	 ghaaGkML67ZrtIXV8LOhdDuPlTqgKNkigs9/pFLM/qTQlunc7geCjIJpB+Xycsn6nveqk
	 aaTs7ueVqWMhU+UqP10hsj9S6Bg+tv0IPDs/gqG5dXPtNIKb2YdQ3Jxp9bQA+ULUok6BP
	 H7i/nIr6glMsteB1pimJV9Op4GA9ge/x4amZkIvlT9cEsmL/PDx4ckIrD8m521f9DVHt6
	 0vMm8bSeOh0CQ6i/+81p4ZqLJnuhrmdxL+W3/DTpoKMIZFW6bcn1wYf5N1zc2GLpkCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klvvHRlT;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4D4606A68D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E4D4606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klvvHRlT
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so434288a91.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914848; x=1797519648; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=klvvHRlTEdwfQ9jTcAqZ3jRHIMixFiqF8kqen7kPpXRumfv3abyXO5Bi0/CyDN6spw
         4F4ftZNhk/tOy0OGkJm8m0EYfaqqADF5LU86gRfMzGKCc7poLjMcOG/ym4ntMF7mBsgo
         sujyhoir3jWQEtahWv61LWx4yROmkQS4iF9EkMvttcDPofsvV1pY8hPXPSimvy5c+bkv
         w7xN6xl4zZ0RHSm8R/yr98pqIV1YCMB11aAnZUZfjFpN4lStCOUQgEqOpdB93spWkCMa
         qJikyVbEkW5+w375Q3zJA/+QsdXDo6WNvXyXymAf1Q3tXwpO12Og/jwTbqjb+8ICODmb
         kYvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914848; x=1797519648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h0nsYy1jgI2C1RyLWLBxTh04XLVnzq6Jh35CfE/5uEg=;
        b=hn3yRmL7IOLEy4VGPJiF2K8c3fZvQ/fwLjcayh9yFKLIBly35uYVqdvbO1A8h6+mDV
         LaPPGOSMBjG/rmxBUML9Non4OeoXGUU68bB2wk8uKrtHBsbpjqlkKxfpBIuOq71Sir0l
         oiBruEfbR0vH2fOvkm8lO3o99K/WiUfcyOfq+N/RKw61eTMB/rfNqcGuiEAkbjvMSkM0
         wDNJCxuikpH6XUPM1JX72AbHVvkeCvDJLY7MP25Zl/8ZGSiFK4SmBg4CiQu5TCgksLV+
         W5z+I16V04agMPyth5y1PNEw/2V03POF8S6H/vkB7dzcRRRKCHDwz698cbfyO5vQMeKc
         X+TQ==
X-Gm-Message-State: AB4q+uGPsS42SOpfAZoF80Qe9ux/0B6D0iLqgAg3x2+/SR8AZvPxkKs8
	0RP6EuaOKf2d1sNWetu0dVAE2XvI8Csdb2rbPLoglpL5gTPid+29DZjajmyUKuH9a7s=
X-Gm-Gg: AZFdTZetbQHBWS2VqLLpH7hxFI6gtzFuyVqqcczwAo0JuhacUP70gPVw8csHsHkJ/dW
	z3jPz2iRAO6KmAUWMqX5EtZSV32AThIAB1bo2cQtiaNKKBOEPdnmunWHtWoT2i451zo7wq1Nt6I
	MdhjYMu5xQC30ZuSbYSxwsRkc1VzoBx0McARjBwBFXxznh3En+dtkanbbfFDRtGNUNdPG/V4/nS
	YVV91aIwUnhnw5QFP114OUSdpR7o/LBCXRFMlGetCQeS+mf402E6hXHNeWBWBPJzbM1IA4w0LPZ
	swGdSlEkOtD+TQBYfkMzYdrFRQEudDYjoqdB3uBFlxYfiWhrf2IfQvY0CFdnursXYO/FWMLWtWe
	zTX2+Sr7WX06r2SdidEpsK46JzZ5/mxbua1CBJaj7wpVNbYFfk/tJ5VGnEpDSbvHN1Da/PatBsN
	1JVkfE4U4ZWWZLPxZMFzO+rLhEeTLFsAzF3AoAi0U0rAADmJj5kR5yeakBN40//G0osnYxn8Pck
	rlO2rIRjX89iphGME/1+AbHq8qkErPKruPNMYrK7VQNSyDV2w1jyqzD4UfuOs+ROuQYBWaBYETP
	Ofz1khP7mpcxFK0+vNS4Mr0NbxnI6vXXoUzTjtt79p3g1XAwf0Ug00nb44oBbhjTkEzxz29DeMh
	7JIFdqCJiCWoleAqKPrY=
X-Received: by 2002:a17:90b:3886:b0:3b4:52b:4dd with SMTP id 98e67ed59e1d1-3b86f85826bmr6476873a91.65.1796914848482;
        Thu, 10 Dec 2026 07:00:48 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:47 -0800 (PST)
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
Subject: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Thu, 10 Dec 2026 23:00:01 +0800
Message-ID: <20261210150003.853955-7-jerrysteve1101@gmail.com>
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
