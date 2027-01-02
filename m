Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898729;
	b=QANlCJm3fc0v6j42nwpLaiCOa+LRXB8zv2z4r58Zo2Jr9PMe47XcYcQ3mT1I/A4DdZ6t
	 5LBZvzABPHD4/ZJIY2r0yayM289ZorCD/KbUvpQM7o30tzExnYcDlDHZ5oMPMHrrlkUbY
	 67DNgPNAAzccsW6wcjGEBuIovOBYn7Xq3lek3yQkgwgyc+utsv6o25lbqfZ42bG/f3keS
	 iPl52fwyCuixQ5P2l0bQ+x3/DUd0V0KL615esyfRgpxUUV+LD2oVzCA6BJINoOYkgCbHm
	 vEPGjUqzL9HbeHuy+VTLuhi/e1WXgsOcxjCiekDJl5U7kJapLYrlOENem2bqy0YtgpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
	b=OYpMDqBMedWWZ/GyHGSIrWDXoE3TtkgkEwLqk0SyXBUThZKnSKsDRftoF2jNE52V04nx
	 Q5EsIwlkqdjPoyv0BUBbXDlYswQbGcPmLqhI7rUAElVJ5Hx/WEdvI0AN5w9ne2DTCkY9v
	 nBy0eQ881Jot9YKlcNwlN/5Tz6q5+bM2CMZti0mcfG8zUVd+5Cuyjpy0teMywadycp7SG
	 /O+UcrMX/E6rD+BRswTe0bkqHdZqzm5D1a3cHe7GUwch9+J8ziKOPBPqyZwx61oZUby+Q
	 A9W1SPcFjr1TC88jnSoZmcEilOOIZIr9VwFgEhkDEAWV778M1oQVi2yta2iVwNLlhFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prccYMLS;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7EB606A688
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7EB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prccYMLS
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso32522115ad.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898728; x=1799503528; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=prccYMLSvVOKUZo8hgwQjr0ILpL0AgRnzE3v0dkP5JGD5gPzD540Gea9lDMcThZ5R4
         fmNMVoZ9Z1yTY+QLknN4AutD3ScbkVhfvAxYMKd85Pn1CWo9XTOWeMR7SykMUcRr7hrJ
         erPwneEGr1BY7ZZ8y2Ie6JXEyF6uCQ6ys6tqYpvbdvdGUL3BeqoUqCZv2Msc2YzdcEIs
         nPKqUObVIZShUWevg0FlKVjotgRK1ldL2c2zS73fnUpXujS5wMI+W9S9EcJxOU9/vx3+
         +RnYpQ6AClD0bDFYAo2+ujOryIgpfesbF9VnXWeLBir0hUFu0WzmHZyQLxvJTblu7NLt
         6EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898728; x=1799503528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JKgMad+DV/p/NRhTQv38Jq4oQq3elaEVZd6ntMgEzKY=;
        b=hcdandPIXs9YkproEypjelE2frqSd7H3KvNiiCkBJY3daRxWzckSBSZn3FDKr9/LRt
         eMJY8pmfvTe/k9bUqQUk10tCw6zpxql1BKL2ZGluAoxnrRTesCpUy2RYUhmIv/J0HenQ
         f5PmdbmY681UbUcPFhN/aXq+qmBzLSWb1oJRydZUIbbKGr9nqD7FnYFJtKi8tvVsW9Y+
         3TeKnh1/fqc8kgYFqiXMiZXMCSV+2EYi2+kIMU47FTEbrLQZM5q1JnAtm2RLrbXYovv5
         xcY7oPhERqsXn6WTl2A1T2LikrF/IO73JwHvRMdz48NmS9eeepZtY8DFZnfRIO7kpt7x
         WLCw==
X-Forwarded-Encrypted: i=1; AL+hErFBtXTGeJU/TZGOdVUCLg0GWX6PRjqo//2dl/D3ZUShbfIlCj9WsCxKBGfLMU4Ejynqu8o=@lists.linux.dev
X-Gm-Message-State: AB4q+uHp0o60hOx6P1rKzcQLoh48Y7GmzvDDpAPYOESRTEuX1s72g5bO
	LTa8N4+qsn9qoAUVkI1e9JANO7CVXENntTVFSXBgN5vt9y7wfqTlBltj
X-Gm-Gg: AZFdTZf6ZF999iWLbin8PRhJdybidUL7DpkBYVAfo86KW6Zq6uCxOVoH/fkIFShGzvC
	qQDnSmyA4A3o3xTrGX0Dg4MTFl8TDPocEF1xAyvp4ite6nTVY2tbPftq62tJvbrkytnvebg5J2N
	CSbl8PL342TIbIDDPtqop/xzeX2/eqk6qVSlCuThgKtE/42qzyzdAQEnbL3xAEcsqIVyfPPV+d3
	Jk3KYOEqDLicdE6vZdICechkKtFqAkcjj2TBDjuQnXDN7l2ujzkYVig9j2nHm5796vq51v0Cnnr
	2Blc1QpXctJgeMqTyJ839Fv7YRIdR+sAwtESxOenj1KW9vSOnYycdkskp9LUqMEPwJn+eqcdmak
	aJ7LsFzDDpgYAmNT67k6AArHEWdljScWdODvoWfd1NNmI29A8Mkl854TZCMsn8/AEmem3+1W7K4
	dReshkysI+pBb6TrypvwB6CuWiYCKPPyZUCFYbRHNKYpuggDRn6D7Qyo6/eid+F5bDms42g7HHk
	ftHOLX1B4LozTvtX8oKxBOLXIFdtTtvedzxU7Madq96kqL8q3Y19AcFMmymCJnGlcKU9GPLJgBp
	I0Hgxy8attSBiDlG5W1EPlNJAd54tzxe7GVB4PTNxvfMEjR2uoGu5VjfRcIWAugfFKwIUQxnP0D
	uIhYuNHWZz9YgfRvL93temt0rF5cnkYIs5SZLYS2SVIyAD1vw
X-Received: by 2002:a17:902:e891:b0:2f7:20be:acc8 with SMTP id d9443c01a7336-2f7722ff46cmr273049835ad.34.1798898728189;
        Sat, 02 Jan 2027 06:05:28 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:27 -0800 (PST)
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
Subject: [PATCH v2 2/7] mfd: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:57 +0800
Message-ID: <20270102140417.1204477-3-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 keyhole interface to the Power Management
Bus as the BCM6846.

Move the cells to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

