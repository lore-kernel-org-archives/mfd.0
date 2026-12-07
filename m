Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662602;
	b=Pmd4lZbsffAMDbIYdHnr/h6rr2oSwm22yW/3Iqa0x27gl+Ku5Sh10O9YYp8NzboX8wcU
	 zj+4xIKAhgaKtpktRyLux60EkWuFSYETRw5LCTMoSwvO1nhNPTsjM4Hi4rlywn9UENylN
	 lALxfAsUQJtpJIDmdIKB3FaumEcydokta7mkgbTIYpH+XPh9KDjRftWCiuqma2aB+ffqa
	 kqqCjIxLozzOEyFzxBziUy0yuMb2QxtXMqJ6YQlR7oZs4qqunV8InNr2Brk6Cs4iHT5VR
	 YepwWflzUtXaysaeDqoZSMvEnqXkrhZzxbAUuo6vOkr/rzhD74LRxcpL34iuePG2CBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
	b=xCiayrfKv34rly9MPqsV0SFZ2F/uiE5PlcA9D7PsVc0rrBTxFqZwbNLlpVePf5uBZlR2
	 D31FhFo/sMBMx1zVo1M1gd+rmrNubLOuUe/2PWOKkp8h58VTHe8wcF7EgTRDjE7gDcnoU
	 evkFK8ACbUxGHu2FJagSFyeR1QXLbGW1FF2gLLHeXVecal2ntOtR9l85hjaOTKfbldCRr
	 /k09dpt4RaHtjEkaouVahBpwyk7HcLWaSEK6nsPRw0gqLt4oknYe62o6bzbwmmr8N9Wwg
	 J9jJ1Njgjss+YYDhJ8eWcrQmLGOSUIDqdF2qHYdKC04bwCXnUjxnTvRSx3Zghpf7FPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0QG2ueC;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14464606A684
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14464606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0QG2ueC
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so28216f8f.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662600; x=1797267400; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=y0QG2ueC6td9EqAUELZOVGv1BKcAbuLRFhM0wM9vQSV6OtrCA4+cGETEej8xn6lbEx
         S0qicKtSrAcb/0cIKcV87ePKIEMccH1ov8S4owD4yH6FNiCy009KGpiGwFKUQ/x4vkz/
         h+SXmKuaA08EKUzuTjANfNmD5A4RWVFBSa26fBw+n493sS/OzRAVQBxwprpjWjhGTm7K
         pYvelMd7ck5Zo+zQfLnYy1Vj1ys2oLAo1ZRdwhlsbgLuY4wpskQ2ZUgQ4C9LKPR7NWRT
         o/hOxrS6+ibUegQKuZtcfSLe9mH8yBkUEynJR7kbipUrdZdPnJjH5ARXR9WWueLfz4bm
         AkJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662600; x=1797267400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AjO8PVz2uOu6Vx5rbp/y5QTT179F+ugIpQwdN+rMQGM=;
        b=T4C4TEeyuovE7n77UOSG2w/wanHQDZ54LiyZ8ukTlhY9TTlVBkr0PHuue2IxXLdb81
         3RwLfxAOd5+pHm0FqrWglJdtEpWLPdAE9I/OZxrT6NQrKrl2RaWZvi8PP3cTuOLRFh5f
         Dk+SKt5TgdaQRtGHc0rXp99tLcNmyLZlqucyEJTPAADnvSGoj62ZOz8VusiF2sLJuBvy
         OsleP/4egk2DLRjuBf/JYAm3Z+bbJfvmP60u7bAsWDfewwb9XCQeo2MT/9CyRXq89Ou1
         A9IxnydEKbaQD/bUHYt+4OK2DIJcE7HDUasDS4EJjrnjxUfIAjhcEPMJ+evv5B1p8SoG
         yZyQ==
X-Forwarded-Encrypted: i=1; AL+hErFYk5hYZjiOo74q2anfo6zHA5ybZPlUZurOGQH+HvEXy9sUcOrLG6gtjOZRwco4gHhMdUA=@lists.linux.dev
X-Gm-Message-State: AB4q+uF8VHs+yB7xBHdxJ2WffotEnmV3MsFM2iibGM8Qrv+vKDc6iIz3
	UBXyMlaSMvTTMmMvvRn48tGJxys8THAHnYgnlNoWWlxIZA5pfe1B59Fq
X-Gm-Gg: AZFdTZdJjIVf7dm+Lw0De5/L0a+r+ObooNG2pDVqsNQWG2f8KQ1Jz9RLCDsgEkNi7Si
	AXGp57JXr5dMKKjrI8xe6FK6LG8N7ZxNL4dVDF9VJ1YKSvvYq0N2mNv1TVfROqjKYEvPVGrON08
	pEO53guYOqYx40tWM55QjkX83iadIYuma9CbDSlAuF+3V9gHB3v/lPbCCHXd9eO4dkam8Z6etfM
	RCls4JsZ9D1Q/FgSV47sOvYFf3O9ytGSCX5gaOdDRDWK5SoX3v8qv/2ZH8imVhZ1DxxN/klnRbV
	P/oeAWpLW7yMmdPbXphQx5+gS3iX9HIx1/fKhKsgiJ8AtVAFDJy0PbTy2ALM0x9BhYw6aFYbuJL
	Gat2QEs+UuxZ75SmJrQsLo5IWTpnorIYKcHhP7bHA4xm4NOTmp7w4+qiyTifbdBj3+BlW76JGMf
	59ibEdJjVBVLdM+WLiOruHDd0GYYnsbtGFreNH9PKL0XNlwMQFFZ4b10dinNc/jhu7A7M5GiAfg
	8M33iwzaPl1SewhpkGNHsmJkNPaNpMvUaXZKSczyZABGmY5sMzNpcttm7/z+Ej1WFn//41Kk5t3
	hkmu43XOFtqhH8bYEbzvymsOfwYNm/7MrGjlHm3BDQ2PrknyiaMKGXEX7Boo4dQfOD8SANcOSee
	9Wh1g2Rgay1DixG2JRw==
X-Received: by 2002:a05:6000:5c6:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4dd80ec148amr85075f8f.6.1796662600310;
        Mon, 07 Dec 2026 08:56:40 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:39 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:59 +0300
Subject: [PATCH 11/19] clk: mediatek: Add MT6895 GPU PLL clock support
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
Message-Id: <20261207-clk-mt6895-v1-11-50b3bea13c96@gmail.com>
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

Add the driver for the two MT6895 GPU PLLs, mfgpll and mfgscpll. Each
is in a small controller of its own outside of apmixedsys. They are
the second parents of the GPU muxes mfg_sel_0_sel and mfg_sel_1_sel in
topckgen.

On MT8196 the GPU PLLs can only be accessed with the mfg_eb clock on,
so it is their parent since commit 19024c9980c3 ("clk: mediatek: Add
mfg_eb as parent to mt8196 mfgpll clocks"). MT6895 has no such clock:
the vendor kernel accesses these PLLs without enabling any other clock
first, and their registers read fine with no other clock enabled on
xaga, so they keep the default clk26m parent.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 ++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-mfg.c | 73 +++++++++++++++++++++++++++++++++++
 3 files changed, 81 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 84838e1f8c68..e16542cdef75 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MFGCFG
+	tristate "Clock driver for MediaTek MT6895 mfgcfg"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mfgcfg clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 2cd1f94b0510..c437368c7b30 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mfg.c b/drivers/clk/mediatek/clk-mt6895-mfg.c
new file mode 100644
index 000000000000..44606b2e864d
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mfg.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+#define MFG_PLL(_id, _name) {					\
+		.id = _id,					\
+		.name = _name,					\
+		.reg = 0x008,					\
+		.pwr_reg = 0x014,				\
+		.fmax = MT6895_PLL_FMAX,			\
+		.fmin = MT6895_PLL_FMIN,			\
+		.pcwbits = 22,					\
+		.pcwibits = MT6895_INTEGER_BITS,		\
+		.pd_reg = 0x00c,				\
+		.pd_shift = 24,					\
+		.pcw_reg = 0x00c,				\
+		.pcw_shift = 0,					\
+	}
+
+static const struct mtk_pll_data mfgpll_plls[] = {
+	MFG_PLL(CLK_MFG_AO_MFGPLL, "mfgpll"),
+};
+
+static const struct mtk_pll_data mfgscpll_plls[] = {
+	MFG_PLL(CLK_MFGSC_AO_MFGSCPLL, "mfgscpll"),
+};
+
+static const struct mtk_clk_desc mfgpll_desc = {
+	.plls = mfgpll_plls,
+	.num_plls = ARRAY_SIZE(mfgpll_plls),
+};
+
+static const struct mtk_clk_desc mfgscpll_desc = {
+	.plls = mfgscpll_plls,
+	.num_plls = ARRAY_SIZE(mfgscpll_plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mfg[] = {
+	{ .compatible = "mediatek,mt6895-mfgpll-pll-ctrl",
+	  .data = &mfgpll_desc },
+	{ .compatible = "mediatek,mt6895-mfgscpll-pll-ctrl",
+	  .data = &mfgscpll_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mfg);
+
+static struct platform_driver clk_mt6895_mfg_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mfg",
+		.of_match_table = of_match_clk_mt6895_mfg,
+	},
+};
+module_platform_driver(clk_mt6895_mfg_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 GPU PLL clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

