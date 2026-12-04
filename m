Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364389;
	b=1HGqtTIYFoGEarS/3b7AbziJVOjoSb/FP3SjtrrQnF0AKq4nRX8vATSnbm1uR8Xovp4w
	 VeK0PdjNLr5FTU95zPkQdvxYkom1hgRhwHIv8ppsP28dSDJrjfvv2l9PXg2KDUIbOW4jZ
	 m5t2XVc6IiRLWL4bJJw8z/Zn1PYSE5y0ku8C8paOCnoGSN3E06aWMr3VFuABdQ7hmgxhB
	 wc4FCQtKavnJjUdH9WNT6hwPD1MNVZpqkYMVeW1kSxLgX9M0t4lghAQWM2VuxrSM1Fbz2
	 Q/rSWHR1arbWIfoIyZve18n4giyYZhu7KUtA99IAqij5SVIYOOrehkVA6nq3N8HnHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
	b=1IVChsSAB2DtEBm/+++VNzZX+ZVJrh8y91/GJyi3ucmO/ZHxbaoxq9oUPn95qDLK58gA
	 7neKnm4qg+Q/x/4wJsrfc/MaX26wPLrJ51dVOifbVV3tq99XYJI1E6anWiwRcvv7cYfJC
	 BY5thmFwhJvS8HwQUkWRmc3SMtMZXlbvFmDN4mEHs35y2AgxfQfQ+XIPZP5b9dLYPZRwd
	 wf4op0BNlJsLUL0K6ENCPF1uVyZ4JquwWekoB/r2voPAhb+JBWJGUiPpnyVr41ad3uRHN
	 qB9auVWw/b49sHUahkPRi45ezJuqV7qrD992pwJUgs3kh8g8kHoJVUQDkdYXu45pAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaD3NlU0;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51514606A338
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51514606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaD3NlU0
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so4354221fa.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364387; x=1796969187; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=IaD3NlU01Hs8lQ2/CYIkjwmIXcnGnDxpObEtUiwwY+45BXU1kZjwFxn16Cop6+O6p/
         QH+7IiqzVHIFibv1E6FHBCci9TTtqqHXREjEaiUnCS6lgca4A/9cx5FTQIdC16Ex2gzZ
         XKIhUF35T5RKoCtZrGfI1dS4n/CKS7eqvzZf/stsW3x+isnIBezKHSuqtwwcNs02M7te
         cP56CLgbbwSEoiNMgCMIIorSKYDHrvpciIaIc9DhGA5jVJdtnR/rfYOFsH1jO/KTVD/9
         DkApE+gcrhR98VNb2mDzblR2IqC3tt7kRPZ136sjvrw7Dlc9lSwP2EvrrJG/KIYyYvr5
         90RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364387; x=1796969187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o49Az/X7nnRMbCTvuIgrTpIjxf+w39CY1NNO3CjBfDA=;
        b=1mAAhhvPZwSeAAjvW3ztsRVpk4CN//UgCfFSSbeHzehPg4TOc0S2AlVUD/CILC7WJt
         PGkYWoxsxCebdp1HJF8REer3XhjrL6MS0C7Jd+CN63uXHsDsm0/F2kFNW5j2+xPvb3tM
         5Kpz85XV5wdN+Av1ieEv2yGCwf7q3yc8tMdOwAe/KZTbXg6BK/3io2ivB0E9Z5HPcTUe
         1HnoTB+ujWLpXNhFm+zT9Mt8wszFxy3wnH/S/3ClstrwgG0oZhTCx47qG5NN1uFleV4t
         crxZqVd+p7g9fl6w/oDlchBTLIm+mYzp+aYl7y0WgUa+dbqJLho+J4ew4lj6afZrV2zV
         CwbA==
X-Forwarded-Encrypted: i=1; AL+hErFesAriT4cpA43owCwmVPZZGz9ZVQRpNfGa1fvm74FIGsypTMsjSTsF8G/CQeue3ajS7x4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/XHW/Ddb/rXTDa+O3JOr2ycHkXgtHQXLrMFjs2K0pEp6Alu278
	uZZETjsz+8lfRTcanuNFVM4XsCnLiF/lHDlNh03DB70xNGE+QpYEhhoe
X-Gm-Gg: AZFdTZcjSr2Gx0o20CIvOKOMJlZ1bC8N3NKHXRW0YxiIwuYuddIh03uQdzktZSk1Iid
	JsqXO9o1hiKo4c6xtwBriVDcFnH5sJXSfNpLFSRKbzXz/O4LJ+YF1SYjXuQ3xwYIg6/AKjUlR8G
	WzfHG2zkKm2vDY6L4+rd0Uf4Hrt7YN7Pq68Xdyj74M4iBE1OuGjF/EFdlkAC8NPXE4qQxZLxw3p
	zTUZlP/gaOuOi0enHDJTgZk+yuz8zspJOpzQI//RZvBb6/N8GNoOUMIPrhPiwXzqWlQXJ+2rfUH
	A1FtFL2RetVkhAV/sziCZx3c1eiifhD4uPH7f9DrcvUmjAkMc+U4T6/kB7lPgSRrBm2Om7XIumw
	cYRdDVNdhQm0J8Jkq4cy1+i84KrDu6jtKfxSTrOXxGVEwlRWr75AWxIRNRCf71N8pSF+O7z7BoV
	C+KOzqcOn1UxbrHzYKEpKr64kdslSQ5nzcK9FX/szEq5hROoydDoqyIC3GsylWTLzqzYlqtbFps
	9BcUZ2CpQZ8/5mfspGJmPvyCFnQtlcn8p4MVauDOCEz9aTBKDmPfoESap7D3TcVZASotfTxxzez
	zle3kgqtLDkEGarqQ2lIDI9ceDmVxw9SxlvCPDOV/oWbslirakfQ4vE2yWguGLLPlUJCL2/bjlQ
	QNvlyoMzBwQ==
X-Received: by 2002:a05:6512:b0b:b0:5c0:d7c:7a1 with SMTP id 2adb3069b0e04-5c386168e53mr234768e87.25.1796364387464;
        Thu, 03 Dec 2026 22:06:27 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v8 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Fri,  4 Dec 2026 08:06:02 +0200
Message-ID: <20261204060605.20688-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

Document Skyworks AAT2870 LED Backlight Driver and Multiple LDO Lighting
Management Unit.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org> # for backlight
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++++++
 1 file changed, 124 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

diff --git a/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
new file mode 100644
index 0000000000000..3f3f3058af52d
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml
@@ -0,0 +1,124 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/skyworks,aat2870.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: AAT2870 LED Backlight Driver and Multiple LDO Lighting Management Unit
+
+maintainers:
+  - Svyatoslav Ryhel <clamor95@gmail.com>
+
+properties:
+  compatible:
+    const: skyworks,aat2870
+
+  reg:
+    maxItems: 1
+
+  enable-gpios:
+    description: GPIO connected to EN pin.
+    maxItems: 1
+
+  vin-supply:
+    description: Regulator providing power to the "IN" pin.
+
+  backlight:
+    $ref: /schemas/leds/backlight/common.yaml#
+    unevaluatedProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-backlight
+
+      led-max-microamp:
+        minimum: 450
+        maximum: 27900
+        default: 27900
+
+      skyworks,channels:
+        description: layout of active channels, where each bit represents
+          one of 8 channels.
+        $ref: /schemas/types.yaml#/definitions/uint8
+        default: 0xff
+
+    required:
+      - compatible
+
+  regulators:
+    type: object
+    additionalProperties: false
+
+    properties:
+      compatible:
+        const: skyworks,aat2870-regulator
+
+      in-ldo-supply:
+        description: Phandle to parent supply of regulators populated under
+          regulators node. They all share same parent.
+
+    patternProperties:
+      "^ldo-(a|b|c|d)$":
+        $ref: /schemas/regulator/regulator.yaml#
+        unevaluatedProperties: false
+
+    required:
+      - compatible
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        led-controller@60 {
+            compatible = "skyworks,aat2870";
+            reg = <0x60>;
+
+            enable-gpios = <&gpio 139 GPIO_ACTIVE_HIGH>;
+            vin-supply = <&vdd_3v3_vbat>;
+
+            backlight {
+                compatible = "skyworks,aat2870-backlight";
+
+                skyworks,channels = /bits/ 8 <0xff>;
+                led-max-microamp = <27900>;
+            };
+
+            regulators {
+                compatible = "skyworks,aat2870-regulator";
+
+                in-ldo-supply = <&vdd_3v3_vbat>;
+
+                ldo-a {
+                    regulator-min-microvolt = <1200000>;
+                    regulator-max-microvolt = <1200000>;
+                };
+
+                ldo-b {
+                    regulator-min-microvolt = <3300000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-always-on;
+                };
+
+                ldo-c {
+                    regulator-min-microvolt = <1800000>;
+                    regulator-max-microvolt = <3300000>;
+                    regulator-boot-on;
+                };
+
+                ldo-d {
+                    regulator-min-microvolt = <2700000>;
+                    regulator-max-microvolt = <2800000>;
+                };
+            };
+        };
+    };
-- 
2.53.0

