Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839642;
	b=FqEuqP5mUjw58lY5lvnhdpeP7+uRQT3QJwwllYDXgbvftGenBLlV8cOSRQ1DbZUZOlUH
	 sX+kZzEy6yv8FwiVxsBTxO2BvGT5limXCESsuuL9prMNbnJK2GmXnI/gB4Vrqr7/fxVcf
	 tsoxp/qwTjE01VVLHdGgCp6lzmFP3vZsS5A+dvY5TFMGyHmUFvr8fz4ClXt0+GW0/UP/d
	 5YcfPQEFum+zOY1VVROtrsypvqf2bzorXPRC0B+o94kO7c+3De6o3tiRAidZxXjZvS5qw
	 q1N5qLA8u8xhuAJE86bXeQQgdObyaUyJ5IxnN+JpWt1u7mzbXKOd5Sbeuvc43O6yFTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h7jeot5SRgHrlV5ZhwPEmXCjq1lzYQrXOturr4BYp6A=;
	b=FS0/8k/2bDG+mosVI2XxWHY++Jk1+93/oS9CiOXowxIoMp5UOCrDkKPYdR6wLEqX11I9
	 SuDUM1INzxxrFU2ja/9FbYHQQERr/DQr9ww7DQDwkjLAj1kUA6m+2JbLL+2hh7jSZtfMX
	 lsx+tMiPXWIRHwJXX0VArP7MutzHhMwHFaXmkr5QdzA2Eswj+QrHgqz9GFYNtZ/P9s5fX
	 fKWdjGzdQcuwvifqAoOefyfnN40dkpBTCmWqyggoAuFDKI4GhPLW9XemID4MwuuK5fj1W
	 JMkBcrqzU301dKm4irh02cVUP7QYYPTDwX4buugYshy3LWzr6DnDJI7kyUKEkKPM3zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcV6tMn0;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D93606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcV6tMn0
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1440855a12.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839641; x=1797444441; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h7jeot5SRgHrlV5ZhwPEmXCjq1lzYQrXOturr4BYp6A=;
        b=bcV6tMn0hEqHOTFjUM2GKZlT2acPIJKjiWPzAwnvrBzQQYAytuPe4nMa54Br3uJ4N0
         63pT3jdnXPq5whBBGhoC0n2f+TlnackOf8MLqY3Y4cWMfnMXlD+Xc8eDrnLIVWWoSCRZ
         rZ9PG8UTWFvJHSv6r2QWVrO4qXTAPowLJhLoGAPUGp9Cx0Vh/uuFHwcKMLqaBmgzElkR
         i4R8aSzj/MIKygtRh1Tjv02/5OAMgQQcEwd4ec9IrOVc7NzdVnfvrNkfIeBGDc7R7OVj
         dcPm9tTNyORUrcVI/A8y/ki2G6gPrUH0I4Y091Z32xQ6qaNaIg+MZwJZqzq7B7Gr+XZN
         TNGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839641; x=1797444441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h7jeot5SRgHrlV5ZhwPEmXCjq1lzYQrXOturr4BYp6A=;
        b=q9CAENpiLC7ejzWzKoSI5BRxtU5xDngpKnFWM3+ekUiYDRdN+kOyiHbeQocXk0uSGb
         cHOmp5ZmiBBfpSR/HYxz5Bs5XkUWPiJxGo0f41JQ5KWdulybYt0mbw3jjr/71Ej3iQRu
         k3ZZFU1iOiqDEYhk3CSZQ6rUKsMFBOoxQegZbZMTEvJDqNXJGxUQ1wG4yyOXDU+92jmV
         Cx07XJx9LTY+Z9U9fHh0OcwLHjDebLC5z4nhUAa1DiVFiql1CZ4c8K8CVeMRqmcX3oVE
         XMI8M1aRr5AgWK6RcFOvG/fJXahMow0C3pdsZ8i/3DJnI8lYh+GPc/TFYyFLTtWQKmQn
         c6Sg==
X-Forwarded-Encrypted: i=1; AL+hErF10MKOxmO+qPxJT1GZ4/r38+8UZuStwj/X6mtAAkI6k6AoxIkIYelFKhS8N+3oucm10iY=@lists.linux.dev
X-Gm-Message-State: AB4q+uEZNDCfVOjTiRjRdWdZ0LxKnLGWrRAFvtUMZcNP5jKNW7LK9uSG
	eVhnkkE1mRnkYDp9OXPbIVmlfzlUcuy08bj3qf29F0NUCDTpiXAmj0ix
X-Gm-Gg: AZFdTZcYtpuJ5mw6l+Cf5gIgvpBN9ojmAzktWzJwF+XczAqddVBa+p59GXLsyTuQzgX
	tj9q4HEK84fhQS+ZL5TjMjwcZZvrQewlK+7eETaGwmyxnh9NsFAFHdsRMCL4Q/02oKV+nwiF0LG
	oQWpDnNr2RS1sd1U/I1G4Obt1hi1cGhKIhIbDTw2iJHDtN5lAk90r2iM6mqVJoa/IBVzAOkd7cc
	Rk6AxsdNIa5UU1Om5ugMyRpfWcMc6gMdXGYT++d0jNW17e0HQhhNTlXXbTx/zDz+bKfTm5LkXOh
	KAIRc5k9CYIvij2E0pnAp4hqj49CNj1xdgvNogXJYEYXuZm8wY6coKfuD8r5M2qhwuvyy/AJNnK
	WNsSmRWWAjlLSyZrls+r45cmOTIZfuqVYTd8JAEoQqCrTxNRa2xsowZgXpgOFmj1N2yPR/oLgfN
	ANbIEC/FerwSdTg8G651qI+VUesi/mYSRNyHqw4HlwDBvziBcZkne4+xAx12O6ba1cMe90PXkR0
	hbAjxywoI3ZMiLLLNRpjtRY668c2U1N0doDJxmPlEq7rAU3SjDft/ZTBFMqhKhogQEi8VoyKh2S
	JAFX2Dq6tKB6REBrK22Ph/7ZnqGWqMhtTD3P5kIfRZHyGekRegMpzJwuEWxLWQAisbFiR44x+dg
	TKKQmgjO9QQ==
X-Received: by 2002:a05:6402:1ecb:b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6be65f8a938mr2046565a12.16.1796839640518;
        Wed, 09 Dec 2026 10:07:20 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:18 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 5/6] mfd: max8907: Add ADC client support
Date: Wed,  9 Dec 2026 20:06:44 +0200
Message-ID: <20261209180645.22996-6-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

The Maxim MAX8907 has an 8-channel ADC at a fixed location. Add client
support for it along with its regmap and interrupts.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c       | 74 +++++++++++++++++++++++++++++++++++++
 include/linux/mfd/max8907.h | 53 ++++++++++++++++++++++++++
 2 files changed, 127 insertions(+)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 12f60b968cc63..5ad59fe705200 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -113,6 +113,48 @@ static const struct regmap_config max8907_regmap_rtc_config = {
 	.cache_type = REGCACHE_MAPLE,
 };
 
+static bool max8907_adc_is_volatile_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case MAX8907_REG_TSC_STA_INT:
+	case MAX8907_REG_AUX1_MSB ... MAX8907_REG_TDIE_LSB:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool max8907_adc_is_precious_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case MAX8907_REG_TSC_STA_INT:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static bool max8907_adc_is_writeable_reg(struct device *dev, unsigned int reg)
+{
+	switch (reg) {
+	case MAX8907_REG_TSC_STA_INT:
+	case MAX8907_REG_AUX1_MSB ... MAX8907_REG_TDIE_LSB:
+		return false;
+	default:
+		return true;
+	}
+}
+
+static const struct regmap_config max8907_regmap_adc_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.volatile_reg = max8907_adc_is_volatile_reg,
+	.precious_reg = max8907_adc_is_precious_reg,
+	.writeable_reg = max8907_adc_is_writeable_reg,
+	.max_register = MAX8907_REG_TDIE_MEASURE,
+	.cache_type = REGCACHE_MAPLE,
+};
+
 static const struct regmap_irq max8907_chg_irqs[] = {
 	{ .reg_offset = 0, .mask = 1 << 0, },
 	{ .reg_offset = 0, .mask = 1 << 1, },
@@ -175,6 +217,20 @@ static const struct regmap_irq_chip max8907_rtc_irq_chip = {
 	.num_irqs = ARRAY_SIZE(max8907_rtc_irqs),
 };
 
+static const struct regmap_irq max8907_adc_irqs[] = {
+	{ .reg_offset = 0, .mask = BIT(0), },
+	{ .reg_offset = 0, .mask = BIT(1), },
+};
+
+static const struct regmap_irq_chip max8907_adc_irq_chip = {
+	.name = "max8907 adc",
+	.status_base = MAX8907_REG_TSC_STA_INT,
+	.mask_base = MAX8907_REG_TSC_INT_MASK,
+	.num_regs = 1,
+	.irqs = max8907_adc_irqs,
+	.num_irqs = ARRAY_SIZE(max8907_adc_irqs),
+};
+
 static int max8907_power_off(struct sys_off_data *data)
 {
 	struct max8907 *max8907 = data->cb_data;
@@ -227,6 +283,18 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 		return dev_err_probe(dev, PTR_ERR(max8907->regmap_rtc),
 				     "RTC regmap init failed\n");
 
+	max8907->i2c_adc = devm_i2c_new_dummy_device(dev, i2c->adapter, MAX8907_ADC_I2C_ADDR);
+	if (IS_ERR(max8907->i2c_adc))
+		return PTR_ERR(max8907->i2c_adc);
+
+	i2c_set_clientdata(max8907->i2c_adc, max8907);
+
+	max8907->regmap_adc = devm_regmap_init_i2c(max8907->i2c_adc,
+						   &max8907_regmap_adc_config);
+	if (IS_ERR(max8907->regmap_adc))
+		return dev_err_probe(dev, PTR_ERR(max8907->regmap_adc),
+				     "ADC regmap init failed\n");
+
 	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_gen, max8907->i2c_gen->irq,
 				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_chg_irq_chip,
 				       &max8907->irqc_chg);
@@ -245,6 +313,12 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add rtc irq chip\n");
 
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_adc, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_adc_irq_chip,
+				       &max8907->irqc_adc);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add adc irq chip\n");
+
 	ret = devm_mfd_add_devices(dev, -1, max8907_cells, ARRAY_SIZE(max8907_cells),
 				   NULL, 0, NULL);
 	if (ret)
diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
index 9865ae52877fd..ac4532d172331 100644
--- a/include/linux/mfd/max8907.h
+++ b/include/linux/mfd/max8907.h
@@ -153,6 +153,51 @@
 #define MAX8907_REG_MPL_CNTL		0x1E
 
 /* ADC and Touch Screen Controller register map */
+#define MAX8907_REG_TSC_STA_INT		0x00
+#define MAX8907_REG_TSC_INT_MASK	0x01
+#define MAX8907_REG_TSC_CNFG1		0x02
+#define MAX8907_REG_TSC_CNFG2		0x03
+#define MAX8907_REG_TSC_CNFG3		0x04
+#define MAX8907_REG_ADC_RES_CNFG1	0x06
+#define MAX8907_REG_ADC_AVG_CNFG1	0x07
+#define MAX8907_REG_ADC_ACQ_CNFG1	0x08
+#define MAX8907_REG_ADC_ACQ_CNFG2	0x09
+#define MAX8907_REG_ADC_SCHED		0x10
+#define MAX8907_REG_X_MSB		0x50
+#define MAX8907_REG_X_LSB		0x51
+#define MAX8907_REG_Y_MSB		0x52
+#define MAX8907_REG_Y_LSB		0x53
+#define MAX8907_REG_Z1_MSB		0x54
+#define MAX8907_REG_Z1_LSB		0x55
+#define MAX8907_REG_Z2_MSB		0x56
+#define MAX8907_REG_Z2_LSB		0x57
+#define MAX8907_REG_AUX1_MSB		0x60
+#define MAX8907_REG_AUX1_LSB		0x61
+#define MAX8907_REG_AUX2_MSB		0x62
+#define MAX8907_REG_AUX2_LSB		0x63
+#define MAX8907_REG_VCHG_MSB		0x64
+#define MAX8907_REG_VCHG_LSB		0x65
+#define MAX8907_REG_VBBATT_MSB		0x66
+#define MAX8907_REG_VBBATT_LSB		0x67
+#define MAX8907_REG_VMBATT_MSB		0x68
+#define MAX8907_REG_VMBATT_LSB		0x69
+#define MAX8907_REG_ISNS_MSB		0x6A
+#define MAX8907_REG_ISNS_LSB		0x6B
+#define MAX8907_REG_THM_MSB		0x6C
+#define MAX8907_REG_THM_LSB		0x6D
+#define MAX8907_REG_TDIE_MSB		0x6E
+#define MAX8907_REG_TDIE_LSB		0x6F
+
+#define MAX8907_REG_AUX1_MEASURE	0xC0
+#define MAX8907_REG_AUX2_MEASURE	0xC8
+#define MAX8907_REG_VCHG_MEASURE	0xD0
+#define MAX8907_REG_VBBATT_MEASURE	0xD8
+#define MAX8907_REG_VMBATT_MEASURE	0xE0
+#define MAX8907_REG_ISNS_MEASURE	0xE8
+#define MAX8907_REG_THM_MEASURE		0xF0
+#define MAX8907_REG_TDIE_MEASURE	0xF8
+
+/* Regulator stride */
 #define MAX8907_CTL			0
 #define MAX8907_SEQCNT			1
 #define MAX8907_VOUT			2
@@ -166,6 +211,8 @@
 #define MAX8907_MASK_OUT5V_EN		0x01
 #define MAX8907_MASK_SOFT_RESET		0x20
 #define MAX8907_MASK_POWER_OFF		0x40
+#define MAX8907_MASK_INT_REF_EN		0x01
+#define MAX8907_MASK_NREF_OK		0x10
 
 /* Regulator IDs */
 #define MAX8907_MBATT	0
@@ -226,6 +273,9 @@ enum {
 
 	MAX8907_IRQ_RTC_ALARM1 = 0,
 	MAX8907_IRQ_RTC_ALARM0,
+
+	MAX8907_IRQ_TSC_STICK = 0,
+	MAX8907_IRQ_TSC_NSTICK,
 };
 
 struct regmap_irq_chips_data;
@@ -235,11 +285,14 @@ struct max8907 {
 	struct mutex			irq_lock;
 	struct i2c_client		*i2c_gen;
 	struct i2c_client		*i2c_rtc;
+	struct i2c_client		*i2c_adc;
 	struct regmap			*regmap_gen;
 	struct regmap			*regmap_rtc;
+	struct regmap			*regmap_adc;
 	struct regmap_irq_chip_data	*irqc_chg;
 	struct regmap_irq_chip_data	*irqc_on_off;
 	struct regmap_irq_chip_data	*irqc_rtc;
+	struct regmap_irq_chip_data	*irqc_adc;
 };
 
 #endif
-- 
2.53.0

