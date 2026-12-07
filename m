Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662594;
	b=VmUBnDYvfP7AgR6JlyReEHnKSSrBVtMnNBcLkwwX6+g4iUEAl6ySe/Wv3uJgHgs8OYTi
	 KQmx5KvuchNz29nNNbjRTOtZGWaKSfmB0sF8WRPKSeVtHwXgreJCfqx1qinIs6OTgrVoB
	 QH2wMUNnWT1lXdzEbMr96WonR/tdAOfkcRFqEeR+OHZ3u1XLAfZtXJBIyFP4Ln50X0X8K
	 vgxiRvsn5TdQTAhXOqoXvd5plGoJMxU+KyIWQLBGqzE8t/Ijis0f7jzglcCiwvaj5Q/1n
	 Di36lhp5QBxLhrJ0sQyH946d2hBbAGxSw1CJToPgkxjK45PrVwdi5Ca6Se7iAXx8eqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
	b=gqmP+iUQG5A0QC1TcAW4UmAAVuLjzSJVp5x1JzWkPs6KXSChMJC80xdaI0jU4njLd3nW
	 mMmBZPsmc5QlNhb9UFMrdZxmc4L3VesSXAFgY+mnKru3kdgZNbxAWaNL5OlUSLhXZrgAY
	 E9MdLkUHIDUVAHNaF+iLaBot4vU+LJ5KVKlwU9q0DYYmGmu/7+a+DuRMTW0DiRyrOkFzQ
	 nBkUg83lGwpUuLMQOhFxt5w70x+tctpMmRUuRWhVzmaQa7IAGFdykB+It+a6+ZTC8pMmM
	 p+cVUHHNL+n5LAdAxAe3G00p5RE791s/9oiA3y8X9KCgdpF+3SvhkbCz3dlRxmoeU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kf8pmZlf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C534606A335
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C534606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kf8pmZlf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso3136940f8f.3
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662592; x=1797267392; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=kf8pmZlfryf+gZhmJoVkmtd2TCkWRo5+2/bFAIkakHkBSuDkYLztpu+I+4HCSapGaU
         tbRUgZ35r+8UCeJgn7fc7DsZIelxkiDNiLtR+3rgS9CsnCibpSXQJdyjI0aijcom19ND
         NKZCY9N9k6v+9rViXK7XXjkrMFO9j5Dq2CGu5lWEmXtnRWqXIkU1MyaXFePBjygCaULw
         mlKaRH1ynBdvcCchqr2EjLcfqWZad6N3ylGfQOlNZPol940U4swz/W1u5VhKYA53oDsq
         YXvbbCvFEVSEtrJTHYIW/Hu4v+LFtqV6Ca5PCOnz5b827A96Ic+kZKW9PjU4donAyErJ
         kRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662592; x=1797267392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=2mTu5wDshG2kVTCXmzzAzwojMh4A2n4rg9Xs1WCEUXHfJcEnE0PQC3XVfxLUKrxgG/
         aCpQgcUhU82f6Kr3oan2LCblKKA6FiKJVu6Hfm2p4Amu625DRqy8nN8U6U9zWkLvbakx
         cXRcevUYPmWMXe++CB96zkWwIO+BMjZPDVjITDV6pH+p80e1OsbJsv3c6Gk2eGbvnX+z
         8ZlGfryXkR53LdbhvlieEW7KzBUOUCye0bHV7EWMR+aB3T2m6n8tba4aAZdTifmqrSgv
         NCg4BwiByo53eNl8Ox6Xm120fyqa5AiR5LAM1CfitvuuE5JXyq2eKNuYR8ETnpSJiNj6
         6jBQ==
X-Forwarded-Encrypted: i=1; AL+hErEL1q7/C1s5+LlpbEBeLNf6fP0QxChn0GMe1s2xNkw8ATWpCY2YwxYQjCDaCn+68uEce4c=@lists.linux.dev
X-Gm-Message-State: AB4q+uH40SI1quKdbzRO5T7kOcZ/f8ExHAHnpFZivOEZwZLPwxqKDFlk
	WmyGFS3XsK2RPJSqHmGdAfAc383/w13WXfsMHAXf9eSTaJSNn+ORuzu7
X-Gm-Gg: AZFdTZfsUFxMXONoPPb6ivWc2I0eSMFiPWxKNLOfDOVR/20gTM2DmhmowSReQO2xExj
	q+AAaxMXOoOISN8Gy9628K1xJAeSgtcmA8CIs/gER+IRgwH+vE3+hpvDMCfKD6cjOIdkZw0e0eH
	qC7Z1JxqA4D1eJs+fNRNTTCCVqAZOhLu2BFS7bYJP8pkqreTcSkFCGLSWjYerKBRjG2QsimBtKS
	DKKVUlYpwB2i+/0x0dAjJnew3T74d2MRSbvIm6NOIdgzGRBAsaVGv12xokI9ZPEHplubCCnDKdC
	awTFUwXbs4ZRu1gK1Cs3GQzgYQXRKb7XujFBJS3uvy4IiixbqfC79n3mV46ETurLhfQmhJy9KUl
	WluS5RNbh8G2PcdpVhhnSLqhh/C1cnnC6DUqLIo4gL9HQlv6VCZ/dPVKjtbf2Yjn/dT9K8X5hZc
	IGZjq4Fy7EhrHVsh2PVtF3ZIMQcH4Vvn1XbbS8O7gIa6FOvpCNw1jLhL+3B6a6G10vYPx9Khsaj
	K5n7SsgzF7+//7YYz5wwARpz551DZLccF7CW0NZUcnE8XVC8XnHg/KKfeWQ/f+DCVrtWbEWwkOy
	uikATRSZ3n5pCovpQb3AdSI+iDcSkhoHcp9fgxJ2BZ2h7axy1yi990AY3PEXApRcvYgT6QSYFa4
	z/73frEDsx4RGWlBprQ==
X-Received: by 2002:a05:6000:4513:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4d1ea1d26c8mr15595727f8f.30.1796662592221;
        Mon, 07 Dec 2026 08:56:32 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:57 +0300
Subject: [PATCH 09/19] clk: mediatek: Add MT6895 I2C wrapper clock support
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-9-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add the driver for the clock gates of the three MT6895 I2C wrappers.
As on the other SoCs, their registers can only be accessed while the
I2C clock is running, so the gates enable their parent around every
operation.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                   |  7 +++
 drivers/clk/mediatek/Makefile                  |  1 +
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c | 80 ++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8ea40f08a24f..84838e1f8c68 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_IMP_IIC_WRAP
+	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 I2C clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 06db20ffaac2..c902531fae24 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
new file mode 100644
index 000000000000..ec9b8f8ff5cf
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+/* The wrapper registers are only accessible while i2c_sel is running. */
+#define GATE_IMP(_id, _name, _shift)					\
+	GATE_MTK_FLAGS(_id, _name, "i2c_sel", &imp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate impc_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C5, "impc_i2c5", 0),
+	GATE_IMP(CLK_IMPC_I2C6, "impc_i2c6", 1),
+};
+
+static const struct mtk_gate imps_clks[] = {
+	GATE_IMP(CLK_IMPS_I2C1, "imps_i2c1", 0),
+	GATE_IMP(CLK_IMPS_I2C2, "imps_i2c2", 1),
+	GATE_IMP(CLK_IMPS_I2C3, "imps_i2c3", 2),
+	GATE_IMP(CLK_IMPS_I2C4, "imps_i2c4", 3),
+	GATE_IMP(CLK_IMPS_I2C7, "imps_i2c7", 4),
+	GATE_IMP(CLK_IMPS_I2C8, "imps_i2c8", 5),
+	GATE_IMP(CLK_IMPS_I2C9, "imps_i2c9", 6),
+};
+
+static const struct mtk_gate impw_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, "impw_i2c0", 0),
+};
+
+static const struct mtk_clk_desc impc_desc = {
+	.clks = impc_clks,
+	.num_clks = ARRAY_SIZE(impc_clks),
+};
+
+static const struct mtk_clk_desc imps_desc = {
+	.clks = imps_clks,
+	.num_clks = ARRAY_SIZE(imps_clks),
+};
+
+static const struct mtk_clk_desc impw_desc = {
+	.clks = impw_clks,
+	.num_clks = ARRAY_SIZE(impw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_imp_iic_wrap[] = {
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-c", .data = &impc_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-s", .data = &imps_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-w", .data = &impw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_imp_iic_wrap);
+
+static struct platform_driver clk_mt6895_imp_iic_wrap_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-imp_iic_wrap",
+		.of_match_table = of_match_clk_mt6895_imp_iic_wrap,
+	},
+};
+module_platform_driver(clk_mt6895_imp_iic_wrap_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 I2C wrapper clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

