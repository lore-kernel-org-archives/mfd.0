Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898771;
	b=t4sGwklumRmb7zsDpYrLWghKpFbxflBY46jlP+WT7XgtIyGAS8GfyoS17cfIA0o8FcRa
	 odejGQ3QqWe4hmwC/zaC1zExHojoudegFgkfUQRJ6eWor88c706FGPtA9GPeEMyl5qfrF
	 PoJDZdOgE+MiYd6fY39JhMWmjvol6thT/VnfQ/imxuVwfxZm/RioHGF6aYatL48VoiwIJ
	 u6IDEvL3xTVOJiPQsr2UU8pDc58pxYiq8b29OwL5S2gqaJxaA84FvMKubPwFfBMa3cf3t
	 l7vWFZ3rm1zkdgXzYUmTUOrdDSlsd/fRAN3Wp3GCn8epn51EohRebzTsWaU1WMEjkDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
	b=P1G/CJ69UI/hMNam6adRIOCWM/5P4rnmbHKXjPjKGuFFz/yPeXRniHlOBHgddSOy+WpN
	 BNT64fHW7Jq1Prjjxnfuh6mn/603FCLYuTlMcpx0q7cMlMqH6YfDPU0IbOfHhrY/kY6AM
	 dlm2olpwNMVRSanDWcs1FQ8ocnZMSQ6RCkNb8MBR8J7DPP1dMaGcN44YeTXVc0EmAkEIR
	 gtWaTZ++RUVq77eAWQ8Uv0g5OrLjsoEwTWCIcQ1rL1MeYWq5H6+jCWGJS3tSGd/i6jiDW
	 6UPpKKoV0EH5G6T5CI7NW5WOYcHcuRXwvmkN02r4Z6VkFejg56v8NNnhmy3XXEIU4WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djmUy1fa;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F4F606A683
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F4F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djmUy1fa
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f843a0e381so24531665ad.3
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898771; x=1799503571; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=djmUy1faFvB9pzauAHoUH07iEWkh9alSemAmqEt8qFAB/1kUaedN4cvBm542nBZS/f
         FReIo+WZICSpXZTExUObxZQV2gZ3+LcJm1RsSl/U0yFeJqb+nmOvebYttpFSvyrfBL48
         73xDgcjO7HBHCbY77Z2xAt1LhF4NMUv51elSHSLUBNgiSsjnrN94WzcnqcSAgRsZLhFD
         eSBoLH2PKHr34ftEL6ovd6y8V42PaoFRJ8BylnpqkC4j0+X9K+Ldz4K9xDcbfuQI7MHM
         O73phZ3EwcbdHHWLU9OBMSRQJ9H39cGj5uy3HiAB2kU4IP+yV/F34dRMUBPbhRZz6RkQ
         M1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898771; x=1799503571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LLv7RTfM/eFwcv1Q8Exrl51JEb7qrKLASdQarpFBOHw=;
        b=HFQwYtyXsUhagMa/A+qRFCqL1KfInAiX4reKM38ylkqykPXx/9c0G7nSm8m+XX2YNq
         b8LtRMoMknNVHracFjH7CTVkX6Auv84iv4ym7yo9yfn2x8yoIPfOFlUMljImoVi3nYxp
         riJsUg430/C2eD8O2+Q9FuwReLr4+UN+JMuhzZJq5lW028/efDfyRrruEoW/uce803OG
         2Lw6DQX/cBSbQfX9kg/BJJzSpz2Yb8OEFTC8dgDgHd/aZFd9zLyYu2AKBnlrXctR4vgK
         qoKuPGNluE15tNDa5GtfDE5+Qvy1oL7TkwkNRRKX3+Zxr0sWvnrlmWvCiuDQXJQPa9+p
         lSEA==
X-Forwarded-Encrypted: i=1; AL+hErEudbjXuXR/C9EGQcXHmgLiyDOVcs9fXi85PIdlo5PwHzp5jGJHUFJ/jmdPSmxmifP79fo=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9OYb+8q4MfK2YOMIQsnCnKN2IOIEscy7Wjlwo0n9p65kdVZw9
	iG2pqfuDFJ2s9Ia1cdE7FGXUQBT7TlnNCORyM9xNvDVrC9v6H1gcENA6
X-Gm-Gg: AZFdTZc7kNXO42oQUMR1HbODtwb7X441TQg1vJ+ZtzeCPh+5qQMwEZnwpzZb+dj8Fet
	w8CpHRuKKItKb+UOrXAqJ1XvuZJiMXqkYwk7tlEubFL9wANMY8pQWCJC6h26DcxgKm5pVOEpND5
	lpHpnCuVzN0nyqHzHdCHCgXQ9974MTPGP6+i5GrFNOcb5lCxWR9sylrg2/XogjOZyj127I15+1M
	1cbatjBJEUagRnGn+Z9uJIbi3DJgT7U8skq5oyQssIAmFHJAivCGb1E3Xy8kkqBtPVksbyyr7kL
	SBPiq2jKSQrAxioejfAKgkzstTeNEK17HzI056XstUIHzjwkbc2m1NvsIPCeQlNESDebUgaOvkH
	Qcf2IH+KXSR6CXhwS26F1kN0pVsgcAHXccmbtRXH33S9vojz68reLkeNrL79VJsuS4Jn7DR6gJk
	ZArNvy1rwPSb/DTWy3eyeO5YP1xicVVebMC6k0nwMZMGVfkmd9pr9lH/9SU64hJzQUqPwkfCU53
	JhdQDNBquxe7PeqWI6KB0H2/ekOQA2klkdZajgpbr1fBpMFlXEbHm2xnXu/vX96qKRYnqcK8ZE5
	0DkEuQ5uEiA1HT0R/UK4iU+ZlgnYcR7kJdb3MaL5N6HO8YkElRHxlMwlzLvhSgbFLzX6YbVHaXN
	VOecUX5ijzzZmQAK2lK6jtdOHa9PqhVOv5OYbrB9YIilN4dIh
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f77210dd0bmr291478655ad.17.1798898770585;
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:06:10 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Sat,  2 Jan 2027 22:04:02 +0800
Message-ID: <20270102140417.1204477-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 has a PMC3 complex with the Power Management Bus.

Add it with its own specific data.

Acked-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 46 ++++++++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..91e06d9ac6e2 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -3,8 +3,10 @@
  * Copyright 2022 Broadcom Ltd.
  */
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/interrupt-controller/irq.h>
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 
 / {
 	compatible = "brcm,bcm47622", "brcm,bcmbca";
@@ -95,6 +97,13 @@ hsspi_pll: hsspi-pll {
 			#clock-cells = <0>;
 			clock-frequency = <200000000>;
 		};
+
+		/* Crystal on the board */
+		refclk: clock-ref {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <50000000>;
+		};
 	};
 
 	psci {
@@ -120,6 +129,43 @@ gic: interrupt-controller@1000 {
 		};
 	};
 
+	/* PMC3 complex; the Power Management Bus is in Procmon */
+	system-controller@80300000 {
+		compatible = "brcm,bcm47622-pmc", "simple-mfd";
+		ranges = <0x0 0x80300000 0x21000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		bus@20100 {
+			compatible = "brcm,bcm47622-pmb";
+			reg = <0x20100 0x200>;
+
+			pmb_clk: clock-controller {
+				compatible = "brcm,bcm47622-pmb-clock";
+				clocks = <&refclk>;
+				clock-names = "ref";
+				#clock-cells = <1>;
+			};
+
+			pvtmon: hwmon {
+				compatible = "brcm,bcm47622-pmb-pvtmon";
+				clocks = <&pmb_clk BCM47622_CLK_PVTMON>;
+				resets = <&pmb_reset BCM47622_RESET_PVTMON>;
+				#thermal-sensor-cells = <0>;
+			};
+
+			pmb_power: power-controller {
+				compatible = "brcm,bcm47622-pmb-power";
+				#power-domain-cells = <1>;
+			};
+
+			pmb_reset: reset-controller {
+				compatible = "brcm,bcm47622-pmb-reset";
+				#reset-cells = <1>;
+			};
+		};
+	};
+
 	bus@ff800000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.98.0

