Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662633;
	b=cZPZbeUZgb1nXRVqSkVWu6Zl7SOkJQi9ysb52T9wznSESlhOQeHgS6KeBHhhElTWGD+Y
	 kqCQWUYIofG0iGM4uXCk70tpCDAjRloZKV4wU8aDJZp7T9YCXG01DkGk5D6TzZ34Y7fgd
	 D+HfO7s/23GAnhzc3raiDbdSu/8AUxnBlAZJfbeKfQ2Qqq264aKxK6da0oFTRMi2alfyT
	 GY2dfe9mc3dsYrD3YurAX9V8aCSNpUH0I4Dz3bUORzBJs15l2kpJ/97jnxC5hFuSTqymk
	 6KZiIjPLeNAHBfE+rM2PvO4BBIsbVzZbjWLqmq+I6hyhbP+bMFLUIkNI/tl0NOjpyxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
	b=RYxxtDIxx/D7DLFhx1KeJvW6lSQHE425J4xut2gmEqLtEjDk1Kc15EkYHvQApmPwVnxx
	 7Y30JnScnmqGPVJm4k1NtB+I8UryqzBFKPrxCx3fl9/ErIpMOCbfS2uHGNqivl+WzAseM
	 jCRzBVV1xorxG2NpCK2Q6YMPChVO+ZoN31eT9c34SJkz/IXCMNqq849wuXCk8jf3YsO29
	 TzVdwzReXiUcv31rgEmz1s6a95PyZpalS622cM8Vi4GSUD8ACsKUNZAexbwFexmsSxqVs
	 KNb/Gdvl8P/oNaIgUqY7v7xDHfQAyzIj8K7sSLJ5YbUD6zQ20iNqks2EOBl6OXW3sGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVY3BPOY;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637CE606A6A2
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637CE606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qVY3BPOY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2482080f8f.2
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662632; x=1797267432; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=qVY3BPOY8RiwUhMHY2NVm3yGIujJBygJvokc+S6mNK84gDsIPXoeUrpwzS1SMr054V
         se60l9piGjRDUcGQfI6QPql3QqMk13nY/eearp523sFlHRg2qgZ7EQdCbvfudL/gF3r+
         iaTJyMr6jUk2/l0dc/AQB8tHvSnH2ISRguqb/1YSGklA6g/NX8YtAK4ospAYAUUZ71LR
         NX1bnS/u7RwbZfOjfwxGGAvhLLwu8eXYZKSomkBds2wVqpNfQMC+tJqIgnpPe0gR4J+p
         DLCcs8Ex8eyjQMhslkjTd6TQHWzhrG1SrPY5UI3A+1S4F+LL9G+NwuBgSk22qgACZZBV
         fQwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662632; x=1797267432;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Pk+9yZ9WW9okmuMYLGLEDSF9ASCQyPyuZVmsy+lX5s=;
        b=s7fvbpzaX1clHxXMH7R88J3gecQFZB0pnNPdclWbDDeiOBkx/XGmS06ZuAahhrxHkm
         Pyo39BFK0TtmmoKWMUYCAa7zT8DI8gmpLVOYTct7Xik2xmFKhjokU1v7w5+d+mtqKS3V
         +L9VwePcHsUpJaHE+Ut/xm1ph7BAAy5vTAqQqC1ko5CrC5AC/d4DShB1FuwlREk43WvZ
         pPTDIwcO/a4/F6JL0j5+jMnnW5hWsBlkZmP5o05J5DtJC5IXwWq50cLIN06RR0LOKKw9
         u2Mt2iHZftooxPta8mHiZWZrzVmdal7gZlLihxm6wyyQqq3zh0CHPqHxNpoJ/3fVOG0r
         4ywQ==
X-Forwarded-Encrypted: i=1; AL+hErF+zwVGGYJbAzvzxSe75r6IjpfYcsWNpEM93SrCYE9CIGuojFVkd7JQQ6TUbDrPPZNPdEg=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqQqSV5AxT95eBvKaccL5zGu2hXvr+euMd95Gz8juDlNIjRAPL
	ksA3a4kPgn2DW5GzEkngU3wJy32bsY7udXWxBV0GTYl7lav6hF7ybDu/
X-Gm-Gg: AZFdTZe05QmKfwceGaW3uxgtPmHfiyM9gqTnUc6fgtrn9sD/rpDjpO0jGS+pPAPRAgX
	FKFtm0+Np9oCZTYU3oVEglzZwDSOuCcAmaUFlJAl9K0DhSrsmVVzvxOQ/m6jSlGNmQB0n3YX58R
	ZbOlNtIgD7CjAACL5Vg9jC79qrkHOsBGARqI6cNTSPwy2Nfm+/zpZlrThrBI9YhWQyz7KBw2tjt
	CakD4LcJIzlLPQEqtFxIwNqKhp2CJULdQETBFZs1rN9Uxu3mD7UdwX/H/p1DYextgM4+WRU9mZM
	ZQjlP4szN8BjxMmRg3+o43j2BtuesgEbVV9RCvOBPwsN8IqqSUyDSqvCW+XoPj+G2KVj3yKHsVt
	nrJB/zAJT8EbmKVB/8MdGg5RJVwqTeyxpFFu/3xx3BMJ68Kh/LaatVk8jn+vj5minDkZ1SjQpuf
	pZDXFJf1XNVtsQ0ZNPCC8vwoydzyc6Gzvckc7/h+aTvjjyGvtpkoRZbMl9m4uDMSzriIZYtitCM
	UUptYqrGoejTIXBgIiq6/54E8+WujPfKJAD++BTespihdMeB2AOQ+NSPTSoYBQpYn+Sd2XZzLCW
	U0VSUCpeOPt/r05TY9fTWFKjKfnfR3fJZvaEzrX/8hKGrXoeWX8xyDslYn125tL2ohPmDfN1
X-Received: by 2002:a05:6000:2904:b0:48e:d7c:4bc8 with SMTP id ffacd0b85a97d-4d1e291e0a9mr23043837f8f.7.1796662631752;
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:11 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:07 +0300
Subject: [PATCH 19/19] clk: mediatek: Add MT6895 vencsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-19-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 video encoder blocks,
vencsys and vencsys_c1. These gates enable their clock when the bit is
set. The gate registers can only be accessed while the VEN power domain
of the block is on, so use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |  7 +++
 drivers/clk/mediatek/Makefile          |  1 +
 drivers/clk/mediatek/clk-mt6895-venc.c | 80 ++++++++++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f451d5a713af..9e2488b23b97 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -446,6 +446,13 @@ config COMMON_CLK_MT6895_VDECSYS
 	help
 	  This driver supports MediaTek MT6895 video decoder clocks.
 
+config COMMON_CLK_MT6895_VENCSYS
+	tristate "Clock driver for MediaTek MT6895 vencsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video encoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 504f1be13768..23976df49b5e 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -46,6 +46,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VENCSYS) += clk-mt6895-venc.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-venc.c b/drivers/clk/mediatek/clk-mt6895-venc.c
new file mode 100644
index 000000000000..1639993423c6
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-venc.c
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
+static const struct mtk_gate_regs venc_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_VENC(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &venc_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate venc_clks[] = {
+	GATE_VENC(CLK_VEN1_CKE0_LARB, "ven1_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN1_CKE1_VENC, "ven1_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN1_CKE2_JPGENC, "ven1_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN1_CKE3_JPGDEC, "ven1_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN1_CKE4_JPGDEC_C1, "ven1_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN1_CKE5_GALS, "ven1_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN1_CKE6_GALS_SRAM, "ven1_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_gate venc_c1_clks[] = {
+	GATE_VENC(CLK_VEN2_CKE0_LARB, "ven2_cke0_larb", "venc_sel", 0),
+	GATE_VENC(CLK_VEN2_CKE1_VENC, "ven2_cke1_venc", "venc_sel", 4),
+	GATE_VENC(CLK_VEN2_CKE2_JPGENC, "ven2_cke2_jpgenc", "venc_sel", 8),
+	GATE_VENC(CLK_VEN2_CKE3_JPGDEC, "ven2_cke3_jpgdec", "venc_sel", 12),
+	GATE_VENC(CLK_VEN2_CKE4_JPGDEC_C1, "ven2_cke4_jpgdec_c1",
+		  "venc_sel", 16),
+	GATE_VENC(CLK_VEN2_CKE5_GALS, "ven2_cke5_gals", "venc_sel", 28),
+	GATE_VENC(CLK_VEN2_CKE6_GALS_SRAM, "ven2_cke6_gals_sram",
+		  "venc_sel", 31),
+};
+
+static const struct mtk_clk_desc venc_desc = {
+	.clks = venc_clks,
+	.num_clks = ARRAY_SIZE(venc_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct mtk_clk_desc venc_c1_desc = {
+	.clks = venc_c1_clks,
+	.num_clks = ARRAY_SIZE(venc_c1_clks),
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_venc[] = {
+	{ .compatible = "mediatek,mt6895-vencsys", .data = &venc_desc },
+	{ .compatible = "mediatek,mt6895-vencsys-c1", .data = &venc_c1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_venc);
+
+static struct platform_driver clk_mt6895_venc_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-venc",
+		.of_match_table = of_match_clk_mt6895_venc,
+	},
+};
+module_platform_driver(clk_mt6895_venc_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vencsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

