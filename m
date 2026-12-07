Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662563;
	b=lMMRBBk3exFcAHbAcLwAVVATEgsVfLEK6dsIf4a6Nw7yDsH27wN9/LQMBY3n5x+14hAQ
	 4hpoBei9vEGt5q5WUUKtM8vM64nnmsSNqQFpsdbvO0+fpQy7m8+II+5VoqWkyS1pvdON4
	 WqkNxkj3i3Df4/gb/qOlezEsOf4xzA8mr3yrYCqgZlbDHGT/DP7vRr9uU9HVGAhT9X4aI
	 TjRWsAxJWaxHPTYFbI+PXQ3oSYPaIEtEaSCEd6ULOS08k9q6brfN13egHCBD1XO72rG2D
	 MznVZy8k4T8AEakUp0SzDCKKSfwd549Kz5v3Ga1AxYMdaRegsdzyMa78+LL0SCGtWbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
	b=bDKjrRjolBoIKE055z9ZQ9h/73tArZRS6y4r2sqr1udNzLLkLi7FdZRPfUHusazgDHqx
	 zLrtrewNU9wcwkXo98h3plkETdP/GPQJRnHGdX0pvFfql3LFdPedh9AnN12z2YSbo3Xm0
	 +EtuLIt++NT1NyC+pYo1Atjre1NLeHZ2cYzU81XnF3/OZrNsIG/7Ij1qQE/6Tj7Yizjro
	 vuDw8XeIJoi8L2O40qh8tHAgiYjL2fhO82WIfUS5HjInSpbkKe781pQVR+Gle4rnmzMmu
	 tTM2/JVbBCWjx+QpjLnzo1J2mgIGip2U6CITZUPk3NrUFpgGoYCLjMA3HlBxsUXbc3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgSyrisV;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110FC606A324
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110FC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wgSyrisV
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so3777638f8f.3
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662560; x=1797267360; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=wgSyrisVm+H4ys01gRt2ukXiU+gl+hFI/PpOOyFJitLMYN31W/Z1RUJkj1SHnJQWPR
         EtjxzjTHS72TElxT9nBtS6GtWBoPNEN+gQP7uYfIzkLSpxVFYK7AiJFw3nefYTrGOapa
         DuGPF//TgveCQLT1RSWJOh8BZOpDXU5t5T/U1RXTfIj5bqQnzDGf0ciU1UEhhNb2aDTk
         Bun5gH+0OD73+hYwXmpY6f9u2xinzZQfP+8ybe+b6TqrwCFy6AcVXgWWKWm097hmZRj6
         mwitXFvnBl5wrJ5HlK74FEJLrMtHdx3SJY6kSu5I5DCOuLF8Uw98EiYg3gBpJOuu6Rfx
         9eLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662560; x=1797267360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MImsRmyEL7EMqjBT42wzExy6lsndaLV/k/5U8uyygII=;
        b=GIIT1qIdYolnmxr/MOm4A06XKaujlyRdoeg9QEbUcU2mVtnEn3AhPDV2ZyJYqRqIHx
         u37ekGXJ95RHCUoE4Awczaachk6LufgBvdbfrTIAoHIXobIwE2zJ8jngew9cKsRpLyEN
         NJL1WPQ95YJNBz5difcQQGJI3Yg5C/R1t0BzCfTZWc5oqb6Iorcg1rJGFbwA95QFRLmk
         WK6Z8f1MFUaSnDGD8JGc9zdaEUQbzhmfFsszdiWyss/QLd9JsP752vJxJJmwX8Tut9L1
         Sa/Bk6L8fJS584mtdmjxemWFi9hx3Yw+uYYIvPVbMJ8elh37F0+DEvPAxmpWha2mH0ws
         57aQ==
X-Forwarded-Encrypted: i=1; AL+hErGtCOS9o4hA3e6c1K0L5IWSiA0NiFrpl86CXlQXAlEyiUdte0/QrjHhSrPwWyYTdrJXToc=@lists.linux.dev
X-Gm-Message-State: AB4q+uFDjhTGf3D0mLLQOaO0sH0cZgFV24VpwCeD2O+I4ZCmjaEprKrz
	SCpRcE/MmV/pxZ2MEocrx8lw8QvTE41Ss+n+oL2OFbQ9g6gtVrR8FcMs
X-Gm-Gg: AZFdTZe6C8y3t2RLKZEQ/c6yi01Cwo642Z9zQ04PA6NtNMTBv6f7pvKxDTCkPgiTT6Q
	plzjKjo2JQ0g/oPJD9Em/hQSIf6nRNjgAR3zW9CzMIcGSNSeeu3IEcA6/b816cX/AKUbgwtpSKU
	cnaL/yNdCD15mV9kaEvy3MbN901nHLTVLWXy6OgAADOqnlm05ryqxsm84kNMfxhOgGgNEXy99lk
	YoE2fy/WhlxpNC77A7b/07ZjxrmYxvDR2KPa3oFzfXwZfb2LLdcY3D7Ln5cwK3iei+E/17PFKus
	ng0I3OAKlY/hEANJRya8MF8DBxx/tU8UXHCDlQH/c+U9Qsz27nzhryKIEd38Jmh6aXLIJ02Hy4i
	3EJ3nYe0zBdPqEpKEDwO7EGvnr+9j4EoFr22928bljHv0qepBEnI15sNqkmAHENXiYp24k+B3y5
	N4p/bZNaYv2Fw+XsA2vK86AP6oLpopuDL+w4aoFRiXQsqEpq6tF18HPEA3PcLKTV6CNAxGS1P03
	805fFK/To1WCJ6UhDiPCULSGcviiRb8jsRG2HVGFw3TQL5vjIF1VjtXsvD7gWM5Ip4xINC561v3
	+hIWZ2Gyq5NewG03Qnfd+fV+XXeyWo602HBMgJq6BNdXmbRAB3ISGfR2qNIIuattUAHJRo3Y
X-Received: by 2002:a5d:5f51:0:b0:48e:69ff:ba36 with SMTP id ffacd0b85a97d-4d1ea1d4b6emr21175782f8f.28.1796662560382;
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:00 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:49 +0300
Subject: [PATCH 01/19] clk: mediatek: pll: Add ops for PLLs voted through
 HWV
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
Message-Id: <20261207-clk-mt6895-v1-1-50b3bea13c96@gmail.com>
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

On MT6895 some PLLs are shared with other masters in the SoC and are
switched by the hardware voter (HWV): each master sets or clears its
own bit in the voting registers and the HWV keeps the PLL running as
long as any vote is set. Writing CON0 directly would stop the PLL under
the other users.

Add mtk_pll_hwv_ops for such PLLs. The HWV regmap is taken from the
"mediatek,hardware-voter" property, as for the MT8196 HWV muxes.

The HWV has to finish the previous transaction before it takes a new
vote: a CLR written while a SET is still running sometimes left SET_STA
stuck, so wait for DONE first.

After the write, poll the SET register, which reads back the current
votes, until it shows the new vote, as the vendor driver does. This
also makes sure that the write has reached the HWV before DONE is
checked. DONE drops and SET_STA or CLR_STA rise at the write, even when
the request is queued behind another PLL's transaction, and stay so
until the request is complete. Unlike the vendor driver, which waits
100 us before checking that a CLR is complete, the ops therefore need
no delay: in 60 prepare/unprepare pairs issued back to back on MT6895,
with up to two other PLL transactions queued in front, nothing changed
after the ack.

Enabling also waits for the CON0 enable bit; disabling does not, since
another master may keep the PLL on.

A SET takes about 33 us and a CLR about 10-13 us on MT6895, and a
request queued behind others waits for them as well (up to about 60 us
seen), so the ops sleep while polling, in prepare/unprepare, rather than
spinning in enable/disable like the HWV muxes.

There is no set_rate: the other masters running from the PLL would not
know about the change.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-pll.c   | 101 ++++++++++++++++++++++++++++++++++++++-
 drivers/clk/mediatek/clk-pll.h   |  26 +++++++++-
 drivers/clk/mediatek/clk-pllfh.c |   2 +-
 3 files changed, 125 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-pll.c b/drivers/clk/mediatek/clk-pll.c
index f32b9145f256..2319da08498a 100644
--- a/drivers/clk/mediatek/clk-pll.c
+++ b/drivers/clk/mediatek/clk-pll.c
@@ -13,12 +13,17 @@
 #include <linux/module.h>
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
+#include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include "clk-mtk.h"
 #include "clk-pll.h"
 
 #define MHZ			(1000 * 1000)
 
+#define MTK_WAIT_HWV_PLL_DONE_US	1000
+#define MTK_WAIT_HWV_PLL_SLEEP_US	10
+
 #define REG_CON0		0
 #define REG_CON1		4
 
@@ -377,6 +382,77 @@ static void mtk_pll_unprepare_fenc_setclr(struct clk_hw *hw)
 	writel(BIT(pll->data->pll_en_bit), pll->en_clr_addr);
 }
 
+static bool mtk_pll_hwv_done(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+
+	if (regmap_test_bits(pll->regmap_hwv, pll->data->hwv_regs->done_ofs,
+			     mask) <= 0)
+		return false;
+
+	if (regmap_test_bits(pll->regmap_hwv,
+			     enable ? pll->data->hwv_regs->set_sta_ofs :
+				      pll->data->hwv_regs->clr_sta_ofs,
+			     mask) != 0)
+		return false;
+
+	return !enable || (readl(pll->en_addr) & BIT(pll->data->pll_en_bit));
+}
+
+static int mtk_pll_hwv_set_en(struct clk_hw *hw, bool enable)
+{
+	struct mtk_clk_pll *pll = to_mtk_clk_pll(hw);
+	u32 mask = BIT(pll->data->hwv_bit);
+	bool done;
+	u32 val;
+	int ret;
+
+	/* A request issued while one is still running may hang the HWV. */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->done_ofs, val,
+				       val & mask, MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	regmap_write(pll->regmap_hwv,
+		     enable ? pll->data->hwv_regs->set_ofs :
+			      pll->data->hwv_regs->clr_ofs,
+		     mask);
+
+	/*
+	 * Both SET and CLR read back the current vote mask, so poll SET for
+	 * the vote to be taken (or dropped) before trusting DONE.
+	 */
+	ret = regmap_read_poll_timeout(pll->regmap_hwv,
+				       pll->data->hwv_regs->set_ofs, val,
+				       !!(val & mask) == enable,
+				       MTK_WAIT_HWV_PLL_SLEEP_US,
+				       MTK_WAIT_HWV_PLL_DONE_US);
+	if (ret)
+		return ret;
+
+	return read_poll_timeout(mtk_pll_hwv_done, done, done,
+				 MTK_WAIT_HWV_PLL_SLEEP_US,
+				 MTK_WAIT_HWV_PLL_DONE_US, false, hw, enable);
+}
+
+static int mtk_pll_hwv_prepare(struct clk_hw *hw)
+{
+	return mtk_pll_hwv_set_en(hw, true);
+}
+
+static void mtk_pll_hwv_unprepare(struct clk_hw *hw)
+{
+	mtk_pll_hwv_set_en(hw, false);
+}
+
+static bool mtk_pll_uses_hwv(const struct clk_ops *ops)
+{
+	return ops == &mtk_pll_hwv_ops;
+}
+
 const struct clk_ops mtk_pll_ops = {
 	.is_prepared	= mtk_pll_is_prepared,
 	.prepare	= mtk_pll_prepare,
@@ -406,6 +482,14 @@ const struct clk_ops mtk_pll_fenc_setclr_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_pll_fenc_setclr_ops);
 
+const struct clk_ops mtk_pll_hwv_ops = {
+	.is_prepared	= mtk_pll_is_prepared,
+	.prepare	= mtk_pll_hwv_prepare,
+	.unprepare	= mtk_pll_hwv_unprepare,
+	.recalc_rate	= mtk_pll_recalc_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_pll_hwv_ops);
+
 struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct mtk_pll_data *data,
 					void __iomem *base,
@@ -462,6 +546,11 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 		init.parent_names = &parent_name;
 	init.num_parents = 1;
 
+	if (mtk_pll_uses_hwv(init.ops) && !pll->regmap_hwv)
+		return dev_err_ptr_probe(
+			pll->dev, -ENXIO,
+			"regmap not found for hardware voter clocks\n");
+
 	ret = clk_hw_register(pll->dev, &pll->hw);
 
 	if (ret)
@@ -472,7 +561,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base)
+				    void __iomem *base,
+				    struct regmap *regmap_hwv)
 {
 	struct mtk_clk_pll *pll;
 	struct clk_hw *hw;
@@ -483,6 +573,7 @@ struct clk_hw *mtk_clk_register_pll(struct device *dev,
 		return ERR_PTR(-ENOMEM);
 
 	pll->dev = dev;
+	pll->regmap_hwv = regmap_hwv;
 
 	hw = mtk_clk_register_pll_ops(pll, data, base, pll_ops);
 	if (IS_ERR(hw))
@@ -511,6 +602,12 @@ int mtk_clk_register_plls(struct device *dev,
 	void __iomem *base;
 	int i;
 	struct clk_hw *hw;
+	struct regmap *regmap_hwv;
+
+	regmap_hwv = mtk_clk_get_hwv_regmap(dev->of_node);
+	if (IS_ERR(regmap_hwv))
+		return dev_err_probe(dev, PTR_ERR(regmap_hwv),
+				     "Cannot find hardware voter regmap\n");
 
 	base = of_iomap(dev->of_node, 0);
 	if (!base) {
@@ -527,7 +624,7 @@ int mtk_clk_register_plls(struct device *dev,
 			continue;
 		}
 
-		hw = mtk_clk_register_pll(dev, pll, base);
+		hw = mtk_clk_register_pll(dev, pll, base, regmap_hwv);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register clk %s: %pe\n", pll->name,
diff --git a/drivers/clk/mediatek/clk-pll.h b/drivers/clk/mediatek/clk-pll.h
index 296bed073290..19f015264fbc 100644
--- a/drivers/clk/mediatek/clk-pll.h
+++ b/drivers/clk/mediatek/clk-pll.h
@@ -11,12 +11,31 @@
 #include <linux/types.h>
 
 struct device;
+struct regmap;
 
 struct mtk_pll_div_table {
 	u32 div;
 	unsigned long freq;
 };
 
+/**
+ * struct mtk_pll_hwv_regs - hardware voter (HWV) registers of a PLL
+ * @set_ofs:     write to vote for the PLL; reads back the current votes
+ * @clr_ofs:     write to drop the vote; reads back the current votes
+ * @done_ofs:    set when the voter has no transaction running for the PLL
+ * @set_sta_ofs: set while a vote is still being applied
+ * @clr_sta_ofs: set while a dropped vote is still being applied
+ *
+ * Each register has one bit per PLL voted through it.
+ */
+struct mtk_pll_hwv_regs {
+	u32 set_ofs;
+	u32 clr_ofs;
+	u32 done_ofs;
+	u32 set_sta_ofs;
+	u32 clr_sta_ofs;
+};
+
 #define HAVE_RST_BAR	BIT(0)
 #define PLL_AO		BIT(1)
 #define PLL_PARENT_EN	BIT(2)
@@ -55,6 +74,8 @@ struct mtk_pll_data {
 	u8 pll_en_bit; /* Assume 0, indicates BIT(0) by default */
 	u8 pcw_chg_bit;
 	u8 fenc_sta_bit;
+	const struct mtk_pll_hwv_regs *hwv_regs; /* NULL without HWV */
+	u8 hwv_bit;
 };
 
 /*
@@ -82,6 +103,7 @@ struct mtk_clk_pll {
 	void __iomem	*rst_bar_set_addr;
 	void __iomem	*rst_bar_clr_addr;
 	const struct mtk_pll_data *data;
+	struct regmap *regmap_hwv;
 };
 
 int mtk_clk_register_plls(struct device *dev, const struct mtk_pll_data *plls,
@@ -93,6 +115,7 @@ void mtk_clk_unregister_plls(const struct mtk_pll_data *plls, int num_plls,
 extern const struct clk_ops mtk_pll_ops;
 extern const struct clk_ops mtk_pll_fenc_setclr_ops;
 extern const struct clk_ops mtk_pll_setclr_ops;
+extern const struct clk_ops mtk_pll_hwv_ops;
 
 static inline struct mtk_clk_pll *to_mtk_clk_pll(struct clk_hw *hw)
 {
@@ -123,7 +146,8 @@ struct clk_hw *mtk_clk_register_pll_ops(struct mtk_clk_pll *pll,
 					const struct clk_ops *pll_ops);
 struct clk_hw *mtk_clk_register_pll(struct device *dev,
 				    const struct mtk_pll_data *data,
-				    void __iomem *base);
+				    void __iomem *base,
+				    struct regmap *regmap_hwv);
 void mtk_clk_unregister_pll(struct clk_hw *hw);
 
 __iomem void *mtk_clk_pll_get_base(struct clk_hw *hw,
diff --git a/drivers/clk/mediatek/clk-pllfh.c b/drivers/clk/mediatek/clk-pllfh.c
index ae56d4ad66dc..0d27515936c7 100644
--- a/drivers/clk/mediatek/clk-pllfh.c
+++ b/drivers/clk/mediatek/clk-pllfh.c
@@ -288,7 +288,7 @@ int mtk_clk_register_pllfhs(struct device *dev, const u8 *fhctl_node,
 		if (use_fhctl)
 			hw = mtk_clk_register_pllfh(dev, pll, pllfh, base);
 		else
-			hw = mtk_clk_register_pll(dev, pll, base);
+			hw = mtk_clk_register_pll(dev, pll, base, NULL);
 
 		if (IS_ERR(hw)) {
 			pr_err("Failed to register %s clk %s: %ld\n",

-- 
2.56.1

