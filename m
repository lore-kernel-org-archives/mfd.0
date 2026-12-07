Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679673;
	b=4NXfIytYesInLC0oLdY9iilBIPzx+F1VPITsi9BIgwq0FnLAVxWddidHzW6Zt9qDF1xn
	 kTN4AtucRd3pdL4YPt84oIb2+YnW+krFXZnBLOAEs/ja8CfixyolY51BAKY8kc0AYIKT7
	 SksYOxE+8N/BTgO+mYELU1k0XyY6bhWBZJTWcixYHeMBuYdrogXuW5MaO0SNFavx0on8Z
	 +7MYXSrycbYndeOrJj6SFCJE4QQhFp+NiMsGW75BXU0u+7F9+qbzXRYY6mjqi9lj51cmI
	 g2Z2vSzxvDvEUHR6ohn2LRUY8F1suS9sPtIYF2MeAFBEJdcEuzv0V6sGsuax2HjWDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
	b=2Nvhdp9++qvqNRb/W6DC3b79yPMKvViZCYlvEPRdVEBUMPy9Pcu2mKaimGPsslvEy+hY
	 CYR+qPVuo77hT5wytjcR6rjAxqh8Bmag1fy/wfSoTzFjv3SEk6hPO+8QSh0+JkR+owJPV
	 2cC7k91xDlt6r+J+nD32TyJ6RA8GYEJyv+CqAGrzPShuo5pH4LiJY3YpZ0aepw1UAKHPx
	 lx+p+Nf/tyD6+RynXlC2RWej7vMgcvouLg2vrGUosK16I23N0eg64uN/zgP0nUAvjOuQg
	 18/mRGQ72S3CvW+D45H4DRo8X7TT7rbiJTmzZp/X6mYL5hbXRXILKCCMMrR3bUGMN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgduVl8H;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E1A606A32F
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 21:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E1A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgduVl8H
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a3c08d6928so5625271c88.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 13:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679672; x=1797284472; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=HgduVl8Hmo1TkmISVTwJ74CqzhkLjhvsXtWWG7nxdVE5LNQGriQrnCKq9fYs0wX6JI
         x7N2tMsNu4tWfwTDbm+FM6YEOr6aGFDAyG/G/lf4plMQmhmwuZGY4/0Qcin7gXNYZEGr
         GHGCPB69RoZKdhKu4FPppY8hIxiauwAEhh0iFp3sXadIHoL5A6PKvb9xHLhABx5S7Ce+
         SQ6KnzUmPtOMse0/CfSD3toeqc8KS967Hbuk+USdPFVfnrqPsEBYTyPCBDDE+Qf/vYUW
         y0sxYj/0gz6hh5x0wUECLFeyezS2NuDSfnjChISZGV2HUoieCykyAEBipaswLT2HgCB1
         CtwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679672; x=1797284472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Rg7qlg2dZ85UzefSoAHS3I6rvcKaygkk1hiBP8qjZg=;
        b=Txpi13av1zgL6TysAMHeya7Bsea3uQgiDNXyx/7f436e9LNA6mO6NekmIDVdp6vHUm
         CevX8m3/BeBrmQ9009MDBrRCxfXCCMfxXw0WVu7uMAPFPfYTsM8Uy/4jK4er6XRZWMk0
         O61Wrop7oNJWc1MWKYC8j6ews+l+lX5SfZ5oedvmQslqXO36LUC/ugvgnCjCM6FMDvE0
         8vIwDkoj4XyihVwM5vr42nY8wGPb1G/noG1MXLY724I4Gi8PDY79AvOhNma5ybCnEBiK
         aHfHtYsKRz3sdy4zb1fhV5h4DwCN1DMKR1thJZvRlP0ia8gDavC7Dt0nE63kH0rVVVEM
         KQKg==
X-Forwarded-Encrypted: i=1; AL+hErEkExUxIytT4AO96O2KKG01CJuCWqoCur94D8LW61lVQtcmR2EQIkJRcrE3kk25KXxUnGY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8GOlm6Mg8i0C0K48RhNnAAyYDpwgzHlmaMIBhXd558O5oCzE7d
	ZvEIi8BJtBbQr0FlcDj9Rc4VDDFF/tIp4XFbME8GIR9lRXurnN548owc
X-Gm-Gg: AZFdTZdy9wSCZHABQSD4K3+p7zZaEElvm6wfdEpevcn/X7AEpzavAAODjErm4HE33DM
	zJ7IzTErFmyByNoSUU/j0TMSohlWtwoOjyq7AbIxqUk/WJ4b6O5y2OLNV5EwZqZlUlxqzwYVvtn
	EjtHKcJkWwgxOoRKATC6VrKopHn5BP2iu/DyzG4rSt/o8UJ/Trb/MwU2+wWFitP3QI4rnRYdPVA
	lslXSX4ErMUlDu/akWTB3p3q/YPEAX/nJVgHXYDM2JAGNTRvebHuiaOvXH8XM2p6AVkj5Ax+iV2
	pG6mHMykV0pwNbhhXGJMSUrIVqRRZ2wHMR1YbO4bD9YDzh+8YSgvFpSPr9FJg+MzzZZoZg6oj+8
	39wZGRkl7UpvYTF1AVQAkIVUippATK0OCHIpweLjHHo0LzQY2g+dFeB3jEyR/PlNwWbQM9BIGHF
	FKvbi01r5dFcaiRfqlaL86rCkAQOvzLbI2MmmfDkItrkyej6g+Y/03FcMwZpHW0TwFFcyC9nX0g
	5NdjWQFc2gi+SNebmeP9xpkRJEK+8p2SrHzfh3YPBdyvJgzWQopWhr+RvmtZSCwgIXAnf9ycck4
	AKMgLUuXMmUdGmMQciLdA9VtQ2A1Vqvgol4py1HwdejKB+DnXVp3F5MQ6Q8/qg==
X-Received: by 2002:a05:701b:2704:b0:151:2e62:fe6d with SMTP id a92af1059eb24-1b5d7125d62mr11916618c88.22.1796679671509;
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
Received: from shaunak ([103.174.30.139])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm34651803c88.3.2026.12.07.13.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:41:11 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: nicolas.ferre@microchip.com,
	alexandre.belloni@bootlin.com,
	claudiu.beznea@tuxon.dev,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Tue,  8 Dec 2026 03:09:50 +0530
Message-ID: <20261207213950.415419-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Convert the Atmel SMC binding to DT schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
Changes in v2:
- Drop the ecc-engine child from the example, its compatible is not yet
  documented in DT Schema

 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 99 +++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     | 22 -----
 2 files changed, 99 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..d9c6e9a75bd1
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/atmel,at91sam9260-smc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Microchip AT91 Static Memory Controller (SMC)
+
+maintainers:
+  - Nicolas Ferre <nicolas.ferre@microchip.com>
+
+description:
+  The SMC registers are used to configure Atmel EBI (External Bus Interface)
+  to interface with standard memory devices (NAND, NOR, SRAM or specialized
+  devices like FPGAs).
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - microchip,sam9x60-smc
+              - microchip,sam9x7-smc
+          - const: atmel,at91sam9260-smc
+          - const: syscon
+      - items:
+          - enum:
+              - atmel,sama5d2-smc
+              - atmel,sama5d3-smc
+          - const: syscon
+          - const: simple-mfd
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+  ranges: true
+
+patternProperties:
+  "^ecc-engine@[0-9a-f]+$":
+    type: object
+    description: PMECC engine (still a .txt binding, mtd/atmel-nand.txt)
+    additionalProperties: true
+
+required:
+  - compatible
+  - reg
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: atmel,at91sam9260-smc
+    then:
+      properties:
+        interrupts: false
+        clocks: false
+        "#address-cells": false
+        "#size-cells": false
+        ranges: false
+      patternProperties:
+        "^ecc-engine@[0-9a-f]+$": false
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/clock/at91.h>
+
+    smc@ffffc000 {
+        compatible = "atmel,sama5d3-smc", "syscon", "simple-mfd";
+        reg = <0xffffc000 0x1000>;
+        interrupts = <5 IRQ_TYPE_LEVEL_HIGH 6>;
+        clocks = <&pmc PMC_TYPE_PERIPHERAL 5>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+        ranges;
+    };
+  - |
+    smc@ffffec00 {
+        compatible = "atmel,at91sam9260-smc", "syscon";
+        reg = <0xffffec00 0x200>;
+    };
diff --git a/Documentation/devicetree/bindings/mfd/atmel-smc.txt b/Documentation/devicetree/bindings/mfd/atmel-smc.txt
deleted file mode 100644
index fd62add38a79..000000000000
--- a/Documentation/devicetree/bindings/mfd/atmel-smc.txt
+++ /dev/null
@@ -1,22 +0,0 @@
-* Device tree bindings for Atmel SMC (Static Memory Controller)
-
-The SMC registers are used to configure Atmel EBI (External Bus Interface)
-to interface with standard memory devices (NAND, NOR, SRAM or specialized
-devices like FPGAs).
-
-Required properties:
-- compatible:		Should be one of the following
-			"atmel,at91sam9260-smc", "syscon"
-			"atmel,sama5d3-smc", "syscon"
-			"atmel,sama5d2-smc", "syscon"
-			"microchip,sam9x60-smc", "syscon"
-			"microchip,sam9x7-smc", "atmel,at91sam9260-smc", "syscon"
-- reg:			Contains offset/length value of the SMC memory
-			region.
-
-Example:
-
-smc: smc@ffffc000 {
-	compatible = "atmel,sama5d3-smc", "syscon";
-	reg = <0xffffc000 0x1000>;
-};
-- 
2.53.0

