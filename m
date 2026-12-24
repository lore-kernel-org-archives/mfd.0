Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097641;
	b=wvv4fFIevumRYcwKbw6dmW6p2KNGJP/T5JSpDJHTeVpxsawoP2wqjQ6zaG0LlWAsQuN8
	 qzGtheZTb87NPY2wXzl3uwE0TLZcF6Bzb8w3HYJXO4jfkLXfypt4QflzJyCn2TNg7t4fQ
	 qUQlhpw1a/O3ExmxzK7M29/w3BAH1+ql1bWyil/hr42jl7JZ/LDlt73tLSBArJc0oBBOj
	 80lSsfGTAnLlFXmLyWE7Hndjrf4sd6LQVi7UppRt8/BubOB5AKKh0tO6wLRQNvdIMEG4Q
	 yhNYrKKxbb4VB2JsTgPcjOgaBNP8C6qrTh0BdrSIghSsGo15wJ4uWNIGI8ELmTyvF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
	b=w6gwKCokiPhRdRW0+2WqMgvOWT9gfWFBFgLd6ZyU0ZzD4HOixnQRQYw0XQZn6aSeinak
	 OfG0p+/CQoeXj5xgmZbVdD6+47k3tE+0/Pa1b6GhkphdyvHyLwidF8YArBxSTFYcurSAJ
	 MvM0gtNvF1oxYLlZESSpSX+XZ6ZMSaCFbfr2T8y1qPx0ew1wz1kd9Z4doMmdxdeLjeYMf
	 eJN405lYivVyBex7Tz+DPuqbfq5LkPHtlaS3N5IlRCZLpMqqr8TutHeqAJAP/KsGu9tfB
	 TetuaQjjJfrzYRvfxAIsjCPJ51ObKOR8rZAkbnMFWTMkuwxqocnghSpYQuLoRqPm4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7nf5kgy;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3115C606A324
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3115C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7nf5kgy
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1822723eec.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097639; x=1798702439; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=o7nf5kgySfL506Jt0BSmKvA1tLfUhJ7dtxyCkHKHh7AZC2sGKMyUOqGtpAVGkDI39h
         z4l+b5n61eDjqiZupZbLo+mfus4XqT1aQeNdKBuXd4RSxuMfUeJgsTEUzruajj+BBjOl
         Z2azF4nhf/J0w2oJOT6iHH+FvGa8JVL121FQvBfsu1+1UuVPh9x1kK5hxfI7TtmaSMAv
         PHLR06BujxS7INTuVcwkrGiStVfUS6TijO950UETurIq8aG1qWkY198R441m20XftMA6
         n3uolBw7iWRKuVCK7BualioBwKrXZgoeXuTM0FM8cj146vji4GU0gqcuT//tuXr31/Na
         KMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097639; x=1798702439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=lMKtzV0cXn7QmHIiBBN5qjb5ep5nmExGH3w3cv3HDHvJHGvoSQa8vz1uDOd/zw/q8J
         pv72MthpM68Qwg45WHWIOlJYVTiDZaQ+eAJQeuOYhj7/S4rIod1lHtnrfUBxbkaLyfIH
         Ke5E636np2KYhfOHLIGFin2qbPdOBPGyIFHVJt479ZUqocOvWQEalTSQjXNMFlXS1p3Z
         VLVrAF00wy85+PHstBWJGdyiuS2NE9qcmtI2s1ZCRfXdZt9WgOgeGh6qSbrPVjA4veSf
         C0mP3L0k6uL5aP1VKvGjFxyth31N1eF0vtGjP6vVqFfC1GIkm+DjhUJrAPMgcln5bskF
         HyEQ==
X-Forwarded-Encrypted: i=1; AL+hErEjnoy5gNSEP4J51atjpQjtQzVgn9e0XM6WOtO+xZQCWq4SVg2Q2Yd3f7jGsrR3RNsSTXg=@lists.linux.dev
X-Gm-Message-State: AB4q+uGxDjb8o8BKpP9kVVCwbi3zFNquzUNP7hva/G9QiYOZx8sFdln3
	gEvtzJhmWwncEP02m02PXaR7xP7T79C5bj6LOXf2vvnSEwB3oI+QjFwE
X-Gm-Gg: AZFdTZeip5Fls4DeXP/fml9Et1qw7hoL0PvbFvTbSI0LBNHMg7fiqY8SDGA05o2floF
	p54ZPSZjv6vIUySu1KmdlP+ZUkbk0pm4aOl/CKSw2R6V2vqEpEuoVWPakP6H6GIHnS2gdTeyARi
	DNlztAhnoYMKPv1PHHoxgrdVT7JrXjDinDWcoJk6soVBj7pYT6Y6rvbIY5ON1VSmybkMcrqIvkm
	Uqe8VeyE3tmMmR/pjXKyf6AJRqsBssTAa0nQ1w2TUgq00dWN4Z71r8xqOkSgjXM2U83hciDApN/
	SafxWN1wZQlWJVOCtQC/4QQ7Q1GDKSXs7pK+y4H4WkF3gZM5MUBF99eaXAMz/281sAWRIqdc5dy
	Xn1R3wVUoAxiuNDJNVn/qOnKJ1ORuVTuHTcA0spRZdVxdY6uUR366TgLVPXpjIveMpvDSGZJz+f
	Vg4H40quzBb/3dLq20LcC2kxpAuCkfyBBFEXiaa0WbbmOFH+865AMmTC/9r9oMTcQ3r5dKz/Hdk
	3GcV1ebLV6a/tTBri0bD2cedGh5tN8OCT4IuPkqkLetIN8HpCoEm0sriZGGVDnRiORqmHpUiSf9
	jO4cBRT2Iuyr/2frGVkGkVGiV96E9BhhqDesL5NKVwEQIxiJ4sFfdUU+EOPTeg4uR7XXltKjywU
	TkpDXftnzcam4fpzdsYpZqE0GPn59ndzoGpy/Pqpr9XyxZTahX4qGzP9+EnHV/fBqcQ==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr11661489eec.20.1798097639059;
        Wed, 23 Dec 2026 23:33:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:58 -0800 (PST)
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
Subject: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:55 +0800
Message-ID: <20261224073316.285601-4-hjf3108@gmail.com>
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

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 7 deletions(-)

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
index 9a631b7b0360..d95a4a52b265 100644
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
@@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };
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
@@ -205,6 +232,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +241,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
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
@@ -229,7 +260,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +291,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.53.0

