Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662614;
	b=aDgskDbcUqkuQSzO+KgHS3qb/5jP3dl7d5l9VX0DmEO6Zcv3QuCcljBtt+VEIcZ8r1GP
	 nv7uJOPnaPvw8Mgj9qTjkm5+Ya1ZkEW+QDV/u09Xxso/3kxH6YGEjIGiTVrLnWh7QXalG
	 9dV2RUQFHNdCJ/T1ov6lFc+4OxnQbx6XBDRfAy79D7A0A29TVEk2tunkoz3Eww40QxMDO
	 o2FPeQxPPwhRYaFzk6Oc6+rIwtkSk70ECj6Skx8lNwOrzpB9CQKd4te6D0Aq1sHiHdYpb
	 qn4LmlcP6KD4a0WmiazSiTx82+MvWL/F9vunumBwVj228pPRcQZ7lfclxQ2cf/3P8dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
	b=Chz5sFp5QFmKLpLsNUuDIS5WunVzP1tBscdpdqR5JAEQF3+6UO5gA7FIXlAizCJHbRqx
	 /ZaHvWQ3hmj7cd7E5YngbYc7fioVKVWqJeDPElJliN84I8l+IaA43iR7ZQfCQUcwomg0M
	 FmCjh2sJ1ppUMWgVvCnoiBq5JkDJSWgwM7DB6a80FetdpnQjHDLMFAQE1WnWc2U4BNIns
	 /PmhSUF+hv6MRoAgQMTRWG4liooyzee24hkP1vGTjgcJw1fUmTPf8AiJqkZzVId3GURhs
	 nw4ZK643JioeCU7qi7dxqaI5CIIMk7C/rsO+h3J4OOJIAgW6mT2fcTjYTXe7UgdoHVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RVf/qxuj";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FAC606A695
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FAC606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVf/qxuj
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2112443f8f.3
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662613; x=1797267413; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=RVf/qxujhLXAbNALpJG1I18BtpeVTkdduL+r4msey0F5yfxm/KE8U7fDJLg7cFoV+J
         ZuyzBm56ZoUi/h3/s48OQa5yafVId0FKjPY/wo3vfwx0yjEGmJiJdY++rSeU+WkHP8pz
         w98EWMXn6vBPEZ9TvUjmkUmwfeZOhQaRCgQtKO7SH6uvTtAXm/CIbJ962uMCLlLYuX17
         zA9xt9d8DQ1beWbWhVeO/FDi8JMZowW87m5sUDUdKA3GM/wTWMxoZDv2+bTBGG8bBGNX
         ayaD5XpOxwIWoJ2GSpaVtEdont86Nc5OSgWZxTZgzzG4LbLHO9EFUBktFvYAScrzUqXT
         R1Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662613; x=1797267413;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=DyPeCVxixifsrwnbHzP5c9xvGtwHmtBOltSe/yfu4FZiwt6le1ZB55SKFm/Zw0qrp4
         GAtF9HDsNRYORJXjC6NR/T3W7nObWNvxfgSYpJaq2ZNRxHNeA4XJnN74bDFW2o8Zni3s
         vRUg0XuwoQFRuWBek4JPjuZw5aNsCD0vtPoMvmx5ICWvAtRdfaWgmK3Rg5WIHOs7eD05
         pR1VDn9AoKpPmCbYkYUS7sz2g1rWeXAa5sdreyTpBk+rMZ+nyAZN+cMZAYKkY3Uqaa05
         NIg2Ka73kk722ICmCHFBKLY8Ih2UoOS+GeUBfGikvKS1Fi4gBCzT2knUtphBI5EmhnTr
         NvdQ==
X-Forwarded-Encrypted: i=1; AL+hErHHFdRyKoqNuKRDA+0Q73zNxOy29W5GlycgsVPqnRiOKff7Dqfo0/z+QYapzT8sUXpBpfA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRU7Ty3befU9+7VCk29wqfv39sfP1f6rAvlFKMh0NeqS3qwDlu
	65yMWvRKrMImE01iCBCLDfQ+bmUi46a3uIh1EI8Og1mof746QGsRfvCA
X-Gm-Gg: AZFdTZdI03jb6tbecM0PhtC+z/QoJJehA/BjvVsYau5L6sJEybkCnEPnHSQvxOXJicX
	mjqIN6QMw/m6/fXW0xcgSpzGdkQ3pR7KAVmnZsdHmDaOY7qSOEKr0IKfOxidivBeEjL+B+2HL5B
	Nixt5wu7xSvv7kAJutkRf4/ql4snR0K7IF99FH+lgra8V3tJCYLENjjGT9jH/aS5+F8J1jFGgUX
	bscM8T22YOgSQH2clLFShaNuRxWVCSKL1scO4sou2+ZSH8f1Ug/QBslntu6dx41rn9BdfUOK2Mx
	wd0CuRYVXhVbfRgDtYDOphPgV8U35X0nLol/zOCoF6OJbo8XPkghKDdyFyU+s4/oXum3qFdEFQc
	q+KGahH49dZ79CYui7sAdnlbtciS0d/ObdRnVPIG4V7MamZITyvSMxUkvpJ72GTIkDidP0ufL//
	qZrZjFdSQyf9iSE6H4ghONXCABhYTUTYZ29p0ZKdpycPPbCM/n9GjeyNqPrFlOc9I1bR7jbX2BZ
	zrYMbi9fJJszZojaR9pwVqxvokaBX3yPs6BeII1UFmzVJVR4ydBCGbOPiCaVo5rmdM9/7YQmdvH
	SHbV0VuwiRGnJDixM1pMF5X5/mxEYMNsurJDwo0rFIQNSIPSvTsbu6aLVbZgpq6kbI92zKc7pru
	3Pt/YJhAHCuGce15WOA==
X-Received: by 2002:a05:6000:24c3:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4d1ead4fb98mr22186295f8f.47.1796662612578;
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:02 +0300
Subject: [PATCH 14/19] clk: mediatek: Add MT6895 mdpsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-14-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the two MT6895 MDP blocks, mdpsys0
and mdpsys1.

The SMI gate of each block is needed by SCPSYS to power the MDP domain
off, as the SMI larb acknowledges the bus protection, and SCPSYS gets
it as a subsys clock at probe. As for mmsys, the controllers therefore
do not use runtime PM, and the gates are marked CLK_OPS_PARENT_ENABLE.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig             |   7 ++
 drivers/clk/mediatek/Makefile            |   1 +
 drivers/clk/mediatek/clk-mt6895-mdpsys.c | 122 +++++++++++++++++++++++++++++++
 3 files changed, 130 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f02a2c9a91e5..5b299dacd7d1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MDPSYS
+	tristate "Clock driver for MediaTek MT6895 mdpsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mdpsys clocks.
+
 config COMMON_CLK_MT6895_MFGCFG
 	tristate "Clock driver for MediaTek MT6895 mfgcfg"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 002989d7ee0a..3446246c874c 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mdpsys.c b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
new file mode 100644
index 000000000000..55cf345a3e19
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
@@ -0,0 +1,122 @@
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
+static const struct mtk_gate_regs mdp_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+#define GATE_MDP(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mdp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mdp0_clks[] = {
+	GATE_MDP(CLK_MDP_MUTEX0, "mdp_mutex0", "mdp0_sel", 0),
+	GATE_MDP(CLK_MDP_APB_BUS, "mdp_apb_bus", "mdp0_sel", 1),
+	GATE_MDP(CLK_MDP_SMI0, "mdp_smi0", "mdp0_sel", 2),
+	GATE_MDP(CLK_MDP_RDMA0, "mdp_rdma0", "mdp0_sel", 3),
+	GATE_MDP(CLK_MDP_FG0, "mdp_fg0", "mdp0_sel", 4),
+	GATE_MDP(CLK_MDP_HDR0, "mdp_hdr0", "mdp0_sel", 5),
+	GATE_MDP(CLK_MDP_AAL0, "mdp_aal0", "mdp0_sel", 6),
+	GATE_MDP(CLK_MDP_RSZ0, "mdp_rsz0", "mdp0_sel", 7),
+	GATE_MDP(CLK_MDP_TDSHP0, "mdp_tdshp0", "mdp0_sel", 8),
+	GATE_MDP(CLK_MDP_COLOR0, "mdp_color0", "mdp0_sel", 9),
+	GATE_MDP(CLK_MDP_WROT0, "mdp_wrot0", "mdp0_sel", 10),
+	GATE_MDP(CLK_MDP_FAKE_ENG0, "mdp_fake_eng0", "mdp0_sel", 11),
+	GATE_MDP(CLK_MDP_DLI_ASYNC0, "mdp_dli_async0", "mdp0_sel", 12),
+	GATE_MDP(CLK_MDP_DLI_ASYNC1, "mdp_dli_async1", "mdp0_sel", 13),
+	GATE_MDP(CLK_MDP_RDMA1, "mdp_rdma1", "mdp0_sel", 15),
+	GATE_MDP(CLK_MDP_FG1, "mdp_fg1", "mdp0_sel", 16),
+	GATE_MDP(CLK_MDP_HDR1, "mdp_hdr1", "mdp0_sel", 17),
+	GATE_MDP(CLK_MDP_AAL1, "mdp_aal1", "mdp0_sel", 18),
+	GATE_MDP(CLK_MDP_RSZ1, "mdp_rsz1", "mdp0_sel", 19),
+	GATE_MDP(CLK_MDP_TDSHP1, "mdp_tdshp1", "mdp0_sel", 20),
+	GATE_MDP(CLK_MDP_COLOR1, "mdp_color1", "mdp0_sel", 21),
+	GATE_MDP(CLK_MDP_WROT1, "mdp_wrot1", "mdp0_sel", 22),
+	GATE_MDP(CLK_MDP_RSZ2, "mdp_rsz2", "mdp0_sel", 24),
+	GATE_MDP(CLK_MDP_WROT2, "mdp_wrot2", "mdp0_sel", 25),
+	GATE_MDP(CLK_MDP_DLO_ASYNC0, "mdp_dlo_async0", "mdp0_sel", 26),
+	GATE_MDP(CLK_MDP_RSZ3, "mdp_rsz3", "mdp0_sel", 28),
+	GATE_MDP(CLK_MDP_WROT3, "mdp_wrot3", "mdp0_sel", 29),
+	GATE_MDP(CLK_MDP_DLO_ASYNC1, "mdp_dlo_async1", "mdp0_sel", 30),
+	GATE_MDP(CLK_MDP_HRE_TOP_MDPSYS, "mdp_hre_mdpsys", "mdp0_sel", 31),
+};
+
+static const struct mtk_gate mdp1_clks[] = {
+	GATE_MDP(CLK_MDP1_MDP_MUTEX0, "mdp1_mdp_mutex0", "mdp1_sel", 0),
+	GATE_MDP(CLK_MDP1_APB_BUS, "mdp1_apb_bus", "mdp1_sel", 1),
+	GATE_MDP(CLK_MDP1_SMI0, "mdp1_smi0", "mdp1_sel", 2),
+	GATE_MDP(CLK_MDP1_MDP_RDMA0, "mdp1_mdp_rdma0", "mdp1_sel", 3),
+	GATE_MDP(CLK_MDP1_MDP_FG0, "mdp1_mdp_fg0", "mdp1_sel", 4),
+	GATE_MDP(CLK_MDP1_MDP_HDR0, "mdp1_mdp_hdr0", "mdp1_sel", 5),
+	GATE_MDP(CLK_MDP1_MDP_AAL0, "mdp1_mdp_aal0", "mdp1_sel", 6),
+	GATE_MDP(CLK_MDP1_MDP_RSZ0, "mdp1_mdp_rsz0", "mdp1_sel", 7),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP0, "mdp1_mdp_tdshp0", "mdp1_sel", 8),
+	GATE_MDP(CLK_MDP1_MDP_COLOR0, "mdp1_mdp_color0", "mdp1_sel", 9),
+	GATE_MDP(CLK_MDP1_MDP_WROT0, "mdp1_mdp_wrot0", "mdp1_sel", 10),
+	GATE_MDP(CLK_MDP1_MDP_FAKE_ENG0, "mdp1_mdp_fake_eng0", "mdp1_sel", 11),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC0, "mdp1_mdp_dli_async0",
+		 "mdp1_sel", 12),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC1, "mdp1_mdp_dli_async1",
+		 "mdp1_sel", 13),
+	GATE_MDP(CLK_MDP1_MDP_RDMA1, "mdp1_mdp_rdma1", "mdp1_sel", 15),
+	GATE_MDP(CLK_MDP1_MDP_FG1, "mdp1_mdp_fg1", "mdp1_sel", 16),
+	GATE_MDP(CLK_MDP1_MDP_HDR1, "mdp1_mdp_hdr1", "mdp1_sel", 17),
+	GATE_MDP(CLK_MDP1_MDP_AAL1, "mdp1_mdp_aal1", "mdp1_sel", 18),
+	GATE_MDP(CLK_MDP1_MDP_RSZ1, "mdp1_mdp_rsz1", "mdp1_sel", 19),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP1, "mdp1_mdp_tdshp1", "mdp1_sel", 20),
+	GATE_MDP(CLK_MDP1_MDP_COLOR1, "mdp1_mdp_color1", "mdp1_sel", 21),
+	GATE_MDP(CLK_MDP1_MDP_WROT1, "mdp1_mdp_wrot1", "mdp1_sel", 22),
+	GATE_MDP(CLK_MDP1_MDP_RSZ2, "mdp1_mdp_rsz2", "mdp1_sel", 24),
+	GATE_MDP(CLK_MDP1_MDP_WROT2, "mdp1_mdp_wrot2", "mdp1_sel", 25),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC0, "mdp1_mdp_dlo_async0",
+		 "mdp1_sel", 26),
+	GATE_MDP(CLK_MDP1_MDP_RSZ3, "mdp1_mdp_rsz3", "mdp1_sel", 28),
+	GATE_MDP(CLK_MDP1_MDP_WROT3, "mdp1_mdp_wrot3", "mdp1_sel", 29),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC1, "mdp1_mdp_dlo_async1",
+		 "mdp1_sel", 30),
+	GATE_MDP(CLK_MDP1_HRE_TOP_MDPSYS, "mdp1_hre_mdpsys", "mdp1_sel", 31),
+};
+
+static const struct mtk_clk_desc mdp0_desc = {
+	.clks = mdp0_clks,
+	.num_clks = ARRAY_SIZE(mdp0_clks),
+};
+
+static const struct mtk_clk_desc mdp1_desc = {
+	.clks = mdp1_clks,
+	.num_clks = ARRAY_SIZE(mdp1_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mdpsys[] = {
+	{ .compatible = "mediatek,mt6895-mdpsys0", .data = &mdp0_desc },
+	{ .compatible = "mediatek,mt6895-mdpsys1", .data = &mdp1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mdpsys);
+
+static struct platform_driver clk_mt6895_mdpsys_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mdpsys",
+		.of_match_table = of_match_clk_mt6895_mdpsys,
+	},
+};
+module_platform_driver(clk_mt6895_mdpsys_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mdpsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

