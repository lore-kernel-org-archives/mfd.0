Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397070;
	b=iTrZtbacHK3X7JZDwEwerCIjEy+6rUWngQc/habHdQvZQsWXRKrnGPSM9J8r3aJP7KwV
	 yI2CjYWXakrbhvWKRLf35fchdgiTn4oPhzAU/CpUkvePCc7qGw5ELtYASpa2zK5MgOQK+
	 Vvp8Nztg8/RtNdg1bbzx5EtewCj+pyLtNaC78bwLLqXp9OgzAV3LJhFhwiwZUxbTxbBlZ
	 C0N3DcwiClaGKy3PGmcH/LgDFr1ChuuSNCNFkeRVvVk507W8CpzFNUOwrcKI0o6T6c9co
	 3EsvE9wlNwMXycNl0qaWPhxWEkuLwAlSsHZuXKrNF18jvrUJFHvJhFsFgPvcIiipvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
	b=SXMk/mrJnj4EDJZ2f5lGjUgVBFOXsSb9x+S5ph6O0LI5MzyKAqeqi+6x8e4upmK+FI2I
	 tyLjBfYPtvAsaJj0FDnKv4rlFlGScJTFOrKkCp99jrw4/k6JOCyjDaBqtv+RLFCWnBPfP
	 onIAhm2rjrhhB1mN4S3jHb4YKcc+dzaJwIzOh0te7rbDU7ufUTrSulcL8WwPvMcRqWAvw
	 0zAYf3cZTDJ6/g+3qUYAkuuNNPrvOJPrEJAySpFxw9u41/5TUmnIpnwiEjNlFOWQSpuL/
	 Is6nzF8JVeuWHI+ASne5y+cHmYHbz7hvGymeb6tPQpOSrZZbJ5naRXyKNxLf03wdVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ADVyzUE;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075AC606A33C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075AC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ADVyzUE
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1479074a12.2
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397068; x=1797001868; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=0ADVyzUEnqS1zdWZ2weig/Dacsw8gX4aZKlLIMa4yI8bCjZOpB6yMP4uUJEFymMgbh
         spi7lr6ucAmi8nK7nSL/7PteUvju8+e3g6TOEezQyDkfd6hQ1EvQqQhg2KPmGUa1x5DZ
         Jyv+zEl7VZ5RdVydcmJSD6J2Hk+RFRraHBisg5a1bbALQUPtVu0HAGSA/pMetCuGAhP1
         QsPoohCw9/WEZYWiKdc9yf5DRLfuxgdUsogEkfIGZn9N//eyhqEsipR9yVKa1gqWNq8k
         GPy6R0eyR8k9nMY74HrH9pQdhwFywRq0ACpHcET2YymmN08I705S46EZfj0zPbmRcwwR
         bRWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397068; x=1797001868;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nWylTqHr0WC7eSrL7AzWXr8UaTCXOBJrKrc7eqGPmUk=;
        b=mDHrtCx8v0GZ1AN43ApvxMAKfBR5nJxXRMiYXB+UFboI+69Ax0wa3imevkHH6jiNcb
         KzaMJuYDOrARHM6VBgNAV9SuZjGw/RcsoNx21gV/AaOVfWi8jedX2XPunMk3EB0WyeV3
         f969wFZfHOR9Tzjf3LNNzr31JJ85prByaMHHUkv5Qsh/qw73N6T4J4NhdPn9NSFISt/J
         EfSTQQ4WoxlvK382UaGxCO0dvzSMB0Yf9q+yGAwbT7UkyVb3ihFnq4yG67q7d7Z5v5Ol
         PhIxdf/PJ3MFP6S/YHk2kIsP191gnfeCD6xPeVSJdq9hdBIwrzgiOs95jKet8YrutsNB
         ZimQ==
X-Forwarded-Encrypted: i=1; AL+hErHKDvGvv0OCgTnvkv4wKf9qoI7HLl/Dqn7IllK0yNXDgL0eNI+RTAXnSZS85jn09dA2Ces=@lists.linux.dev
X-Gm-Message-State: APuU4Z8M/NeY03MROtwBgu/f3EuBb5ufKCEeNmHPfkDs7EURcZyo1Nyt
	XsjZp5qgadGMCbFZ1Pmg5aeBRv6Rso2OJx9J+sdZ39GYmSbMKs4gvDHg
X-Gm-Gg: AZFdTZdHMJvtNSjSa3YPF4GNr6mNGVcp8/cAsfaM5FMJgntq1cQLWwDendcfRgTOXRJ
	s4joHRUtYfpjPkZ5B+sm03Mo1nM8sHZ91m5+TH2nxwXRm49TXxa3Lj6q4CFzI8gQkhencsYDX1H
	0D+sF0n6VoFzKI4HbbJVEMDyheXFTwq6kA30B6PBiX7a4b32Du3h79ljyDojMSwY4CckPTpeadX
	nfCbtvQba+mPGa5efQtTn/9R8yIE5deO5lAplS9NV+hJTJXefFLZNJz+u4p04u1/xtdK8/A24fg
	qPCOKQOBVwrDJi4X7H5oze4jriOfRNDGv5WMDIK7kRnoB0MWE7wMJQTPRMsyfBcedS1nO4NTQ3o
	JVoaIY9p/jn2gOC5o23Vp11F3wTmtCvjC4re2MWshhgO2HaC0xQ5U0ZlePee2VciO6HqUCBlBZp
	LB0M657ioQftyZ7rDRup0IbtSyBEjHsjFTBOEzC+oERiLj9eoMeQxm12h8/CEaC0dENeYu9nMc/
	Wfv2D242q32aoCih3Vobd4gPCu+HVNOE51RqWUIF1LkHJ/D91RU1Q5cFyfB0TuyaGLavaomE5lZ
	xDOjNWNQiCBKra1r0ZPk7yeikCbx
X-Received: by 2002:a05:6402:5d2:b0:6bc:48c8:e065 with SMTP id 4fb4d7f45d1cf-6bcc1837d03mr1555476a12.17.1796397068248;
        Fri, 04 Dec 2026 07:11:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbf9dec5sm943468a12.8.2026.12.04.07.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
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
Subject: [RFC PATCH 6/6] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:52 +0100
Message-ID: <20261204151052.393800-7-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only, stock
layout) and the WAN port.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5..c41ea0b50 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -40,6 +40,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 dtb-$(CONFIG_ARCH_BCMBCA) += \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm963138.dtb \
 	bcm963138dvt.dtb \
 	bcm963148.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000..999270e94
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so brcm,bca-smp is used for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/delete-node/ &{/psci};
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm47622", "brcm,bcmbca";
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
+&CA7_0 {
+	/delete-property/ enable-method;
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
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
+/* WAN, internal GPHY */
+&sysport0 {
+	phy-handle = <&wan_phy>;
+	phy-mode = "internal";
+	local-mac-address = [7c 10 c9 e2 3a b0];
+	status = "okay";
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

