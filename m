Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156279;
	b=ZiZcag101MTThRZFb32nJ5ovj5NWNroqLLEicfgt013IlCuXiU7edcoBYjwO/ZnAQ0A/
	 NxAdTKVJ9S3SiV8QUV0aa8Au+XEhjoydtuPkyzjgRrdTMK4GHXytwy/W8S/nBiET0iuLV
	 HP17oDGcU9a1qONCmiJCeKsXxZE07hqU5DfHutev44TNS0I5ZZqhYtogKYjJKypm0FWXg
	 VnTZCRMyCK49CP+11NGIxBEddTzNVLB5k5vYk5/VhgGFjDhOK2mbzv3ifs7rOd90nFIug
	 qCP1r0/Vr6SFxWMw+3PNyq1BU6aXOIKQHivj/otiZvMOZARfmJgYbyL46cJUb2PRRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
	b=hTRaPQ0Yl3s0JmVnPm+mxeE0zRuwuLs7aXHLA9AslpAPgvI3rMOU+GjsNlHuExkIfp/m
	 b2vVkdSqb156Vm1T6MHA/3kHpUIuupRmgkffMOpOsHwYjjk02Q8jWoncx6Cg5ddBTRM9t
	 y/kleIN+Dz9txCZGMQeFSF18Ba+aa/AQuV3JqOMXEDKJgwODYXV7KdwPdPBQIearYTU45
	 s/a19aB5fIA2hdwkBbHHnAVs8//oiHkPx923PilZXxIEv4v9xAnTq9krL1R7pW0fefsaU
	 T59Q7e7NIzjnVcseXPcYG0z58Z+BoaSdcp0Iy/ymwX98iHMQ185aH5nJFn7JOgUwhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E61606A692
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E61606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8355175e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156277; x=1797761077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
        b=F4Ok6L69AdYDcC2wuq7qgMSChL3xooQoYsqP5eZ3k0P+1nV5zam90jE+dPa3MFzbs1
         Dr3xvEnsQLnl7aNiTwJzkwJ9L1wjsjM4iU2+DdovRs7FKQIADZuTHReSXNJ1axMiruUE
         aJpeYqn70hX3E3i3dwTfRzqxMkOJRudMzyiGiCqEvyz8TYQ4d+9bRcRsu/VGAisLNabY
         5C1yZWB6UrGmKUMdUbYXT4JFWxdW+PUsyAKheLIV2KEc9BHJC5oti+jxukzUKm7+fUYH
         CLIgByxfzCa+dX+bzNmr8Dj0DCpShGmOPhv35C/83AbXzg+WbB8vIqHrZBP2ROhsqJ+C
         +Hkw==
X-Forwarded-Encrypted: i=1; AL+hErEVPM+D4QriEtFOSvQmbtVWvzUBP+E033lYrhXxFE0IX+JNSqv8sl6YqUVsh3B0E0yt0V8=@lists.linux.dev
X-Gm-Message-State: APuU4Z/RLVQ+Xnrkn6QRYkJqKLvxwryISxjkYmgBpe0afjE3af0MuGi9
	pPN2h5AH17VqeEu1zSKewPcA4uzYLFSHLtXTJDLwrkTZlZr+uwcg9zPq
X-Gm-Gg: AZFdTZcBVWXLoWm8SDtkVbQVMJuebTCsHUEKBPi5UDzab/XMk/inqtQMI/obM24iyZx
	Q61kOvhb2Dd8XSRCEzzzMediN5LdUystRUI9wSM8Aa8Kq5RXQOPeFI6BBZjYC6QZR3omHpHATD0
	WVq5tOuSWR89OuO+ouxpz66inIFXpHkQxVAQ3AIgHQ9Pj5twy8VaW132UB1+HZgh2laDAGQIXX6
	+CNsK3JnRTx+9Wtn1UbA/p2uPIVRAmj7jxPDf4pLSkwKSlE4+ihuLRgIIoNn7gv1JbCeT0rIvpK
	jFXerK8Cdy3hQrmzx7bL+h/yunAuiqmBhPQX5pnYFCfXqdgSfSMchnfwoXoBf1SjnGfWTZHAdrd
	ge85cSQTfI2CnMsWBgitgB75hLlv2wtrLNZdx3pAEsnr6f85up6/7rEhZyAI08wPhZ867/fSNAt
	tl+1vKIWX2UuW/zSNSJz13fI+pZ1c+H1WpKHXm/Ix6i8I0md5FsYeTx96ScsITetdIt/8CuBDYF
	prM46BKVRAaOm2ONAcJghWebqsPnIS1JUoZWcO01PO806EV5uFiMShjSvc6FX9YrtT3Q7qL4Thk
	NgVf8cjvAdOL2AjXUM2/V4cw9XrO0bG8d+7VrkaFnPiwl8peErri8T3frnLswPP90RlBqploI5E
	RxYLyZlq2DlCLsnXsnHCIHlQL
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bc3aff58d4mr23793915e9.6.1797156277357;
        Sun, 13 Dec 2026 02:04:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Date: Sun, 13 Dec 2026 10:04:10 +0000
Message-ID: <20261213100421.907799-12-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The video PLL divider only has read-only clock operations. The clock
framework cannot change it, so a display that needs another divider for
a new pixel clock keeps the one the bootloader set, and gets a wrong
pixel clock.

Add operations that pick the closest divider from the table and program
it. The current read-only users do not change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/vid-pll-div.c | 66 +++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..be36d04d6cf2 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/math.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops = {
 };
 EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
 
+static const struct vid_pll_div *
+meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
+{
+	const struct vid_pll_div *best = NULL;
+	unsigned long best_diff = ULONG_MAX;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		const struct vid_pll_div *div = &vid_pll_div_table[i];
+		unsigned long r = DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+						   div->divider);
+		unsigned long diff = abs_diff(r, rate);
+
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+		}
+	}
+
+	return best;
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(req->rate, req->best_parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate * div->multiplier,
+				     div->divider);
+
+	return 0;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(rate, parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 MODULE_DESCRIPTION("Amlogic video pll divider driver");
 MODULE_AUTHOR("Neil Armstrong <narmstrong@baylibre.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..d6f0313e5791 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -13,8 +13,10 @@
 struct meson_vid_pll_div_data {
 	struct parm val;
 	struct parm sel;
+	struct parm preset;
 };
 
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
+extern const struct clk_ops meson_vid_pll_div_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */
-- 
2.56.1

