Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585741;
	b=1CtZmI6IYj70UL7cK5zFandeps4kMzKfFNoLesAMDGWusDy0/auPa0OZB0SKnVvOVFzM
	 unet3Wkmjm37BdQBhBGWFmQKwjWcwsyX90IY6eKhR4DllBz/5dhINecDK/XHUAWCAhQ7q
	 oNfpDJd3dZCFf4iEL1inrpH9LuShpe4WPypqrEFlUwCmQJATrfEgybXd8breIN0pnYr6l
	 BxgeY3FNSJvuskU1yQVT/M16fCIKTshYmj2fo7cK2H/B05OAioPA4ZmAVJPp3dq/f3H8Z
	 HzwRiE4vtyzHR+JS8UU+HO5NwTb3ZcVTsKFOGg1XcRyfUcn4Yz5XNhlNN2eX9mF/9JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
	b=zAwAdUIQgz8sKpsCgT0eaxQ/ywpZj5DeSjYHOS99MoAI8Aeht+DvocqDXsDO65rw2I0l
	 6wYdLwAUNgJY7y/2+a9wCTMhhUiLd61bH+VCBZQj6uqQgTJJo55CFsv9nSQh24QPPV64V
	 SGFn+8t0OARZw7nbLNseJlfD8zcjr4tLkuQsZjM0+us2WrDDviBhxuepEhABe7J2aoI51
	 es0H+DE6FXCWe5iMamIpUABxghrZe1Qn7J36hS1vAmvugltrx2r/bdxAgTpm6n1szwhLe
	 AJa4ZcdugodfGFi3rErRC6BOG/xI1AE+yTGFc5cCWr4FfOOTdgCab5u4yqL5RJXi5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3ZGqSkE;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86F1606A682
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E86F1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3ZGqSkE
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1805100f8f.0
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585739; x=1797190539; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=t3ZGqSkEOxxPhWmhP9yzSwCh6amhmtRm98NJqohy+AihqXHl5pQ7QJbM9F36BQikbn
         eb+cwOkd0zmnt9GNWMUEhobu4mnN2jbvoDSvbAi+OjcdeC6Vfu3H22kYvupVgR4JX4+9
         iKuckYn2cUpz2Cu0KoVCyS6yEgGAuN+rd7xPMJRq2ablPzjTJhPPbujHS06sEsLW82vC
         QgBgd7pvCj/ruLCCG82klGAsIvu2a351l+7ctbG3w1gg1O0EstF125L9KyymrUTCtl2R
         Myr3OsgOv6xYHe4TiOSdkvL71Ann/HmndHNt7iYEM22IyP6P8JZyw9THmd9feAhYbz2k
         rKcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585739; x=1797190539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=By2RWIC71vvtdc/C6Ty8pF1d90NExqU4FvVYKULu2bSTPC9NUC/XCdB0qeWxF6+OFQ
         DyWyxtYMUnOploHwE0A/0DJrHoydhRHsfkSbmPOJKGoL2iiPpaQpGLFLj4UoTi1lTcGS
         v9cSvY6BmckncjfN5p4FcsEDF+NyhWjx1hsk0g2wVJt4FPAJ4ud4TVdxBKyNsshOHYHf
         22Sb9+0B6+nvGav4YDEsbIz+CitRbkDxGAEEgCltcM2Y2IvFjBn8VH4ro1Me4+CAUvrC
         kSd6TzAwKtt+SN6rw1NiKUu1HSCd3p15wgFPXXLUiVwPWWFjuZ6+ORoRVi4YVT0xaBb7
         vm7g==
X-Forwarded-Encrypted: i=1; AL+hErHmyMeCVYoXXq+/a0RZWZSyiSuiXMDDwbJoMb3XNd2rifZHkZPBIvBHakvXBNC0a1obnxg=@lists.linux.dev
X-Gm-Message-State: AB4q+uH05biO3PW8QXJEivBqi9jyfhPCMQkpj2xaOXSIslYMFCBNljIW
	dfjpw/gFI5AXLYtv1wbwNopfz5K9/OmYw9nHFvC9Hprr2S7o/k6pPvJo
X-Gm-Gg: AZFdTZfxneJ6v9Rvjk6WDmMVP0GBcT0AhQQQrSt4B5B2r9J5lYxO4w18//A4GqT43Yp
	eUW4hjqYJ731s5avxTPDgQKYeF9ZgAhyn55sPNmVZR+DDVCB206+bnRk9C67mwK0YbkuipmDzAZ
	haouNJXA9zAM11z2YRDQTjjhmVVtpKVUhq5zBB4Jwzb7+ksjITjIGlXafA6kCtCxtA1W6AvybXq
	o7JDYHl76qaEPTbVg19/JMW6RK8hMQ36TGvXyHYMG+iij2Gzy6oTxrCkjPu9fEftiC2crC/Vhfa
	COYAn20OA/FEN0G+/vxOrbve4u6pyt0ZB6kGnFEmDQenCxlLHPPLQuuCKa6BFKpNW3L1OvQmlQV
	mzjpkmm4XUIQDYkZamYsyh7vPTvv1cebMvq4B5qezXy8tUqSzBCSL6Wnc08Yl0FORPjlABL8VO9
	yTd+/wJ+EcjDLKLQGyhdctYVtaY2VhD/YJRk/yF1wFCLGMnYQKuFxy5G0GsSM3pKzmbsSCXWmyd
	Xf4dm1eBP9hpCEkVRzjwN34aexQxhlk0B6EI8/9G8nd5AK7je4fgr6Wz09gWgI6qdVHGQiHam5a
	iQLH7cASJem50WghOm/qm+LUCA==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id ffacd0b85a97d-4cffdcd6b0amr25214427f8f.31.1796585739347;
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18977134f8f.22.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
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
Subject: [PATCH v2 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:28 +0100
Message-ID: <20261206193528.136838-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 2 files changed, 133 insertions(+)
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
index 000000000000..cad20ec1bf5b
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,132 @@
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

