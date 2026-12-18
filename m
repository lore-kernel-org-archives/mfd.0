Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607266;
	b=dMdD1bXQXnssFhI/od3bfJFh3lYh04IQsE2KOEucuGWFefoW3wwTAubv8E1Ra7GGg57G
	 DQu+O/5l1FP8CC6wj5BlsV09dMOk2aYF6dOZKm6+hPnhJDyzEds9cMCUCvb4pwIlEC8m+
	 HkdQx7wFM9bZBI8sUBf7K/xQX/vgWR8D0vutzMFBZlxSv6CWLcj7P79+KD/fa1vW3Y1y2
	 BPpi4/tAkENGWwzg0aKJLm2b2UVmySYH7IDED9xlOC8EfqjAxzcsGG4NmlDanWUx5px0A
	 I+O9mvkHMi5CvVmYUUc3+BhSK7/0MV5hrpyz2pibtxORd+jiPoKva5dyzttH+76GVuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
	b=VRxef3KuQLZnr8djolt5RVnJTBW2BoaYoIs3hmwMxy1JB+nS7YI/qi2tVoYIAx9cM6vU
	 c7sXmcUBqw0Oaepwqre01Toip0kUgJoDTHsvFcUCpzEsIZvnZ9p4A/zFa3v8yiozd5eue
	 DrIb6r804UgDl/ZdbC6XYviEqHjxfJcYeyzkr7/HdKo0KRHX5XN6z6wRFvMwgjSE4+lkG
	 MU7tE3cVg52nmVFyewnxpTGfFVUrENhRg0eNNmH7osmghLRYxjmEzwSdejyUd5SdhFlIG
	 /32zvuLVqWzNfImvjuEI4z66So3fn2N1b9qSxDPZ46PdA2cbAHSF26cq2Vba03baSVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvXvDmqd;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB0D606A68B
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB0D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvXvDmqd
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0464dd6b6so12991765ad.1
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:21:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607265; x=1798212065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=MvXvDmqd1XecgGLU7aN4Ge8/9fcY2Rr9m8g+DUkClUuDDECbLVLtvp9dstUDVjM+ep
         5qryBwQzpGazBnQnN9fR1dMs8dVWjIHoSG3EN9vmaIqesXDP2Olq4PJ5bycK2ou69EzD
         mdSMPNdKS03hL5EColXmH+jW/j4sdMNzDXo21WbWonkp3Cu+bOrMzBJKSbkM4mjM1ck7
         EKup7UauLteKwwbHTL+D8g1ijFkCNcGLBTuCaAMyJdTw5afqDluohSf0XSDRLDa3tdj9
         9xwoYTG7A6OFe6Z5fEpVn3UzKyTLywInua+kFng8e+mSzhQbAu/xvzGOc+sPEr39Xs48
         pbBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607265; x=1798212065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFQUDe40SvbAwDFONOFvurzgx66b9r2CS8c5AHPQz2o=;
        b=KGDmfWhjlZ6WdPUZbbH8eGfd5BnfWZ1/MLEXb6Lzve2K5bnMpzuHKe+hU4LlFv4xKl
         os3Qo0xysD0qyVsfFnsYeUH+wUswqSNeYNk7GJpNdWFb3Tl/DlOjfL9ymN5mXy1KftUb
         1Cezgi0E06loFg+PqaMB/0ik3WF6M6RrfFMXHxcDh6+wZEhZVKl3m7Zv44UceHBj11Md
         M+EYE9PF1Uq+aBNVMgseg3Jb3ggWOLbxcUAgGORtLzlyFoTZTET+ltaAvQvpnZFCJcC/
         17S0wd/4qEK1XAuCFxS6aVguP90SK6biT0Ookxlt10PlYvHSQYxnsUOQbAvpGn6QNcTO
         ismQ==
X-Forwarded-Encrypted: i=1; AL+hErGM3FBcfbhFWPJQFNp4n7ZdnJQvC2cuLDT0nDBSFGAdvvbSwjbkVgEl1NQh29SxJRkn8pE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEjcGEweKccJ0QhooI6EIF9LypR2BGMh/aiQ8hpd3JpLUihIg94
	kOY+6sHMBC8Fz3EcnsRLhwp29fsq/KgIeNksW4EEM4lI3lqjtz792sGD
X-Gm-Gg: AZFdTZeqjBQkqr25pr98l2fBjLloM5qMWbE/+FQy2eE9OVmjd/e5/HcfThgMWDhu/RM
	dPcj7n4vvxy+PvvqAaAgiGn28IH4KQWFS3IxNy3vVHKSMBblQbOb7X92xDqztdXoxFKJnt0lBnA
	ECIPadihC2lx4joS+y+5EzsKLx430rp1xzQm7b4RBtP3nWkXwdOIlAxhlTIIoKAM5MogJDuiqtz
	8/PVoTxVJi+O+VcOVylwA4cft+VkP40jLm57gmyrRdBYCDrny4Rha1oy53DcC6GTy/7z1Ferh62
	6RPUCPOX1WO4VXOr5pXDQ0tf2lFpnBSkSWqoPR7WY8yvh9I6rXJW8yDjmx3Vq2RGfmyCFxpjH3k
	1B3je/N04x2Lkt7mB25hER8O1XiJGiBcH2sSh3+TqeZX71jwm61FwOxaegBxGYDt6onQZUhXNVc
	G0TrzQtjHfyl5PCopEAw9BmDOxAb75f+6g0XK8ibZzqn5eqrxZU2q/K30K/Fj6sP46WPp9IhSBn
	zZyKzBPFqdqGKYgdCG0is+TzxW8NrKrB1wPKYLR0TKETQv1iFPCWhW76Jtf8sXAYiIj/sn60h/5
	M0Vhms77mJlIf+aAfkUHCsyPRiarnkDlOu3exHvY4gB7YR09GAIwkZwvKWrB3rMbMYLPtJl3OSv
	ufDOVCoQ4uOSM8NAK7C9Tv3IlwQTIOBhn1ZNQjaoM6qp8y4aHU60dq1EcGX7evxUXhMhfRvKex+
	s=
X-Received: by 2002:a17:902:e551:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f5492c0588mr50521415ad.55.1797607265342;
        Fri, 18 Dec 2026 07:21:05 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:04 -0800 (PST)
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
Subject: [PATCH v4 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Fri, 18 Dec 2026 23:20:19 +0800
Message-ID: <20261218152022.13561-6-jerrysteve1101@gmail.com>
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

The SC8886 OTG voltage DAC is 12 bits at 8 mV per LSB in bits [13:2],
with a DC offset selected by the OTG_RANGE_LOW bit (ChargeOption3[2]):
3.00-19.52 V at a 0 V offset with the bit set, or 4.28-20.80 V at a
1.28 V offset with it cleared. The SC8886S uses the same DAC with wider
ranges: 3.00-22.72 V and 4.28-24.00 V. The BQ25703A supports a single
4480-20800 mV range instead.

Add a two-range voltage getter and a selector-based setter, plus a
matching regulator description for each part. The hardware ignores
out-of-range DAC commands, including the 0x00 reset value, so the getter
returns -ENOTRECOVERABLE for such codes to let the core program the DT
constraints at probe.

The setter keeps the current range while the requested voltage fits in
it, and orders the range and DAC writes so the intermediate output is
1.28 V below the old output when moving to the low range, or 1.28 V
below the new target when moving to the high range, avoiding overshoot.
The two registers are written separately, so a range change while OTG is
enabled would otherwise step the output by the 1.28 V offset. Restore
the first write if the second one fails.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 214 +++++++++++++++++++++++++-
 1 file changed, 213 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 577b277efd7f..a1876a355aa6 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -18,6 +18,8 @@ struct bq257xx_reg_data {
 	struct regulator_dev *bq257xx_reg;
 	struct gpio_desc *otg_en_gpio;
 	struct regulator_desc desc;
+	/* Highest voltage the OTG low range can produce */
+	unsigned int otg_low_max_uv;
 };
 
 static int bq25703_vbus_get_cur_limit(struct regulator_dev *rdev)
@@ -73,6 +75,153 @@ static int bq25703_vbus_disable(struct regulator_dev *rdev)
 	return regulator_disable_regmap(rdev);
 }
 
+/*
+ * The SC8886/SC8886S OTG voltage DAC has an extra range-select bit:
+ * depending on it, the programmed value either maps directly to the output
+ * voltage or is offset by a fixed DC voltage. The setter translates the
+ * regulator selector to the DAC field; the getter returns the actual output
+ * voltage.
+ */
+static int sc8886_vbus_get_voltage(struct regulator_dev *rdev)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int field, option3;
+	int ret;
+
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &field);
+	if (ret)
+		return ret;
+	field = FIELD_GET(SC8886_OTG_VOLT_MASK, field);
+
+	/*
+	 * The hardware ignores out-of-range DAC commands, including the
+	 * 0x00 reset value. Both ranges use the same valid field window
+	 * because the offset shifts the output voltage, not the code range.
+	 */
+	if (field < SC8886_OTG_VOLT_MIN_UV / SC8886_OTG_VOLT_STEP_UV ||
+	    field > pdata->otg_low_max_uv / SC8886_OTG_VOLT_STEP_UV)
+		return -ENOTRECOVERABLE;
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+
+	/*
+	 * The low range stores the voltage directly in DAC steps; the high
+	 * range stores it relative to the fixed offset.
+	 */
+	if (option3 & SC8886_OTG_RANGE_LOW)
+		return field * SC8886_OTG_VOLT_STEP_UV;
+
+	return SC8886_OTG_VOLT_OFFSET_UV +
+	       field * SC8886_OTG_VOLT_STEP_UV;
+}
+
+static int sc8886_vbus_set_voltage_sel(struct regulator_dev *rdev,
+				       unsigned int sel)
+{
+	struct bq257xx_reg_data *pdata = rdev_get_drvdata(rdev);
+	struct regmap *regmap = rdev_get_regmap(rdev);
+	unsigned int vout_mv, option3, old_field, field;
+	bool low_range, new_low_range;
+	int ret;
+
+	vout_mv = SC8886_OTG_VOLT_MIN_UV / 1000 +
+		  sel * (SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	ret = regmap_read(regmap, BQ25703_CHARGE_OPTION_3, &option3);
+	if (ret)
+		return ret;
+	ret = regmap_read(regmap, BQ25703_OTG_VOLT, &old_field);
+	if (ret)
+		return ret;
+	old_field = FIELD_GET(SC8886_OTG_VOLT_MASK, old_field);
+	low_range = !!(option3 & SC8886_OTG_RANGE_LOW);
+
+	/*
+	 * Keep the current range whenever it can produce the requested
+	 * voltage: the ranges overlap between SC8886_OTG_VOLT_MIN_UV +
+	 * SC8886_OTG_VOLT_OFFSET_UV and the low range maximum, and changing
+	 * the range while OTG is enabled makes the output jump by the
+	 * SC8886_OTG_VOLT_OFFSET_UV offset.
+	 */
+	if (vout_mv > pdata->otg_low_max_uv / 1000)
+		new_low_range = false;
+	else if (vout_mv < (SC8886_OTG_VOLT_MIN_UV +
+			    SC8886_OTG_VOLT_OFFSET_UV) / 1000)
+		new_low_range = true;
+	else
+		new_low_range = low_range;
+
+	if (new_low_range)
+		field = vout_mv / (SC8886_OTG_VOLT_STEP_UV / 1000);
+	else
+		field = (vout_mv - SC8886_OTG_VOLT_OFFSET_UV / 1000) /
+			(SC8886_OTG_VOLT_STEP_UV / 1000);
+
+	if (new_low_range == low_range) {
+		if (field == old_field)
+			return 0;
+
+		return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					  SC8886_OTG_VOLT_MASK,
+					  FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						     field));
+	}
+
+	if (!new_low_range) {
+		/*
+		 * Moving to the high range: write the DAC first so the
+		 * intermediate voltage is 1.28 V below the target instead of
+		 * 1.28 V above the old output.
+		 */
+		ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+					 SC8886_OTG_VOLT_MASK,
+					 FIELD_PREP(SC8886_OTG_VOLT_MASK,
+						    field));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+					 SC8886_OTG_RANGE_LOW, 0);
+		if (ret)
+			goto restore_field;
+
+		return 0;
+	}
+
+	/*
+	 * Moving to the low range: change the range bit first so the
+	 * intermediate voltage is 1.28 V below the old output instead of
+	 * 1.28 V above the target.
+	 */
+	ret = regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+				 SC8886_OTG_RANGE_LOW,
+				 SC8886_OTG_RANGE_LOW);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+				 SC8886_OTG_VOLT_MASK,
+				 FIELD_PREP(SC8886_OTG_VOLT_MASK, field));
+	if (ret)
+		goto restore_range;
+
+	return 0;
+
+restore_range:
+	regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
+			   SC8886_OTG_RANGE_LOW, 0);
+	return ret;
+
+restore_field:
+	regmap_update_bits(regmap, BQ25703_OTG_VOLT,
+			   SC8886_OTG_VOLT_MASK,
+			   FIELD_PREP(SC8886_OTG_VOLT_MASK, old_field));
+	return ret;
+}
+
 static const struct regulator_ops bq25703_vbus_ops = {
 	.enable = bq25703_vbus_enable,
 	.disable = bq25703_vbus_disable,
@@ -102,6 +251,53 @@ static const struct regulator_desc bq25703_vbus_desc = {
 	.vsel_mask = BQ25703_OTG_VOLT_MASK,
 };
 
+static const struct regulator_ops sc8886_vbus_ops = {
+	.enable = bq25703_vbus_enable,
+	.disable = bq25703_vbus_disable,
+	.is_enabled = regulator_is_enabled_regmap,
+	.list_voltage = regulator_list_voltage_linear,
+	.get_voltage = sc8886_vbus_get_voltage,
+	.set_voltage_sel = sc8886_vbus_set_voltage_sel,
+	.get_current_limit = bq25703_vbus_get_cur_limit,
+	.set_current_limit = bq25703_vbus_set_cur_limit,
+};
+
+static const struct regulator_desc sc8886_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
+static const struct regulator_desc sc8886s_vbus_desc = {
+	.name = "vbus",
+	.of_match = of_match_ptr("vbus"),
+	.regulators_node = of_match_ptr("regulators"),
+	.type = REGULATOR_VOLTAGE,
+	.owner = THIS_MODULE,
+	.ops = &sc8886_vbus_ops,
+	.min_uV = SC8886_OTG_VOLT_MIN_UV,
+	.uV_step = SC8886_OTG_VOLT_STEP_UV,
+	.n_voltages = SC8886S_OTG_VOLT_NUM_VOLT,
+	.enable_mask = BQ25703_EN_OTG_MASK,
+	.enable_reg = BQ25703_CHARGE_OPTION_3,
+	.enable_val = BQ25703_EN_OTG_MASK,
+	.disable_val = 0,
+	.vsel_reg = BQ25703_OTG_VOLT,
+	.vsel_mask = SC8886_OTG_VOLT_MASK,
+};
+
 /* Get optional GPIO for OTG regulator enable. */
 static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 {
@@ -142,6 +338,7 @@ static void bq257xx_reg_dt_parse_gpio(struct platform_device *pdev)
 static int bq257xx_regulator_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct bq257xx_device *bq = dev_get_drvdata(pdev->dev.parent);
 	struct bq257xx_reg_data *pdata;
 	struct regulator_config cfg = {};
 
@@ -151,7 +348,22 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	if (!pdata)
 		return -ENOMEM;
 
-	pdata->desc = bq25703_vbus_desc;
+	switch (bq->type) {
+	case BQ25703A:
+	case BQ25792:
+		pdata->desc = bq25703_vbus_desc;
+		break;
+	case SC8886:
+		pdata->desc = sc8886_vbus_desc;
+		pdata->otg_low_max_uv = SC8886_OTG_VOLT_LOW_MAX_UV;
+		break;
+	case SC8886S:
+		pdata->desc = sc8886s_vbus_desc;
+		pdata->otg_low_max_uv = SC8886S_OTG_VOLT_LOW_MAX_UV;
+		break;
+	default:
+		return dev_err_probe(dev, -EINVAL, "Unknown chip type\n");
+	}
 
 	platform_set_drvdata(pdev, pdata);
 	bq257xx_reg_dt_parse_gpio(pdev);
