Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480894;
	b=fHia22mVlCMoAIwnSVkZldu5OJ4mPIrbdTFoT38FpVed/AH8cDOVWVXvk4FIqjLioKLq
	 X0JFYd4BLVQLb324MeLUN7m+duWtwuSSBNAipjZu9JEtXruVZtDlj03GMSk6vKnkVguZC
	 rS73LiKy0u+MoqSEwDF3d545AmvCb7PI2759wfYEul/sntB+MOCQM0q7v00vl2nLiCOM+
	 YZuq7P2dBra3bleRoSbkL/al1P+0pxz/QedO6GFJ47ud6u244J2aqU3JzXwl6saqQVgZ3
	 ZWY033Y4zM+6o2mcqfYAjA3gsZSzXFDZGfFd6MByfee2QW/qUCYVW/NTlJN7Mzmfmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
	b=xbHbPJ6lnaFrVuSlbqPZ5SakqZ+Q86qGPD87xoNJKf5ZhlFjF9WXsmCW9iPgtdJEifRX
	 ZXgSC8rXf1bp4cCoj9RQsbwclw/kEiWzDtTRA1Ytj8ls+sjqcalPFTWAG/noWW+nMvVE2
	 d2lO22Yj4EFYTfeq63ZibA+E5DulwZaVN1WwpHZzm2EE0N5X3gGP8/Nt4OZEAtEI4RwVl
	 E+bRW8JexEb86+1MwlqUAGTMRyhpI/DSvUjbOu4a0DTWmKsq4wY0YutOKAdNJC1AboPI1
	 rigKMsLjFmskt3M34mY/QcnUgRsdN5FtCJjY08vD6yc+/TDI4DHgOmXnfGWRpeiymiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ei/TxWKx";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C318A606A320
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C318A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ei/TxWKx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso804132eec.0
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 20:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480893; x=1798085693; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=Ei/TxWKxADe4n828a6syKaBgQQzwv4DEmWaYD3jTEzjMg0e4/dUegHukED3Y7Vfqi+
         DpzsQfVKhS5qO8cmoF9xTPHKiZf4FT1yNcu44mqXHTBwRbbVBBw334TMmewvvJwBn9NW
         i+Ue5E7+YuA0jqc/D1yiAVp74w05Wlwdbpz6USFLb77iNtaIXXkfUArYPwQ0LaoGp7ku
         i9NmU/0+SDPG/RHtVVtW+F6vLsv+0B7ZOmZOA/GNazSKOQMX/sf5a54MdzMUo/fcA1Gt
         kWV2AEkS6xCJgeDlJRJoK44WOzRHJZyUx2P9alRMQcaMBgtxNlR9DttsrsI0O8Zn3qAF
         peUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480893; x=1798085693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=CgByA2EaUOq+rPt+L8jG585ecC4JjMXv5VErOytPdOYjQ6NUGc/k3WP0qMn6e8dQpR
         akLjRpV4uz6EnuaW8UNlSbQHCjqP2rmz0a5LH2rraeph3iTqjouJJujkfYBMcAShSGIP
         uZ3xkuwUa9urJq/N+Rj8PB9mnR7IVAW9EwnA5Vwpi7ohU2iRWktzSFy+e3fNeXGgzCYG
         G8An5FvgafQdvD++Si53mb5jB6jCDFmHzSfR61SWXgyRnEPYJtLFTDCsd8B/H9svg5Hn
         vDX4CkjtakIKgABSHnbWXAhZ0+uexqA3n6cEfuwhv20GcQjRzydcId4Mm1fxHRt8Z9Ke
         /BRw==
X-Forwarded-Encrypted: i=1; AL+hErGAMeMkxhX43BMIIuvMHS0O27rvdk5tZJN0Pwr1udJ45f871Es4FDe9b+PusJVNsjxGLgk=@lists.linux.dev
X-Gm-Message-State: AB4q+uG/I0ZbR9cJrc/EWJeBR3oG8QYnyAIEsIWIjkA2msNHNQUIzzG0
	1h0iYjOnU7ClvsFSsSpwf9td31Z/wy12ucVvp7WOtfmWTluT+sJiosGl
X-Gm-Gg: AZFdTZcJt1y+VglFb31TYOzWoG6/K8avg6ofy8SLaZyidQ9Vy1gsTS0ZYJ0yTkXcihF
	FOqtD4iR8/5HbPcYT2mtlSVqotz2wutCnGpwUsZbuVccWHUa17PVkUIYglSjy9pvrGaKjYZSeV/
	0t7quELtpKl2Yy+dxbAhKaadZtXNXi0Vp9qJ++46Htlby8j6HXoGbbLT7db4X6uprrrDQwoL/LT
	oPOIPNCgWZjAuVtmYoy4ZiwxeJ9CqvQIia10RDI9JaHabfV/hJt5zksn4wvToACrlwFKElusNBj
	sB5sMSbdivtFMo3SBJxgvIP06A70KjANCUfb1kPcDcFRqgdjcAmem6rNKN66xwJD4JLVHk1D90q
	ZXycxMpvqwhvnPdA1/htPOkmWyCx9AJK6chH0BbziwQD29lXGn3HOnH6gA6SbIRSORvlbyNkLA9
	Fpo9EAA6Ff+wzgN5GXuIzXICYZpOr/3jiLb/01PCpNrqRa+ZvyDeTFIIMsEK6QqCMPiFM23f5te
	aEHmiX9NwhOqjAVN6de8fgAcP9do95e4IJ+GwyCKlgJCbWkz2XQdPUgE+QF/1Bv7hO9HNo427U+
	60y34ZVP/e3PxOfKkilKTsQILxfUsm0KFmzr1NZ5nq43iRsZ/mlDwQD1q2q5ca2XzP0=
X-Received: by 2002:a05:7301:4593:b0:36d:3c0f:cc6f with SMTP id 5a478bee46e88-38a721ec931mr804278eec.3.1797480892725;
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:52 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Thu, 17 Dec 2026 12:14:25 +0800
Message-ID: <20261217041427.926-3-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

Some boards require the SoC's power hold GPIOs to be released before
the PMIC shutdown write. Request the GPIOs before adding MFD children
so a deferred GPIO provider does not require tearing them down again.

The final power-off callback runs with interrupts disabled. Release
the GPIOs in order and wait for the optional settling interval in a
blocking power-off prepare handler. Register it only when GPIOs are
present. Leave the PMIC write in the final power-off callback.

OpenAI Codex assisted with the driver changes and commit message.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
 drivers/mfd/rk8xx-core.c  | 46 +++++++++++++++++++++++++++++++++++++--
 include/linux/mfd/rk808.h |  4 ++++
 2 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 058cd4ed..7d887b68 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -11,6 +11,8 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/mfd/rk808.h>
 #include <linux/mfd/core.h>
@@ -667,6 +669,21 @@ static const struct regmap_irq_chip rk818_irq_chip = {
 	.init_ack_masked = true,
 };
 
+static int rk808_power_off_prepare(struct sys_off_data *data)
+{
+	struct rk808 *rk808 = data->cb_data;
+	unsigned int i;
+
+	/* Release the power hold lines before the PMIC shutdown write. */
+	for (i = 0; i < rk808->power_hold_gpios->ndescs; i++)
+		gpiod_set_value_cansleep(rk808->power_hold_gpios->desc[i], 0);
+
+	if (rk808->power_hold_delay_ms)
+		msleep(rk808->power_hold_delay_ms);
+
+	return NOTIFY_DONE;
+}
+
 static int rk808_power_off(struct sys_off_data *data)
 {
 	struct rk808 *rk808 = data->cb_data;
@@ -766,6 +783,7 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	struct rk808 *rk808;
 	const struct rk808_reg_data *pre_init_reg;
 	const struct mfd_cell *cells;
+	bool system_power_controller;
 	int dual_support = 0;
 	int nr_pre_init_regs;
 	u32 rst_fun = 0;
@@ -851,6 +869,22 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (!irq)
 		return dev_err_probe(dev, -EINVAL, "No interrupt support, no core IRQ\n");
 
+	system_power_controller =
+		device_property_read_bool(dev, "system-power-controller") ||
+		device_property_read_bool(dev, "rockchip,system-power-controller");
+
+	/* Request the optional GPIOs before registering the MFD children. */
+	if (system_power_controller) {
+		rk808->power_hold_gpios = devm_gpiod_get_array_optional(dev, "power-hold",
+								      GPIOD_OUT_HIGH);
+		if (IS_ERR(rk808->power_hold_gpios))
+			return dev_err_probe(dev, PTR_ERR(rk808->power_hold_gpios),
+					     "Failed to get power hold GPIOs\n");
+
+		device_property_read_u32(dev, "power-hold-delay-ms",
+					 &rk808->power_hold_delay_ms);
+	}
+
 	ret = devm_regmap_add_irq_chip(dev, rk808->regmap, irq,
 				       IRQF_ONESHOT | dual_support, -1,
 				       rk808->regmap_irq_chip, &rk808->irq_data);
@@ -872,8 +906,16 @@ int rk8xx_probe(struct device *dev, int variant, unsigned int irq, struct regmap
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add MFD devices\n");
 
-	if (device_property_read_bool(dev, "system-power-controller") ||
-	    device_property_read_bool(dev, "rockchip,system-power-controller")) {
+	if (system_power_controller) {
+		if (rk808->power_hold_gpios) {
+			ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF_PREPARE,
+							    SYS_OFF_PRIO_HIGH,
+							    rk808_power_off_prepare, rk808);
+			if (ret)
+				return dev_err_probe(dev, ret,
+						     "failed to register poweroff prepare handler\n");
+		}
+
 		ret = devm_register_sys_off_handler(dev,
 				    SYS_OFF_MODE_POWER_OFF, SYS_OFF_PRIO_HIGH,
 				    &rk808_power_off, rk808);
diff --git a/include/linux/mfd/rk808.h b/include/linux/mfd/rk808.h
index 7ffc904c..eda111e4 100644
--- a/include/linux/mfd/rk808.h
+++ b/include/linux/mfd/rk808.h
@@ -1459,6 +1459,8 @@ enum {
 	RK818_ID = 0x8180,
 };
 
+struct gpio_descs;
+
 struct rk808 {
 	struct device			*dev;
 	struct regmap_irq_chip_data	*irq_data;
@@ -1466,6 +1468,8 @@ struct rk808 {
 	long				variant;
 	const struct regmap_config	*regmap_cfg;
 	const struct regmap_irq_chip	*regmap_irq_chip;
+	struct gpio_descs		*power_hold_gpios;
+	u32				power_hold_delay_ms;
 };
 
 void rk8xx_shutdown(struct device *dev);
