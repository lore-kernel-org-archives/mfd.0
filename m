Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889889;
	b=aFxwDyMqL7KoXMzEB2/Ai4Xrv9iSxj3ZKW22XsJ4HCb9Mrmo7/sTHNqHKf/bLe8PoPge
	 OiDFeo2onLX5W1DASQVor+2CMfzABTVy09YuI/aNdjhYqywdX53mBgo6bcw2nfA1qPdnH
	 PMJMLlkHeQc5XS+CCBNTc6rCr4HDprkIIR5Ukspz/sS0eXGSsQ/tkw9vei1jsHHxOiJ74
	 Z9CPXCEwHw8VNURG3E4CaXaDopEJQqLdjGaC8flg2ITplnXw4I/LTqo6vy1Nlt4LsPEGb
	 eCf7wys9SEBJ460muDELiG3hvUynkXWJnBpsO69nBrUjf6tJEFUBQ9Qx0lxAH5Ab0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
	b=YGH/YzYPUdnwU9fnSXUGol5F7B3byBqTat1dixP0y35URst1+w7VfldlRZw6sPoTOfc/
	 Stw6/5PICKlyWzbd4RiPpVzXJGlMdX2EAuuJNXxQGP9Mo9Coa08O3Gn92pBqSzcl9tYrI
	 n1Yd6iYLK0kVGo1EcDp7NEL5sofzksj6brQ5zKXC0TfHfYmiwuFOmikpjwrx5gImbMSCm
	 e9PxIL2gZjNRtULMlcuHWnrtcql54XOafzeFhctiEQ9G4V8lD190vS5xjuVrLfX1Z126i
	 2DAWLBFqrTdihbXv3QEdTtRi1OSz84dcqqDrSqPf6QMQg/rUaFA6JUgeCf20jhcN4uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPcAuKYe;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7EF606A330
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 21:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7EF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPcAuKYe
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso298378c88.0
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889888; x=1798494688; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=YPcAuKYeqk9i43lB0k0a7kNrKc9JvAZvW83u5Ggf4P942RTnctN73d47U+jI3D4uEv
         rcV3htwA88PBfbYT9zHGsrFFqVrGYA+5LNp9GQUNJwn7ClPqGZIzTsjjA0Z2Iebyg+nr
         omLm10f10W5RybF6l3Pkn/k3FMEHtoRHrVN9OAItOqHmc2TO/IeSQjLgZnLGcnNUe2/G
         QFMsS7CnvY4RXOXBbWCrg6Ye1wTylT16J6Q9sMgz1SRdifzWcA2Vi8hsSXzdSS1BSV7l
         dZAGKEVo6ZRu4enpDEsUJTC7l4KmOfv2QZ1jXi2ZBBH6X+CjT0M2G4KdB9Gr9j2Cm8Q9
         DFZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889888; x=1798494688;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnwP+F08v9t4HnXKLEhbDxKUbOHOb47Ql0hlrXfnMk0=;
        b=qLoHA6XP53IC9n+26sWPRbXOP6BaddMRhC+gX62fN/muJ5pPDV2m9/476Oa+fOE8VC
         7HQII4T/GsMb4OGJide6cX3kH729vZPuoPTJoAYRmy/TI9xOdLB9FlhNYGdih9Sflskh
         Mk7zpkvE28Yq8tq5QiZCoXiVAg4Kt8xfcJ2Q5qI5RemCD6SvgM3JXE1Rg7QQ2zEdEXuS
         ZEbjM/cuIAOa5S6h7KXBEQEFe1bX8WuoZxsGtk2mrHnrdxAlQmZVRRhHqjEMpagw45ZF
         J+cwLNAGiPHgkbs4Z66p29BhSGow80pHIKkd4LPCWDcQpgbZGoJNJBIc+FLFP8Zg1QWJ
         j4jg==
X-Forwarded-Encrypted: i=1; AL+hErFxafvdmQHQ9vYmidbeJ1E8EvWCqrJTSj75Iny2Nkd0kQppBjpztq5vOCvZtvj9meEtjuk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGxSnmec0rg4GHE2/laeRbHFAQX2cob9Yuum4bw4wHjfNKIzMI+
	zt/XgiRxJFUc5gmsook6+wtuAVyU5NHEC8mk7X/364PY1Wq/9EH6AyOw
X-Gm-Gg: AZFdTZe31kVL8j5VUNR+M0qG5nKLuBJXLQsokA/iwjz5yz+PXDhQQ1ugZws2XZLNPuE
	svLlURvnt7mu2B2JB0rde/ZZ+Q/3SSAWC6cQZHBfye75Gt5Hhow+haTrwAr9yzuMMUNvM1/LGev
	i6mvLEfxHQXCBWybF8N5/NXmasZt3qPK5rY4iRDXwRf2/JGCk+QnMZDqFKV7qtewGXqFdtCokXl
	ZW1e4jLpO/E5NZCtRro6g/Suo/v2BEvUpPiWL0DT/TzSRpkUoYubvuK6X4f65dRscxyR8S4Ua+Q
	fPJF5Aqk/duQ37fsLF7o/CquJPpU7MeIW3qpWepMaftSacEYz7CY6eSquF045rARm7kurW23QOr
	PQwWtQ63NTaIbW3B+BM1IzobU5ummIH2lp+btBfHu/q6mid112R90P14J+zhZ+qnD9Ebd8qYLlH
	Gv9x8zLqvvrdSMFPuu1BKkcCEjkitAK6r9oZaPgxylzl9dcICGSxNHqzrzQGR7DaZ1ig5SWKUpr
	GOa+FDLzqmZYdW/bvpy2scaUQpiUUtjl8RzjzJGYpCYG80AL+OnECeMGUXxvydf5gfUn71BkK1Q
	Ds/7BKEYmnWgzchm0gzeh9JOT7JMgheFjY6S/rKIX4V2SFrAAfctGEnw+Ok=
X-Received: by 2002:a05:701b:4190:20b0:1b5:d483:8351 with SMTP id a92af1059eb24-1c14ef993cemr8949841c88.14.1797889888032;
        Mon, 21 Dec 2026 13:51:28 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:27 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:01 +0300
Subject: [PATCH v2 1/6] dt-bindings: soc: zte: Document zx297520v3 socsys
 controller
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
Message-Id: <20261222-zx29usb-v2-1-24b72874c3e5@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8052;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=x4rY7JnopAxJSQSe3ATd8N7/CBBEx38mZGczJ03vQjI=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8c2bnFsPV/96LNWEhbjsSuGHyNneGQWOhg5
 HyVxBlCQ5uJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiI7nA/9E/49BHinosFyYNf5m0kQNncb1shEFTq
 iInciwss5BwAGyyGUK7kaiOeUu6tgX8mQcH+69UNPeQ4MmlKVWKo4bYuwg/spGRS+ZWVSrTlrlK
 H22FIQATEcvFGRlelfd3CmJXV9oIX6iE4MWD5VzhJ/8DZvfYWDz5Ke2h6oCBV9DFxWhBxZeP8L1
 8chqmOsmb69pcU0t2OignP8ETsrmQmYJbLXR2os+Gmj4WuorIq8zoqquoXlmdl3FTeFmmPmPMw3
 qnp4q7ArPOF9ieU7jQiUIgAY2hYjAC2Fnv7dcw5ClkNMttFoJjn3cbJ3f+aXgg03QZTnsmKdJmh
 ZNTukYsadHjsaL8mo3LzMZGlIPMs21QaE3HiJ/XMS+R2n1GQOdDmdL7DHbcSrteuV1geijRIvdp
 3UzRdN0wDNnAMXtgFEk50UlxPZgqkacUQuJO/9auIRr9u0t3c8GMVhSPH/ABNZxDcWvWTTXmsoa
 W97zZIqbkze5qxvy+YimgPn8gKgBx2/XiMcQlUDaFTDQc3OVrN88WcbLFpE4KI+Xgl2HzbENwDC
 l1ZhPi2ZNzMNXM2P4DfIMS1gCYYFJPi+WeEmhrRL59Htdots+r6gH//CyTOTZE3HEKIG3YWp+wH
 WvWxE0U+IrQeBIDB5C/dujF/p/fwvKIXe8wAknswJieND76dgTvU=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The best way to sum up this controller is probably "misc". ZTE probably
put everything they didn't bother to put in its own mmio area here.
Documentation in ZTE's sources is very sparse and even the blobs only
touch a handful of registers.

The controller contains power controls, resets, DMA multiplexing,
auxiliary USB phy controls, i2s controls, the proprietary DSP boot
address and many others.

For power controls I could confirm that the USB/HSIC and a GSM-related
controls work. There are 5 bits mentioned in ZTE's kernel though and
there is a second register that is used in a very similar fashion by the
LTE blob.

For the Ethernet PHY reset register there are 5 settable bits,
but only one of them produces an understood effect. I am using
reset-cells=1 because it is likely some of the other bits have an actual
meaning.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
Changes v1->v2:
- Add include/dt-bindings/power/zte,zx297520v3-socsys.h to MAINTAINERS
(Sashiko)

ZTE uses the name "SOC_SYS" in their downstream kernel. I am not
particularly thrilled by that name, but couldn't come up with a better
one yet. I am open to suggestions

I do not want to commit to exposing the GSM related bits as power
domains just yet, so no handle for them is defined in this binding. They
are inside the RST/ISO/PWR registers just like their USB counterpart,
but the PWR bit does nothing and the client driver will have to assert
and deassert the reset to wake up the hardware. This is easier to do
with a reset controller than a power domain. The ISO bit kinda works
though, so I can't just pretend they are standalone resets.

The hardware behind the GSM bits has a self-arming watchdog. After
2.5ms it puts itself into a broken state and can only be recovered by
asserting and deasserting the reset in socsys. Like almost everything on
this board it is enabled on boot, so the client driver needs to assert
and deassert the reset before touching it.

How much documentation is appropriate in the binding .yaml? I want to
document the identified registers *somewhere*, and since the yaml lives
in Documentation/ I put it there. I do understand though if the Linux
kernel doesn't want to be a backup SoC datasheet.
---
 .../bindings/soc/zte/zte,zx297520v3-socsys.yaml    | 100 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 include/dt-bindings/power/zte,zx297520v3-socsys.h  |  11 +++
 include/dt-bindings/reset/zte,zx297520v3-reset.h   |   2 +
 4 files changed, 115 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
new file mode 100644
index 000000000000..094409c72333
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
@@ -0,0 +1,100 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/zte/zte,zx297520v3-socsys.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ZTE zx297520v3 SoC miscellaneous system controller
+
+maintainers:
+  - Stefan Dösinger <stefandoesinger@gmail.com>
+
+description: |
+  This controller contains registers controlling numerous components of the
+  zx297520v3 board. It is poorly documented by sources available from ZTE.
+  Information about it has mostly been deduced by experimental testing.
+
+  The device contains power controls for USB and at least parts of the GSM/LTE
+  stack, a reset control for the Ethernet PHY, DMA multiplexing, I2S controls
+  and additional (beyond power) USB PHY and controller flags. To round it out it
+  also contains a flag to bring up the SoC's Cortex A53 CPU in arm64 instead of
+  arm32 mode.
+
+  The "include/dt-bindings/reset/zte,zx297520v3-reset.h" header contains reset
+  defines for this device. "dt-bindings/power/zte,zx297520v3-socsys.h" contains
+  the power domain defines.
+
+  The following registers are mentioned in ZTE's kernel and U-Boot code dumps:
+  0x0:
+    Bit 23: Boot ROM and sram2 remap
+  0x20:
+    Bit 13: A USB control "USB PHY COMMONONN", but without noticeable effect
+  0x40:
+    A mailbox system to read DDR mode registers
+  0x60:
+    I2S configuration
+  0x10c, 0x110, 0x114:
+    Power domain controls: RST (Reset), ISO (Bus isolation) and POWERON. ZTE
+    names devices "RAM", "DSP", "EDCP", "USB" and "HSIC".
+  0x120:
+    DMA channel multiplexing
+  0x150:
+    Ethernet PHY reset
+
+  The following registers are used in ZTE's power management and LTE blobs:
+  0x14:
+    Likely the ZSP rproc entrypoint
+  0x180, 0x184, 0x188:
+    Likely more power domain controls for LTE hardware
+
+  The following have been deduced by testing:
+  0x20:
+    USB PHY and DWC2 controller controls:
+      Bit 0: Force PHY into USB 1 mode
+      Bit 1: Unknown
+      Bit 2: DWC2 controller endianness
+      Bit 3: DWC2 DMA endianness
+      Bits 7:4: PHY clock adjustments
+      Bits 9:8: PHY electrical configuration. Setting them both to 1 allows
+                operating in host mode.
+  0x24:
+    More USB controls of unknown nature
+  0x2c:
+    HSIC controls mirroring the USB controls in 0x20
+  0xbc:
+    A53 mode controls. Setting bit 0 enables arm64 mode, others have no observable effect
+
+properties:
+  compatible:
+    items:
+      - const: zte,zx297520v3-socsys
+      - const: syscon
+
+  reg:
+    maxItems: 1
+
+  "#power-domain-cells":
+    const: 1
+
+  "#reset-cells":
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - "#power-domain-cells"
+  - "#reset-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/power/zte,zx297520v3-socsys.h>
+    #include <dt-bindings/reset/zte,zx297520v3-reset.h>
+
+    syscon@140000 {
+        compatible = "zte,zx297520v3-socsys", "syscon";
+        reg = <0x00140000 0x400>;
+        #power-domain-cells = <1>;
+        #reset-cells = <1>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..59fa7f469530 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4062,12 +4062,14 @@ F:	Documentation/devicetree/bindings/arm/zte.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-lspcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-matrixcrm.yaml
 F:	Documentation/devicetree/bindings/clock/zte,zx297520v3-topcrm.yaml
+F:	Documentation/devicetree/bindings/soc/zte/zte,zx297520v3-socsys.yaml
 F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
+F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
 F:	include/dt-bindings/reset/zte,zx297520v3-reset.h
 
 ARM/ZYNQ ARCHITECTURE
diff --git a/include/dt-bindings/power/zte,zx297520v3-socsys.h b/include/dt-bindings/power/zte,zx297520v3-socsys.h
new file mode 100644
index 000000000000..fb54e5deea2a
--- /dev/null
+++ b/include/dt-bindings/power/zte,zx297520v3-socsys.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (C) Stefan Dösinger
+ */
+
+#ifndef __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+#define __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H
+
+#define ZX297520V3_PD_USB	0
+
+#endif /* __DT_BINDINGS_POWER_ZTE_ZX297520V3_SOCSYS_H */
diff --git a/include/dt-bindings/reset/zte,zx297520v3-reset.h b/include/dt-bindings/reset/zte,zx297520v3-reset.h
index b21d5901a7b9..7146e479695a 100644
--- a/include/dt-bindings/reset/zte,zx297520v3-reset.h
+++ b/include/dt-bindings/reset/zte,zx297520v3-reset.h
@@ -59,4 +59,6 @@
 #define ZX297520V3_TIMER_L11_RESET		16
 #define ZX297520V3_TDM_RESET			17
 
+#define ZX297520V3_ETH_PHY_RESET		0
+
 #endif /* __DT_BINDINGS_RESET_ZX297520V3_H */

-- 
2.56.1

