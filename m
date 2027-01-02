Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898745;
	b=1LEk11icDFe0nsLbjyf2T1UFz++vpYC/ZOoFrez+3hHTWH79w4xGmZV1FQDvLbrWp2yU
	 U+6Gru95/uBJ5Mv7zwdTx/l2AYeB5jLcgF1JdNuk2qLo9EZ4mD8+OVua1ydDLtKarMTHz
	 jaiwY/kzWr+KHZR32eKuZtW0BUXmhtya25X/VhKHtFVO7vHOHNtKkxfd7GA30KzzTUhCB
	 7Ar67ndjnr0R3Az20V0Qb0/I0+cO7UlzGVyWco5XLY88MjygR8WpsCHg43EFIxavnUn/j
	 Wzu7HVAbOSBhRm1RyDVGc2TeiWt3zM4BYkmhkJpKWswP24o4+W4IG8E5Q3B7W2ko7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
	b=emrzIUmpTAoUgu4Ku+JVsO1uj+sw+odEu/8nFUUPUGVG7I68ssx/ZstB12uZQir7CigI
	 ae24DoQ0jaLG2bg/Gn0VdMAs+U007HFq2UKji4u5rZob4WMFkbFWVO2ixlmZ7OvAMztvp
	 HHrPH+jwzimK07j/F+Pz++cC/S8QjLGblb8L2xb/HYXuKFmwV8oxSoowkW5NIt9/t2Rha
	 L/D1HPOQ/0TOsZLx5rHDENOgFN7QLLudP6brdunFIZ+RpIAPpqrNuyno3DT03RvINmevm
	 DBi9np0n25N+1h7CidCQimwvDLNhavRUVYMttWufZM9Rl1IHPIeHcYVufPqFDp4h0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5zeGW0Z;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDD6606A68B
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDD6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5zeGW0Z
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7a7d28898so64275545ad.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898744; x=1799503544; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=f5zeGW0Z5DTvbqdjbwqGFzT7+7Ii+w8pzqcgRKeoWSvuq24vuCLaCJf4XT5D0BNZH1
         ofDHhovyIvaZLN7fdrqXJhGzOD+81LW5ktNVWHhPFjP5fe7Et3Uuzjvx2fSa1m5bhdqB
         XU7KC+FVmhmTHjHYQLWgS1VoE2zB2X0vdAcZWJfMSCtlxHNiXn0jgKCk37gpdnkZSC8j
         2/jOrEiEKnj3rXY5/c81Pf9oVfYW8qcN9q7pmg2HNTGKBgwKEpIJUrD8z1P4KANc8HEH
         ATje7RvxPIkN/TsJJe5aUIp7CJzfAHvQLDw2H8PVFnR06f6EcHTfyTYtQS+Qp79x0cEE
         ZS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898744; x=1799503544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=idtrs2SN8b6OCD8KuG6NFss49iKxA9o0cyCYPeUW54Clt+AOgxMiFpNdajCvJJyEbr
         2uTfp4FRsQRoaVm/EciiMuJw6XCEYNvLOVC7lileKDin1ZEY2J2HUNZeF0vYiTQ5H711
         V8nSY2l4KDWGjYJOeYSRbBe5/APyEXrUhztMsFRLnUDU4K1exXcp3SXhWQSuYqcM57en
         Ehg0cetkopGH8rzhhKsP0slGaeUtraIlu90m/dpzHfwLNba4l5j08ZtfWnUXl1QC0hBU
         py5eBVhSZjxbuhueMxTsNJd+9Zw8mo+lF0cAviRa73QEH0/D0cRgr5kK5T+Sso3u3/gk
         Mm1A==
X-Forwarded-Encrypted: i=1; AL+hErGVgv9Vo5JIPbaV0U/j3Wf9uv0dOGDaEYRs7qGN9fjiwt2vCzHaZBFUbZrNgHDdR3UYVdM=@lists.linux.dev
X-Gm-Message-State: AB4q+uG4fGqJWuU2dviHm5FHPNbhZUB6YLRO+DUzqIoI9iMOQsc5UqTq
	Hm0v7cKCnhCM1arEKsAczibrRMFQP8vR+y5gL/WxB362PMRJNPcSDQWw
X-Gm-Gg: AZFdTZdE5GGi7yX+tzpB8aXQpxbC2rLxk/82nm5aW0qo9kE0Iuz1u+i2we+jEcpTNwK
	jW4wcTnxFWq5QmuyXH3dGdr7wzKIWDA2uzp/5gIGXU2pcyDidDgT1yjOjAPCCdFbE6M98yRrPQj
	mgzQMH9MLzjzHFHoX9IexEXd4PZuEom2rkOs1mH1vAYtbvT15egaVLntfUdW7gdGK/SAiPOQb+6
	LuxXyLYHG6WX8OtsyRZDNZQhsO5Jj2uWVaDvZ1yG9LQWZTnZCPG6xopz2EUvj+qt4r9PDHwptnx
	8MFK2AeIFQl9ckur++neIVnhSD6o8UeuJ7XTCKCXIEou95YjaPC/kNhOSja9VvirlOSj1jNeX2O
	Bfr3wfiix9X4v7GdSm3mXhv68vjGJ1DY91CN0G7VJpmHrsNA1TKVyruuvm7rg1hDQweg5uQ4V5o
	fk5/Cc3AaZnEHMEthVdxmJ8oC/MR3x1N95ASkBfgAZzVHBA3cUuy/sjsjcVqzs6qHyzr4c3eGSy
	vrzZHmj+GB7gl2Hu4uZF0v1iXGk1asEj5xC8/0nLhYKR9mggZC3Dch7HMunGg5p73jKkuPx1C8l
	+Q3//rNyh1G3xuVQN2uCOV6wrxZgr79G+Dm4WpEypOqHDA2bKCShzJX5rL42VGO5jCaL5wHvntP
	kBQJ8VY340K41CzvPidDr/UGaMm7ZHSPtiiB3hgjohC6BI+73
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr278465355ad.14.1798898744403;
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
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
Subject: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:59 +0800
Message-ID: <20270102140417.1204477-5-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

