Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097684;
	b=ldMI8bddz2RI23WUHXbM1WBGChd/S8JGv01LMN1beUNhMpAnxqbX7Qg03J4eRULAits9
	 o2fDbWr00TYXXP3QRl4LW1m1uW66eU6EFkYKk2MGfbLyXn9l/f9gkCr8NIS91MQPOPI2W
	 udtJp+LsLGlduID7gUxp6+/PV6RdKQaiUhyfmZ+ImzSDHDZs+eEUtWMWv05S0iuzRF2Ps
	 uoKdkeYbYl5xp052TvFEdkSuLclJmwsINnEJhFbWt3Rq8jdtF4q10s2+Hr143Gy3P75SY
	 0rDS7xfWtSAEatKJhoYhuRtlN4ChrVEpLXt+/65t2ysx+HAdeypcj7Xmzz7D1bv4QCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
	b=12FkOhbKiPR9h4snLozjnsRkYhc2DbpM+QvUEyYzABNUax0rhQU3VQxw5349dC1TxBtH
	 Nn+we2uYSsU4zSxNiANVW9zfqNDi6tJ+ax4ogjVbeullbMvo5A4TtJoFf3hMQD0b1LSG2
	 od5lxnoTBNqsD/iAhCBcp5Xr9rkEkX1qHfTNEdNvY4E4q7TOj7TKGDJEw/7TYbPbLI9Hk
	 Muv7hkDlBprdduqP453ABX6BoH4SMzziBA5MM5AiZVzkJ9nvtoGyo/OqN+u+zdgrsZa/V
	 8U+33bZMWM6zQkTiC0M9R0vsJrARy3Sjb5mhVRxEDeuPWv5vcle2k+szSFnB/nXE/tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwKHzmET;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BAD606A31F
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwKHzmET
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso5176672eec.1
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097683; x=1798702483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=FwKHzmETdamZeKTs6r+CzoY6ml1fD9nUcnPce/Frkhmt08GanU/AnaKUjGl11WB2bs
         z3Y8/g4dtCQLwfdk5UOSsMYeI+gpei0ve0aKk2NwxAT+XmNA/4oT3GQq1NxCJzKAVdtv
         k4sixmRdxpIs0KkjXEDEQ++v77cUt/XCEx85pap5SiT9qA3rJ5ZPKEvIYulmbioFldmQ
         tzB9JJuaV+NGDDdMqa28inH1Yi5P9HSUvuxpggu0w2mO3tEdCqgxhqTb/QCQl+Q7s+nP
         HwjjDWUkhPWLDkNP7qvBe/26cG7Jcl8/OcpWMoET78ebPQQHWaglPgNuo58oTzrZy+hm
         sBjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097683; x=1798702483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+pkQ5AfF/fP3fYkAFe6JLe4BdL13159U/qLhThBMMCE=;
        b=Xu5gbQnXxPopb9Bdro4ddaIdkf74EBz59j94xCUsXYo7QHdaGAYWjrLtKrTbCRko0p
         okCnkTZqoSYiH6BVB3+x/hXe+J6TdbwYtwDIt8GDKWnCZza8QksUYmQdam19WfCQ1WJa
         cAeCalWavFhrSr4eQsL8bTZm3N/vvlSciuR3C8iWi//LvwBrjaeCkXIlRMdXGhmVWRUI
         IK+YGC0W/UkbO0qHKW/7Gsg4OZift9vsqQdXyLVvFhk03jQd3XgOGusl+iXgySxLYbVn
         VOiyYJ2paWq+TKLLW0uG+w3ZpscNVSstk0yaJfVgPbX1WLiIIFUIWI31aUcS+ckzVwpu
         bBUg==
X-Forwarded-Encrypted: i=1; AL+hErHAumId83Nh3etFo1TDRTPeDqrlJtL39CyeyCl/MhekRkxUYeWAWTFJoa9fOtrTxQfG9K0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFRManWEU8icOOvpP/JI1PkrtbLTmxT2KTZRFn2QPzM4elgoYns
	bghiBc9BGsKDLApHmIYqBSiK/OYMtFaV4Lgbp01yV7KpeL2I03RvTmhW
X-Gm-Gg: AZFdTZe2DXihIgLi4Us47DFmlZNEDnerSnLBhSRGU/K9fuk180xf+Vj05Gq7CGEvdBh
	0hHG5n8DQzMbz+T1cPDnKPtQjtTwBqa5sKasEXaquwDb75VhRS/gi7W4zZJexQOVgHIvc84aSOd
	mbYOEsJsqFZBhnRS2WeyMbChLWdlSB2AFwbaBu67dF3o0ZJoiqybK4pt6rCbmCgGVCfd2hAYqoY
	uHRU+WHBztAaQsmp9I7PVds2jsxRS6af6QgAhkIH9unOmiECZ8zUpVkaIE+N/aT7uIRPgquHbrh
	sC/eRVM1qHj2IVfxKVKKDRceA6TVmQy1a0+ux84kSe6G4T/HZpK9XV2zkDmvV8HHPA8hbvnLrAA
	NOBL2c73UqHBUIsmsDORNSEmMtGELIyPw+jcAHXqLnCze3HhBnkKbuWB5TL4FzaGGYQFrh5VBSO
	I8ZTQUsHaZGnNtIi4oFhV6115Zyl+y71uUG3N9/LGp4VfWajutR/MRpBLue2fe4Z5TkUJZom5PE
	OAdO6N+sAqkZGVgFPP1KWBToITJ36yJsopR++5t43Ydtb3NTrF620M4SN7AUuCi3vkcUABIPHq2
	tauKcQQnwUCq8Hd0nJWFHwE5EdOk3Nz/OAzXJZVKUCmYes96v0HyHHI8Jtm2aypL6HrAvf+lxqX
	liQiQPZXbxpwLtoA5yhi4OoJU3sSUI6sgbSRxz9qBVu6poxumZ9f/wjSeE+7jq49/GGO6gzfTUZ
	dL35d9anecZ8I=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr10542063eec.7.1798097682859;
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:42 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
Date: Thu, 24 Dec 2026 15:32:59 +0800
Message-ID: <20261224073316.285601-8-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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
2.53.0

