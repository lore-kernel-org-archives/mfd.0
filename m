Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047989;
	b=3zax1VF1l71SlvQWMf92FZWaNlhq268PkslX0P25sg0ssXc2qQBo15QMIJyqA9HdYSDz
	 9BZJ+eUrYlmEaWOU1SYrUe/UBbQFYtTlycpvVWuyGJBz/y15T053BCfBs2uWHmmujIPTV
	 5Vfo3vwcg++qWteczlYxs+SwB/GdXLncKV+TD20gR2Q58Yy4+vp88fBXuX4m3ouUveF3C
	 ZI0xIHomyQqZfCNLL8Qd50guyGTZmPpWL5/qkNyNueq9xso5rtHPv/bUtiKCvadVvYeF2
	 9P1QPRRtQEQgUf9kuKM8pAlYInnefFkNCW15Dxlm/CaAY2tQQLzls9KZ2PKwHFsBhXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4eYaGUvV34yH+AAXyoFUVfXjTs8qryiX6qoPnFTm2eM=;
	b=CUSSeh4PABEafnI4mKsLu/1cgsNZqBgXRBHIynnqqocKrAeoC1E7q1lGmXd/Gto0FJ4/
	 jm8bG+h6VW3bnh79jS47Kv2AXw7ZoXp/oOiSecbFJY/rmm3l+0Waa8XQFazAyehZRE4TE
	 hhvKW8B86Nzmg5IH6W9dmmTMqyaLpbvs9YW8vDSxGkOCBNXyYqSw+CcJtVHvKvp+akXW3
	 OdN8UEoW61mmXzt7T2k91uQcjSe4+Jf2h8VTR1R2+VkBiq2LlXTSo2qXfVXXpJkwBDk82
	 qGGcqybSU930/cRo84fqDY8GqKiEIgQc9qqz/Usm9d+tYQPio1IbJOZwcrcyRFj8F9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mjw9xsLl;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0D2606A31A
	for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 17:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mjw9xsLl
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5a104417eso16954455ad.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 09:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047988; x=1798652788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4eYaGUvV34yH+AAXyoFUVfXjTs8qryiX6qoPnFTm2eM=;
        b=Mjw9xsLldewfqS5fN/ELPP5Wy3+Rr6hu4NC5s0UBINE8oLqLdAeQakorGUdJvVM/qN
         QE0mVwSXyaka+M7dMIAekpX1T7guE/XekAS4m9lZ+b/Dtk2oJxiJOzCVslQDYFwNDdMM
         NQ7lmf5ZuffzN1LYk4AOxVLhHLluEOlesMswl3fweIf6grydpWQT7BSOpM9Isc+531ZN
         aapqPE2KVwCGvTWFp16pMyEw+8YY062adqcbpUU+ArpH/miLVNE1pp5iqKulOjjOmLZJ
         pTJQ9jmDWM2w71DLZepe3pqGUxSINHKHLtEQ9HM+9EO05Lk7mHjpUf83F38sLf2rOmYc
         B2Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047988; x=1798652788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4eYaGUvV34yH+AAXyoFUVfXjTs8qryiX6qoPnFTm2eM=;
        b=j/JM5Ezi41lJEQPsb26CMiPJ5TtA+org1nCty/FYyoih2khjEIlS0RRTZTEWp07Cju
         RdueuiPazLbJWw8iknwzh1g2UBGlVDOeCSl31B9gh3WVAOzUUVMmEKyaJsZZaGsqeZCZ
         CujN0PHIBAZ+QfdP5TapZjy+3DHauPb/RXpEmk94PyVSCf26OeoN2x9DACCmpGmjbuYS
         16/Ybb49HWHt3BviOWYCYJacfBy6BWRi1DmyCHl2mfNcqMKNkUAP3I7gfQo3TAYp5/13
         5d9+x2TnN3BJCl0nfyB2jC4mX9PyX/X0uFFpJNpRXEEDL9xQRMcHgJCIRgxCZlTsWQ+i
         1KAg==
X-Forwarded-Encrypted: i=1; AL+hErFHQZH27dMcqZp9EOC9OUOlcPBCclaCgHx5Y+CtGSPDP5NOV9p3t2ztcYmxshDja5My/2M=@lists.linux.dev
X-Gm-Message-State: AB4q+uGmv0A2Wpbcu1MxY3z7syn6/M42MLOpvpbnSMrwMG68iDd3IEEX
	y6r5iE3Ez2GsWQEVlGbN3PbpcJP6Fh2Q40w1xzOal54dS3lqsI2YDr2K
X-Gm-Gg: AZFdTZfCQIPEjqGWUham5ijyNTgR9Yf52N5/eb19PmjtyLsdODppl44eQBmtLOP2Ynj
	RvKfjE6MfGVgSkyLmpOAXlWVYAxGNZnU1JhQUZH4wpjzlFj6OJhUWsl5PkxkC7QPHekYqQDB4x3
	RKpt0z8rCKvaTMaNSkWYldp27g5szXrKF7W3ZRiotZXKpRp/Q/+Su+FLWpTb8Dv/9ayxmZotbqx
	81Z+ZfBUTW1/Flbvt8F4cQ5bU1u6NnVsU/wmrq//eNWf9V+P80N5nL5fdK/NQYq/JZVqWrPF56H
	QE7NpZZBotFVDfxdiZ78cGXrJAU3I2Y7ib3tpwJE8LoWSebGLjZEaYEg8wKGztZwlJT0sgDgmbj
	zzPAjbsSHGd4ErcGSacHjtbVmjl9ZfUIwVDA/OhD+Z/ffot7NaE9rIo5Uh5w4vRnF8lyu1ra7tP
	1hGiKo/iktBk3Kv5q/u5r0woqBX3TzlASPypnLGZLBEf5tKr3Twi/7PQP01C/kvhNmGrB/pA7FB
	xU7u8K7fHdgEgwmpHOuSuz7MbixSDVp20kAL54S3qMSJafVM40e2T5J1K1u7E2+6CYWOk9mN5C+
	XS7i+N8XC5lsUVpXDVFxX7LrHWfO43F8zybrEzBD5v0Y+GaT8XXS24ICEqk5zA==
X-Received: by 2002:a17:902:ce92:b0:2f0:a112:cf02 with SMTP id d9443c01a7336-2f765998eb8mr52085975ad.21.1798047987966;
        Wed, 23 Dec 2026 09:46:27 -0800 (PST)
Received: from vikash-ThinkPad-P14s-Gen-2i.. ([2406:7400:56:d913:9274:a43f:e52c:b2c5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm11271139b3a.46.2026.12.23.09.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:46:27 -0800 (PST)
From: vikashdyota-star <vikash.dyota@gmail.com>
To: lee@kernel.org
Cc: danielt@kernel.org,
	jingoohan1@gmail.com,
	deller@gmx.de,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	vikashdyota-star <vikash.dyota@gmail.com>
Subject: [PATCH] mfd: Add EP93xx MFD driver
Date: Wed, 23 Dec 2026 23:16:12 +0530
Message-Id: <20261223174612.639100-1-vikash.dyota@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Signed-off-by: vikashdyota-star <vikash.dyota@gmail.com>
---
 drivers/mfd/Kconfig                 | 11 +++++
 drivers/mfd/Makefile                |  1 +
 drivers/mfd/ep93xx-mfd.c            | 68 +++++++++++++++++++++++++++++
 drivers/video/backlight/ep93xx_bl.c | 62 +++++++++++---------------
 drivers/video/fbdev/ep93xx-fb.c     | 47 ++++++++------------
 5 files changed, 123 insertions(+), 66 deletions(-)
 create mode 100644 drivers/mfd/ep93xx-mfd.c

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 7758b06774f3..f639546eda47 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -6,6 +6,17 @@
 if HAS_IOMEM
 menu "Multifunction device drivers"
 
+config MFD_EP93XX
+	tristate "Cirrus Logic EP93xx Display MFD support"
+	depends on ARCH_EP93XX || COMPILE_TEST
+	select MFD_CORE
+	select REGMAP_MMIO
+	help
+	  Say yes here to enable support for the Cirrus Logic EP93xx
+	  shared display and backlight Multi-Function Device core.
+	  This driver claims the shared MMIO register space and registers
+	  the ep93xx-fb and ep93xx-bl child platform devices.
+
 config MFD_CORE
 	tristate
 	select IRQ_DOMAIN
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 166b25638f7f..99c23d0a7811 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -4,6 +4,7 @@
 #
 
 88pm860x-objs			:= 88pm860x-core.o 88pm860x-i2c.o
+obj-$(CONFIG_MFD_EP93XX)	+= ep93xx-mfd.o
 obj-$(CONFIG_MFD_88PM860X)	+= 88pm860x.o
 obj-$(CONFIG_MFD_88PM800)	+= 88pm800.o 88pm80x.o
 obj-$(CONFIG_MFD_88PM805)	+= 88pm805.o 88pm80x.o
diff --git a/drivers/mfd/ep93xx-mfd.c b/drivers/mfd/ep93xx-mfd.c
new file mode 100644
index 000000000000..db6028665f7e
--- /dev/null
+++ b/drivers/mfd/ep93xx-mfd.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static const struct mfd_cell ep93xx_cells[] = {
+	{ .name = "ep93xx-fb", },
+	{ .name = "ep93xx-bl", },
+};
+
+static const struct regmap_config ep93xx_mfd_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = 0x400,
+};
+
+static int ep93xx_mfd_probe(struct platform_device *pdev)
+{
+	struct regmap_config const regmap_config = ep93xx_mfd_regmap_config;
+	struct resource *mem_res;
+	void __iomem *base;
+	struct regmap *regmap;
+
+	/* Get the MMIO resource from the platform device */
+	mem_res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!mem_res)
+		return -ENXIO;
+
+	/* Reserve the MMIO resource */
+	if (!devm_request_mem_region(&pdev->dev, mem_res->start,
+				     resource_size(mem_res),
+				     dev_name(&pdev->dev)))
+		return -EBUSY;
+
+	/* Map the MMIO resource into kernel virtual address space */
+	base = devm_ioremap(&pdev->dev, mem_res->start,
+			    resource_size(mem_res));
+	if (!base)
+		return -ENOMEM;
+
+	/* Initialize regmap using the MMIO base address */
+	regmap = devm_regmap_init_mmio(&pdev->dev, base,
+				       &regmap_config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/* Spawn BOTH "ep93xx-fb" and "ep93xx-bl" platform_devices */
+	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_AUTO,
+				    ep93xx_cells, ARRAY_SIZE(ep93xx_cells),
+				    NULL, 0, NULL);
+}
+
+static struct platform_driver ep93xx_mfd = {
+	.driver = {
+		.name = "ep93xx_mfd",
+	},
+	.probe = ep93xx_mfd_probe,
+};
+module_platform_driver(ep93xx_mfd);
+
+MODULE_AUTHOR("VikashKV");
+MODULE_DESCRIPTION("Parent MFD driver for shared framebuffer and backlight");
+MODULE_LICENSE("GPL");
diff --git a/drivers/video/backlight/ep93xx_bl.c b/drivers/video/backlight/ep93xx_bl.c
index bcfbea77abd1..83cb5399d3d1 100644
--- a/drivers/video/backlight/ep93xx_bl.c
+++ b/drivers/video/backlight/ep93xx_bl.c
@@ -8,25 +8,30 @@
  * BRIGHT, on the Cirrus EP9307, EP9312, and EP9315 processors.
  */
 
+#include <linux/backlight.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
-#include <linux/io.h>
-#include <linux/backlight.h>
+#include <linux/regmap.h>
 
+#define EP93XX_BRIGHTNESS_REG		0x28
 #define EP93XX_MAX_COUNT		255
 #define EP93XX_MAX_BRIGHT		255
 #define EP93XX_DEF_BRIGHT		128
 
 struct ep93xxbl {
-	void __iomem *mmio;
+	struct regmap *regmap;
 	int brightness;
 };
 
 static int ep93xxbl_set(struct backlight_device *bl, int brightness)
 {
 	struct ep93xxbl *ep93xxbl = bl_get_data(bl);
+	int ret;
 
-	writel((brightness << 8) | EP93XX_MAX_COUNT, ep93xxbl->mmio);
+	ret = regmap_write(ep93xxbl->regmap, EP93XX_BRIGHTNESS_REG,
+			   (brightness << 8) | EP93XX_MAX_COUNT);
+	if (ret)
+		return ret;
 
 	ep93xxbl->brightness = brightness;
 
@@ -50,53 +55,38 @@ static const struct backlight_ops ep93xxbl_ops = {
 	.get_brightness	= ep93xxbl_get_brightness,
 };
 
-static int ep93xxbl_probe(struct platform_device *dev)
+static int ep93xxbl_probe(struct platform_device *pdev)
 {
+	struct device *dev = &pdev->dev;
 	struct ep93xxbl *ep93xxbl;
 	struct backlight_device *bl;
-	struct backlight_properties props;
-	struct resource *res;
+	struct backlight_properties props = {
+		.type = BACKLIGHT_RAW,
+		.max_brightness = EP93XX_MAX_BRIGHT,
+	};
 
-	ep93xxbl = devm_kzalloc_obj(&dev->dev, *ep93xxbl);
+	ep93xxbl = devm_kzalloc(dev, sizeof(*ep93xxbl), GFP_KERNEL);
 	if (!ep93xxbl)
 		return -ENOMEM;
 
-	res = platform_get_resource(dev, IORESOURCE_MEM, 0);
-	if (!res)
-		return -ENXIO;
-
-	/*
-	 * FIXME - We don't do a request_mem_region here because we are
-	 * sharing the register space with the framebuffer driver (see
-	 * drivers/video/ep93xx-fb.c) and doing so will cause the second
-	 * loaded driver to return -EBUSY.
-	 *
-	 * NOTE: No locking is required; the framebuffer does not touch
-	 * this register.
-	 */
-	ep93xxbl->mmio = devm_ioremap(&dev->dev, res->start,
-				      resource_size(res));
-	if (!ep93xxbl->mmio)
-		return -ENXIO;
-
-	memset(&props, 0, sizeof(struct backlight_properties));
-	props.type = BACKLIGHT_RAW;
-	props.max_brightness = EP93XX_MAX_BRIGHT;
-	bl = devm_backlight_device_register(&dev->dev, dev->name, &dev->dev,
-					ep93xxbl, &ep93xxbl_ops, &props);
+	ep93xxbl->regmap = dev_get_regmap(dev->parent, NULL);
+	if (!ep93xxbl->regmap)
+		return -ENODEV;
+
+	bl = devm_backlight_device_register(dev, pdev->name, dev, ep93xxbl,
+					    &ep93xxbl_ops, &props);
 	if (IS_ERR(bl))
 		return PTR_ERR(bl);
 
 	bl->props.brightness = EP93XX_DEF_BRIGHT;
 
-	platform_set_drvdata(dev, bl);
+	platform_set_drvdata(pdev, bl);
 
 	ep93xxbl_update_status(bl);
 
 	return 0;
 }
 
-#ifdef CONFIG_PM_SLEEP
 static int ep93xxbl_suspend(struct device *dev)
 {
 	struct backlight_device *bl = dev_get_drvdata(dev);
@@ -111,14 +101,14 @@ static int ep93xxbl_resume(struct device *dev)
 	backlight_update_status(bl);
 	return 0;
 }
-#endif
 
-static SIMPLE_DEV_PM_OPS(ep93xxbl_pm_ops, ep93xxbl_suspend, ep93xxbl_resume);
+static DEFINE_SIMPLE_DEV_PM_OPS(ep93xxbl_pm_ops, ep93xxbl_suspend,
+				ep93xxbl_resume);
 
 static struct platform_driver ep93xxbl_driver = {
 	.driver		= {
 		.name	= "ep93xx-bl",
-		.pm	= &ep93xxbl_pm_ops,
+		.pm	= pm_sleep_ptr(&ep93xxbl_pm_ops),
 	},
 	.probe		= ep93xxbl_probe,
 };
diff --git a/drivers/video/fbdev/ep93xx-fb.c b/drivers/video/fbdev/ep93xx-fb.c
index 801ef427f1ba..702f50648b0d 100644
--- a/drivers/video/fbdev/ep93xx-fb.c
+++ b/drivers/video/fbdev/ep93xx-fb.c
@@ -19,7 +19,7 @@
 #include <linux/slab.h>
 #include <linux/clk.h>
 #include <linux/fb.h>
-#include <linux/io.h>
+#include <linux/regmap.h>
 
 #include <linux/platform_data/video-ep93xx.h>
 
@@ -109,8 +109,7 @@
 struct ep93xx_fbi {
 	struct ep93xxfb_mach_info	*mach_info;
 	struct clk			*clk;
-	struct resource			*res;
-	void __iomem			*mmio_base;
+	struct regmap			*regmap;
 	unsigned int			pseudo_palette[256];
 };
 
@@ -122,13 +121,16 @@ MODULE_PARM_DESC(check_screenpage_bug,
 static inline unsigned int ep93xxfb_readl(struct ep93xx_fbi *fbi,
 					  unsigned int off)
 {
-	return __raw_readl(fbi->mmio_base + off);
+	unsigned int val = 0;
+
+	regmap_read(fbi->regmap, off, &val);
+	return val;
 }
 
 static inline void ep93xxfb_writel(struct ep93xx_fbi *fbi,
 				   unsigned int val, unsigned int off)
 {
-	__raw_writel(val, fbi->mmio_base + off);
+	regmap_write(fbi->regmap, off, val);
 }
 
 /*
@@ -464,13 +466,20 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	struct ep93xxfb_mach_info *mach_info = dev_get_platdata(&pdev->dev);
 	struct fb_info *info;
 	struct ep93xx_fbi *fbi;
-	struct resource *res;
+	struct regmap *regmap;
 	char *video_mode;
 	int err;
 
+	if (!mach_info && pdev->dev.parent)
+		mach_info = dev_get_platdata(pdev->dev.parent);
+
 	if (!mach_info)
 		return -EINVAL;
 
+	regmap = dev_get_regmap(pdev->dev.parent, NULL);
+	if (!regmap)
+		return -ENODEV;
+
 	info = framebuffer_alloc(sizeof(struct ep93xx_fbi), &pdev->dev);
 	if (!info)
 		return -ENOMEM;
@@ -478,6 +487,7 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, info);
 	fbi = info->par;
 	fbi->mach_info = mach_info;
+	fbi->regmap = regmap;
 
 	err = fb_alloc_cmap(&info->cmap, 256, 0);
 	if (err)
@@ -487,29 +497,6 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 	if (err)
 		goto failed_videomem;
 
-	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!res) {
-		err = -ENXIO;
-		goto failed_resource;
-	}
-
-	/*
-	 * FIXME - We don't do a request_mem_region here because we are
-	 * sharing the register space with the backlight driver (see
-	 * drivers/video/backlight/ep93xx_bl.c) and doing so will cause
-	 * the second loaded driver to return -EBUSY.
-	 *
-	 * NOTE: No locking is required; the backlight does not touch
-	 * any of the framebuffer registers.
-	 */
-	fbi->res = res;
-	fbi->mmio_base = devm_ioremap(&pdev->dev, res->start,
-				      resource_size(res));
-	if (!fbi->mmio_base) {
-		err = -ENXIO;
-		goto failed_resource;
-	}
-
 	strcpy(info->fix.id, pdev->name);
 	info->fbops		= &ep93xxfb_ops;
 	info->fix.type		= FB_TYPE_PACKED_PIXELS;
@@ -569,7 +556,7 @@ static int ep93xxfb_probe(struct platform_device *pdev)
 failed_videomem:
 	fb_dealloc_cmap(&info->cmap);
 failed_cmap:
-	kfree(info);
+	framebuffer_release(info);
 
 	return err;
 }
-- 
2.34.1

