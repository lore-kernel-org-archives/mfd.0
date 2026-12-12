Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080006;
	b=p3S18+aiO7TJI8hSYoJWOqxjhXOjOrgOvYJ+SKhEiIEXamBNsVymjIwIxelp4XbvxYBF
	 xYW1yEaSEb2Se9F+TiE/uvw9V06IFnLYGPOEGVhTWEiRcDphQ3nouVrFJLLh4cCQUYz4w
	 y2JpdMPHp/VTk3ayHWxc9eFhLsYdC/Aq2bZmRGRmZh/ZVPPaV7brYBpZMUJ9MxFqJ6/28
	 mgf2ozifm4bNWF2WoWzc5xnbHv3xfRX2xx9bESFyUNVw4R0IsU62+9P9CcmUXrLwyB3Uy
	 mLL8mk1V37rSh0SHAC4KlNBpM3THw6ZTcZVklTUQ3NWkt2fq55SRUbYjkmY13gLRG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
	b=UbOCygBlIhQbFC3HrLseTLMT7KXkXqBhqs4cfp7Jj7M24xq5U/x0PzodWeZzcA99rGyS
	 8P7ir4Hk6gZNFsSlRjBPhlAgez8uGwvAT2mHq3yKaC3RTqDQJy90s+WKNxITauqhDM/GR
	 WVV5GDmCBg/N/CPvfhMK7v7BkP1LumjdCFV7+IjsXZe9ddmPwM2C416MkOJ9vxYKw/fey
	 iz1yfe0EkSHvqxLn9Ga7z3jfwINajgKo+4RNzfJGuVneY02ckOVRn14FoVWPgbhZTrhtX
	 nXoAwGdg4tdWDhdNMQTZnZ2/4tRCitePteAkzxejSFK5XlBqLGLKbFoVYKOJwPb7tyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqRID8Pm;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0557606A325
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0557606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqRID8Pm
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1208120a12.1
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080004; x=1797684804; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=EqRID8PmlX4giPfA0d0scctjfYeG2qh+VOSJKv67dLWWcs7O2GpwVbHXyofosD1p2L
         4LmDmes3zJysiWjNhKai+fDMTXgu6/+SurEabDBcHARKXEcOB8jGM5Wi1vlLEKbvXnUN
         NRCDZaluy7PneQCh1QVwZ+4xKCSH3Rr9bwa5PwfLEdp61nbiYAkhWm5tEdUgXDaoSyMd
         E3hyYfBWlNsvJrhtpr/rN+inZ2ehrxaonaXqHMOrnqhCI5SV8ip/NUA0Cx0g4mt8Y86T
         XznYVAc+aHUXPCP8OXC8FxTNmQMYC8rTDOvfrL3Ny5vAMvmR4loKesn8FCnKgjmDUas+
         Q/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080004; x=1797684804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=yYCuz1gGSm2cT/ri7P3q6K6x3h1u36Rj0BuiKLRLZBliBK/5p9t3MZbOkAutvmQzC5
         82eJ3h2D9qUFYk+8T8V8zwf9UR1EaUz7dby6/7pCCPPyd8BZnUxGZpT9V7oH1+ppPVyy
         +2+w8N7xiXSvVt+QGfQDT4ZyNWpPWCaDXdh1HjPa2cPHbEHr63/Eq6OfySDxHprsnpmc
         WbxjND0IwbgU9G8rjyAnpsocbJHDYmA5sZxh7sO4efNuGLyAUT6XCylluUYThU6QVte2
         uwVrj/JmiqNBxMX/sk+b62GjySSrpSc1mcKhUdvAME5fv+b2e/cepjDNpgsSr0aN3/sD
         GdQA==
X-Forwarded-Encrypted: i=1; AL+hErHxr6qEhqJ7SK6wtWnBrtzKtuoqRWaeAyIo6dchRBBfXyy1hbLBSN3QAhYL+XuAWV0NoJs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFS6RKz27zNf412/OT9a6ewqA+GBNX5I2WqsD+u9W1bIO5t4Ll2
	mDC0FWVWvzVwPC3r35F5BCQcwEipu4firV6Nm4q2u7n4wWXGBpbFBxgw
X-Gm-Gg: AZFdTZdXqifUs/p+C10mWY63enx9gMtEf6glvE4eBUYEtv7DhFwlmYWy/y1FxSW0/Uh
	vmdn+vWxTkPjZqnA/aTjM8JDpSWNKcEO6pQgZ15QETcGd7HdrfTBUweKBontT7ZQmtULVzkKrPE
	crtAHIjL3LBr5EQU8JpwBWWTm7UV8GBTI2cJherg79iQ9FCPUEssVFrq1W5qZO/BZO4cOOS8APS
	ITZp6Awz83/NfLYA/bYZtuQFv59zNMLZOwkmqKzK4u3Od523EwB7FrEWG438/UCqWMk+6GLo3gc
	R+ctZDjqNcH8SEZKpWCZM2tyzkMlxYL+kqQ/D32bf8c/gNNJGA3VCJwHpDaPLuyF1rvoEyO2IJv
	IzJbh5gO36g3eSSxzZp0B46X+VwUmC5U0t3dxDQcO1kjei8HXoX/qAUR7IDdjMoEONvxm1XUQ4n
	FP4abnRAkcqqBD9kBOL4Cm6WXNl1tBPBcRf/AECeDPN2/PSb7dZPZiMYNYATVMREC6DWfEoF6Pn
	fbpfLTqxzPAx21x9lcf3IOh1YDDH5ZGiFee3pQDs+2uSbbJHaKRv9a/V4hESAdFRKsMPnxRHetm
	Y5ElVBHDHvOoG0YY4Ke5NTZOmfM=
X-Received: by 2002:a05:6402:27cb:b0:6bc:ab23:6feb with SMTP id 4fb4d7f45d1cf-6c3c233bf96mr472455a12.3.1797080004301;
        Sat, 12 Dec 2026 04:53:24 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d53f9sm94316a12.36.2026.12.12.04.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:23 -0800 (PST)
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
Subject: [PATCH v4 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:11 +0100
Message-ID: <20261212125311.1494299-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

CFE loads and starts the PMC firmware at 0x4000000, so this memory is
reserved.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 2 files changed, 151 insertions(+)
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
index 000000000000..329b79bbcb1c
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Author: Wadim Mueller <wafgo01@gmail.com>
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
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca";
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
+
+		/* PMC firmware, loaded and started by CFE */
+		pmc-firmware@4000000 {
+			reg = <0x04000000 0x00100000>;
+			no-map;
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

