Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156278;
	b=IWgMQNp6lXDVDjVsBsdJDX8ouA5rWw32tfaYKaciBbqAHAec2bhAi7dxIUoLx6TP3o/Q
	 Hgr1CwvxNpb9sDvqtgh8q55UIpyTA4EWZZ1XkU880AwTLEMWkA7g196dUC6dGmj+wXKCP
	 1L2DDqPxNJZAUbC78j6LHXVriGhvwuvCyOvUafdqk8DNjRXtYLKblr89FzA6CI6gxUMIx
	 oaVp3IArSk/iqSxI4wy6YI9zCoSp+LocrpRO8lF2BCjyU0faygxZhfgsv8UKp0ATDhRX1
	 5lbuw53G2RFwpR0wC763BK3dWD8Fz0kBkS8+lRvFjfpFFRzjXPZncPy64odSiypKftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156278;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
	b=oY0CEMFFKGenHQuzoVPwMtIYZXA8O4QAfa3SY66UTbdozG6oZeB2hvN77VVnDY1hjuJ2
	 cF8ZKI81QbxQAnKoyGNCptze9yxFH/DB5gMLj1k2YRJHZlphYRrLwNkSWk3/SA6LL69J4
	 Jj29jYfuoMl2sjT2WrhEpB2dXqH4R/hX3HM3Fh7qjpVrjcRZWQNIVT0ZM4MKwfWiTnUr7
	 QYgbmVZMguCmBjhyoZFz6jHq9i/MAk6l6NnOdlFthXbb7oGD6kA3UAUej4rPnrJPgt9nL
	 fIXRmYd5Uj4CoYAMBCzWNw27AdNK9e7arxGGwT67G5Z81zSWsqo47TtdmDpEt7GSFlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0165760A2600
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0165760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20151015e9.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156276; x=1797761076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
        b=npX62i4RHwaQogJEhz9hACkU9xzM5XuDlRGa07bZmy5wwfhLUmyPO1J7lX5yp+xp09
         7ClLUW+h093iKzRovp01215664sf/fyD13BZ8Drej2rsE4PmGwlirC00tGvjsAz7w4Mi
         DZKdmiEZ3Ax1LJ0/P0OFJ9ke8Q6J5ISXovqJhLWf8bNXUHe6d09EnA2ZepvTNZTDrDQw
         O38c5qMm1gNqRtP61vZtX/fCD9tWT8lTq/rKNrLUFob60MeMeqXrDAa2LogXp7Qr1k0f
         6h/+0CDtjFzKFHJyAJfrzxhraaZvMpKDUHJTR6A+gMO0jKYDWjge/HHNRsxR/Ol0uQ6R
         Mkew==
X-Forwarded-Encrypted: i=1; AL+hErEwpKmz8i9yGAogHNoPA6bW4vZxFh9VasMuHG9RuszQ/rgfKXYTWxHP1Zs/Zf1cTV1rQQg=@lists.linux.dev
X-Gm-Message-State: APuU4Z88ZsSQ7eo/EUq3isDSUOJBXqfJNEJorWRRtI8XqkOVt8t0OnKA
	MFp4nvvKSuoIGvOkx7fNRbumGrB6VvCRbXSH/rnEgQJBu6EsdXBU4JqZ
X-Gm-Gg: AZFdTZf6cK2gtMpujdjDTE24/jbHdLc48qGI6mDnC6/U1hNcXH2PE+A1nKbEdv3+HtA
	4GS674g9fbwVB+b+YFDzS0+zzzcdgNPR6N6iJg4iyHM0gKTdxncjwovZkcdhtLHzc6mz7+N6Nvk
	7tCawp8jPzJOmVsn5LMG1S29HFX6at4lzb5DcZTiZq+GgrvXv0IJNNMo7Jxoe8g5HLQMbgMrkr+
	5otzMFNaBod4WCr3stLnvJwD8+L00B1ddFSlGbQ6OZK/S3kdXxrcvBK+07YDLSdC7m61rArIN0j
	d0hdzPR/DfxndItfOt9NzndNB+WuVlpRQZAHPNVbLF9i5LvBi8Rr3dcsl9sw3amxPPoi3Zylwjn
	G+JySp7vw/LoGNva/6hyHx8lH9AXsF3U87fLSZ5uiLv23XnltXyJh8hvJHb8Lx3Vqr4CJ0OUN/i
	Rgs5RzwGzKtcpVQyGQAtCvpg3D/GjqhsYvMPIJx5ikpw+C/BI5PWu2tClCEPFQMtOzAfb86qE/v
	lClyXyMMio/7d8Vn2W0mdGs/s2rg/fv59v+KCH67RG+J71Pl56Nx3a5ZGH9TOHfARKiU/mpaICu
	h7IIcvO4pOendutGTK2+mifkvpMA6gyct18YBciCRv+RqJlU/YahHobAZN7G3xlGVOTyfujGlt/
	uxSKmG2LKVO0Caf4ruF4SUTir
X-Received: by 2002:a05:600c:540e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc31c1a524mr85458505e9.2.1797156276360;
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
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
Subject: [RFC PATCH 10/22] dt-bindings: clock: amlogic,t7-peripherals-clkc: add the video and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:09 +0000
Message-ID: <20261213100421.907799-11-tanure@linux.com>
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

The T7 peripheral clock controller holds the video clock tree, the VPU
and VAPB clocks and the HDMI transmitter clocks, but the binding has no
IDs for them, and no input for the HDMI PLL that feeds the video clock
tree. A display driver then has to write these clock registers behind
the clock driver that owns them.

Add the clock IDs and the optional HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../clock/amlogic,t7-peripherals-clkc.yaml    |  2 +
 .../clock/amlogic,t7-peripherals-clkc.h       | 61 +++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
index a4b214a941ea..71c0094f7d7a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
@@ -44,6 +44,7 @@ properties:
       - description: external input rmii oscillator (optional)
       - description: input video pll0 (optional)
       - description: external pad input for rtc (optional)
+      - description: input HDMI pll (optional)
 
   clock-names:
     minItems: 15
@@ -66,6 +67,7 @@ properties:
       - const: ext_rmii
       - const: vid_pll0
       - const: ext_rtc
+      - const: hdmi_pll
 
 required:
   - compatible
diff --git a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
index 32c4b62037de..b88eabc5f35d 100644
--- a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
@@ -224,5 +224,66 @@
 #define CLKID_SYS_PWM_AO_CD		215
 #define CLKID_SYS_PWM_AO_EF		216
 #define CLKID_SYS_PWM_AO_GH		217
+#define CLKID_HDMI_VID_PLL_DIV		218
+#define CLKID_HDMI_VID_PLL_SEL		219
+#define CLKID_HDMI_VID_PLL		220
+#define CLKID_VID_PLL_SEL		221
+#define CLKID_VCLK_SEL			222
+#define CLKID_VCLK_DIV			223
+#define CLKID_VCLK			224
+#define CLKID_VCLK_DIV1			225
+#define CLKID_VCLK_DIV2_EN		226
+#define CLKID_VCLK_DIV4_EN		227
+#define CLKID_VCLK_DIV6_EN		228
+#define CLKID_VCLK_DIV12_EN		229
+#define CLKID_VCLK_DIV2			230
+#define CLKID_VCLK_DIV4			231
+#define CLKID_VCLK_DIV6			232
+#define CLKID_VCLK_DIV12		233
+#define CLKID_CTS_ENCP_SEL		234
+#define CLKID_CTS_ENCP			235
+#define CLKID_HDMI_TX_SEL		236
+#define CLKID_HDMI_TX			237
+#define CLKID_HDMI_TX_FE_SEL		238
+#define CLKID_HDMI_TX_FE		239
+#define CLKID_HDMITX_SYS_SEL		240
+#define CLKID_HDMITX_SYS_DIV		241
+#define CLKID_HDMITX_SYS		242
+#define CLKID_HDMITX_PRIF_SEL		243
+#define CLKID_HDMITX_PRIF_DIV		244
+#define CLKID_HDMITX_PRIF		245
+#define CLKID_HDMITX_200M_SEL		246
+#define CLKID_HDMITX_200M_DIV		247
+#define CLKID_HDMITX_200M		248
+#define CLKID_HDMITX_AUD_SEL		249
+#define CLKID_HDMITX_AUD_DIV		250
+#define CLKID_HDMITX_AUD		251
+#define CLKID_VPU_0_SEL			252
+#define CLKID_VPU_0_DIV			253
+#define CLKID_VPU_0			254
+#define CLKID_VPU_1_SEL			255
+#define CLKID_VPU_1_DIV			256
+#define CLKID_VPU_1			257
+#define CLKID_VPU			258
+#define CLKID_VAPB_0_SEL		259
+#define CLKID_VAPB_0_DIV		260
+#define CLKID_VAPB_0			261
+#define CLKID_VAPB_1_SEL		262
+#define CLKID_VAPB_1_DIV		263
+#define CLKID_VAPB_1			264
+#define CLKID_VAPB			265
+#define CLKID_CTS_ENCL_SEL		266
+#define CLKID_CTS_ENCL			267
+#define CLKID_HDMI_TX_PNX_SEL		268
+#define CLKID_HDMI_TX_PNX		269
+#define CLKID_HDMITX_PIXEL_SEL		270
+#define CLKID_HDMITX_PIXEL_DIV		271
+#define CLKID_HDMITX_PIXEL		272
+#define CLKID_HDMITX_FE_SEL		273
+#define CLKID_HDMITX_FE_DIV		274
+#define CLKID_HDMITX_FE			275
+#define CLKID_HDMITX_PNX_SEL		276
+#define CLKID_HDMITX_PNX_DIV		277
+#define CLKID_HDMITX_PNX		278
 
 #endif /* __T7_PERIPHERALS_CLKC_H */
-- 
2.56.1

