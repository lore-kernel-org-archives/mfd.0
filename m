Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662626;
	b=BGJjUIv6ZLTuEXQ5qvw37eslBItRoHIA9W9r4WN3MuCDas+fiG+NJvoOF5RxzlhtumPO
	 28lycyL/uGcv/MwT+UPnn/QNsa74sM0C7QmIbBbF537UGFJ/031O927pD7ooaTz+6V62I
	 rwaFh37mi4WlQKnldogzhAh+Z8he8BzUmIfGHskFXqVK9aiV3Gcdsm0KuMImZRVvcPWqF
	 IyMhOw0QlFTZgbiH8x9oKlWf6Az5aaoqEDRa0mpMYn/G559OY5xY/wdy2GbT8/hDQ+USG
	 v5dtYpSeOLioAwzAKccGCBb+NcRpGttkwdIkztXn/eryZbqHSVtNPkVoGEK38BGcnDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
	b=FTDJF/tNSQcWm/cadDoXVe8IUmtoytBhFfqJIgSr5mUMqqKmHU5YB0jbdGXbKYzXLaZj
	 jSG0X5dIHZnX/mqP/8FUzbiWETXUtmTwWNZfqb81rcaSu+H561tpIXR0kC2YVnUqMS0mX
	 Mo+6a4AbA4JTe9OjMKOeplM/aFw9LNfUVb965w0sahOhw4rU29P2jNaXj/Atb6yySHH/T
	 nuFeWVWbPM4YbsC8EdppyuHY5zkVqAqdM5kXqFiwVJQbARkb4yIj/909zX5bIPf5C5uw8
	 iJgcEV4jt5M+upK+NRyytmrg5zCi/YoIM+oDbBoZGDWBOrJjpCtOw4ksP95SFoM0Q6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/fKRqNu";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ABD606A680
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4ABD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/fKRqNu
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2381488f8f.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662624; x=1797267424; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=j/fKRqNuRA9AwL1lBklJfpkKPcrGHy4MeNmVo/Zy10dsezay3v6lT8IyHuPDzkOPGG
         Kkog/wmuL+xL8iNY+8WV7fn9FBMArwCPQO2jNuLDmA9Q+8ybyZ/MjPpYfvyX7Mxnd96S
         nfNFvEm08VHs2u03/qrBfo4PLW4JkB8Ct6MgkzZ62An3XUHH1/Xa0p1hthiCNajFyA8B
         LSUD1P5yS7nqw4iNbMY3VX6NK7xPRiCYxP2ESrbzbwK/8o1IFZolx0OYnxpVXmLLg3eB
         1HkmnXAIXNfbVudqRdhm32HApxOOWAEqA7i234N8oJxn3/BfiVr5vV87wU0G8k80IuPB
         h1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662624; x=1797267424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=Yh4Os0I0eN3zswoS1Vqtwk8psqrWgFywgSPxWXNC3YQNqYzfANVqjQ4BfW0Hyj3CJc
         z7OFOiTAZflxMtN9HesHPkiO3uaDqSgnuVFmq63vjRAwUbOsgF12imvE9ZateRWdMGSj
         x4Cjym49hJD+mfNI5gdZmZY7+fbv7dX5atJqhO3vZzrgxx8XTASPnXidewF2slFCA+LS
         sUWpKeIzxIaZydNXmcHjQvsL4Vkykj9cPR3jHULVRR1X3tJ2I4UpNmYY2buZiNQZU9WW
         x1arOF4YqHv/y4X2OxKZf788wG6Wr3GxEmd1gPy41gRC38H+giaGg8sJG0c77a5RDXuI
         WkUA==
X-Forwarded-Encrypted: i=1; AL+hErEU1u1/U6ZfyIvjcCiHQ2XrLChyVguYKvk/1DXjrVjar2W6Cvp3t24++C7IWQH9EcdmmCM=@lists.linux.dev
X-Gm-Message-State: APuU4Z/FR9nMexaAFGHh84OncDOCqvQl/u8pj3pNCT0nXgddi1KLppiP
	GZaBq5Z6LPLDfg+lKl48Kzr5zxeBgTEBzKOl5jeUJR+yQClJcgXJBelf
X-Gm-Gg: AZFdTZdyOUw47RXOOJWVlfc7sILG9RrwBNL7WKme3tibM32Zo8D4XeaaCQ4fflfqUeI
	0jv4LaPKLwB1HZ085Ut6eY0xgX6YvUWDOUcnO0NFnB8WKZ2LFXxa/6RtQw7aVzD8J9xsw7Jafru
	jLNdCu0delSgUQHftjJfe0lQDtqEsnCwNW0QNFjIKh4XcVwcr7Sl0ACTF9iMEw878Wa5pz6orWp
	FHepvBVdXiyvt8M/BNgLHrCiGZ5po3LA3T3OGX4J5FiyiRG7u1vw8fgK+95EJKBkuMaXeneIkS/
	fNZ0KDUjD20xR0R67FFxq0QLQImZw2qgLcjkrRSyciNff/A6onSvLogoWXeKMq7hmEku7ZClj7y
	AmUcaYKITTqAaW3mxOcDZwckL2B7J6DO4nOpiDkMKyrLgn1DSBd3hqlgs9gSC3hBe1Xjy1Qk0Uk
	3s+i47vtbGq5Rdl6Slb19iRWV56++ijsJzIIkk4hoTO/gGDgd1W/fik6GusaBEkPar+gSs72h3f
	T6Lg3LzU/DRIGEvWUQPBtOaWv0sKHcp8CZcDSzQ0sS3rs2Iwr2HDkmUcT8dHyzxpdgPzgHwKVa0
	eniaj7DDVmXixSjP/Q7adF9zG+0IYL+8CIiGsPSsTzyfWWccgDGNw3FQK2ZKI8tGQfKPPFefOA=
	=
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr4786125e9.7.1796662624173;
        Mon, 07 Dec 2026 08:57:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:05 +0300
Subject: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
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
Message-Id: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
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

Add support for the clock gates of the MT6895 camera control unit
(CCU). The block is in the CAM_MAIN power domain, and SCPSYS needs its
larb gate as a subsys clock to switch that domain, as the vendor driver
does, so the controller can not depend on it and does not use runtime
PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 +++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-ccu.c | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 86a9b5d6253d..3cc889706693 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_CAMSYS
 	help
 	  This driver supports MediaTek MT6895 camsys clocks.
 
+config COMMON_CLK_MT6895_CCUSYS
+	tristate "Clock driver for MediaTek MT6895 ccusys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 ccusys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1acc505fe9ff..f30346fb5a39 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CCUSYS) += clk-mt6895-ccu.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek/clk-mt6895-ccu.c
new file mode 100644
index 000000000000..21c83c7afb79
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
@@ -0,0 +1,59 @@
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
+static const struct mtk_gate_regs ccu_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CCU(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate ccu_clks[] = {
+	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
+	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
+	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
+	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
+};
+
+/*
+ * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
+ * controller must not depend on that domain.
+ */
+static const struct mtk_clk_desc ccu_desc = {
+	.clks = ccu_clks,
+	.num_clks = ARRAY_SIZE(ccu_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_ccu[] = {
+	{ .compatible = "mediatek,mt6895-ccusys", .data = &ccu_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ccu);
+
+static struct platform_driver clk_mt6895_ccu_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ccu",
+		.of_match_table = of_match_clk_mt6895_ccu,
+	},
+};
+module_platform_driver(clk_mt6895_ccu_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 ccusys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

