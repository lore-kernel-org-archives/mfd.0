Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=JyGN/WFqTe7wCzRhn5Lcx7sKL4Z2DlSfHqCMh6P0pFMy1oerLBL9fsWljv+Y+jfNeGS/
	 vYAkG/1ESHBslF6VqzsL4MTCfPjdWB5MgDHPrkxZvp0hfTDGkesv+9u6lOp00pgnCEFbK
	 tZQukDqWBjulndL2MUqVJQXHVfXKiL+eR5TLEjGx59+bPDrR4z72/ABJ8wyUbegnGX0IH
	 yQSrW4vmJpLEOnH9DozfpHgCyBH4cAhGC6+TdazAZefvuBRXgX92x+Avpxd0QmfyZ0NEF
	 LEYz23QC0Z0epRkexyiHHU+TccTgR+8YPj2hcW2/ujiqtbBJgMD/LkaJiXSkXZ7Y/Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=yAzM9ezVzXHINW5ll+shRLftjF1+nzte/+KUk/UHORYAnUh/iCMgiP40uv7Bdsbatyfs
	 UcHOh6ogHgvKDr6SyoC9wp8R3ahWpNcWGdgGFs9N2ya+LAvWzJ7OmpXDyRglmZJqba80s
	 TWEQ95hkep3hljVl19TTBHphHYvTCCJyr5Pc8EDHFjzxk7wXiep3hIgJNtMQq/XnjhKyE
	 qljT1b7P3WIlnL9kefjiHiczq9S6MfY7RDQSvUnSabQpntKrcH4SPWUdIfT8yaOliEwEc
	 nwJR3FdhHBwM55E3W07ABWdA/StUbulV1xkgwRJeyAIKbTg/nyCUpCCG/sSx6chO1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dobmUHiq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC77D606A321
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC77D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dobmUHiq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so30543eec.1
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=dobmUHiqD7LK49i9zfPDkNiKIR1I1gQt2kiqipNjJO6IomkHFbuJ5qwHvYv1bh0Z08
         zjddsOvPvL4oEccSNyQIS7RSGOVZidKjY2uBB8MZ2bCj7j6Y0KDMepiFP4WIZD5tHl1+
         lwRGXIdT6ZMAm8f4K5JJjRntGtYgsuqkJZHA1BZRypywEK6pakCofaTWInMRvWO9YKFP
         fzYroOLMvg4ae5d7wqaLEphmJP2Hzpbhboo9c0ys8XP/7FsI4OhY6GpJRICvZR7J+cMJ
         rsjjuVFY+/l3IlVVysez5e2wfwCcWeDTict2YkH6vPupzq/s0XBuv0bk5z0x4aYYK0P2
         o7gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=GIohUPSnzE1/6Je7upWfyG057P+Wzo4qVLMM9sFbAte6o1RBuQARiI/RU/NfMXM3VI
         TuMPEp+BsN+CLWbRCcSyqKJzPbPsqxOlUaavwNM4lrxx5OtBwYuZ/grxWTdw3s9d0qGc
         O6JUdZT9PHxZ4t1IX2RVvGYinWb0w1T3TlZNg7I/Rkpin0F8Q511BaEgjRqGz8r8YzG+
         tpU2uVBKLgXimAn5TFlEOKJKkKsVKzblaKLw+YD3xvcjxXNOGr7DWO0j9WXRWqYxNV6B
         Q/mOf0Mjjm4PFwc5Ce3hHk2DLODDFxKDPKPJNzGfjG37f1eme79k04wY5Use+VbdnNW+
         lCIA==
X-Forwarded-Encrypted: i=1; AL+hErHZ9PH5yn8Jg5VqAa+jyqNbu9iPENLnlXDujdZtU040P0fZRw7g5Hh8wapWzzeDRkdWBfE=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1lTboMunyGaVul2C8cOw6DOeslMqf/HdjH40eARk7X/Buokaa
	aO7ZwdnGCjXK14CUEVVOILPrSqtYp413lQP+PSaq4q6GIG99mHfI4K3r
X-Gm-Gg: AZFdTZcjVgMlP63/R10dTuRimxVcrT1GAsf+Bj74z5B+3OReon4OCQ/z4K+9FtSm/Tl
	UHoC54qResR/mysv8ntGKTxBccxQeC9hLMl3lQaHAez4/oHCJ6qc+aWBcpTVzCy6q1vAQwjrND8
	Gs7mPGGeAHPEVoq9//Vr+47PCvCUFf4AbQOnmUHbZ+hViMB2KLYGazJp7OmQrMC07fEzWbyd3Ai
	HonrwsTB0Gh2HKcBLtqVNoZZrjDD+BJ6DbCBBUp/qZGVHTsVcnzBdgEghDRgcTx7vhI39lajpNU
	Uo8KDdAXPZJ7UD6qauKmMTvTvxpVIz40BZMA8i7fv2eZ4ZTRfGSIcFJct4ha9Xbpj3V+FAoB1wt
	m7cZhxoWVx8cGfy5aC95tWWstxeT9mqpmStQGfsNrB/7Tm1BJ5qqHhiOu9xhNH7R/53rKKf4e9T
	idb1hXoHg1e92tzmXqtYoZwiADAXp0HoElSXj/XArvdPpwnuG7QzSOkfZ49SS2NbuDvYhIg+pSP
	y2dyxz9+NN6/GUEfg3tV1UyadOoAwdmNPDHJ+CtanLCxVpr1zArAI0VE6w4JIRInUkJ6mEey437
	yPGbS0Xh2N6beN6leazVTnLnbJ8NULFIOMH8KcEIVevCYhozgBGT9e6m9mbwreOYDWpaCyCwQOb
	V5c+/OEyE8ju8+G+XbcfyGHEzetWUWLISgoUDkwN5o8soqqj12JmuDrPFf5mQW3ZuQw==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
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
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

