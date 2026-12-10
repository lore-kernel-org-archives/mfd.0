Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888695;
	b=wl9au5w9Rmjpwmjt5iwNpKPP0kSIGcfDTS1YkoWugT08gDW1UsckULBeoBcAGM+rPMut
	 7i5aS0xLMZTvydLapIpUNpGI+FIVpuFjBy+G75tSX40RBAAh6inRA1082AG8vjfHesWCT
	 0eunz/L25pwsdTV3SeCJy/73mME+qFsXbNmxhtjjb+Gc3zjoDmRSJ6bOGwiVu147uQh0/
	 fLFdhdszxiOju9WYc4lOVw/zZ+S/a6Lpomd1zd/KQJoMdCiwqXeS3bf9QROn1s1ftTvj6
	 cgw1wWRpGbcWe0wUHXOdWvYG9BXDkRUbgglhh/e/Q7NjbTRvhGNHxfIohMhnygRRiuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
	b=gxtDi9xOhoeQIl3b2uF6FIoesHkl6I1+jZ3+58OoIvlSFy9GKl5a+PV9gs5pcKyVg5yA
	 jI6iugmCkTM1uC5PBp7n0pDXEz7GmS3gKVo3pIAaofd1rhLSB52D9eMB97tHUTe0vOTik
	 POLlWroTHaTXITbhVGYrI9tguy3TPALdMAECcsYeS8/Gh+gmj2y6QpPKnPUzRjNP6Gmtg
	 ogPGmAnp5VsfcBieFzTD63u/1BTu/rc24tq3PHIHiDMiIo4VcWeFaA8HFmxfbUVc1TZPc
	 lYf+UYKf37z2KGR70pg7Mz/Bn0kbQMqIoHjMc3nVKv529B20Dg4uCzfPStTTctqEtPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zgtiID7/";
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F898606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F898606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgtiID7/
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b3bbd46625so61954a91.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 23:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888694; x=1797493494; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=zgtiID7/derOODNkPYYWfv7XrcOa57c3JPiubkIMqPsRE8TI8JYneVqeQ4i/D6/hdM
         0TnVO8s9iYVlyLngGQ8UDIZJJ8S/5eAaAzCz+aqM/fYcISNFvwfwQ2UgDXBw3dHgbz6u
         LYtug2gWtxgqz+FOMQ8lpy/9fz5NX8ATJYD5g0i/ooxJ8kAcild6oaU1yXIZdr6LgsEH
         RGYNcM60IfEcL/SdZs5Nu5OWrKvAGHP8eNP4ejzCRr1QJv0BoKw/6tJPpkifQbBoovER
         TrcUQs6gjppwkn8dgCGOyYuTXV/ranKjxvjxOET+hxdE+RkbBWtXgusxIj88pnYLpDId
         kCCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888694; x=1797493494;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiypjWXOJCoNrxJaXyM2mKMzrNE4aJhTaCgP03f2R8A=;
        b=YNZM363ZYRKFbnxWd2jA3NT654B/4+vZn9yYn9Zn+L0S4rBKGfJjxUC40iCGnjW5Tq
         +SbyLt8nJBF7askN5/GDEiE/KuZvt5hh8qsgXjrPZT40mroe1jtIF8OLS7Qhqxt9GQE2
         K5sznL8LlBVYmdtt5v29GySNe3V1xQb89rU/b+vXK8XoROf0kcwftlB3Wn+QF0AsoRM0
         +UxhjXu8u5VXysWSw9nlr0M4fs/RRijrO1Wq8gn3afsOmt2EzXsvFYdwlhDZ4M5poQO/
         eIvD9EOqA+KhdYIOICl44SqmBsEQsOtclgNXyzgw2veFDQorcfDlS65TvH86vlPOkFp3
         6V7A==
X-Forwarded-Encrypted: i=1; AL+hErGOB1vjOrV0nbGeZ4wJIVKF/fcmLa4dkJrr89jQtu7RMwSN94fRrukhtzlhM3RwzuI95Ys=@lists.linux.dev
X-Gm-Message-State: AB4q+uESf/PhmhM5KAW3dxBYGcwQyX2qwrgCOk5r03hfOR0GCsVCwZ8G
	lSeWLx3O7SrnTk+phDPXeYbdGLPaWuSsfSWi7jD8wzBg5YxKZistNuIV
X-Gm-Gg: AZFdTZcZKilqgS/gdfURK0tGabpW1SRLE24H5j3TMtCl6Zec0X0l8VIuTi0Hps0xV/N
	Z2eEYuzN9bfSBncA0VxB3gvUKcOT3a8jNFbloce+UoPI7eAUd/XWjoT/xI9U4HQl1czMnD1TS7V
	pojMsPI7x6y/Ra73omSI1RACX8L3eo1QLSlrHQZ1jEyjE2buH/y15a5g3glnwHQidSgfUpLaUdc
	fUNG0FLTMOjqZ0tvhRbS7fOzr1xj/fD88CBhAYfqk7hMnZNqeiX2gmeNGapvIYMrnQuG4h28LeF
	oB7W4ZBecQhC43FqfbcMxRhPlZoD//tJNdJiTE1gqKbuVYNjfpkaopoj4iplg6NQTkHp3kv1KQI
	8r2OInXGzO3QA/3X0eD9WnVNaOwm+VgLNA6HYzhP6T/hlmatMwgC7D4EVq2C5UXhzjsqAnOmnSO
	K/ByN/4d9Ll4t2xy1hbKe18XSZo198z6DuEOjiNnT7mukn1bOqN76JJiICk6ONZUwWo3AXo2Jmz
	ByP/IMYk8VIZlQf7mhk6c9EUxAjfSfArmICTh60xWPCmLLZOPLEzRgkIyHHhSAdf9OLiXpqrs/z
	3AMz8jSNIgwDuYFDMfiZC2FghzvjcH+3N2YbGsyYXnuA/HhcbVeXGWq+cxiQaYgNlJQcMKg1CpK
	4UpqvkWyvB3Fu98OMEn4=
X-Received: by 2002:a17:90b:53c7:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3b86f72739fmr4981436a91.43.1796888693354;
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm3369970b3a.38.2026.12.09.23.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:44:53 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	mfd@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mfd: airoha: Add EN7581 GPIO system controller driver
Date: Thu, 10 Dec 2026 15:44:42 +0800
Message-ID: <20261210074442.386124-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209124817.322096-1-shanshanzhang711@gmail.com>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The EN7581 GPIO system controller is described as a generic syscon.
The pinctrl and PWM children fetch their shared regmap from the parent
DT node. Child probe order therefore determines which driver creates
the regmap.

The pinctrl driver calls device_node_to_regmap() on its parent node.
The IRQ core holds the raw interrupt descriptor lock and then calls
the GPIO irq_chip callbacks. Those callbacks use regmap update, clear
and write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. Force its probe to
be synchronous and select it from the EN7581 pinctrl so disabling the
provider cannot silently restore the broken generic map. Restrict the
driver to ARM64 Airoha platforms to avoid enabling it for unrelated
32-bit Airoha SoCs.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Select MFD_AIROHA_EN7581 from PINCTRL_AIROHA_AN7581 so disabling the
  provider cannot leave the generic sleeping syscon regmap in place.
- Force the provider probe to run synchronously to close the async probe
  race with children that may create a generic regmap.
- Restrict the EN7581-only provider to ARM64 Airoha platforms instead of
  defaulting it on every ARCH_AIROHA build, including 32-bit EN7523.
- Correct the consumer list to the pinctrl and PWM children and remove
  the inaccurate MDIO claim.
- Drop linux/mod_devicetable.h; linux/platform_device.h already provides
  of_device_id.
- Capitalize the patch subject per the MFD subtree convention.

Keep the sysctl provider under drivers/mfd for now. The parent binding is
an MFD/simple-mfd device and drivers/mfd/syscon.c is a precedent for a
regmap provider in this directory. A move to drivers/soc/airoha/ can be
discussed separately if the maintainers prefer it.

Leave support for other Airoha SoCs out of this EN7581-specific fix.

Link: https://lore.kernel.org/all/20261209124817.322096-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/sashiko-outbox-258771@kernel.org/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 drivers/mfd/Kconfig                     | 12 ++++
 drivers/mfd/Makefile                    |  1 +
 drivers/mfd/airoha-en7581-gpio-sysctl.c | 84 +++++++++++++++++++++++++
 drivers/pinctrl/airoha/Kconfig          |  1 +
 4 files changed, 98 insertions(+)
 create mode 100644 drivers/mfd/airoha-en7581-gpio-sysctl.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c155f0..411501640c8c 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -11,6 +11,18 @@ config MFD_CORE
 	select IRQ_DOMAIN
 	default n
 
+config MFD_AIROHA_EN7581
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
+
 config MFD_CS5535
 	tristate "AMD CS5535 and CS5536 southbridge core functions"
 	select MFD_CORE
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index f8101d2a9ce9..9579d0bd720f 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM886_PMIC)	+= 88pm886.o
+obj-$(CONFIG_MFD_AIROHA_EN7581)	+= airoha-en7581-gpio-sysctl.o
 obj-$(CONFIG_MFD_ACT8945A)	+= act8945a.o
 obj-$(CONFIG_MFD_SM501)		+= sm501.o
 obj-$(CONFIG_ARCH_BCM2835)	+= bcm2835-pm.o
diff --git a/drivers/mfd/airoha-en7581-gpio-sysctl.c b/drivers/mfd/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..4ed717bacfb4
--- /dev/null
+++ b/drivers/mfd/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/resource.h>
+
+#define AIROHA_EN7581_GPIO_SYSCTL_SIZE	0xc0
+
+static const struct regmap_config airoha_en7581_regmap_base_config = {
+	.name = "airoha-gpio-sysctl",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = AIROHA_EN7581_GPIO_SYSCTL_SIZE - 4,
+	.fast_io = true,
+	.use_raw_spinlock = true,
+};
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	base = devm_ioremap_resource(&pdev->dev, res);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	if (resource_size(res) != AIROHA_EN7581_GPIO_SYSCTL_SIZE)
+		return -EINVAL;
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &airoha_en7581_regmap_base_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, airoha_en7581_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+static int __init airoha_en7581_gpio_sysctl_init(void)
+{
+	return platform_driver_register(&airoha_en7581_gpio_sysctl_driver);
+}
+subsys_initcall(airoha_en7581_gpio_sysctl_init);
+
+/*
+ * Register before the pinctrl and PWM platform drivers probe. The forced
+ * synchronous probe type keeps the provider ahead of any child that can
+ * create a generic regmap for the same node.
+ */
+MODULE_DESCRIPTION("Airoha EN7581 GPIO system controller");
+MODULE_AUTHOR("ShanShanZhang <shanshanzhang711@gmail.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..51e62707c41e 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -34,6 +34,7 @@ config PINCTRL_AIROHA_AN7581
 	tristate "AN7581 pinctrl"
 	depends on ARM64 || COMPILE_TEST
 	depends on PINCTRL_AIROHA
+	select MFD_AIROHA_EN7581
 	help
 	  Say yes here to support pin controller and gpio driver
 	  on Airoha AN7581, AN7566, AN7551 and other compatible SoCs.
-- 
2.43.0

