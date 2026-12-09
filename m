Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803598;
	b=HJ66zBf/kJxK7GRnMrBFsOl59FBYdv5Ihr7Zw5zHAkyNB2wHb48VTtGvIxn7biU0Ilxl
	 YyzkwEp7mxJG2K1jajSpzRNCNj6ptpsMkbraEidulBLJKCaxHM63HbR4nTSSSR6VWhIHa
	 MgWdaVocHDcHvH59o2kbrQBwem9irgW9n6ZHS2c/OreNXcZxbJagOqH7Qx5bag5C83cZT
	 7uEN8Fj4sHQJKPVuIrS1sfURlnyxsyXZA34OlTg5Q20o3IoEUZcjnaDcR3Ef8MzJqF4Sk
	 xh4HunpsexyTI+pRYy5/E/yaZKIKcJyFI5cSJc3yRM34TCaNGzVe9a2mF6PB5N2hxIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
	b=OcTpe9LW9ja0k9wl1MyIFqQqoodIQX1ttHPHXPH6sBoFEh92huB/zfruNXNNzu3xTkMF
	 KR8rCDC0VbGCnlm9BB/YgIUaE6P3zXq2+Pvv2O6/fwadK5yYik4pSRIymv8GoZL9JBTq7
	 UVdmHZ+mM7/OkBezhj5UXHKO+IaePeL5QfG4vKavUIJNIhE2Dt5w8TjRnS99n5v2yDZ+N
	 Nqim34b/Fi+zHmM+W528T5Vx7Nb/UsxvApGoIQpnTYXBwmPhLoyxnCDv/ZKwbAZzsyAQy
	 5z75eSczu0tRY/93TbyxY5uZSSdI7ehREKwPzeDuX1lC+0g5l8aiz7bY9KGT+V4arEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcND8w7W;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B706D606A33A
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 08:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B706D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EcND8w7W
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso574320a12.1
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 00:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803596; x=1797408396; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=EcND8w7WmaJv7OBCymRFbZUC4Z3O8x397m9NUp87EienSORRo3Lp2OHdpHskcexKhp
         PJ/DXWJqwIbLDXPjuUg/HCekWK9vwK/k64qZZWWV5yVZUByagWXN1gAZ7Pm8ZGthdqOk
         ZhvJhTaU8rH2tk6DJ9Zhh8EfaAzVJZwxYPhMbsNv/9e1353jWcbhdS0AvQBl20dKgBhD
         ryHhi6ANYMyMWkw0pr9cnPmMkelYoXTv7Yrtc5yXFzemP19B9HDTnAis/pBdTy1CCS3d
         7EWyMZYO1TTEKpffQnT/Wa7dI7vyw+HDbrb3sRkKwTpmjkqzX071pAPcAEKZUBBJ8ffB
         zOoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803596; x=1797408396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=sIuDzdBA2VU+I37BqTs304JR7DxuyaHcfub9LyehDNv1z+oCQqMQyBMUHIBv3EfGTO
         VmFvgl+ctZ8vAgdFEoS2v7rhK58qnbLyx8/l72NB3N+0874czu/2jpoMzIQ7u5WEw1PO
         IkbHMSIGlb818jsOa1oZ2TUnCWwExKR2lQ+yQiw52TYmLN1gRBbiWcSgBoNlVFZWLbtb
         yKEqEzQ/lbzpQnRVaInR7gNjNCf2u7kaFYkRUv4mV/KxTNrL+naqEu1n6i0gcp09hTKW
         QP9/pXYfZhu12e21+Z7+Fe15Imt/n1gkXBDISYXopYf7u5eUs+ww4sWiXa8G0JJegY/x
         hSRQ==
X-Forwarded-Encrypted: i=1; AL+hErEnSUzmmILbNcQL2yca7By3VjD9OdAtEM4/LdC2zvoWPl+uo32pZ/yUPPSN9bn2oj3FVsw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHBcOxIDXugvrYC74KUqC+hfdRBiHVwLQjEFBlkA6B8M6dNbEdX
	ivMaLyg1kKNW4FizbHXKafBbDVMPnsMT+T6scdOjYgb1y6hzP3gywAOo
X-Gm-Gg: AZFdTZfbPoTZ5buF/Dvk/cFwg1tFLljzwRHorg3QzE81XiecLzvT0iePrVbGcsWurAA
	0gTcnrl7FE5g7HMzhAvOR7kcrVlymYCdMieL5Cczg2vuHTUs4UWl/FekGFI1OjsuZ/IcQx/NZ9l
	33WKFha1puuyWIk9tv2ej8nwoHih/3MtneCDvfy5DoBWtJNBG8tuvcuE0hykfv+epg4cGSSv9Qn
	DCAxSBFjlZivqVNKXC/qAFKCgLT3YS1n/2SqfAR97t1vqDlFU0X05JejQpXe6VrlV5ut14Ariow
	XoHiwChbsl/ZPTi19uvaGbuLScjaNURuJIzk82FcnSq2TjkeGOYsFHA2s+3OTPQmiDDol90XP+8
	EKHRg3dzByczApK0IOVa0qRXsknT9/jDVL3pc+NVYVatY8M0DteQi5NA+DTkWXz7A6WikckAvl0
	mIpdR4BZY8J4gZQF4FWZOZXLex+1v2TTdw3PH7AoKTzaA8qYsynndEO/rQHyV4jtPnl2J22nSuO
	FO2tcRndSISb09x6L8YnVhDYxoS2SgqGS1QPR05yeJ7RSmlz6dXZHJBW6GYlYbVZJBHWs1KOr32
	aNcWjK+oQelssYUKmvk7MFNaFy9TUbPeJ6yjRYA71YBdg/a+
X-Received: by 2002:a05:6402:2108:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6be65e57e7cmr891247a12.20.1796803595926;
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483755a12.4.2026.12.09.00.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:29 +0100
Message-ID: <20261209080629.24676-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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

BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
layout). The base MAC address in the CFE NVRAM is described as an NVMEM
cell for the Ethernet controller, which will be added together with its
binding.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5e31..84e5d0d049cb 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -38,6 +38,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 	bcm2835-rpi-zero.dtb \
 	bcm2835-rpi-zero-w.dtb
 dtb-$(CONFIG_ARCH_BCMBCA) += \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
 	bcm963138.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000000..23e2788be939
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,143 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
+		     "brcm,bcmbca";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x20000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		/* CFE holding pen for the secondary CPUs */
+		secondary-boot@0 {
+			reg = <0x00000000 0x00008000>;
+		};
+	};
+};
+
+&{/psci} {
+	status = "disabled";
+};
+
+&CA7_0 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&mdio {
+	status = "okay";
+
+	wan_phy: ethernet-phy@8 {
+		reg = <8>;
+	};
+};
+
+&nand_controller {
+	brcm,wp-not-connected;
+	status = "okay";
+};
+
+&nandcs {
+	brcm,nand-ecc-use-strap;
+
+	/* stock layout */
+	partitions {
+		compatible = "fixed-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				base_mac_addr: mac@106a0 {
+					reg = <0x106a0 0x6>;
+				};
+			};
+		};
+
+		partition@100000 {
+			label = "image";
+			reg = <0x100000 0x5f00000>;
+			read-only;
+		};
+
+		partition@6000000 {
+			label = "image_update";
+			reg = <0x6000000 0x5f00000>;
+			read-only;
+		};
+
+		partition@bf00000 {
+			label = "misc1";
+			reg = <0xbf00000 0x800000>;
+			read-only;
+		};
+
+		partition@c700000 {
+			label = "misc2";
+			reg = <0xc700000 0x2f00000>;
+			read-only;
+		};
+
+		partition@f600000 {
+			label = "misc3";
+			reg = <0xf600000 0x100000>;
+			read-only;
+		};
+
+		partition@f700000 {
+			label = "data";
+			reg = <0xf700000 0x800000>;
+			read-only;
+		};
+	};
+};
-- 
2.56.1

