Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898738;
	b=suw+zKh2LRR9ygKsVjppGCxKaKCbvUVCJ6kVCz+LlJNuGJCllquB96gOWuqYcgbao+/0
	 jscrKkfydv3ZuU/BxiauhHuYUA+y4JxWYsB2OYvp3i8BV2+K4WW2OQVbSRRopHuWIdqpF
	 WL8FZZ/p7PfZ1pkqTfZtEQOCwvskQkXs6IacAbtMElnv55/55rg9YQ0mRWkLI8Xx2aJDR
	 TDQTwL9aVeCy/zXyvBVuMSRBq6Xr36P3GZbZpc2ilTniNeX6tJdSAR8T8txE3TqUJbcy5
	 RRwKqmFdbrXzKKF7cyYwKUJumj150Q55mbO+517f2RnovfU2HZyR0qLnDqtetUvD3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
	b=v0Smd6Pxd2Yi2USSKHZM0HFRtbumJdmQkbdmObTe8M+TILRHJi/ur96shmiLH/Yv36lU
	 YXE0tGNLsu/Vx4G1SjSmm3rO0Flj4SPfj8u6Z0H1EeGLvZJE7Ar4s+nkw7p6/3js++jyZ
	 UmZjU7lyXGpIndhG//BWeeKnbuQGGcqSzmcOTrG/i/gBqfrbkGTZcnGfh0ogd+Voj7Oph
	 RaKRibPpr5LVUvAnl15uIoRNkjgGileSiHWefodgsL9WvugNQw3k8O2kom0vgOdciP2B7
	 cYwBXkVqyEpOi+TtXqCUhhAAz6RVaF3wsNOMbiSVbyPL+Pn5h35WxnWCShMrEQNH+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0cRz+Cx;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BB2606A684
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BB2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p0cRz+Cx
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f715e64388so53952085ad.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898736; x=1799503536; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=p0cRz+CxJYRrLzIITrDzmBjqBmpzr+f2WVSFYKwIRGNm/2ZB4Qqo6r2Jh+rl+c80qU
         pgUwYPtMPbOIIurxNuhhMNTzPd25T2/jvDS8ao8wDLmhh/4FpByo277YiUbNz+OaMYjk
         CFt4VgtktCp63AZOa2bSFfi0Ibqp5+OGVzUcGdB5pgo7L7djSejJEnJiGSavjwWpoAdQ
         Im/Od1DwilcP6Zf+MbqetsVSs6yNNn8gTJEeA+tmOEZFX89abxhPHKKdRvAwMOT3yU5H
         cyjyAQ1ZUrCo8DJdkyxbIE/cM73XYGzv3S66tkD1Jr1xtQW8G5IIxNKkTP/BciTDPbwA
         x/6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898736; x=1799503536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=qz5B7co8C5g6A9sSLQzcKATL1Mq9aXcTo0+JPglzvRpJ7uoujPCgDBs4Xv4UwS1Ipj
         j2kOEeFvJ9wqTpnGHY5lYsmkHt3X9A5PKPAdmEjgVXmjUUKFM0Z1DZQVW9JrSG7zOdOj
         ij7DiW8cWyqjzIIEciTUxWL+Sio5+/xT9oJ2D+GV1XO00az2zQC0HYtTHxEnOSfkQOhp
         deURxBYDCu3VJjKtQVfMCGuniGcMzpMeeoYIrP+D5SofRkDVTLEl9vBFJZFhdAI+q8pX
         qZSTFGXHCUpM+28L0MMtsLMw/4a/xxocbL174mJ/DS08Zt45ORJbSUYhiKwMZm4MCC5v
         QoYA==
X-Forwarded-Encrypted: i=1; AL+hErFoypHGuMg/hITD//OUQc32qsg7x7L89uLf/bitRslkeHa1sfuUaOlV1gIl1IQDVAAEok4=@lists.linux.dev
X-Gm-Message-State: AB4q+uHI53hZobxqxwg1gGIVFk15RbzyL9VDrNjVlbCEzYja5YvMwEtf
	SW275sd5E7DhjXqxq1hJge96N812oZXIYYeaCUGyFcI9DyiOioikt/Vx
X-Gm-Gg: AZFdTZfmEVnWrd3k66CpR0hyKSIkUBkgZAwqAanIIGjBc73Tab3PQ3WTIvUw8OjqmkP
	QCCLwRsr9JdoTeUdO/dmcbh5i5l7PuvHfPRNG9xHvTG6xHEYbHbCPAzqybVXLAPemCA4Yy3/XbL
	cDxuibXLdGVVe1Xw1Yc/37r0dyep3Akdnv+woh/v1+kACJ5GDvc6INbac/y3ZljpaHFJyqdK4T2
	MzSoit3sDK1zyw+wSFX76ciNNW6eJ+PiKrAObZcwSWLmx89ka2gM+u0N5cX2M6799ekddnMwJJ9
	uCJhantHk/bWn6iT0j3ts+MGQEOCzcN61MFsNx68BHA5nbgrEOprtLkAQOm5xChBAaC5UX0aDOh
	wKzWZz1RvjxslNL39OV1aodj9G23Stf8mYy7Dpa3N1QEwjxmbXZO32ZptIWU947uBMSF8RqWyYZ
	PCPPqFwCP5UA3cXoNcpZ9D+ZOmoq/yRX9F3vRwuSNjTWEM5lQ6+JBXWUpg0j3OlVw7YDiPakgri
	qHtqV2a47nokjAOhGcV+wTWliKbnc6QKZYNf3JfXRpNJ0HJpmiJw1uuBbUTmddnV/EH59HBhIvx
	V1q5BYXhBB45HeQW7vsZEFZpRarhH6FBB73Q8iyNuKCsr/TZ9XuNKy+qguSZmQEYNWY7pths11B
	ITicCosE6uL6GEn1HhipaHkLvTTuUGA/zXJjLp7BbyPQd9kbKgA==
X-Received: by 2002:a17:902:fc85:b0:2f7:7005:bafd with SMTP id d9443c01a7336-2f7722eb4e8mr306831895ad.40.1798898736384;
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:58 +0800
Message-ID: <20270102140417.1204477-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 44 +++++++++++++++++++++++++++----
 2 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
index fb0c2baea156..66b92e875490 100644
--- a/drivers/pmdomain/bcm/Kconfig
+++ b/drivers/pmdomain/bcm/Kconfig
@@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
 	default MFD_BCMBCA_PMB
 	select PM_GENERIC_DOMAINS
 	help
-	  Provide power domains for BCM6846 blocks through the shared PMC3
-	  Power Management Bus regmap, including the XRDP packet processor.
+	  Provide power domains for BCM6846 and BCM47622 blocks through the
+	  shared PMC3 Power Management Bus regmap, including the XRDP packet
+	  processor of BCM6846 and the SPU crypto engine of BCM47622.
 
 config BCM63XX_POWER
 	bool "BCM63xx power domain driver"
diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
index 9a631b7b0360..990bde20304f 100644
--- a/drivers/pmdomain/bcm/bcmbca-pmb.c
+++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
@@ -1,16 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
-/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
+/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
 
 #include <linux/bits.h>
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/power/brcm,bcm47622-pmb.h>
 #include <dt-bindings/power/brcm,bcm6846-pmb.h>
 
-/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
+/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
 #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
 #define BCM6846_ZONE_DPG_EN		BIT(8)
 #define BCM6846_ZONE_POWER_DOWN		BIT(9)
@@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
 	unsigned int flags;
 };
 
+struct bcmbca_pmb_power_variant {
+	const struct bcmbca_pmb_power_data *domains;
+	unsigned int num_domains;
+};
+
 struct bcmbca_pmb_power_domain {
 	struct generic_pm_domain genpd;
 	struct device *dev;
@@ -86,6 +93,28 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = {
+	{ .bus = 0, .device = 1, .zones = 1 },
+};
+
+static const struct bcmbca_pmb_power_data bcm47622_domains[] = {
+	[BCM47622_PD_CRYPTO] = {
+		.name = "crypto",
+		.blocks = bcm47622_crypto,
+		.num_blocks = ARRAY_SIZE(bcm47622_crypto),
+	},
+};
+
+static const struct bcmbca_pmb_power_variant bcm47622_power_variant = {
+	.domains = bcm47622_domains,
+	.num_domains = ARRAY_SIZE(bcm47622_domains),
+};
+
 static unsigned int bcmbca_pmb_zone_reg(const struct bcmbca_pmb_power_block *block,
 					unsigned int zone)
 {
@@ -205,6 +234,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +243,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
 	onecell = devm_kzalloc(dev, sizeof(*onecell), GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
-	onecell->num_domains = ARRAY_SIZE(bcm6846_domains);
+	onecell->num_domains = variant->num_domains;
 	onecell->domains = devm_kcalloc(dev, onecell->num_domains,
 					sizeof(*onecell->domains), GFP_KERNEL);
 	domains = devm_kcalloc(dev, onecell->num_domains, sizeof(*domains), GFP_KERNEL);
@@ -229,7 +262,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +293,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.98.0

