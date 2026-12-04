Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419927;
	b=l5HQgRx20j2G4qMmE8BLXYZ4wdawVqMQbwu6ZaRa+p5zO85fOG+q4zTRpEy+f/ayFwx4
	 2C3ceBPf8nk0ni/qbiKrBpA1oBDIXgA4+9TlbaxuvXCsmL7vlwJtjeYNwvD3DIFF/43J6
	 SN/rRs4yMafja+DXlNsQRxxI6zMuQCaAx8zNNML3dBAWcmEaeNowzI1I+NAEGzfB5g48P
	 3/4+ZwFc+Hpqr8U0M68SMomQyfZg4+9SFDcA67nej7qgjM4kYFV5Ss7Bd9qyPGFPAw0fQ
	 c70lBoTs0baUse2NRWv3pr12ujRSdojj/r7LEW1LtujgXV16gaC/+irNH4AK2T2o9/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
	b=c3qDaIlt219HKMmcF33X5or8AXxQ/F/dQ+K4fY+k4+aiutV9RoFkG8ZpxrytvaDiX0mO
	 SFviXH4/IN3BchULabcZLcU4UqSCCXiwG0pkXLnB/cn2u82ccFt+mm0fyKfcskccCGNeG
	 tjkKfuUxohWhNlXgmMzCfD+u1gLIdD9wW6b5bf2gbFN5As5rq1wQnWa9TB0wNJ5lueZSS
	 vhu5ErLLfaSjB0GqCdAk516t6LmprEVeeZa3OyTsBDQ37nRLgMKfj3hgJ+IyiIM0T35J6
	 oHNR+OIh1eEdsnEUBo7Rwp+2pk6ZVistHuT7JJ4JhpZgDqmX+bzfLvxFeUKM3kAvtOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOI4pfSk;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB1FC606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB1FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOI4pfSk
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so671435b3a.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 13:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419926; x=1797024726; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=cOI4pfSkoEFRHd8LFbV1kicVo/B+3NlzbupKDzPnv+jpPs0fcsZvGCPB+nERlrHepL
         NfNYaz9ZWM9KKYiBwL+0NE/lVSDHxin7J18mqS7E/I9r/cndJzfOMnA/WXNVS/U2atb1
         jGcXAtBC3sUGUt54JGgJOHY4bt1KI2ENcZxr849xw/slpNSSHoOIiVlXgmiEqm/nQrFh
         T6VdkyVOCPtNPef4nGuNZ01zkJuJe5wrjb9aVb+fN4I8fcwzRi4SNDjlFN+j6Fo+ubHc
         o4u+NiNqcQN9aGMldEVKnuWi9S/ffNBHDi8bTiQw3s2N08zg5bj6AUa1905cXx/dyma5
         jzSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419926; x=1797024726;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KkvIhEGNlpj6jm3YH92Lx+l4M514UnxC08I/d29yXw=;
        b=iIaE+cFEDKxH539Cv26lV6FDJYkaTiJ9RqCwkXegnxPFtZbgF1KevsdaVaWvQ+xE7U
         Sjb8BNyLMecWrnabxah/psRxE4iaOkepccV0RkMNXKMgZKT7D1GA/wXNrwfPmfo/Ov6H
         So5Xgm1SJT+zHpJtGmrWlXXltxN/t0gX+zmzGDXUK79TiboR7WhgQ755ipBiwDKWfajx
         iiO39vVBa86j2wvj4QWFssirrmuYopyp7do+pfWvi+HhgSVyqsz4L71ebk6NzX7+X2Ty
         AvnFnaANm8/UXb9mGJyuba76IyHGTeho0ZNvoecECuo8iFCvUehzI9OF3acCEMWnycrn
         Dlyg==
X-Forwarded-Encrypted: i=1; AL+hErGYAR/Ydk1or7HsbCJ7ByJqmK6sQ8G2XMXUjytpA1ThPo5QVawZvjm+L63J34HoV+6x77c=@lists.linux.dev
X-Gm-Message-State: AB4q+uEglA7iZqO7A/rPgwCAYD9GBxmifhX4hO0YFs1P/vJ2zkZUZGei
	pErOyWtEqmNDDGIGJFE4Pq1gE1+YN9//sgDU0LJuB1aC/Rt5jyIQgTFWxhkgV0rP
X-Gm-Gg: AZFdTZcyrMu98E5g1LxXC+wZ4GtZx74bSDFUhYLw4+FfA7quthWQo323KjC4JI/VAOz
	nDlONE9F7xzEniRoOCZvrhmdOkCSIJleJqiAfxgyXJf4VwmVr79BTRo4YDMruW6x8r7kWNn02aG
	xg3WLILGiWT+NNje6Jb9blnY4nYJQ+FL2NOQdynVvyHL9NIePhaQS9TVdhC3M+655nDdtp4LMpA
	l9OB1ASjSv929omgZftAXsRXFQeEb8KTBieDnFsVehEfCUNG6J8WGo5FzSqERB3cidCbbb5x7ew
	B2ZaixNXssCv3deQfDXeOn2B65/gX8aYn8YUHypZFh29nip+Jd4zltBjhew+hKdqA7vxBtAZx0b
	YdGJFKOZQ320yg4awSZey9gs/fO0QFxo1uS4542rffevgFfhHdrjv5HcrndUOrnT+S17bpGQki7
	B82/U6NWIpZjlo33d4Prc6QVftkJ1qvThVehQ6UZiwqcloqAYyQVb2YAQUgNW+5PYDjiYdPS9IM
	+CvAuynVhUmfiyvBcGCg6g8BOuN2IxRkCmnZDdoRcI8f8251IbDO+7N9CBSXMAYYSZqRGADYuir
	XZy2KFgkaTANIEUBXJeiJXBBC43rZjMXlTbSNt7oDPa224gLSotjNtdUE0YzgBjO1epPRf3XFR7
	59bu50g==
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b5e06241afmr2842005a91.10.1796419925773;
        Fri, 04 Dec 2026 13:32:05 -0800 (PST)
Received: from shaunak ([103.48.102.122])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc54888sm5588927a91.11.2026.12.04.13.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 13:32:04 -0800 (PST)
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
Subject: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT schema
Date: Sat,  5 Dec 2026 03:01:15 +0530
Message-ID: <20261204213115.366227-1-shaunakkdatar@gmail.com>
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

Convert the Atmel SMC binding to DT Schema format.

Changes during conversion:
- Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
- Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
  ranges and the ecc-engine child node, as used on sama5 SoCs

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
 .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
 2 files changed, 105 insertions(+), 22 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

diff --git a/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
new file mode 100644
index 000000000000..1c439b7081e0
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
@@ -0,0 +1,105 @@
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
+
+        ecc-engine@ffffc070 {
+            compatible = "atmel,at91sam9g45-pmecc";
+            reg = <0xffffc070 0x490>,
+                  <0xffffc500 0x100>;
+        };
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

