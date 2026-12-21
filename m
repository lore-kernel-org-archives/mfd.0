Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889931;
	b=mjBG0qIUh5f1gjGlLrHvRp7rR2ehGbRECEmrNhw3+Ao92Go5Yo6hZKo2wBor+flF/FU5
	 8mVjTIGmhKmKJ3NfUQPC70jSoonQX3fHxUCdOYuObe+2POJCiAq1EcTIb9kqeWaa4GJaD
	 KMFTn1/1OX0N9io3x/GteQduDeL8Uvay6LH7DEd/3sQmbOgz54IdSObYbxPb25VWZhunb
	 KFGnoQBQsxKzIWWAgEtLje/vBs/UD/0aOUG56xEsezM5LSd15Fw+PoC8iNix1vQMB6GEY
	 MbqkbGmB45V3t4BriihdN+q11vHnuUEr7PLrZI/ffKHcfTNrPAUKvsMKb/QkTLWKbpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
	b=x3pY8eSgLwSK4P4+n5NmMWj+P+9o0UuRJzqN51t70OWElfk1RTdv1T24lCYVZGi1v3Nm
	 nmKTdA+SXqi7dIranB9Gi1IiEopRt9p3R9Z0WCnsxj5cWyCcprQ2bYJ38KUysnvNGI3hS
	 hUTDBvZBXtn83UZJC2opXxvwCDnjonl+gfdQoRB+zf/NDciXrMNGwwKSC9fe28hyp+aJ1
	 LE46RSKlMru4RHLS08BmXrLOM0W8/bmKvxo1BlKdLBJm+sqwApWddsPKTDP+jhtXavQ2H
	 eGXLod3u9ZLDGS9yVoHGpP6U4te3QgEgp0Qb3/gTG0hhhEcIJFkDf7LLY3R3uqZ4q7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Pi8GTL;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C482606A330
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 21:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C482606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Pi8GTL
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso141895c88.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889930; x=1798494730; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=W5Pi8GTLC9NT58b2qHcrN9fgkv9s2uRupOzjqhXOIq4TCJzAsuWFdpJ7nnOyRhw/ao
         RuGjqgzXdY5VG42/oF74+2Bxm9tEew9i2jakGLfc69J99g8fiWtqh3T+vL7L6Aej1YdA
         inm5auXqssddJFYqOMs6nWeeDmA4XzXRWgSSooZO7MJCQ5G/4al+7F5cOJbaOeEtgwyF
         bKFaWRUm4XG4nI+2oxxu+Ce46slkDSyQtwEvOxslFv/kO6GqNimNwzVZHw91j32OnlQt
         DmHt93r8i2Z/kbBu4HW/MbZso/eKX/vai68PZ/2SxPI7PHV8FnNWV7dExDi4jUli5fh9
         XR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889930; x=1798494730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bBmqP69mry+lGbki19N79NWmhaQ/6EL+J2EA0Ie++Zo=;
        b=UVnQwAyK7Q2USeoMfDv5OU93alDQfRj2lSiFi9hMJlUc5O9nt0b09FS90igfiGZgz3
         jvNSOQnmE8mN16peppHMP4XM6i60zFAHrMQrZ+CJrhnds5g5T6H3kcpYXLSMdsfRkV8j
         fovg3YvCAPABJjihlCy5NIuBzGz14IGnV7yzHF0wi2daMNz3P4q2ElrH3zfODfONk0gE
         j+k3lsPKxLQXpSIINa8lXi5IrWhAVw7vkwUL92cpV3jgHpIfQCeIrtBc2L30Nepu80nV
         BkSGn0zUIYTbto/UO0uHN8QVe9UUn4vtAp19qpVLD8zpKHTqW4COKbiZ48DHYq4sLBYW
         Hi9A==
X-Forwarded-Encrypted: i=1; AL+hErHEiQriKW9P8wRNIUGI8uIutsr2M+6Iq6+rOow/Y+LwcCCT/zjxcHk/pPSvnrkeGoHfpKo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFaLeEyAIAx+KIMzhYlbh8OVBW9p1h0tz4Ycys30styj2ae7ASu
	q+AUGHL3fw0COuXE/0FZ9wDIvKzSGMvqtnMFlSA0O5VjXOKmaphx3cUv
X-Gm-Gg: AZFdTZfaqauXDfChJwxrnaRdZLUfO5Dbvoh2xw4o/TWwWFP2WUoLpJI0mXQXMPSundk
	JGxKTe08wFMsTTNfqWW0QNFXMhNXdlQ0k1t6jkEGDhCqyGpPSnoLK8fjIr+Le3T8hCvhXer9J4z
	VU2cP7pf1FgRC1nQ94Wcsn8ZKhsfRl5Fsk1cMK1PTweuDuu3V1nbnzGh6SPOhExlowKJSs/yrPc
	wWTlywghTItxnTWWnZ4VN0ZL2GBWQzZAAo5AqwQ2lKUPvBJyL7MbuIz+2iw3QtKcYnOd1/92K37
	0UloZVsL1MNcsmStiXlJnVBt0dMKSWs15hQ8uXXr51QBXGWe9h8jtRMLtpC/ZHqqsBSFsdHHVO3
	yeXfaaZBBqqaiu3sJynOht09XVYylwYbdl2EAHg8+Qgw2pjDggy05kGJh2dzWp1JArGAvN/xjIP
	RyCwX2eXJPzFIuDWeGxjAPpeS0UwLaVt+3TSaLsSsVZ3O+CvhFN7zwgFNvbX4RvmkOSe3fsaLGN
	i+YpagXn9YBOtVX/UwYWdtJg14gzYEJlvcpUdG0Uf3QiP2EiB8wgueeMiobmiiLw7TjIc1ZqmmR
	pybWKbt0CLf9mGypMABF54hTc/Az7zPXiZKlDNfJBCO32iIU40MFHYNIxjKL
X-Received: by 2002:a05:7022:b052:20b0:1b6:1327:be4f with SMTP id a92af1059eb24-1c8b80b669emr1347387c88.15.1797889929666;
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:09 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:05 +0300
Subject: [PATCH v2 5/6] ARM: dts: zte: Declare nodes to enable the board's
 dwc2 controller
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-5-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=VM93HH2t+Y1jF4XnpLTskujk8HKKI0SNwO3Nkis00qQ=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8dV6ltkrI1NOVwxra5JiWkp1aPw9BOK4gjh
 XQGyBDK0uKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI+gxAAl71+JpRhDHwddjgzZcwoJ/OmJ8/SyCy
 IRVfilwp3m1CO90Pm5YtVNdKmzNWsjjHl/js1DVbfvjgeDb8Nk2WWD3CbEptV2jaTdeoR8fT57f
 Qbefqz5nLiHIcSJQH4IrYma5gkiNYu4W0EUqwaNSk/nK8yyJICazZpsiL8aj+UEfy5ZawuiH5LY
 q+Uw/7MgJpejTU+5G6wOApjvG4IbGQ4yXcuujPgDYXw0OlQ3HE9gfSAzrgaMqE2Fh2fhxTgh2so
 Xrpwt/s2dveAvenNm9/iWMRyydYZB/T+bZXgrD1gsOu8CDYg6iZR1Wwie72+73+/rht8eEU06UL
 lmAFTXQ9cYOEstCpwJTaD4GyC4n7yBvwQTut2ITZrJRoGc2Y3120lc4F3Iwf5L/HXgdYYIOFGYc
 HYhPShTYVSvvH5e/lJlVuzX+DKA+NJquvmqqLLf4lfZJy23WtykJdDdtCvTg7ZK49aIwyuS+A20
 k0SmFtPvipuD4Ftm52SXGQxKQiNPTAPAjhxAWeT0FlX6n+oFGBovMfC9hcF3G2N/4mJgim5NFki
 bU+nlX4Tq99NvWdexD4fP8o0Z5AlTX9A4fY8jyKm/MY5ygLKH8SVWo5H8Mc3ubH2SM0NOJ4N/TT
 tz5yaHGJvjxfuiHZM29BTWQR7+hpzRUojYqty47LsyTnokYA+CBc=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This adds the socsys syscon that provides the power control for the
controller and the dwc2 controller itself.

On all boards I have seen so far the USB connector can only operate in
peripheral mode - including one device that actually has a USB A
connector. DWC2 and the PHY can be programmed into host mode, but there
is no VBUS power supply.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index ebac3cd137df..2fc888b10006 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -5,6 +5,8 @@
 
 #include <dt-bindings/clock/zte,zx297520v3-clk.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <dt-bindings/power/zte,zx297520v3-socsys.h>
 #include <dt-bindings/reset/zte,zx297520v3-reset.h>
 
 / {
@@ -111,6 +113,13 @@ reboot {
 			};
 		};
 
+		socsys: syscon@140000 {
+			compatible = "zte,zx297520v3-socsys", "syscon";
+			reg = <0x00140000 0x400>;
+			#power-domain-cells = <1>;
+			#reset-cells = <1>;
+		};
+
 		matrixcrm: clock-controller@1306000 {
 			compatible = "zte,zx297520v3-matrixcrm";
 			reg = <0x01306000 0x400>;
@@ -176,5 +185,19 @@ uart2: serial@140d000 {
 
 			status = "disabled";
 		};
+
+		usb@1500000 {
+			compatible = "snps,dwc2";
+			reg = <0x01500000 0x40000>;
+			interrupts = <GIC_SPI 41 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_USB_WCLK>, <&topcrm ZX297520V3_USB_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "peripheral";
+			resets = <&topcrm ZX297520V3_USB_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_USB_PHY>;
+			phy-names = "usb2-phy";
+		};
 	};
 };

-- 
2.56.1

