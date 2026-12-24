Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097666;
	b=TfN3SohoGRfOduzJ0qn8Zr9FzKWUJTZrbaLp3Frx1GmJy6u2q3Nyky5gCH6+01xsBNJJ
	 XQqEvEXk8EItEnD6k9TJAydy9XboWShXcQE1+gFpkLYwMAq/l1fscdMw0klWs6gn59ANo
	 h9Nylck4LFgtDQ7zVE0DDOCCo77zWNLvO3Y1BviAl4gw/cVzODQpAsOCz/5We+MQ3w4sd
	 VS2pIl0dq47YrAtLxgyrQqnTvVpi5g4TjvSafpFthy8VAWQ2FlE3uOv7EkZDik1lct4Sm
	 HAA6AFE+fUzuofjmPpqF739DgkUSXmrddrKah2D6h+513b0l1IiX49kN6oMSceeRBJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
	b=Z485svlI+xT/cWh1pWN+QBRBJtZISk5k6esUu7bEbZXFgELHSA0/tzaTuw+avqg7+Ney
	 mvePeZ30WXAKvvFAx/90CszVBVBAbgLbuDGcMFvVod3bYOke6NQVsMSzvRQpFNAppvRCV
	 mkbZijswLcA7u7cNV2rf0CEGclWOTSf0hoL9orC06OV79p576oEiQGCrD9+123j5hEhed
	 hhBv6FS77KSd57z5y6BMmEGt1jaQrYdVaFCsD3sAT8zVoc6ocEZD2YfseNvTPX3sg03KW
	 xAAr5r1Te9CKKCbp8vAxghzO+9ZCmnileZwq2euKt2kECsipkjxmz/Fksb9ai1k69Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm0OSFtJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23211606A322
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23211606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dm0OSFtJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2788387eec.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097664; x=1798702464; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=Dm0OSFtJj6Lz14iWU7zMkim+v261Q/iNak0vscyhMjdxmjVdmPoavnslUMZKCY0IAT
         8AS5voy2Md1I0xFWHLxk4Zslp/XyFoZ1xWQPAaPMjfmegEP00W5eTQq/822PEbPTyJkX
         hrRBykD4gT43hkSpG9Hzt1D9RcFul+gFmzj/ifUvhIWjChIMerYq3gd2RhgNybM260Hq
         I0QxjK+CdSW+NWoJgWimERIDNz3XpVKaWA+kdb+Cw8cMLwqcLiIWTbh2IM4UtIxFWBeo
         DUNU8KrrQP0ONQjKjZWz0PgcjgZ9ZjjT4xiXxqp+FpCfOaDF4xrymYdQtP4HJH6o7Mjf
         11jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097664; x=1798702464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=dx2fPWwoQz28gI+MAhA6eUmqCnp6ZCnrr0h2c/RCxjpT7KlwDt3t2A3p9uXqcrH5i4
         1Xg8SinMEUAn83YrMYzNHBiKAecd6/9Licgf3iVLak7ZjQo/h/IY7JA5KtWLVjfzkN/4
         K8jK5Nf4E+xiqPQQCg0MozCQW55XacaLkT4pXAbsrL97XwhxmdjHG6h7POa2WeLSI56J
         kOZx9EgiIYrLdEgbFQBVv3ugDp/A1mhBqDTbNPInmxr+KXAVF1ZicrlepKkjot1Qf+Nm
         3Fk45XUz/ci4vjVocgME3oZtsFA0JATA5WC1EumzzXpJ+dPLKtwF0V43ukxbPHy0BlX7
         OQyg==
X-Forwarded-Encrypted: i=1; AL+hErFtQRQzCGLCSYCBOk6t7u6TUHwb991IKDEexKzXHq8YI1sgMuBoUaev6ws4cBnrI0syYMo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbIK9U5cLZvenB8uwgP9cjmyvVVGZAuKLlyZgQFaqL06c3tyy2
	Oxk1alD437vxIgyx13eQh1MZ4a7nCCz/SZ3Y+75eSWVchxxnceXmlNVq
X-Gm-Gg: AZFdTZevjpm0Xoj+tjzPRhXqTc0Ts+XwpAE4cRZqApjL4Afk6FCURBvAXNvTSgl3eMe
	/mY5JC9Ec2ZuLg+9E1V7N911qDqFWkaGxWr/u5HInxwGuRydfRFhUzOo7O/sGgUKiAJfJVoxPjT
	OFAzQ2LJG20b6dQDv1jYiuq1rpND++09d462qx19OmS/mnwlxZo2DkNowAwsTmTMF2nsBk//909
	cMS2pCReAczwpko8iwyzLaMZ0o1gyT7sAMlTCdI0KYA8CPGVptRESTlhHPoWreF3jO1NMNnFXAU
	cNFL96EDc76lLfIFiK2JKrR6yHwq+UY/lyVydxO7vlgtD4GTbcnOEnIqjTQtf7d4L4c15KQJtsk
	3t4Tx1uV1di0FAugkdCleV6gmmnjyg5/UsHGLrxDETNseC7+0euy+Ss42AxOl4ty49nxbDf8VH/
	igrij4V1jS9WfAgFvLssNtiJuP/4KJKJNY1LHgC3Q2IlEX3CHNDUOpoaDqYpzeadKlMfTc5kjOP
	sEiweTolXPQgaUzvtNtp4+OKgGHQRn7zeIWomLsvV+VTb12WHV9FszM/vX5ptYXPGpi8nAyXSUc
	hg1+hpehv3g9C0jy5YmuapuiIDVl3NPScVTdXMpVKWfVx90aR48a7lhGUI21d8SKpZky1sooBml
	op0pkUTGOmKXA9qrxD4yZxXFmQpRvm1VFuXOcZRwQJyn3986uAVLjDMC6cvQ14rw17g==
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr10437085eec.20.1798097664126;
        Wed, 23 Dec 2026 23:34:24 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:23 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:57 +0800
Message-ID: <20261224073316.285601-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/clk/bcm/Kconfig          |  3 ++-
 drivers/clk/bcm/clk-bcmbca-pmb.c | 37 +++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/bcm/Kconfig b/drivers/clk/bcm/Kconfig
index 58f815383886..5c432701a303 100644
--- a/drivers/clk/bcm/Kconfig
+++ b/drivers/clk/bcm/Kconfig
@@ -7,7 +7,8 @@ config CLK_BCMBCA_PMB
 	default MFD_BCMBCA_PMB
 	help
 	  Provide BCM6846 PLL output, Runner, crystal, PVTMON and block-zone
-	  clocks through the Power Management Bus.
+	  clocks, and the BCM47622 PVTMON clock, through the Power Management
+	  Bus.
 
 	  The module will be called clk-bcmbca-pmb.
 
diff --git a/drivers/clk/bcm/clk-bcmbca-pmb.c b/drivers/clk/bcm/clk-bcmbca-pmb.c
index fcee63e2ffc6..f82f0b2519e0 100644
--- a/drivers/clk/bcm/clk-bcmbca-pmb.c
+++ b/drivers/clk/bcm/clk-bcmbca-pmb.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 Power Management Bus (PMB) clocks.
+ * Broadcom BCMBCA Power Management Bus (PMB) clocks.
  *
  * PMB transactions sleep, so gating uses the prepare callbacks. Firmware
  * also uses these clocks: leave prepared clocks running and retain PLL
@@ -13,8 +13,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/clock/brcm,bcm6846-pmb.h>
 
 /* PMB register offsets are in 32-bit words. */
@@ -64,6 +66,11 @@ struct bcmbca_pmb_clock_desc {
 	const struct bcmbca_pmb_pll_layout *pll;
 };
 
+struct bcmbca_pmb_clock_data {
+	const struct bcmbca_pmb_clock_desc *descs;
+	unsigned int num_descs;
+};
+
 struct bcmbca_pmb_clock {
 	struct clk_hw hw;
 	struct device *dev;
@@ -299,10 +306,25 @@ static const struct bcmbca_pmb_clock_desc bcm6846_clocks[] = {
 	PMB_GATE(BCM6846_CLK_BIU, "biu", PMB_ZONE, 1, 39, 16),
 };
 
+static const struct bcmbca_pmb_clock_data bcm6846_clock_data = {
+	.descs = bcm6846_clocks,
+	.num_descs = ARRAY_SIZE(bcm6846_clocks),
+};
+
+static const struct bcmbca_pmb_clock_desc bcm47622_clocks[] = {
+	PMB_GATE(BCM47622_CLK_PVTMON, "pvtmon", PMB_PVTMON, 0, 2, PVTMON_CONFIG),
+};
+
+static const struct bcmbca_pmb_clock_data bcm47622_clock_data = {
+	.descs = bcm47622_clocks,
+	.num_descs = ARRAY_SIZE(bcm47622_clocks),
+};
+
 static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_clock_data *variant;
 	struct clk_hw_onecell_data *data;
 	struct bcmbca_pmb_clock *clocks;
 	unsigned int i;
@@ -310,18 +332,21 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
-	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(bcm6846_clocks)),
+	data = devm_kzalloc(dev, struct_size(data, hws, variant->num_descs),
 			    GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
-	data->num = ARRAY_SIZE(bcm6846_clocks);
+	data->num = variant->num_descs;
 	clocks = devm_kcalloc(dev, data->num, sizeof(*clocks), GFP_KERNEL);
 	if (!clocks)
 		return -ENOMEM;
 
 	for (i = 0; i < data->num; i++) {
-		const struct bcmbca_pmb_clock_desc *desc = &bcm6846_clocks[i];
+		const struct bcmbca_pmb_clock_desc *desc = &variant->descs[i];
 		struct clk_parent_data parent = {};
 		struct clk_init_data init = {
 			.ops = &bcmbca_pmb_clock_ops,
@@ -330,6 +355,7 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 		init.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%s", dev_name(dev), desc->name);
 		if (!init.name)
 			return -ENOMEM;
+		/* Only BCM6846 has a Runner clock. */
 		if (desc->type == PMB_RUNNER) {
 			struct clk_hw *parent_hw = data->hws[BCM6846_CLK_RDPPLL_CH1];
 
@@ -362,7 +388,8 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_clock_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-clock" },
+	{ .compatible = "brcm,bcm47622-pmb-clock", .data = &bcm47622_clock_data },
+	{ .compatible = "brcm,bcm6846-pmb-clock", .data = &bcm6846_clock_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_clock_match);
-- 
2.53.0

