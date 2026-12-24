Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097630;
	b=pt8kOFlxQtP4t4kcDiU14w+UEoXYgJgPgG/WIkOrdCVDLVHu9sO5rj2s1vHUKvM7vTuW
	 b48xoOjx2x76aggbd3nk+wntgF6CP3LXkSgR1qCwJco6miDbAORj0N0tzlR5uVcAdBQ8/
	 ohSblpAlCdIL/3JBjlQeWE3uybyJ11bKKhhwmuZAS/s+0jdbgHRC1GbYvo5CyA6enCktS
	 ouWfCPIQYIyTyy+zZpYLTEFcSTlhP8tvt+8LF5w2gT4moAM1Sf/y6gVg+1Tg/z2ccJfE7
	 6+WEOfXiyCVDHo5GiYjvpll6kTv6a+zb0ebm+s99GY8hsTpEVSxbYzl9HB3L7iYAOrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
	b=CU/aAbEl8q1pYXE6sDJM0sAo806vIPjoLG4aZju3Y++UYNDsuy6QA9XSWH9HnVup0goI
	 d823eNIR3LJRy3jlmgi2JsPKYbhFld5uK443sn26KNWtaS49iN/AV7i56PfgEU5jcThgn
	 CmE836QsCKqpY7JwIrTVz9MC3Zd8oG2C+cKuEhHcE3RdUNyz7uL+HqH1vLsmuDKl2HwcM
	 4OoHSHbgjkx/Th0b3CYPiMP+9K0XSVuzr5d0kMl1yUlHSmunaLiMtpgiEgwovx2qTJhHy
	 heqdta8JjsRr+3OMmYU5wjszmSrqdcls2EVYv4qNKtl6L74rhN69JZonkJWybsbcKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivLg1VZu;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647CF606A324
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 647CF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivLg1VZu
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so3594635eec.1
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097629; x=1798702429; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=ivLg1VZu9Q3EuoJGjXQCkSYQ9jAxpPowZPKk+vRfzxyfDCCacaZkgGHBW2KAeXGOM/
         UzRyKFBDMlmOwHXNcxsnbkUN6NaALb8yoTuVWnvFrw/YaMUTdEWpjzXfc9XH5aHfk4o7
         6HCqdeqzEzz7TeamSNSCBqMMKBN/P9Y74c6kUK9GVn0D8JJW9f7/cUMh1RBM/J4ZsKXQ
         3mWHQR6ylR9X4WhTEsXGam9EjPU+r2uZ0ILCxCkABnIkCc6QSie8qJLHw/OVO0eeWtsf
         5wGnqqbK7vWX5+2Ufao+Tx6r5RwBmn3d2RKgrwGVrJ//WovliKiwxuVv556IKLGBLB6k
         oFVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097629; x=1798702429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T1GX+HEFkF1Ixo8nbxukoIGodZs6g+Ci7b2/NcRvagc=;
        b=lvLfOG0OE5n4LMSy+QtgsqGZH5OgR972ZolNikCqbEA88m9Pp6Jr7F0rv+QCmIdQ9V
         B98kblwMsZA1YTs0po3qjvk9Fu3H7IGMapdVWzKxG65t5fwD6w3tnOFjaQOD0kzLxDYz
         I70zwGvEOk2ncYv1oGD6ib78MK1m+ON+X7os3xxPgMjhuPPzFSZgEsj1uov8ZQ40JJj5
         83hVsNrVWXAbzrKvYwS8JPE2ftaAZOwz4QRxijwQN8l+YOjZb9Dtf3rbN4b0H+kqfFy6
         Od8sbEhs6DDChMtVNRl0zrT1MgykdRFgHgMDjy20yR6qIEtwTgu5+pueS6FOOLbovCU0
         Zusw==
X-Forwarded-Encrypted: i=1; AL+hErHNx7rUvOnWAczF1033mKGdGD7crVkdcvpmBccn+YTvAY08uhVZRiKsyYVkfn260PPggNE=@lists.linux.dev
X-Gm-Message-State: AB4q+uEXS3gSAcAhL31N+I7i0od+tngspBuJ5AWXQPanqGUZoHGShnJ0
	MMAhl/WHAwyIbp2P+NWXp4g/dB0z8SEhSj+u9bXedqFm+DMYsw/cf+6o
X-Gm-Gg: AZFdTZc5QdCA4PohdTBwgmCSPAIAT5P4JetXBKa9Pdj0ySi+NUb4m9wJ0TXAD1dPJel
	kKY2ukOgDDN3Ouhl3tie3ZjZkPQj91fKwXUF2Zl9FI7+ogJRzz+ZazjLr75NwF6l9uSCK/MOLnM
	aQNeK1h4nqcQojvOb2nj77EcUQK6R5Qt6iVQYVZ2i9Qhvgcqvw2dLrotiqv8Fq89cms3Igbyl/q
	PBIt6n3enGLvCxfVMJs4M0YztSPJNhQ+vMsNY2VjvS+bVsSJKsD3OlhXZuM5FpQjRjO3mTwYhND
	v5ZD1NZ9K0V3ulWu3aJxxEjVs+YCfSwqN9ATf/DmuYXsjlUMlWTsh4mYdRo0OLueVlfQsIrYo7R
	e5gLiz9SfiDG1Z8TtAbG029bzZbO262jkpFn/bpznT5SSLWMexCPqXs1o76TIe+9am+x4a6Vsci
	k5wvQ2jJAtlwS87KQZSfb+XXXbexJPPR2LRYjfKd3xhEM0khBnvzA3D77svpAynM5UjepRsiDri
	B/KzyaTLLVtfyGiKm1e61Ctw/Cd2fl9KQUSTHbw2Rq4AtnLRGmp5Zdnp7/9OXqzxU5SfrsZ28jU
	FiUBhSe25rXZ+rja0QYle8CipvRg/TGECCjIgEfd75OrEQyyJ2iDX885w0lhbwzBly9Jf+RdcbP
	rDvHo2mXvnPSjBGE/gS6Oi2EkZsDf/dNiQTU/0SjkkZPO4NMHtDKNggq3dDO0cQWe9w==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr11175056eec.7.1798097629194;
        Wed, 23 Dec 2026 23:33:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:48 -0800 (PST)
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
Subject: [PATCH 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:54 +0800
Message-ID: <20261224073316.285601-3-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/mfd/Kconfig           |  3 ++-
 drivers/mfd/bcmbca_pmc3_pmb.c | 38 ++++++++++++++++++++++++++++++++---
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index b2cee8a493d9..e72ee103fca2 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -209,7 +209,8 @@ config MFD_BCMBCA_PMB
 	select REGMAP
 	help
 	  Provide shared Power Management Bus (PMB) access through the third
-	  generation Power Management Controller (PMC3) on BCM6846.
+	  generation Power Management Controller (PMC3) on BCM6846 and
+	  BCM47622.
 	  This driver provides a shared register map for the power-domain,
 	  clock, reset and hardware monitoring drivers.
 
diff --git a/drivers/mfd/bcmbca_pmc3_pmb.c b/drivers/mfd/bcmbca_pmc3_pmb.c
index c49bf3de8d48..f25b6b8bfc2d 100644
--- a/drivers/mfd/bcmbca_pmc3_pmb.c
+++ b/drivers/mfd/bcmbca_pmc3_pmb.c
@@ -18,6 +18,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/workqueue.h>
 
@@ -49,6 +50,32 @@ static const struct mfd_cell bcm6846_pmb_cells[] = {
 		    "brcm,bcm6846-pmb-pvtmon"),
 };
 
+static const struct mfd_cell bcm47622_pmb_cells[] = {
+	MFD_CELL_OF("bcm47622-pmb-power", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-power"),
+	MFD_CELL_OF("bcm47622-pmb-clock", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-clock"),
+	MFD_CELL_OF("bcm47622-pmb-reset", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-reset"),
+	MFD_CELL_OF("bcm47622-pmb-pvtmon", NULL, NULL, 0, 0,
+		    "brcm,bcm47622-pmb-pvtmon"),
+};
+
+struct bcmbca_pmb_data {
+	const struct mfd_cell *cells;
+	unsigned int num_cells;
+};
+
+static const struct bcmbca_pmb_data bcm6846_pmb_data = {
+	.cells = bcm6846_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm6846_pmb_cells),
+};
+
+static const struct bcmbca_pmb_data bcm47622_pmb_data = {
+	.cells = bcm47622_pmb_cells,
+	.num_cells = ARRAY_SIZE(bcm47622_pmb_cells),
+};
+
 struct bcmbca_pmb {
 	struct device *dev;
 	void __iomem *base;
@@ -228,11 +255,15 @@ static void bcmbca_pmb_stop(void *data)
 static int bcmbca_pmb_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct bcmbca_pmb_data *data;
 	struct bcmbca_pmb *pmb;
 	struct regmap *regmap;
 	struct resource *res;
 	int ret;
 
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
 	pmb = devm_kzalloc(dev, sizeof(*pmb), GFP_KERNEL);
 	if (!pmb)
 		return -ENOMEM;
@@ -263,8 +294,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 	if (IS_ERR(regmap))
 		return dev_err_probe(dev, PTR_ERR(regmap), "failed to register PMB regmap\n");
 
-	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, bcm6846_pmb_cells,
-				   ARRAY_SIZE(bcm6846_pmb_cells), NULL, 0, NULL);
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, data->cells,
+				   data->num_cells, NULL, 0, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to register PMB functions\n");
 
@@ -272,7 +303,8 @@ static int bcmbca_pmb_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb" },
+	{ .compatible = "brcm,bcm47622-pmb", .data = &bcm47622_pmb_data },
+	{ .compatible = "brcm,bcm6846-pmb", .data = &bcm6846_pmb_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_match);
-- 
2.53.0

