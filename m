Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662566;
	b=A63InBTW/dO7p8xDFrZco7U+Hc7L6OlTHyupUn0Ja+E2TGgKgkydsxk2JkP7TDBRLdPu
	 BnFx8032Hjlv4xJHyu9lW/TlMCrkV56SORX4CwYAtmevSKpXGv8Vc0z+epRcQ2LSjmdf+
	 jwLjCxMD25suZuEsekfGxNIIJrueyLmw3ZU8k80GGSXi5YwguoyzO/+8A28TBHncBItLU
	 SJbXn5b6Mc83JqOe4OuFc45FV/mGQNjXEojcy3A7bzjkdzP+nznBrtCriiXlkm3xt8+NB
	 5nd5isTbJtAEUAsAHDs8qG7c/D64v/gYROafVMx5LkDK/evyWomQu7gZcOqo/jGvy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
	b=U3/7Oa6ORy1ARkJ978bcB+frWFDZVcQddUAbDqwmJBay9kIJviMRiv2oBeQNG/CiNG67
	 gNLG8QhuqNXHCIRbQ8emRNhPvkOqERgSoF72s7dWUCJ6K46yv9dfKMFUYr4qk3xffh+xF
	 5T0csSFJ5AKVDJopyitNxmdeGlRFkeLo199n311pWcwUkbaIOYR6G+1HgTDstbxTUeMXS
	 /xxtN25Bo+jNY/IlUQkDSVwaVYcJzD6X3+Nn4WI30HoA+FVD0ogjBYmdACFMKz0ce5Krg
	 0u49TzM+h+swEMhGk1YhaRdxufErwREO9n1bc7olJLxeDpj6E0mLcdvk8jvWrZb9EJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VZKkPSk/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C249B606A324
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C249B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZKkPSk/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1609888f8f.1
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=VZKkPSk/H9O86QFP4ONuayjJ9Yu6VvACKK+XiPY4PkKqhsMa0l7TyUpk+0YK3xHeJn
         wXUz6bWfMXcR3iKMO3ASt962pR8n9swM+2vkLLx8qy/H+5NXNutXLso0wB6IPfVy2e8G
         Hskh4IG4uMmXdwksJjjAL6pvo6Y99BCOwz8RKjdV7ILmlqFxFFjVrzSFnwfiCWjKyyd0
         2yrGg2zf1eMqwlP4uiI+mFKADfeX3HKdwNmxNkYLu1VxZrcL16zcyiwmU2yuyBFjuOfn
         rm+xZqeVH3zzQ/zWCk0OjmCGIvfiv7aLPzXE9xqjnEb6HUuggaXj0Z0QHBwdSt5f7wXK
         NMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZJElW6bvH9cCjsyi8m3eCHaB3fYKEyEB3VOmwogQQE=;
        b=NfafkNlVXkI/q/GwIoqDocbb6iI60PYiKcJU0VgTjHWzBcJ6nEXLn7NVyQhNDSGE5L
         msT8jx0q8peQ4QoAPdpokFQI+JoY2pAUky8r/VZWnOZ8gnoL9kmuzRJ0vqrM2HzMlLD6
         jrG7jYshzPez8JIWgurOdoYJva0K5ZTiCw8E0cswZ7Gkoe0YcE9ZNtB7FTAyBELZuePL
         nhWyegcvvpYLqOWU7jxlQqLkxuEA+jpqACfQl1X735obV0oEPANIhEILalb3kcRA+KHB
         lto3WYPCydjzYj/aQQIUmcUe8hKFfPwJqaPUTwAf6a8PWcs/kYZe39NkWoiXGAeMaQ+p
         NZXQ==
X-Forwarded-Encrypted: i=1; AL+hErFfsY6YceMmqmNXSZXIMEaWJIuiLJ6vLWIBy8zwQZk8mURX3ab1NVfgl0mbw831LsHNu9I=@lists.linux.dev
X-Gm-Message-State: AB4q+uFgL1dVS0bMbNwAff5nnf11cqpaM60FGuCCVH1p4/yll00dtbH/
	B4puDnXfDAQKKTrxXM+3Dxf+Mq38rLJ5FnPGf4OJaQmOHKnHlG7D/Dxm
X-Gm-Gg: AZFdTZcAhsab3sgHMKHhzXR+6iK0kO7SduPphUp7/kZQPlY8QSUzReJmFG5HTOZFDwq
	8V/d3qAwjhmYLBtx8FFHkdvnwHvC23hceUXmLyyzbKr6MrCL3lt58690YwWKuQ4HB0nmj9oTlv3
	I6OWZGI6WY2ICxfZAZF4vVTlPUWlrC/2WdDIKfDUE8fbkn+uPkK3BAbYAqV8Ri7EVw4A0Vl3JRi
	eyHYACRPGqB9e5A26+PaW7hdONZW2gHSsirJnZC5666c5sIZ543gELO7qm5NTco7TgfRRklzV1f
	F1DHkyeouR+t/ZGssIHEgGGe1ftyXpz4YzEeSOiCLXAzWjNbfIjn5iS3eT8FxjwNfepYZjL5Yy7
	NmbCdVJMLjwmD3rjHLTejwZZR9cuIw0ZYUEEYZHdnFcONiawUGMdwFngg2yo41AjNPMwPfrhbyY
	zBnkMxR39uNL1NrNAKwqiWGs2GbqCiKkZVub7odHGhVF+8ekBNVpiExD1w12vWY8kY3/vcXijwE
	WLjBKTKQ3XflFDYzq651ymZufAnDWCY/mDKwm4G7cSgf3tNX0jKVhspMJuLjgjPRL8cK4EtDdeK
	uxoQoIKGQoKK1MK6MiE/2A2rJG8YbpOC1Q9IXYDYQcnNyKP4ylQTvfrytMkbwTcHmGIZdWFO
X-Received: by 2002:a05:6000:2997:20b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4d1e974e4c6mr16105017f8f.21.1796662564199;
        Mon, 07 Dec 2026 08:56:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:50 +0300
Subject: [PATCH 02/19] clk: mediatek: clk-mux: Add ops for HWV muxes
 without FENC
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
Message-Id: <20261207-clk-mt6895-v1-2-50b3bea13c96@gmail.com>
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

The MT6895 topckgen has muxes whose gate is voted through the hardware
voter, like on MT8196, but no FENC status to tell when the clock is
actually running.

Add mtk_mux_gate_hwv_clr_set_upd_ops for them. Enabling waits for DONE
and then for the pdn bit in the mux register to clear, which is the
real state of the gate, like the CON0 enable bit for the HWV PLLs; on
MT6895 it clears within 0.5 us of the write, and DONE is back after
about 2 us. Disabling is the same as for the FENC muxes.

Unlike the HWV PLL ops, enable does not poll the SET readback first:
the pdn bit is the real state and is checked last anyway. If another
master already keeps the mux running, pdn is already clear and enable
returns once DONE is set, before this vote may have been processed; no
register tells when it has been, and the vendor driver, which does poll
the readback, returns at the same point.

Unlike for the HWV PLLs, enable does not wait for the previous
transaction: on MT6895 a second vote written about 1 us into a running
one, for the same bit, another mux in the same register or another
register, always ended up in the requested state.

The new macro does not set CLK_SET_RATE_PARENT by default, like the
FENC variant: these muxes are fed from dividers of PLLs shared with the
rest of the SoC.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 35 +++++++++++++++++++++++++++++++++++
 drivers/clk/mediatek/clk-mux.h | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 69 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..5e322af4c000 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -20,6 +20,7 @@
 #include "clk-mux.h"
 
 #define MTK_WAIT_FENC_DONE_US	30
+#define MTK_WAIT_PDN_DONE_US	30
 
 struct mtk_clk_mux {
 	struct clk_hw hw;
@@ -144,6 +145,28 @@ static int mtk_clk_mux_hwv_fenc_enable(struct clk_hw *hw)
 	return ret;
 }
 
+static int mtk_clk_mux_hwv_enable(struct clk_hw *hw)
+{
+	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
+	u32 val;
+	int ret;
+
+	regmap_write(mux->regmap_hwv, mux->data->hwv_set_ofs,
+		     BIT(mux->data->gate_shift));
+
+	ret = regmap_read_poll_timeout_atomic(mux->regmap_hwv,
+					      mux->data->hwv_sta_ofs, val,
+					      val & BIT(mux->data->gate_shift),
+					      0, MTK_WAIT_HWV_DONE_US);
+	if (ret)
+		return ret;
+
+	return regmap_read_poll_timeout_atomic(mux->regmap,
+					       mux->data->mux_ofs, val,
+					       !(val & BIT(mux->data->gate_shift)),
+					       1, MTK_WAIT_PDN_DONE_US);
+}
+
 static void mtk_clk_mux_hwv_disable(struct clk_hw *hw)
 {
 	struct mtk_clk_mux *mux = to_mtk_clk_mux(hw);
@@ -230,6 +253,8 @@ static bool mtk_clk_mux_uses_hwv(const struct clk_ops *ops)
 {
 	if (ops == &mtk_mux_gate_hwv_fenc_clr_set_upd_ops)
 		return true;
+	if (ops == &mtk_mux_gate_hwv_clr_set_upd_ops)
+		return true;
 
 	return false;
 }
@@ -271,6 +296,16 @@ const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops = {
 };
 EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_fenc_clr_set_upd_ops);
 
+const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops = {
+	.enable = mtk_clk_mux_hwv_enable,
+	.disable = mtk_clk_mux_hwv_disable,
+	.is_enabled = mtk_clk_mux_is_enabled,
+	.get_parent = mtk_clk_mux_get_parent,
+	.set_parent = mtk_clk_mux_set_parent_setclr_lock,
+	.determine_rate = mtk_clk_mux_determine_rate,
+};
+EXPORT_SYMBOL_GPL(mtk_mux_gate_hwv_clr_set_upd_ops);
+
 static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 					   const struct mtk_mux *mux,
 					   struct regmap *regmap,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..53f5fdb2ae47 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -85,6 +85,7 @@ extern const struct clk_ops mtk_mux_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_fenc_clr_set_upd_ops;
 extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
+extern const struct clk_ops mtk_mux_gate_hwv_clr_set_upd_ops;
 
 #define MUX_GATE_CLR_SET_UPD_FLAGS(_id, _name, _parents, _mux_ofs,	\
 			_mux_set_ofs, _mux_clr_ofs, _shift, _width,	\
@@ -168,6 +169,39 @@ extern const struct clk_ops mtk_mux_gate_hwv_fenc_clr_set_upd_ops;
 				_shift, _width, _gate, _upd_ofs, _upd,			\
 				_fenc_sta_mon_ofs, _fenc, 0)
 
+#define MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,				\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd,			\
+				_flags) {						\
+			.id = _id,							\
+			.name = _name,							\
+			.mux_ofs = _mux_ofs,						\
+			.set_ofs = _mux_set_ofs,					\
+			.clr_ofs = _mux_clr_ofs,					\
+			.hwv_sta_ofs = _hwv_sta_ofs,					\
+			.hwv_set_ofs = _hwv_set_ofs,					\
+			.hwv_clr_ofs = _hwv_clr_ofs,					\
+			.upd_ofs = _upd_ofs,						\
+			.mux_shift = _shift,						\
+			.mux_width = _width,						\
+			.gate_shift = _gate,						\
+			.upd_shift = _upd,						\
+			.parent_names = _parents,					\
+			.num_parents = ARRAY_SIZE(_parents),				\
+			.flags =  _flags,						\
+			.ops = &mtk_mux_gate_hwv_clr_set_upd_ops,			\
+		}
+
+#define MUX_GATE_HWV_CLR_SET_UPD(_id, _name, _parents,					\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd)			\
+			MUX_GATE_HWV_CLR_SET_UPD_FLAGS(_id, _name, _parents,		\
+				_mux_ofs, _mux_set_ofs, _mux_clr_ofs,			\
+				_hwv_sta_ofs, _hwv_set_ofs, _hwv_clr_ofs,		\
+				_shift, _width, _gate, _upd_ofs, _upd, 0)
+
 #define MUX_GATE_FENC_CLR_SET_UPD_FLAGS(_id, _name, _parents, _paridx,		\
 			_num_parents, _mux_ofs, _mux_set_ofs, _mux_clr_ofs,	\
 			_shift, _width, _gate, _upd_ofs, _upd,			\

-- 
2.56.1

