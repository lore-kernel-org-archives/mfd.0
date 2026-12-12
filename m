Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080001;
	b=WfJ3J/GQwi2hi9ME0CpvrvIQirHpTar3gg2BppikYpEtslBEFGzJ/sxC4W6AKKctNxXF
	 pbIBfh0JWGFKKTzkDgYa03xlheRrz4nA8/0KpPukJQeKScpVxaoqxwChgb67mrny/8FhO
	 7VebytlhJ8e0/wD8MSG44NT/CrzrsfCmgN6LK/d7b9bLETlqVAUNwyjm3lLH98EduGl83
	 3+UP+Enf+9NOVV89cFVXC6IEUtmTU1F9xxTo1z1TaKZrSFumCEFkabhTpqd3i1R4Oo/DF
	 +IK8BfqawL7n07reJXLdx+9iqZtE69dkd7U6lPx5r7FncYq5g7KnZOcSq0SfXhFMbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
	b=dKyQYRkZNWlSjNXdCGuAa5u9eYVjD7q3ITKsYlE8TTdX1VrAJouqGvEeKiZkvcqVkEIe
	 LU1j0KEulzQjJRn5ElFDKbi68AyA81FVEgEqIpWHHD+ZMiVkVWRwlLkZWo2GcCgRMFbyP
	 m2GlmwrCiVN8Lccu4Ayzb4oo9QvJ/sT+KR7fwRMdB3A4ocXL0nTzwiF3zIbLxQ+HVIuHG
	 MG6DdIJDKKpVWPmEhOX3lbpbTe3SL6T5MH6RIN7te3dIQezItuN99e5bSwcJWInRMPsBj
	 6DJE4vFQSJVoUrfVlkEWhrDjjYbVndgsZHO5fJpBF0/fBsGXi1QBF4jEA4jwqdh+Enw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMugqz00;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540EC606A68D
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 12:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540EC606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMugqz00
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2042635a12.0
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 04:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080000; x=1797684800; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=GMugqz00rP8QP2LAmyXAFV6mmuOAceB+F+ikHOgePzEjUVCidI2j0CtsWMsQXHET8E
         OmKE3ZpnSg/XcJsBOsVIT9O+Zn46bg5vjeCcmE/5XzkryRSZ/wUOtB1b13TZ2sv0zpKs
         MCGqQMd23bw+s075ruaEiPh42Q58cMfunbsl/3iTPlwZXGF8RtqIZF/jdMPNea4Z8kwF
         L1HQ+YohHrxET3Tskg0/Zo0dBCTIS2mobSK70IfIW8u9xxkjSk7BoCzIZ+omGfYH3dy6
         2CbechT0/18zPnDb3HuVziMQuqfMELMCe6PIRvrwB72sgCdCNDJbM+7AaXD1O9WqE7aA
         4ZJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080000; x=1797684800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hxHV6W6GGMWIxZn/5j0s/Zo1HTmctOdErz0M926sD4=;
        b=MkLvM1+ZV7pEYA8VXTrAl4jGReAHEiyn+gXktgTuVUZWRQ1G8QGyUYIqpba6tCnEa1
         /M4J1mEG6+yPxQq6fZOKoses0o7MqGZ32p5R0cc0Yw1NPXmhkj6jtB40/kmkhCATmora
         oS+UoYpBBggmqFacq0TxjIqHk2UlUeyrRvWhZoAuDA2rGVO79E1zHd6rbwUB7khQeXTj
         7Rk4STiCjeUWbRUp4r8mB/Dzt6LfzQGqQaCXdY/zgKjaBqTugra2RO4exev1sXmFDXLw
         5HBKDTcZVY3gREmJfsmqVORC1d63u6MmuA5ZS+7OPv5oxQkdRWX5wYIZtn5uYYE//SGs
         WwmA==
X-Forwarded-Encrypted: i=1; AL+hErFU7pB3LCaox2vKPJQxBFinLFkxtd6VwoeZ7UXXth0zX1zmaaVG0Q4OcwXArZSmMWZYykI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEGbYSJlLe0vgr0Hl24s5ITEnkpBYRmD2XrpV5F19/ySz3OxDk8
	aLR13/DaOzZo3ua99073QZPwTbgacEnDtQDvSBkw5IInvqoU5LDQbVbn
X-Gm-Gg: AZFdTZfQQqw9HCagKZIubukeaIJM+jb92D/o3iBcrS2Z9rBIqzkT3ShJTyjhbkMftu1
	0uUXutEYKExuWdlP4cq/2oNqcQ8fHS7nevB8CsLTNcIFCLeVU0IeK9PuqwosEAIHBmyecAju5p9
	WdhvOCp48kucxWjy+7B0ahDACyxX8QQRQQZAWz6kfP0/C/Jql8qGHzgevDCPC5UVDLVmtEIOF3A
	XRn0TkyZDicsxV1TbQcV8DN/X1HRHh7kwUG5jLY18ePZqA/RPqVr2ZnFn9CaCCViQyGiis3/ZXg
	JK9GcCik0jG7fdsfGj9QifpnyMDlraPy5x40aGc+mYUjwXj9wu5+zSHFc+wWo1rQtkIf40k7egV
	Fzp4cOKBW+oTLz5Qk4B5gTlKJq1GRaZGdk/EN9FGakRDf3if7dW+E2IR2KTLQ5rfYg+lWPXrB32
	H0kF+RuYJCiw1bo7XxwNHMHN/DU17U+xfGYWMrYmL3/5bXWSks58PITNYjnhMs1i4aXWKXynmbx
	LBXnqQD+z4BkFslxLUM6Bakow95fOfGGmV5FYmJReaavM4UeXxC8W/H7GXt0RHQuTWZ7OR/st7T
	wYkKEopovpnHzblyofPTJNTVpw==
X-Received: by 2002:a17:906:dc8f:b0:c50:5cd7:2901 with SMTP id a640c23a62f3a-c55f3af5c7bmr51051466b.23.1797079999605;
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d099265esm190234966b.48.2026.12.12.04.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:19 -0800 (PST)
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
Subject: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and MDIO
Date: Sat, 12 Dec 2026 13:53:10 +0100
Message-ID: <20261212125311.1494299-3-wafgo01@gmail.com>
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

Add the watchdog and the MDIO controller. The watchdog is a separate
block at 0x480, like on the other BCMBCA SoCs. Reboot is done by the
watchdog.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..acaa19bc858d 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,11 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		watchdog@480 {
+			compatible = "brcm,bcm6345-wdt";
+			reg = <0x480 0x10>;
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

