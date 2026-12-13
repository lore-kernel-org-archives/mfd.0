Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156284;
	b=DHrHTK8QsO52lWMXD9DdCa0JrXSx0Z1qphK4PsKTS26VwIxDVVVbmPDed+OP8t7p5TRS
	 sSRdOv84oKCTxf1fdSwW3p/RSYsdhXZml6BH59v86Hcdxsj9CRlokx7+Z0tzVHOvU4F25
	 ykiu4wacJTAyyJyuIY/oodD7ObsFC1Zp/CqU+uUQ+vHm6cQNCHfsx6AjZ9OISWz/Sjv7p
	 fURnFcSJwMhPutH/wZjkawVqkzWbJPQ2Dd0DjfUTHMIkKBOopmyFJacezJpivsY4QJ/4J
	 j3IsAff7iA/18juxjYgdxv0O2DuwdifQMvjKdUcWpKBwmu0WPefg//51w5+mv1sDqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156284;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
	b=Q7bGemvvt2zMR29OZj79aAw2KAwdn6xMFTqRnwZ7kVhGnaTvos4bUa+SAlQkkDceQhgz
	 S0WzTaJl7oxEhg90ckBECeiNPAmqvFu2iU/pcLsMnHe4BHU2XFt6Qc+EEEfzt9XW+HI7I
	 /p+bASRML9xznJmVwTy5GW99cUiTfY6qeP4Wd91zA/P/rQjl4L0rNaPpnBtfNGTDOFsgN
	 vTg1vkU7DDZqivSTigr/lJsOaqYJAJnMiVRAopC05Ngg2S3Uums+11agRKFw/74OEIvIz
	 aUjtChG8ZG24BcZSa7oy2WPX6+uRvvnFFgOrkIyzys+DXwMj66mtLTgr+4OGE7uwQhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC760A263C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAC760A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370525e9.3
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=Wv7rNoP6a1xg+/krJkuy8Tfndgn6yliHrGVLd/yt/o2IjExrBZSyTkAmrfiKq0C9H9
         j6dDjRJNHxeTZCyE6URXUwa7mghoWsYD7On9ZC6AIFZPJw3E+PIhUGm2RB3NlK8Pc+eW
         ftTeTLRO2hbdh/LOFN96CBYrDrI7rVp6F27aiXAW6kckd8WQKAZsttZ2bYMsBgdfFZfl
         aaXu/Vw3yGY2vWmhfwqb8LfyAGQxBN3wxAoInEskc5hfWEK5lmDX2/Supnf2LkWHQFM1
         gRF7CWp12N0lh24Sncte+OZ9MqwFIa1/yWcqB5mN8xfiozmXd3wztaHkGynakuGFHKym
         rFDw==
X-Forwarded-Encrypted: i=1; AL+hErGR0GDRa1o8oS6HkTKheOrVfas8s0Jp7sauNWnYUu3cv3Axtu9MOc4tVTUVenOTUGZA+uY=@lists.linux.dev
X-Gm-Message-State: APuU4Z+VRmTHDO4bqdtpvgUIZdLu8lgfnTSWpZRaV62xIrMEyKrG1Z9V
	nnHvzi2DC/hs4ImzQsh4ocdWNHD7eiHu+KpPRMmMY1XP9YBdKANY9ZHG
X-Gm-Gg: AZFdTZco2pPJQytsuHOGmDIoO44rSas04GhGJEJXElLxBPBwFV6M7VJurnESKjL7KSx
	DtqN52unsztOjSdXhDMuKnYqyUyKoy7UBXBRkkl79/Tc3mxyKgmKLVWFH6gdE6TziKBVhGOvy/4
	IkaOiXXeFpj8JlxxX4f9pBCDS4WO3aGhWZ2bsb74iu/al6LPG0okakxO3BPkay+OxpLO5y3dROM
	LvfO6+v+qw/XvxkkJ1aMcWl0k8S4NHwh6ISU5BTfECQko9N9WAR0ZC9IK2S8giNFYWXSOkDssEk
	bOaGY8v792JjqL5xbCRjC9uguSKLoW2ZNas56zZjvt8rX3Q8C9ZR+sHSzdPC54XoMGB5L84kGml
	SswaEcWdJWuljX51VcKH9JlZLP2SgLjGILqpccu2IJh4Y10m+9Sa5sxACs1r89h3PfJS7ygo0+l
	NG8LjSveCFvM3hP9LLif4hkNdJ4R+4KKTQN01ImrWh4BJQUnxi9zkkZ525PV3AwBne+oYQXFNyL
	WvP7CG8/iIICOgaizpmK5kBNcNv36S10pWPr0B1eQdWV5pLiSrHwGlvQh37fLZRY5b1qFF0IU32
	Q3rvTczDymaLOPOKmjX12qcF6Hh4VemEooEmkXTUngrceyQo2LmspCFsV4JA3Aw6FFWGUz7bgEl
	GCZ5s05HiMzqYFEhC3EWapqgq
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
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
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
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

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1

