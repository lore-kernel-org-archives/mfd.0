Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898754;
	b=VktFCeZ8566sKAEDE0VkB3CL0WAeUA/l1WltU0eDhLOU+YEtvH6dxon563qAIzghr2Oi
	 urta3NLriasP5q7LAvapP9RkOiSSM+iDBfAOtI6iIR97TqraD++xVFGxD4VtwV9R+Gv5I
	 VAqgbAm/9+OOo6alBCYFl49YoVAtiMPzC6FM0r6yMmTrRkcksWu5FBtPXCQZLJa66tGiX
	 Vb3OQLKAHqqGS0fmI/iFdf2BIhjxbUFMsTAvExwr53jdwWm/Ml0jPfJDkhR7Xtiorgg6J
	 pq6mZH1f6neqgbzJggUqyoQYwNv2yjcoXZNuza+NQyUaZf6VWB2RJdEb6Vvc6faAqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
	b=3R/h7zbz6IEAkuQyf7CDxKYMa8AjRBDEFHE/L6VfC6G/oEPciJoXP/wtlWa9SpNJaJbY
	 x0OSCamj20uFwkSm9cG+G5WgO+66Z1kj9hMFrRoITnKvcE784U5SJ80SDCTN7Kjm2kdbL
	 nRQJSoFvSFk1H27Aeo1EKZ2wh9c9a6kJTANJNvAdPcpnAn9Xyf1sIgVqRyjrGHdr+SBD5
	 PYK9bIhXHxkDiOlKQPCZDnoHRO5Gd87GFBofwqacURP1k4F11XIameIerWu4wxoZdNs3j
	 R7IIKGEihiWW2dJwg2v1xUxqXizHg0hTHl+wnvBIrQbAtOt037YD5OEYSSYQbtcDIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+K0bnaX;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49B2606A688
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49B2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+K0bnaX
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f717c964faso74883185ad.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898753; x=1799503553; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=u+K0bnaXR158Wu70jemJs+Llo27vmanwPbt1Norro7+glCXFMNTh2lKAVh1gKiCkL7
         PQPWJ8+FTmKJwQgQmS9C4wg47AgJLGIaSi+tXbeP+fx/x+kGaITT0bsAe8/vQMITH7A5
         Vj3Ng27ovZsY4jYXVh+fphbXlnvdeW3DWnh5mRR4r+DWYCPq2BbkQDhg1xNCZpDcC41Y
         v4E4PD7naoJ4qohZZbbMGy+X6bIR76tJaI+88CamxlL8f18DBuazo1YL5TZTcQGb8PnQ
         mQ2RrrO04nrZoChluU36vgtZ45YFet9Y2QDNppBmY2wJapijdktQN1t6aB25kFygRVgT
         wAWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898753; x=1799503553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=Xd7NJIRIXeAIeqLDiO6LgNwCl0dlV7UpPcNhYNR8VnMndUank3Q7ImAScfR2yid0Zo
         ukouVBEwdawRElQsrsVETBrLDfesQrtyxwDM6OYoxry05uIRUPQraMLtUqcJfnV37eaN
         TNz54uJtbCMeJi6zRNbBW7URaPQ1Gr6tZppR4boeBrjZq3AmZ4nU8wuW96yOCM/xuS5L
         Dvm8t0Mon9PZ7HmsXRQM03z4g9rBw9MSmwDeRXvmuA/XaLq6TJwUkKt4UdDrcuoB3HMN
         0OiIrq079Gx5pfYa2SGoYDprPfOz75KU3UWwkpWLk4jFVvtBcxHDc/qoMlHjlCUBL8Uw
         a+sQ==
X-Forwarded-Encrypted: i=1; AL+hErEUH33mMWRSP6EwRWLhW3Z4J7oawTLp+CezEJu7BEcipDd6HAOB3rvKGTxpsBLjq9AWbjE=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+BLnnhE6r/0A4+JgkOyBOpfhR1hiKEiqtlxKuxpdCqaP/aiZj
	kvldH2ZBpMxMpAsOOrunPDnYIWRAn5E9ZXh0viS937vSbbBwiRoHsdaB
X-Gm-Gg: AZFdTZd/4ohNXEQ5+uFEAYy3bvjOJfck23ZblAfLMONUbevjHlnbFzhrGqaXXIQD0QC
	bfC0FIJPYtc8wVVRyLm+x4I4Qv2qrsOUS8lCj6VR7kFKuYIQ66YBtv62Xhhsu/yNh12r/pB7cCa
	U9dPYxJo31hHxy8IXSEAmKHpnaqWExEPo7AJ0l74G8piF32Tmdx+Hy/B18BzfLNOwXzZ/fkWX+i
	d+GGTJ7Dwe3O4ESgwIjtuG89IpRI1w2F1oEQbLO9Aw1eSZ6SY46rU4tn5RckpIRuOIY8UJpRTtf
	jMfsuJvtX2nB4w/8sdbuP4DqT6g8FN08GtacD34ErNrGnyYEQTsfafRIJEe35Okd8gx5wjCX47S
	NdhkcXubDF3AYBa/lDjSVKznOkfAtLipz3D8mmCRxQNxpsYbHY4Rs8Dqr4BvS/MC5Ti2AtQfwMY
	aWyD7Hs8HIE41bRB2wkBxwxMFrv2NBkz+efMTLbl/R5YsvQjlb4laOZsRWKn+y+E7IPOcq6tc73
	tqwO15rEPhcPJ76wgcaE9gfeLYo5aBHxjXDGaANUWFhCXU+y/T9dDQ1NzFGE6AOy+ylEGKil2uN
	3RxQrig+nXXhdtCDA4PaGAp0Gn4pF7rWc9lHk81uZR3kbxcPiqCAZXnrLFrOTq+ZJm65ug5AGhr
	5I0jqJCtCR6HOj1VVn/mgM50LcY50HbooWC0/35N78rAwkJqW
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr234810795ad.36.1798898753017;
        Sat, 02 Jan 2027 06:05:53 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:52 -0800 (PST)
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
Subject: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:00 +0800
Message-ID: <20270102140417.1204477-6-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

