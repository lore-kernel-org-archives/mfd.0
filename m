Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527664;
	b=K+cXtk6RGxD2hIUPK5gKidnXqOEG+02DgYT40RtBg4YEB0X/YIgUf9d6pRszWXBcgXS0
	 5B12RCmEoqh9px/o25KWE5ATgEKYlo+EArarQlHgOGu5mQ/CAAPu2BaLgyMyG5kiJOKV6
	 UTLPnfujA53A4tYDVx4Q2tGo+bfZ1pkVc8HhNCYH6N4Wp/41nXQ3mYzlEvsIVIPLSTLZY
	 STDqDV7ETCS2Pcl4mq+vbXyiUyr4zrGBg5dLPXuWERSNjT7spZHUm6FGTuG0eLjO1wLy2
	 EN/W9zyeuZ5036TuqgnNYJ8WbDpQPxaRYbZEp4iaFt1/yOh+PThQrzmtM9UrOKExbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
	b=vUy2sN2g5gR8gwJ8smiRpU/+FQlOs6GmZ9ZrpW7sLBuL4c0FqOjnADLfhqRTNwHm0HkZ
	 ajY1O7ZCo6xySQdSDyZ8L2OEgS89rucg9hYeGgHgS2X3s4m75z786BfEF3DRqI8QNdb0O
	 PvwEaVG+n6aB1MYyueqeoLK17131YkyfwXULwapaP76TeyPTvIparXotPKxP7cIgJwWrx
	 +7naSSMKev+fDL+dgGzfrpVsJHKTrxh67T+YoaU5B3YIyLqKB6nfNGpd8spZOODJjlDhn
	 WiJ94B8YxGftXEgGVG7+SZ2R7bUdYD6/sXU3+Sibh+AaG3JvPO9MqS1edRkZlu94Vqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9JSIbsp;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7C9606A684
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 07:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7C9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f9JSIbsp
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d1f92f073so3025832eec.1
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 23:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527664; x=1799132464; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=f9JSIbsp/V2Jk4WfhMMjsJxlCx0mSZ3T4MDwg5wxSvxSjx45HvZh0SHWFCVFC24be+
         4aOt5C8jXTMnDTcR/iWgzf4k3Feb1xn+o3vsdO1zd5V6rVxlgN5VpDrUVc2V8r920I0L
         k5wQN9jtxu9SVVtLmEyXjWiEYkE91m82JlXAk5KoL98lxQGjd7wRIjGia7RGiUeeEStR
         zubVtS8ZfU2f8xcuV2Mbx8RTTuW7MOsRcv2L04SjBrtSXlvr7TDATLRQcbKiJ5YOpk7K
         sIIK3oqrjnLMcuhM8CsWbbLabzlg+MTG752YXONqaCsVQiRZLTXnq3Mn/8u4cHVd0SF4
         XfNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527664; x=1799132464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPKF+ZEafZ6VoGKvE+2qWRxWNiOKHH57FMH9cvPCC40=;
        b=L/HIB0e6goF+OWivK2DoIXVRLOnq21aqcL9BvGmGaupSvhVUijqM5VkW7xdfQkiFiw
         aORqFH7AprzbkRLOaBpfhL3UHsbOEJwmTQs/K7aP0MNsmDeXhLVI9ubjS+ACGzDm/ito
         IsKCiq5/T+QzIHbKyv/pqpLP8H0Pc236n/AuPUgh17mMoRAYVe9JYOYC8faQYfsXL+8R
         QCz/M0Lb8BjYcoDAkmnrCCusrP5+Bg3Y2T8R+diqCD4wShZGtKG0jdGhtY3YOQrHdSuo
         4sYFrMyQmewxT3FLVidnpjQhOFNa/VnjRTTQSvXmKiE78QWxuvuBxQk3olXQ5OPF7yIA
         CzLA==
X-Forwarded-Encrypted: i=1; AL+hErFqIZR9Tyfg9o2pHh/dhhOMz2j2AFz2ml4JA21esWiXnwRbWXTS522u+Sw8V7jqrZv+AIQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uHM9O/5U62zfKvZAg0wqDM2VhFKshGVj1WAw6zWjTu6p5NaF+Vm
	Wg1CCUxW6x4WlfuLKOeiHllBwbTNZcDCRsVc6e1viePxoV/Lej5kjtZ8
X-Gm-Gg: AZFdTZeN3664tCq6J/PHOccwqJPFlifg2KTg2yPiMoeG1OABHv5KC1aS4xCMWjnimAy
	npY4/B72kw/SSpARCl/AsHO9JWBVcKPBxwFB2MRceT+YeoMdCuLzkr+Z2YVNTtjm2KjVI06skhl
	IRZ0Gtb9clj0xIYZjUjSB31tWi4HfMpZSiX0Zzi/cx5xRz6V2GTMe7Og186fP50DeFb9E5NuvhL
	OstzlQ6UFQOhQEJ0CqbrvFqLl1czPnNXsvN0Gv8IF+VwfIXfQC5Ww3OJ8PNwBAFPBICyz5yAf7c
	SsJqMv2kjauiIy8+O13fzhwFZQWScTz34cgYgm6oM4xd8dx8Gge0B0nkQIypNJucuO40uovJ6ud
	j3An50FVB0AwQz9nDCcMM8EVbiCo9QvUwR/z6fEtlWf5VPgYwYWxBtgnul5MCPWbs7Q5BZqPjWr
	cDAbChCgy14FlCu9OQ4k9Tof89DXuSFzDDk58h33XsGNVPQv0cB8fLcZMboDf3YHWmWr5/Nt+QI
	osiFnyCpRYCHjsng3ns6pszfZWWSsBRTExGWyQKboaVNEbLeTTqmkiK8++zL+s4p0r5GL68f3ou
	t7e4pvd0VNHHjNJekM2Ien633F91YQC+NUgsips/9q47h4e5io8l9pyY2/BnkdPAyH8=
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr24797180eec.7.1798527663304;
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:01:03 -0800 (PST)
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
Subject: [PATCH v8 2/3] mfd: rk8xx: Release power hold GPIOs in power-off prepare
Date: Tue, 29 Dec 2026 15:00:24 +0800
Message-ID: <20261229070025.647-3-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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
