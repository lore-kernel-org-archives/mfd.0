Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436792;
	b=1tWZQxtJuOz7bL9w7ckJfGiLDvXbK0mNB8D95nRTVjHaNYq89gg9p1E9bvc619fn+IjF
	 GE4jH0OTmDLMSOv0Ok+SfiQKFtbizvhoOa3lGxVlQfG9+sNweHD0yNWcSk1JP04rurGqm
	 Laj2Lv6FR3t4b3mgvQOm5lZip1exT06FziOBy/KXEiDzpbQtLPWcN3rSP+ReZ670FsnK+
	 6zmL7gKEJiD0Z7Ggg1bXA5VAeCeFlkpDfIkKcXmGNhwseW+lx44F0+hF+iaUSiusFu9Tm
	 GRowHEB8A4kwaygVlNni5s2QK2A4EOHfBJw6b7DT0koAq+M5FTqTePiWMPijgO2mvSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
	b=O3LTILRo94mqtPQGZXNiStySIZh0AQZ9NPkqHg8fA+6gcrttD93oMVNCve9CGXlDKDTv
	 bt2cGYyR1lqApypAynMHXIwCxTVzWRPknVzOcbRpwJKqWHyvN8z17d2kDXPpnNmZtWIIl
	 WXAVYOT/H2YyaEbCtZAq9hYJ9eju7g7K/stbtwUy4SihrfMTbkyRZnwZWLHjgE3t1HI1p
	 +KBbe47KQ9fWgEKKT6QUiDw80ZUyjXaPspyB8qrKEOuHdQ/uTYfNuH4SGORI07XYw0ttc
	 nmr4RiR6YrzwoG4Lbz9DHQt9cTND9nefqFl0RCCoRcu/edaccn5pAXPnue5zH0/N8xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUqa2s5W;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C77606A331
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 15:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C77606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUqa2s5W
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c51c54a17eso2058583e87.2
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 07:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436790; x=1798041590; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=mUqa2s5WLE+nIVCvr12eqc4SiE6MzLUvu8oY17748a2iQQWd+0w2AN4Ynhi2c2MtgI
         DY66sucnwWS4Koxh3EE5/8FAXr0BIw9/vFq/qd6JaGlX6xJv7eoAfGiY7OkeG3RVI383
         7NKt2TkDmxG54mRlCydz1V2C5ZW/bpbdp/B6ZZ2sIp3Fmj8DmwUsk51XQ7/z/xC2Cfn6
         pLyJjhX6124h90OT5M8u00OggfInvxr/hJwsBQpRJMb/EqxdXkI2Ca7duLro65bD7GR6
         jiI/+qUpBg2bdx3VR7THu5Bwl3NmkEaN34aZStq0PJsHeytfFT0ar1EqLIocygETZ8BM
         pbgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436790; x=1798041590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZW57GICvcZXADwuVvK3rgMQGR3UY83BR5EfVGqXQTA=;
        b=IGXj5JyLz5rv88asezjSsbrz9tCDH25vdXhTku1beMFH7aZg+pWFbiKRgI57rIgMjQ
         2Wx6/OODis9zI5JYt/zEK3hqzsm0yVW1ZjKXdS6yNywRzkyfuFruQQ5HOUKyqTNTnKlX
         HxjXfowY9t6fI0dsXBNMCX0wbSarA6c5yd0D7iBT8UhrupvJcIitD9q4Dn3dlD16rTGG
         dHhCV6pBDLfo/FTj2lSZ/F3di4WWpQNAAr8L0rnHeLZAlmYx7AqV1a0iCF6a+8Rw+BGR
         wkAIsw77Ln/RU4U7Bo4bi1a+RYqmREvh1ABLn2XKqP2l+LTR67lCzt0BbUhKY8nGpWha
         1pQw==
X-Forwarded-Encrypted: i=1; AL+hErFinvIcnMegyFxO585hiu+90S0VL8qemJiGFQCOK02DGQ1Iwlo6nBl4VfM1fOYCevj47S4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEMNhNmY7wPu4ztE5GH3HUYu54CRQtU9ik2fHyhohTy8QRz+axS
	PWvwKV+cmF+IqXJaxB42ArO77nCjNloV8T+/2CPuTje74hUGaZF9f1ID
X-Gm-Gg: AZFdTZfpGC2NvQ4jJKIP2uXUeWnAluNM0npoTbOL6KIGbF5CkxygOEWvir51tDPOFU/
	/ABIbPeg0Ni3FKhszy6W6EqhQ+Jred5RsSm7BTWCwJdhZBlHsEY5H62TRMtcPgTcZkJVEK/+UK+
	05GGdglxKrQgwpm5GvYHEa8NdkYS1O3axKYBaAgHC2cQrhX0vf/d5p2Q6QjeSYfbu3x27pg0MO/
	E/7xTwdDrDQmU89JmODei82ThZF2raUSy6VNNM8KOwcGkUZFJzEk3UxREQJX9yHLYPPCbTaf2Pr
	Mz994OjaFHjkqyHQvpxUJWNVgrBOZi06R/G9/UZ5jiR35YkogQYk8L4ThPQkZkCZAc6HssZw/8K
	5dAWwUqFbjs4WIeMf+cSw5vD1zSD1un47l3DqfhqFf5BHCOwe5xMmPCiSIGJk5ng6xFGV5Ur3ji
	K0tqfdLyUZsOVqbe7VBQ7ci9Ki5HoG40vLFu0T0iLqG7l/hzgYWT+bcKeCt1GmtPL9XbBsMdneX
	LcUqlKXRR6FiIVkR42cLwPmivEgSS5wMF01TNeBBumuWNtC4QUy3XokL28CiNatf2DiIb+dtrd9
	PAtpibiRkjK1X23Ciolo/WQqt0/dWyx5kiucPsDnHJDHHoqC+MaQbpu35FfQ/RNQMnffFQ2RVp0
	mcdVUmTHGYcysjYBT50xxEf/aEtpr9JU=
X-Received: by 2002:a05:6512:3b8e:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c54bfe9503mr974992e87.40.1797436789868;
        Wed, 16 Dec 2026 07:59:49 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:48 -0800 (PST)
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
Subject: [PATCH v9 1/4] dt-bindings: leds: Document Skyworks AAT2870
Date: Wed, 16 Dec 2026 17:59:28 +0200
Message-ID: <20261216155931.420378-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
index 0000000000000..26e36803860ef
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
+                led-max-microamp = <27900>;
+                skyworks,channels = /bits/ 8 <0xff>;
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

