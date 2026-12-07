Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662590;
	b=R2y5932cyQCir7Kw2ocjinW/6n7cVzcvPBFc8qkcY+1l19NSGj5jsbMgVT53bO2UKv8e
	 SrpAFd772GU7qN7qVurZZCQXn5jomeozz5gkEI5XCgUFfu0vMzGa4NrQKZCvVHQVTxbEO
	 EnlyKMzGNER2qOiM6m7Xykwa+m7HzAQEV2EBgHpsAcoJS1UczFOrnNG0Jb2LLvSAsQWNx
	 QIVDwNFVCNta150NflxplgynqhyPTclROzqSC6Zy2Jyw4gyROfhJ0ZSOYEbuOwy51u4Id
	 njGNodtan8WnDZOJ78OJUpq2oYAvsJ4sR7UjH821yuICAmu0c7kx3Sz+pLDJsUPj9UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
	b=DXmy6WttrAy47jtvyE8AGbe4FmJJxEiPykNygcvsV8WRjPtoslUDZCFI1KnmQzIurUAt
	 sHV0UpzFDYq2zrF2Cfa8cb0/ffwwbh7s0B1i8E3s/YBwEX10qG2JR9g3d+F9ip0oLRZVs
	 PkmAqw5mVCe2WITFxOlynILSOUZP6+WW5PRV0Vf9gsVPtnB6+Wvb6sauwoFu6VDT7sD95
	 nUJLDVZLlh/O3DLZfLqbkti4lrNggRjVK0yhnGB2qhnglTtm1HJB44hqfrfwHHd3LiKjS
	 MatLnFeF3YqUNjDgeMZQFHuepyg1fc6Q7u+Abrsx4RhI6GLOvGR+rR1hrB7RCPiCfoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+z3vg6u;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2C7606A336
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B2C7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+z3vg6u
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so31332175e9.2
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662588; x=1797267388; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=G+z3vg6uF8fi0I9i5PtgRF3vl2ljdjy1xgpQXnxhXihYNkIOuqnXrYq3FWKY8rnQV/
         acnFQTvmEek9OELSrS6vnACy7qs7tj7xQeO4lI2xTDd4Fuza01Fp+7yzg3A2dGdhG4WM
         uG8MzvRZpxqB7pF2A/T97WxLH77zxTFcTrBZqsNxW174M2patx/6jvddznZoOHtYDkEb
         wY0FZAFqYj2Xaver5XnBInj/ES+vwoEi0/lwUWo0Z0dRjhYiTsSqeZO6zKGCuXRDY+A2
         S94IHdzT8ugCQhDiMUIAfx9CrDbdnJ2e/nqA6lMGRmhkiZiNx/n6lD49UY/hYw0CjXMh
         qKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662588; x=1797267388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=XSp5ORLuVI6UFnn5ad9wGksYZNER20Zrv7vAP76ioPLf5WXVaw13NwdIjZhd/QyFAl
         ENn7Mam1lemPjcPy+OYkTzUGOqXw1hemOKGF/cmA2xwpiLcd2wYZiZq9+LTuOlZDL4Em
         n3mBe5XbNlJTDRMYux4xuWRsHNSndWAsZwvDYCpKm+Tv6pN8OLDJ+7P4nhRfKl0UhUT2
         nxaFzOF35WREApkMHGbD379UDhzzPUGMIJKOO5P9AxRLRAq3HSCzTsBZ3WD94W9XBdQf
         4RPQ18KkTtRYsXDE8tbYwdCzEEgmL1OvXBE3YUgyDgHTLkaAANrG86bvHjXH6Eydx7K0
         GIlQ==
X-Forwarded-Encrypted: i=1; AL+hErFr83j/9ABYhy1Iu+KSa63OqfiyGmUzCqtIMRDlAOI6yFciAawMwvtn0t98BSQb2Gx2qOo=@lists.linux.dev
X-Gm-Message-State: APuU4Z85lHzQ8ySgWNsVSTxd2cXpXK0O3XLQevinEBI5sIYQGVquhpeJ
	hCvnd4TFeTLa/I5LetBshBplCqjmyDvlTKnu/R9maOmSvyfvN+W0hEOn
X-Gm-Gg: AZFdTZc+wx+S/CicRmu4LwW8VHp6ple4wQG34C/IV3uCb9KOWZOtR/vHayqk+KPXGd8
	biJLfTfC9/Wf0I/8gCXFD9tRbTA35UE7SnGLTNJMeERNUoOK5UBZw6Ue8KdOjxMwFGKREKIeC75
	afT1SQCR0FFop2wnR/UoKdNNSGVpMdyhmBW3KD91GAp2bGhqsltauXQRgwCcL9vLHZIjjcAq3WL
	8TbHRIly0uZhdvsVEw/rHzdDk6tu5OJ+jPZ2/eMh+b2G1ZeUGPJoMM10TpvD33JPPPnTSjagxJ/
	dUpYjhwqAhmhRRvwpH66AGz2+n3U/hw1rkxLxXkn14jISa42alK2K4+Kze1UcNxj5/vYLwWNUJG
	bvRhN/tUnZzajQ75ik9tQSbhGLXdzB5gamkL3L+44Sd81+GFJfn0fBkp/rAbljJ9IBiy+3Z+fg/
	Mrte9Rvg1gMP89joDBSUL9xuOhgJFDAvrsZQU2zzKy5URpAJrGgGUSD1Sj+DZm2ZzxefccL9SgC
	BFO4iqjFVksQGUqbR5tiALCVFNgyQQPK5aLc5142Nsg4SondbIatfSPeonJ0CKxUTR2dzhs+oBG
	JuYijr1MDAJVXo6xz1PmeFsYyKN7LyMHdKiZcWzBKuebj0QMQ6DJZG20favVrulSWHtuiLVo
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr222911545e9.4.1796662588220;
        Mon, 07 Dec 2026 08:56:28 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:27 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:56 +0300
Subject: [PATCH 08/19] clk: mediatek: Add MT6895 pericfg_ao clock support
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
Message-Id: <20261207-clk-mt6895-v1-8-50b3bea13c96@gmail.com>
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

Add the driver for the MT6895 pericfg_ao clock gates. Unlike the
pericfg_ao of other recent MediaTek SoCs, each gate group has no
separate set and clear registers: a single register gates the clocks
whose bits are set.

The vendor driver parents the gates of the second USB port to the muxes
of the first one, usb_sel and ssusb_xhci_sel. Parent them to usb_1p_sel
and ssusb_xhci_1p_sel instead: the second port does not release its sys
clock domain from reset while usb_1p_sel is gated, nor its xhci clock
domain while ssusb_xhci_1p_sel is gated, whatever the state of usb_sel
and ssusb_xhci_sel.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile             |   2 +-
 drivers/clk/mediatek/clk-mt6895-peri_ao.c | 107 ++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 9a280915976f..06db20ffaac2 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-peri_ao.c b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
new file mode 100644
index 000000000000..4b0e86e118f1
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
@@ -0,0 +1,107 @@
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
+static const struct mtk_gate_regs perao0_cg_regs = {
+	.set_ofs = 0x3c,
+	.clr_ofs = 0x3c,
+	.sta_ofs = 0x3c,
+};
+
+static const struct mtk_gate_regs perao1_cg_regs = {
+	.set_ofs = 0x40,
+	.clr_ofs = 0x40,
+	.sta_ofs = 0x40,
+};
+
+#define GATE_PERAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_PERAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate perao_clks[] = {
+	/* PERAO0 */
+	GATE_PERAO0(CLK_PERI_AO_UART0, "peri_ao_uart0", "uart_sel", 0),
+	GATE_PERAO0(CLK_PERI_AO_UART1, "peri_ao_uart1", "uart_sel", 1),
+	GATE_PERAO0(CLK_PERI_AO_UART2, "peri_ao_uart2", "uart_sel", 2),
+	GATE_PERAO0(CLK_PERI_AO_PWM_HCLK, "peri_ao_pwm_hclk",
+		    "peri_axi_sel", 8),
+	GATE_PERAO0(CLK_PERI_AO_PWM_BCLK, "peri_ao_pwm_bclk", "pwm_sel", 9),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK1, "peri_ao_pwm_fbclk1",
+		    "pwm_sel", 10),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK2, "peri_ao_pwm_fbclk2",
+		    "pwm_sel", 11),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK3, "peri_ao_pwm_fbclk3",
+		    "pwm_sel", 12),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK4, "peri_ao_pwm_fbclk4",
+		    "pwm_sel", 13),
+	GATE_PERAO0(CLK_PERI_AO_BTIF, "peri_ao_btif", "peri_axi_sel", 14),
+	GATE_PERAO0(CLK_PERI_AO_DISP, "peri_ao_disp", "disp_pwm_sel", 15),
+	GATE_PERAO0(CLK_PERI_AO_DISP_H, "peri_ao_disp_h", "disp_pwm_sel", 16),
+	GATE_PERAO0(CLK_PERI_AO_SPI0_BCLK, "peri_ao_spi0_bclk", "spi_sel", 17),
+	GATE_PERAO0(CLK_PERI_AO_SPI1_BCLK, "peri_ao_spi1_bclk", "spi_sel", 18),
+	GATE_PERAO0(CLK_PERI_AO_SPI2_BCLK, "peri_ao_spi2_bclk", "spi_sel", 19),
+	GATE_PERAO0(CLK_PERI_AO_SPI3_BCLK, "peri_ao_spi3_bclk", "spi_sel", 20),
+	GATE_PERAO0(CLK_PERI_AO_SPI4_BCLK, "peri_ao_spi4_bclk", "spi_sel", 21),
+	GATE_PERAO0(CLK_PERI_AO_SPI5_BCLK, "peri_ao_spi5_bclk", "spi_sel", 22),
+	GATE_PERAO0(CLK_PERI_AO_SPI6_BCLK, "peri_ao_spi6_bclk", "spi_sel", 23),
+	GATE_PERAO0(CLK_PERI_AO_SPI7_BCLK, "peri_ao_spi7_bclk", "spi_sel", 24),
+	/* PERAO1 */
+	GATE_PERAO1(CLK_PERI_AO_DMA_BCLK, "peri_ao_dma_bclk",
+		    "peri_axi_sel", 5),
+	GATE_PERAO1(CLK_PERI_AO_USB_FRMC, "peri_ao_usb_frmc",
+		    "univpll_192m_d4", 8),
+	GATE_PERAO1(CLK_PERI_AO_USB_SYS, "peri_ao_usb_sys", "usb_sel", 10),
+	GATE_PERAO1(CLK_PERI_AO_USB_XHCI, "peri_ao_usb_xhci",
+		    "ssusb_xhci_sel", 11),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_FRMC, "peri_ao_usb1p_frmc",
+		    "univpll_192m_d4", 15),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_SYS, "peri_ao_usb1p_sys",
+		    "usb_1p_sel", 17),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_XHCI, "peri_ao_usb1p_xhci",
+		    "ssusb_xhci_1p_sel", 18),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1, "peri_ao_msdc1", "msdc30_1_sel", 21),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1_HCLK, "peri_ao_msdc1_hclk",
+		    "peri_axi_sel", 22),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2, "peri_ao_msdc2", "msdc30_2_sel", 23),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2_HCLK, "peri_ao_msdc2_hclk",
+		    "peri_axi_sel", 24),
+};
+
+static const struct mtk_clk_desc perao_desc = {
+	.clks = perao_clks,
+	.num_clks = ARRAY_SIZE(perao_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_peri_ao[] = {
+	{ .compatible = "mediatek,mt6895-pericfg-ao", .data = &perao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_peri_ao);
+
+static struct platform_driver clk_mt6895_peri_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-peri_ao",
+		.of_match_table = of_match_clk_mt6895_peri_ao,
+	},
+};
+module_platform_driver(clk_mt6895_peri_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 peripheral clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

