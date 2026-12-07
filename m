Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662598;
	b=ZTiwwGyCJvofNJFz+H2AISfWMfP5qCLqSoy+CxQJw8Tab9UHz45xuRDnzOWa9gNAaY6c
	 g27tGBJqykTvJvxDejPxbqtj527jS9o8dYpC+6Z69Hdau9GrTvDoDx5AuA/QRkxwDk4Ax
	 aweUE7tboKvUnmC7wD3rxy8IEXr4V42PFoCrfawX8NDNq4EyVVKPZbWRS+qNscZg+a+x2
	 YqO5e4k3T1Thz6sO8hNehy1nmjONVhvcVas3f9PKWzXu/0NwocDAGU8XWg52NiFW90tvf
	 lm0/YlXRvlVi1fmrL4WIF0ouytPAzJGZPsbSyl5jEBaDZjPaUBHhUfG9qts49yeRb9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
	b=LZbTh8lmTPpz3rZvD4C/jEDaqsfJ7eLa3GMwaslPi8z2G/c2lLHnKXn4FTCjfXJNHVvW
	 cdCIstc06QmygynYe2NciGTTr3yOoql4x2HOMDbsP0+4MySGk0AiY9Hc8b5l/Wq6k+T40
	 bvpmX4ppCY1ptbiVdFC+tB2sfz58StI0xRb2G2jxR7FEVpPwrIPl2O/12rH4s13D/5qn4
	 QCV4Lg09M6AvScAO/1sQ8GxnIJ9Zl3NXbdq23ZkX7CpGe0iu347YS4drUnk2mVyHo4hqn
	 WTjxUXnzM9Pyu+YsyJ1KeZJCRlkT0CZI+udAnM9PKZFtUetBcpAZlAHa0r054DBoDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI5q+56M;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FA2606A330
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FA2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UI5q+56M
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso2611021f8f.1
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662596; x=1797267396; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=UI5q+56MN6iF/NmUQ1yVoCp/tcCC2MAsCffn8u74FoWNMm/SiUBJRrg2u3mmJDQBOb
         XZlMuSeiclCEJDhs3OC8C1ONkcH2ZzR4Jp7P7R94xpw1pbByKC2OUKH9pIZJ/i3aiOrw
         SQ7U7+Xyd0hZsN+yAnFTBEQ0PYsqYOwRVX/j03Z9Odt1oGj3AYkwMmLHHAYV1IxRzu12
         HiAD2ZgdTS+E+yBbr8NLMltaYSqjPaoFKguhE8Bwuw9tHBdIPEI40VaIIYQl9e/b7Vzl
         zYBeONj1QY3jCw5NU7qkS24lWmU2603tnUwLExETAlh/e5o4OyEzMKoPFbsgfvmYxL4e
         g5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662596; x=1797267396;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=vt68qsCvCSa6wwNYS43fq2UbSFc8ovUGRzyi2yvMcaM/q0l0Z/Yfwkv9yJKfj37xVC
         VbXqh2xTqGEHeEF+w3ky2eIRS6wHwYDT5bG7Hy/8GpsTfgZZjc2en4LhwS8YJVJ1P+4S
         BZ6I9G0TWD/5gKRWObvRamG8/47JYT26daJTsiMNkFBq8981Dqyq5iaukqaq1qfP35YS
         GJQwcF/wdR6bObt7hoWdQ+7LUOAFmlYmGJlf+LqR7wPNCDLwFgWzQ/GAlkA5frx3uBtJ
         z2/iXfyUfNYvAHC7Eiloe7MS1lJPu3GGBczAKKj6UK6D74mldrXBuiD6QnTWeUZ/ofQL
         bOZQ==
X-Forwarded-Encrypted: i=1; AL+hErGFjK9GoetIuuCC92/++spofSQECloVfLhr62/DPWeUEcTJXfa/FQ780AVYzfrPuCMC3JY=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4S2zbMgE5nMf4XYgF1z31p2ob+YoeLJWkXF9N8A4Alz47TovT
	UMxwo+K2r2zxTjzrpDs8W6uW1K9/88tcSFM2kQ+2HMk/uqQSMeAkbJ0Z
X-Gm-Gg: AZFdTZdbIdre0hNlSFAQ1yVXJSEC3IKAWfbKdHmBBP7hG8AVmd7+ysZE4rjsJFVlZaQ
	ZaPeymY/yX02mtm2YBWVDNZQvvLGGuCUXQwPB6P77jaysRuX+avwMlJgzFpJ585VtDhnJw25t7C
	z/ORLtYBY30KwclClqquOePUDtlwOr0UCpBwHRhZMUA+bV4KgTUu7h3vPQLGmjBmXQyg14kFCCz
	U8Lt0Ndkz77p0o9GURRngh1W4cRsmnHJCVZ4KvcLpa1bzvoBAm6n33iWJG7xaoMWlXcM4DQqd9k
	xctAj3PYnLcxCSYv/Mi2qktH6n8QWeH7EH46WmjtLad5bAoCEyYWtUU3sTf5TazkbR2S2Fucb43
	0fJp0lS03D5uJ6gftxHOB4FVjH0eWbKJNy5kYNL2UWKyEMqtbKVI4ucRS32MnxbqJm3nk0D0OX5
	4DBbuHfeVA9Bpg4ZKG3NrXQTiNG8MBx5LzlbJ9VfOQw9dDOakkXNUfjSsroGzxb444zT9hVFslx
	gggkGA4XW0XVNHCNt/ZMAcs/AxDmUOQKj18rsE1FEW2x+9nY+OKic0C/YaSoSCKTIRc0eD/PRMb
	yNliCAQ0Qf0NEv36QbAU12qD9HEUgSaIEGrr5njrKyQm8GV7NUDCgzDC0QzXX+uGFDOQ2ve5Yei
	Qv8R9CFdi4id1MUfhnA==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16270731f8f.8.1796662596330;
        Mon, 07 Dec 2026 08:56:36 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:35 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:58 +0300
Subject: [PATCH 10/19] clk: mediatek: Add MT6895 vlpckgen clock support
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
Message-Id: <20261207-clk-mt6895-v1-10-50b3bea13c96@gmail.com>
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

Add the driver for the muxes of the MT6895 VLP clock generator, which
feed the SCP, SSPM, SPMI and PMIC wrapper blocks among others.

The vendor kernel for MT6895 references the GPT bus clock mux in
VLP_CLK_CFG_0 and the APEINT 66M mux in VLP_CLK_CFG_3, but does not
describe them. Take their layout and parents from the vendor driver
for MT6983, whose other VLP muxes mostly match those of MT6895. On the
stock firmware the frequency meter agrees with the selected inputs:
26 MHz for the GPT bus clock on input 0, and 65.2 MHz for APEINT 66M
on input 2, osc_d4 of the 260 MHz ULPOSC.

vlp_scp_spi_sel is described with a 2-bit field like vlp_scp_iic_sel:
both have the same four parents, which the 1-bit field in the vendor
driver could not select.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c | 189 +++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c902531fae24..2cd1f94b0510 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
+				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vlpckgen.c b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
new file mode 100644
index 000000000000..17c662935117
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-mux.h"
+
+static DEFINE_SPINLOCK(mt6895_clk_vlp_lock);
+
+static const char * const vlp_scp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4",
+	"univpll_d3",
+	"mainpll_d3",
+	"univpll_d6",
+	"apll1",
+	"mainpll_d4",
+	"mainpll_d7",
+	"osc_d10"
+};
+
+static const char * const vlp_pwrap_ulposc_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d7",
+	"osc_d8",
+	"osc_d16"
+};
+
+static const char * const vlp_dxcc_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8",
+	"osc_d10"
+};
+
+static const char * const vlp_spmi_parents[] = {
+	"tck_26m_mx9_ck",
+	"clk13m",
+	"osc_d8",
+	"osc_d10",
+	"osc_d16",
+	"osc_d7",
+	"clk32k",
+	"mainpll_d7_d8",
+	"mainpll_d6_d8",
+	"mainpll_d5_d8"
+};
+
+static const char * const vlp_pwm_vlp_parents[] = {
+	"osc_d10",
+	"osc_d4",
+	"clk32k",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_axi_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d2",
+	"mainpll_d7_d4",
+	"mainpll_d7_d2"
+};
+
+static const char * const vlp_oscd10_26m_parents[] = {
+	"osc_d10",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_26m_oscd10_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10"
+};
+
+static const char * const vlp_apeint_66m_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d4"
+};
+
+static const char * const vlp_sspm_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"mainpll_d5_d2",
+	"ulposc",
+	"mainpll_d7"
+};
+
+static const char * const vlp_scp_iic_spi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d2",
+	"mainpll_d5_d4",
+	"osc_d10"
+};
+
+static const struct mtk_mux vlp_ck_muxes[] = {
+	/* VLP_CLK_CFG_0 */
+	MUX_GATE_CLR_SET_UPD(CLK_VLP_SCP_SEL, "vlp_scp_sel",
+			     vlp_scp_parents, 0x008, 0x00c, 0x010,
+			     0, 4, 7, 0x004, 0),
+	MUX_CLR_SET_UPD(CLK_VLP_PWRAP_ULPOSC_SEL, "vlp_pwrap_ulposc_sel",
+			vlp_pwrap_ulposc_parents, 0x008, 0x00c, 0x010,
+			8, 3, 0x004, 1),
+	MUX_CLR_SET_UPD(CLK_VLP_GPT_BCLK_SEL, "vlp_gpt_bclk_sel",
+			vlp_26m_oscd10_parents, 0x008, 0x00c, 0x010,
+			16, 1, 0x004, 2),
+	MUX_CLR_SET_UPD(CLK_VLP_DXCC_VLP_SEL, "vlp_dxcc_vlp_sel",
+			vlp_dxcc_vlp_parents, 0x008, 0x00c, 0x010,
+			24, 3, 0x004, 3),
+	/* VLP_CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_P_SEL, "vlp_spmi_p_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			0, 4, 0x004, 4),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_SEL, "vlp_spmi_m_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			8, 4, 0x004, 5),
+	MUX_CLR_SET_UPD(CLK_VLP_DVFSRC_SEL, "vlp_dvfsrc_sel",
+			vlp_26m_oscd10_parents, 0x014, 0x018, 0x01c,
+			16, 1, 0x004, 6),
+	MUX_CLR_SET_UPD(CLK_VLP_PWM_VLP_SEL, "vlp_pwm_vlp_sel",
+			vlp_pwm_vlp_parents, 0x014, 0x018, 0x01c,
+			24, 2, 0x004, 7),
+	/* VLP_CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_VLP_AXI_VLP_SEL, "vlp_axi_vlp_sel",
+			vlp_axi_vlp_parents, 0x020, 0x024, 0x028,
+			0, 3, 0x004, 8),
+	MUX_CLR_SET_UPD(CLK_VLP_DBGAO_26M_SEL, "vlp_dbgao_26m_sel",
+			vlp_oscd10_26m_parents, 0x020, 0x024, 0x028,
+			8, 1, 0x004, 9),
+	MUX_CLR_SET_UPD(CLK_VLP_SYSTIMER_26M_SEL, "vlp_systimer_26m_sel",
+			vlp_26m_oscd10_parents, 0x020, 0x024, 0x028,
+			16, 1, 0x004, 10),
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_SEL, "vlp_sspm_sel",
+			vlp_sspm_parents, 0x020, 0x024, 0x028,
+			24, 3, 0x004, 11),
+	/* VLP_CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_F26M_SEL, "vlp_sspm_f26m_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			0, 1, 0x004, 12),
+	MUX_CLR_SET_UPD(CLK_VLP_APEINT_66M_SEL, "vlp_apeint_66m_sel",
+			vlp_apeint_66m_parents, 0x02c, 0x030, 0x034,
+			8, 2, 0x004, 13),
+	MUX_CLR_SET_UPD(CLK_VLP_SRCK_SEL, "vlp_srck_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			16, 1, 0x004, 14),
+	MUX_CLR_SET_UPD(CLK_VLP_SRAMRC_SEL, "vlp_sramrc_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			24, 1, 0x004, 15),
+	/* VLP_CLK_CFG_4 */
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_SPI_SEL, "vlp_scp_spi_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			0, 2, 0x004, 16),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC_SEL, "vlp_scp_iic_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			8, 2, 0x004, 17),
+};
+
+static const struct mtk_clk_desc vlpck_desc = {
+	.mux_clks = vlp_ck_muxes,
+	.num_mux_clks = ARRAY_SIZE(vlp_ck_muxes),
+	.clk_lock = &mt6895_clk_vlp_lock,
+};
+
+static const struct of_device_id of_match_clk_mt6895_vlpck[] = {
+	{ .compatible = "mediatek,mt6895-vlpckgen", .data = &vlpck_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vlpck);
+
+static struct platform_driver clk_mt6895_vlpck_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vlpck",
+		.of_match_table = of_match_clk_mt6895_vlpck,
+	},
+};
+module_platform_driver(clk_mt6895_vlpck_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 VLP clock generators driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

