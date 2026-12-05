Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485065;
	b=Q88r/QIq7nHM3W2/i3LG8Wo3zwfClBYbABtakCjWjXtqaahc1ilZ2tVBVqa/iMvtP/pD
	 YJSqeOUdBODmqsTqi7vnw/F892+P/25vFkDwQxVU+c8z0sk79TFKpotkkO4Gy6uhyJZ7X
	 EcC3TjYIdZ8oSTq/LqDezbJQtohnatlvjBW4+F6FCER4oaz7QmXSc/BlS/ZW2PIsFxLUr
	 FFu8EBaR2I+aw8/nbtM7Kll6J9WYvKpcFnSCI0E9AYrivLGhPXfzxXEHWD8ppZThC6oM5
	 X17Sc9UIQoJPdyEyVMc0HPdz7Php1Qb4ZY41R+tdu/0auW/VeUEnBHcMRwMWdEfCDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=40qPeBOY1v1H2/JawNipbsi9SKIJAtMCDU2qjV/6Uno=;
	b=G9J9DYB1wd1AaSCqOIXwvN5nv8+Evlsdiqff68uYUEdTaiSsfXfoEazwzNkpDhftjuuH
	 Azp6tVdjs34bBqi0WkFuOBOcWa30QJQ25xBEomfkgASlyJ6iHmKQe09Ssu8V79LXUEBEw
	 G1tMozHGoG4imcjN+5mtjdmc+78OHnCG+dv+YU2RRNk+3wvPDGh3IwDO+zhf2j6vRna1S
	 76Dxou/o2LCBbG1wNBU1uKuhVYcpRoZ2RZ5I//4nYw6thVYMwlkzJS2dibmde1MBobVw3
	 FP62QSoNRftcQr/AZIDaichfxMv0j+ujHEthlhBulN2p0NDWqYeRHSg+izdJq5He7RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=xVtTayzU;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4377606A681
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 15:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4377606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=xVtTayzU
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1111371f8f.2
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 07:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485063; x=1797089863; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40qPeBOY1v1H2/JawNipbsi9SKIJAtMCDU2qjV/6Uno=;
        b=xVtTayzUxGQS2d9gi9151qLKb8pX2rzJwlDniCUKnxoxP7i58lOwFHupgM5LCggABR
         uiNzNOeLYGb/Z1o4esdiNyW0+AKTUcnZgkLk4emysUF9Yi+Hv+5ygyYzEoVLoaK4E4lc
         ati2M/GqdvEIKCg0Adx7/MwtdC/g/aw7/FMCAhX91Nlp7TO+uieD6CIpcKNZuRm5bM0a
         LQZqS5cnxnQ4RxZBhr3dH+OBkFmPVyjJJwtYgaUsUfGs2kpnVBIHGmhsBT+Toieo4gr8
         9ZYcH7BJrf3IhMtedM8ctejNsJpKNGIAlueHIb6Nicl+6UDEqXlPzwLneFbmmIghoDXc
         Q3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485063; x=1797089863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40qPeBOY1v1H2/JawNipbsi9SKIJAtMCDU2qjV/6Uno=;
        b=DAtUjOyMGT7AMTRla7dVty6XDUtPUJ0eIpcDw3vjThfhjZtkHq0b8C0QD3hWhpl/8x
         6xpRfu0UExd6dhPaw941i/owBgNKD33ixDTXDr48A2yOw905RUW805JMfuo3ARqZvZCl
         PsQOqL5VLQ3dQ0FQpOXWezW+HvDqVhdBP59Y3wa7uOptTAFYXXTlzoTXkURwKdjG2hhe
         sAZd8Y0AjP08ceLkl3Ten/5MQgICQgfvGaeYVvoKqSfJyiN/d48RlypRBe2PFYdq8Ldg
         svP3bBRBGhDfqYVvmZ+s8AtDy09PgA/KQRsvNhFJLRfCMCLilkB/eolSGkrFH0OCaT3b
         CqnQ==
X-Forwarded-Encrypted: i=1; AL+hErGjWFrvQKaAra7Sl+JzgVVmvOCKBtUAMHso6nryOLTDSlnvZGVITIBFj6rgjsgrvmjGEZU=@lists.linux.dev
X-Gm-Message-State: AB4q+uEaW9jGsn1/wXh3XGShzggeC6oFWoKgxgiSvZrp+71B6jQZhsGp
	Pnu84iEdV+oS24n3+QUCazLEthcWTbvCWJoCuP1Br5QL1+NboMEc7UsxG6O8pPJ/RuQ=
X-Gm-Gg: AZFdTZd4mTAjoN44zqKedsWl5QGrngkFONGVAlZUyOXFpbmyB4JlDTmMvwirf1OSqgY
	z5O9Pj2rZishsAMFFHjEDUo9w+qrZF2cv5hPISJdqN+lPccKAYFWmlqFysTq6Mfp3dhPGYHNxr4
	vwaGS8GNADjOvmDw6NHFzjb9hZxVwbMsqnoHmRd6TNikPnVZoCoT5gP0lKb2u3zCtX22sRvmR+g
	PZucFBOLJwS1rdJ8pb9H8FyWTRaIA2mwmzutOZPhDH6nkKPHm1AkzAu1xo9p8eTfl4h+Zs9lnkJ
	lvsA6r2FmxcnwFmzCLSdQLeCKyNfovBVPQT15Y9PViXVUrAUwoahLe5j5o8NsMykV3uVHJr2D/o
	7Ryf9sPNPhj6O0XKs6VXRJJJC6G4BTwfr6Qt31/hIoNbRHsGffrZyrl7PAeze6q6+OF37n0/Nn7
	dRil4lBBcG4Z+umz+aqnZ8rqytz5aGVsoBjag6uY+6571mpSA7Clu0c1d9vD3jQk9Z0U/q1EVHd
	WmIMzBJVK2h3d6ca2p5ChhaIfFxpE1MDFUDVb58WvksWXXq32ETaOcBfnqL9n7TKs29yPBmItsD
	bTtoNlHpSkrkIiOs5Q6AmWCbKZ0aTqIpOyQNLJdF5iCxuJUiGh2I/GfeiDvKyFZFoVS6uAGTRa+
	+R46KA/Lc
X-Received: by 2002:a05:6000:4616:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4d1e9b1fb25mr10119587f8f.31.1796485063115;
        Sat, 05 Dec 2026 07:37:43 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:42 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/7] mfd: axp20x: Add support for the AXP2101
Date: Sat,  5 Dec 2026 16:36:19 +0100
Message-ID: <20261205153625.21329-3-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101 is an X-Powers PMIC with five DC-DC converters, several
LDOs, a linear charger and a fuel gauge, used on the HiBy R1 among
others. Add it to the axp20x core with its register map and interrupts,
and cells for the regulators, the USB power supply and the battery
charger. It powers off through bit 0 of COMM_CFG (0x10), not
AXP20X_OFF_CTRL.

This is the linear charge AXP2101 (datasheet V1.0), whose SW pin drives
DCDC5. The switch charge variant uses that pin for its charger's buck
and has no DCDC5, and its charge current goes to 1.5 A instead of 1 A;
it is not handled here.

The register map follows the datasheet. Besides the status, interrupt,
ADC and gauge data registers, COMM_CFG, GAUGE_RESET, WDT_CTRL and
SLEEP_WAKEUP are volatile, since they hold bits the PMIC clears itself.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
---
 drivers/mfd/axp20x-i2c.c   |   2 +
 drivers/mfd/axp20x.c       | 117 ++++++++++++++++++++++++++++++++++++-
 include/linux/mfd/axp20x.h | 114 ++++++++++++++++++++++++++++++++++++
 3 files changed, 231 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/axp20x-i2c.c b/drivers/mfd/axp20x-i2c.c
index f98c504d7..adaae6961 100644
--- a/drivers/mfd/axp20x-i2c.c
+++ b/drivers/mfd/axp20x-i2c.c
@@ -69,6 +69,7 @@ static const struct of_device_id axp20x_i2c_of_match[] = {
 	{ .compatible = "x-powers,axp717", .data = (void *)AXP717_ID },
 	{ .compatible = "x-powers,axp803", .data = (void *)AXP803_ID },
 	{ .compatible = "x-powers,axp806", .data = (void *)AXP806_ID },
+	{ .compatible = "x-powers,axp2101", .data = (void *)AXP2101_ID },
 	{ .compatible = "x-powers,axp15060", .data = (void *)AXP15060_ID },
 	{ }
 };
@@ -86,6 +87,7 @@ static const struct i2c_device_id axp20x_i2c_id[] = {
 	{ .name = "axp717" },
 	{ .name = "axp803" },
 	{ .name = "axp806" },
+	{ .name = "axp2101" },
 	{ .name = "axp15060" },
 	{ }
 };
diff --git a/drivers/mfd/axp20x.c b/drivers/mfd/axp20x.c
index 4d770e718..96828e1e9 100644
--- a/drivers/mfd/axp20x.c
+++ b/drivers/mfd/axp20x.c
@@ -48,6 +48,7 @@ static const char * const axp20x_model_names[] = {
 	[AXP806_ID] = "AXP806",
 	[AXP809_ID] = "AXP809",
 	[AXP813_ID] = "AXP813",
+	[AXP2101_ID] = "AXP2101",
 	[AXP15060_ID] = "AXP15060",
 };
 
@@ -266,6 +267,44 @@ static const struct regmap_access_table axp806_volatile_table = {
 	.n_yes_ranges	= ARRAY_SIZE(axp806_volatile_ranges),
 };
 
+static const struct regmap_range axp2101_writeable_ranges[] = {
+	regmap_reg_range(AXP2101_COMM_CFG, AXP2101_COMM_CFG),
+	regmap_reg_range(AXP2101_BATFET_CTRL, AXP2101_LOW_BATT_WARN),
+	regmap_reg_range(AXP2101_PWROFF_EN, AXP2101_FAST_PWRON_CTRL),
+	regmap_reg_range(AXP2101_ADC_CH_EN, AXP2101_ADC_CH_EN),
+	regmap_reg_range(AXP2101_IRQ0_EN, AXP2101_IRQ2_EN),
+	regmap_reg_range(AXP2101_IRQ0_STATE, AXP2101_IRQ2_STATE),
+	regmap_reg_range(AXP2101_TS_PIN_CFG, AXP2101_TS_PIN_CFG),
+	regmap_reg_range(AXP2101_TS_HYSL2H, AXP2101_JEITA_CFG3),
+	regmap_reg_range(AXP2101_IPRECHG_SET, AXP2101_THERM_REG),
+	regmap_reg_range(AXP2101_CHG_TIMEOUT, AXP2101_BTN_CHG_CFG),
+	regmap_reg_range(AXP2101_DCDC_OUTPUT_CONTROL, AXP2101_DCDC5_CONTROL),
+	regmap_reg_range(AXP2101_LDO0_OUTPUT_CONTROL, AXP2101_DLDO2_CONTROL),
+	regmap_reg_range(AXP2101_GAUGE_CFG, AXP2101_GAUGE_CFG),
+};
+
+static const struct regmap_range axp2101_volatile_ranges[] = {
+	regmap_reg_range(AXP2101_PMU_STATUS_1, AXP2101_PMU_STATUS_2),
+	regmap_reg_range(AXP2101_COMM_CFG, AXP2101_COMM_CFG),
+	regmap_reg_range(AXP2101_GAUGE_RESET, AXP2101_GAUGE_RESET),
+	regmap_reg_range(AXP2101_WDT_CTRL, AXP2101_WDT_CTRL),
+	regmap_reg_range(AXP2101_PWRON_STATUS, AXP2101_PWROFF_STATUS),
+	regmap_reg_range(AXP2101_SLEEP_WAKEUP, AXP2101_SLEEP_WAKEUP),
+	regmap_reg_range(AXP2101_BATT_V_H, AXP2101_DIE_TEMP_L),
+	regmap_reg_range(AXP2101_IRQ0_STATE, AXP2101_IRQ2_STATE),
+	regmap_reg_range(AXP2101_BATT_PERCENT_DATA, AXP2101_BATT_PERCENT_DATA),
+};
+
+static const struct regmap_access_table axp2101_writeable_table = {
+	.yes_ranges = axp2101_writeable_ranges,
+	.n_yes_ranges = ARRAY_SIZE(axp2101_writeable_ranges),
+};
+
+static const struct regmap_access_table axp2101_volatile_table = {
+	.yes_ranges = axp2101_volatile_ranges,
+	.n_yes_ranges = ARRAY_SIZE(axp2101_volatile_ranges),
+};
+
 static const struct regmap_range axp15060_writeable_ranges[] = {
 	regmap_reg_range(AXP15060_PWR_OUT_CTRL1, AXP15060_DCDC_MODE_CTRL2),
 	regmap_reg_range(AXP15060_OUTPUT_MONITOR_DISCHARGE, AXP15060_CPUSLDO_V_CTRL),
@@ -474,6 +513,15 @@ static const struct regmap_config axp806_regmap_config = {
 	.cache_type	= REGCACHE_MAPLE,
 };
 
+static const struct regmap_config axp2101_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.wr_table = &axp2101_writeable_table,
+	.volatile_table = &axp2101_volatile_table,
+	.max_register = AXP2101_BATT_PERCENT_DATA,
+	.cache_type = REGCACHE_MAPLE,
+};
+
 static const struct regmap_config axp15060_regmap_config = {
 	.reg_bits	= 8,
 	.val_bits	= 8,
@@ -784,6 +832,33 @@ static const struct regmap_irq axp809_regmap_irqs[] = {
 	INIT_REGMAP_IRQ(AXP809, GPIO0_INPUT,		4, 0),
 };
 
+static const struct regmap_irq axp2101_regmap_irqs[] = {
+	INIT_REGMAP_IRQ(AXP2101, BATT_UNDER_TEMP_WORK,	0, 0),
+	INIT_REGMAP_IRQ(AXP2101, BATT_OVER_TEMP_WORK,	0, 1),
+	INIT_REGMAP_IRQ(AXP2101, BATT_UNDER_TEMP_CHG,	0, 2),
+	INIT_REGMAP_IRQ(AXP2101, BATT_OVER_TEMP_CHG,	0, 3),
+	INIT_REGMAP_IRQ(AXP2101, GAUGE_NEW_SOC,		0, 4),
+	INIT_REGMAP_IRQ(AXP2101, GAUGE_WDOG,		0, 5),
+	INIT_REGMAP_IRQ(AXP2101, SOC_DROP_LVL1,		0, 6),
+	INIT_REGMAP_IRQ(AXP2101, SOC_DROP_LVL2,		0, 7),
+	INIT_REGMAP_IRQ(AXP2101, PEK_RIS_EDGE,		1, 0),
+	INIT_REGMAP_IRQ(AXP2101, PEK_FAL_EDGE,		1, 1),
+	INIT_REGMAP_IRQ(AXP2101, PEK_LONG,		1, 2),
+	INIT_REGMAP_IRQ(AXP2101, PEK_SHORT,		1, 3),
+	INIT_REGMAP_IRQ(AXP2101, BATT_REMOVAL,		1, 4),
+	INIT_REGMAP_IRQ(AXP2101, BATT_PLUGIN,		1, 5),
+	INIT_REGMAP_IRQ(AXP2101, VBUS_REMOVAL,		1, 6),
+	INIT_REGMAP_IRQ(AXP2101, VBUS_PLUGIN,		1, 7),
+	INIT_REGMAP_IRQ(AXP2101, BATT_OVER_V,		2, 0),
+	INIT_REGMAP_IRQ(AXP2101, CHARG_TIMER,		2, 1),
+	INIT_REGMAP_IRQ(AXP2101, DIE_TEMP_HIGH,		2, 2),
+	INIT_REGMAP_IRQ(AXP2101, CHARG,			2, 3),
+	INIT_REGMAP_IRQ(AXP2101, CHARG_DONE,		2, 4),
+	INIT_REGMAP_IRQ(AXP2101, BATT_OVER_CURR,	2, 5),
+	INIT_REGMAP_IRQ(AXP2101, LDO_OVER_CURR,		2, 6),
+	INIT_REGMAP_IRQ(AXP2101, WDOG_EXPIRE,		2, 7),
+};
+
 static const struct regmap_irq axp15060_regmap_irqs[] = {
 	INIT_REGMAP_IRQ(AXP15060, DIE_TEMP_HIGH_LV1,	0, 0),
 	INIT_REGMAP_IRQ(AXP15060, DIE_TEMP_HIGH_LV2,	0, 1),
@@ -928,6 +1003,17 @@ static const struct regmap_irq_chip axp809_regmap_irq_chip = {
 	.num_regs		= 5,
 };
 
+static const struct regmap_irq_chip axp2101_regmap_irq_chip = {
+	.name			= "axp2101_irq_chip",
+	.status_base		= AXP2101_IRQ0_STATE,
+	.ack_base		= AXP2101_IRQ0_STATE,
+	.unmask_base		= AXP2101_IRQ0_EN,
+	.init_ack_masked	= true,
+	.irqs			= axp2101_regmap_irqs,
+	.num_irqs		= ARRAY_SIZE(axp2101_regmap_irqs),
+	.num_regs		= 3,
+};
+
 static const struct regmap_irq_chip axp15060_regmap_irq_chip = {
 	.name			= "axp15060",
 	.status_base		= AXP15060_IRQ1_STATE,
@@ -1222,6 +1308,21 @@ static const struct mfd_cell axp813_cells[] = {
 	},
 };
 
+static const struct resource axp2101_usb_power_supply_resources[] = {
+	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_PLUGIN, "VBUS_PLUGIN"),
+	DEFINE_RES_IRQ_NAMED(AXP2101_IRQ_VBUS_REMOVAL, "VBUS_REMOVAL"),
+};
+
+/* No driver handles its fuel gauge yet. */
+static const struct mfd_cell axp2101_cells[] = {
+	MFD_CELL_NAME("axp20x-regulator"),
+	MFD_CELL_OF("axp20x-usb-power-supply",
+		    axp2101_usb_power_supply_resources, NULL, 0, 0,
+		    "x-powers,axp2101-usb-power-supply"),
+	MFD_CELL_OF("axp20x-battery-power-supply",
+		    NULL, NULL, 0, 0, "x-powers,axp2101-battery-power-supply"),
+};
+
 static const struct mfd_cell axp15060_cells[] = {
 	{
 		.name		= "axp221-pek",
@@ -1241,19 +1342,25 @@ static const struct mfd_cell axp_regulator_only_cells[] = {
 static int axp20x_power_off(struct sys_off_data *data)
 {
 	struct axp20x_dev *axp20x = data->cb_data;
-	unsigned int shutdown_reg;
+	unsigned int shutdown_reg, shutdown_bit;
 
 	switch (axp20x->variant) {
 	case AXP323_ID:
 	case AXP313A_ID:
 		shutdown_reg = AXP313A_SHUTDOWN_CTRL;
+		shutdown_bit = AXP20X_OFF;
+		break;
+	case AXP2101_ID:
+		shutdown_reg = AXP2101_COMM_CFG;
+		shutdown_bit = AXP2101_SOFT_PWROFF;
 		break;
 	default:
 		shutdown_reg = AXP20X_OFF_CTRL;
+		shutdown_bit = AXP20X_OFF;
 		break;
 	}
 
-	regmap_set_bits(axp20x->regmap, shutdown_reg, AXP20X_OFF);
+	regmap_set_bits(axp20x->regmap, shutdown_reg, shutdown_bit);
 
 	/* Give capacitors etc. time to drain to avoid kernel panic msg. */
 	mdelay(500);
@@ -1368,6 +1475,12 @@ int axp20x_match_device(struct axp20x_dev *axp20x)
 		 */
 		axp20x->regmap_irq_chip = &axp803_regmap_irq_chip;
 		break;
+	case AXP2101_ID:
+		axp20x->nr_cells = ARRAY_SIZE(axp2101_cells);
+		axp20x->cells = axp2101_cells;
+		axp20x->regmap_cfg = &axp2101_regmap_config;
+		axp20x->regmap_irq_chip = &axp2101_regmap_irq_chip;
+		break;
 	case AXP15060_ID:
 		axp20x->nr_cells = ARRAY_SIZE(axp15060_cells);
 		axp20x->cells = axp15060_cells;
diff --git a/include/linux/mfd/axp20x.h b/include/linux/mfd/axp20x.h
index b352661d9..4c83a21a6 100644
--- a/include/linux/mfd/axp20x.h
+++ b/include/linux/mfd/axp20x.h
@@ -25,6 +25,7 @@ enum axp20x_variants {
 	AXP806_ID,
 	AXP809_ID,
 	AXP813_ID,
+	AXP2101_ID,
 	AXP15060_ID,
 	NR_AXP20X_VARIANTS,
 };
@@ -218,6 +219,74 @@ enum axp20x_variants {
 /* Other DCDC regulator control registers are the same as AXP803 */
 #define AXP813_DCDC7_V_OUT		0x26
 
+#define AXP2101_PMU_STATUS_1		0x00
+#define AXP2101_PMU_STATUS_2		0x01
+#define AXP2101_CHIP_ID			0x03
+#define AXP2101_COMM_CFG		0x10
+#define AXP2101_BATFET_CTRL		0x12
+#define AXP2101_DIE_TEMP_CTRL		0x13
+#define AXP2101_MIN_SYS_V_CTRL		0x14
+#define AXP2101_VIN_DPM			0x15
+#define AXP2101_IIN_LIM			0x16
+#define AXP2101_GAUGE_RESET		0x17
+#define AXP2101_MODULE_EN		0x18
+#define AXP2101_WDT_CTRL		0x19
+#define AXP2101_LOW_BATT_WARN		0x1a
+#define AXP2101_PWRON_STATUS		0x20
+#define AXP2101_PWROFF_STATUS		0x21
+#define AXP2101_PWROFF_EN		0x22
+#define AXP2101_DCDC_OVP_UVP		0x23
+#define AXP2101_VSYS_V_POWEROFF		0x24
+#define AXP2101_PWROK_SEQ		0x25
+#define AXP2101_SLEEP_WAKEUP		0x26
+#define AXP2101_IRQ_LEVEL_OFF_ON	0x27
+#define AXP2101_FAST_PWRON_CFG0		0x28
+#define AXP2101_FAST_PWRON_CTRL		0x2b
+#define AXP2101_ADC_CH_EN		0x30
+#define AXP2101_BATT_V_H		0x34
+#define AXP2101_DIE_TEMP_L		0x3d
+#define AXP2101_IRQ0_EN			0x40
+#define AXP2101_IRQ1_EN			0x41
+#define AXP2101_IRQ2_EN			0x42
+#define AXP2101_IRQ0_STATE		0x48
+#define AXP2101_IRQ1_STATE		0x49
+#define AXP2101_IRQ2_STATE		0x4a
+#define AXP2101_TS_PIN_CFG		0x50
+#define AXP2101_TS_HYSL2H		0x52
+#define AXP2101_JEITA_CFG		0x58
+#define AXP2101_JEITA_CFG3		0x5b
+#define AXP2101_IPRECHG_SET		0x61
+#define AXP2101_ICC_CHG_SET		0x62
+#define AXP2101_ITERM_CHG_SET		0x63
+#define AXP2101_CV_CHG_SET		0x64
+#define AXP2101_THERM_REG		0x65
+#define AXP2101_CHG_TIMEOUT		0x67
+#define AXP2101_CHGLED_CFG		0x69
+#define AXP2101_BTN_CHG_CFG		0x6a
+#define AXP2101_DCDC_OUTPUT_CONTROL	0x80
+#define AXP2101_DCDC_FORCE_PWM		0x81
+#define AXP2101_DCDC1_CONTROL		0x82
+#define AXP2101_DCDC2_CONTROL		0x83
+#define AXP2101_DCDC3_CONTROL		0x84
+#define AXP2101_DCDC4_CONTROL		0x85
+#define AXP2101_DCDC5_CONTROL		0x86
+#define AXP2101_LDO0_OUTPUT_CONTROL	0x90
+#define AXP2101_LDO1_OUTPUT_CONTROL	0x91
+#define AXP2101_ALDO1_CONTROL		0x92
+#define AXP2101_ALDO2_CONTROL		0x93
+#define AXP2101_ALDO3_CONTROL		0x94
+#define AXP2101_ALDO4_CONTROL		0x95
+#define AXP2101_BLDO1_CONTROL		0x96
+#define AXP2101_BLDO2_CONTROL		0x97
+#define AXP2101_CPUSLDO_CONTROL		0x98
+#define AXP2101_DLDO1_CONTROL		0x99
+#define AXP2101_DLDO2_CONTROL		0x9a
+#define AXP2101_GAUGE_CFG		0xa2
+#define AXP2101_BATT_PERCENT_DATA	0xa4
+
+/* Bit 0 of COMM_CFG powers the PMIC off. */
+#define AXP2101_SOFT_PWROFF		BIT(0)
+
 #define AXP15060_STARTUP_SRC		0x00
 #define AXP15060_PWR_OUT_CTRL1		0x10
 #define AXP15060_PWR_OUT_CTRL2		0x11
@@ -617,6 +686,24 @@ enum {
 	AXP813_REG_ID_MAX,
 };
 
+enum {
+	AXP2101_DCDC1 = 0,
+	AXP2101_DCDC2,
+	AXP2101_DCDC3,
+	AXP2101_DCDC4,
+	AXP2101_DCDC5,
+	AXP2101_ALDO1,
+	AXP2101_ALDO2,
+	AXP2101_ALDO3,
+	AXP2101_ALDO4,
+	AXP2101_BLDO1,
+	AXP2101_BLDO2,
+	AXP2101_DLDO1,
+	AXP2101_DLDO2,
+	AXP2101_CPUSLDO,
+	AXP2101_REG_ID_MAX,
+};
+
 enum {
 	AXP15060_DCDC1 = 0,
 	AXP15060_DCDC2,
@@ -942,6 +1029,33 @@ enum axp809_irqs {
 	AXP809_IRQ_GPIO0_INPUT,
 };
 
+enum axp2101_irqs {
+	AXP2101_IRQ_BATT_UNDER_TEMP_WORK,
+	AXP2101_IRQ_BATT_OVER_TEMP_WORK,
+	AXP2101_IRQ_BATT_UNDER_TEMP_CHG,
+	AXP2101_IRQ_BATT_OVER_TEMP_CHG,
+	AXP2101_IRQ_GAUGE_NEW_SOC,
+	AXP2101_IRQ_GAUGE_WDOG,
+	AXP2101_IRQ_SOC_DROP_LVL1,
+	AXP2101_IRQ_SOC_DROP_LVL2,
+	AXP2101_IRQ_PEK_RIS_EDGE,
+	AXP2101_IRQ_PEK_FAL_EDGE,
+	AXP2101_IRQ_PEK_LONG,
+	AXP2101_IRQ_PEK_SHORT,
+	AXP2101_IRQ_BATT_REMOVAL,
+	AXP2101_IRQ_BATT_PLUGIN,
+	AXP2101_IRQ_VBUS_REMOVAL,
+	AXP2101_IRQ_VBUS_PLUGIN,
+	AXP2101_IRQ_BATT_OVER_V,
+	AXP2101_IRQ_CHARG_TIMER,
+	AXP2101_IRQ_DIE_TEMP_HIGH,
+	AXP2101_IRQ_CHARG,
+	AXP2101_IRQ_CHARG_DONE,
+	AXP2101_IRQ_BATT_OVER_CURR,
+	AXP2101_IRQ_LDO_OVER_CURR,
+	AXP2101_IRQ_WDOG_EXPIRE,
+};
+
 enum axp15060_irqs {
 	AXP15060_IRQ_DIE_TEMP_HIGH_LV1 = 1,
 	AXP15060_IRQ_DIE_TEMP_HIGH_LV2,
-- 
2.39.5

