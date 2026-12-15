Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=hypyGvdk/DSqXKYSgeHB/t7eOg7GCQDHJKuPFBxXzqMBdK0qhRJKy3SEgSgQyk5W8Wv4
	 +LO8DrU2M2iu4IlUw7QZAp6xxekYYaqBeM27sCheYObU4QLWu0pLbm7nqtYLXvG0B+UlT
	 yQ1FqTWPURVY/o5ZB1HfN4DzgbZfy7nfGA9cn45RnGsjgmBTOrb36Cr28hZokKMNfSA+m
	 QJE9MVU1d98EhV2lK+1UiNq8CGkGeCCBziYtcrAHfmyOHhLEyqRPuF3ZOj50NcdW6y4l2
	 y5uPQZxlHAa8GWnw8fa9K9B8SsLKcw2o+t9OHcuUA7TgqdfdnfdEvIVzgBINl80bpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=;
	b=ycngp3C/zcZMZDx8P4CXjUH2/NH0md7NFyjSIUN2L5Kx35oRXb6rqHsKNc9Cv0qIIy7R
	 wQkJDTgd6B7aIEKcJL0jdfVutShWgPxu6OqhJrv36BXSdw4t9g+IFfHBbAfMYVWjsjNq4
	 fbr75NmeG+IceKtz72jRzT2gZenvn36Dd0UsULtweRIJW/H4Sb6W9t7bM2MhdQbxaempE
	 Ah/O5myH6gh+5T1+pZ7iXog4MRRpEpn98WB9Xx+98Q3G538yZeTnTTHxzOP2/6Pqpp25E
	 cSUsCinPFc4cpjbDAeE2qekbsDqJl7OaEwqJ5IZ1XVvp/l+c9Qm47CIkyFD8545kPfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VgV7uU0E;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3068606A680
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3068606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VgV7uU0E
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c559e9bf774so128794566b.2
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=;
        b=VgV7uU0ELrKZePuJwjwoQ6eIZcLHzQUAMbT0TMGOdTFuNdLGPGSg4EuepooB6LsnJx
         yhzRDypyaTmNLfIVaYZK34M8R2zSDBhq7f663zuqttxUnBEophbfBFNgwEV02yxeudmQ
         bQqfKft0TjYCDM/8YpKlqjiuA4Q6gA9JkdVpx2/aMxt75xDCxa2l6Ar1nAMfFcf7pFSz
         vOEfMhDt4IkWQl9AWmVtSfyP0OhFMMKK1mE8VWfBXHPp3BKDUrXqYOM/FYk4rra47fkd
         4M1piQWgJeeMNeckwwNmg1v9CXMvn7rsuqL3cZwpzUlfjwP69qZ7tz0cTpF70gEpQxIW
         hr2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8JhsAVcdQr0oKXNCF8B3PlZA38LVLQZ9lwpu6eXEDVg=;
        b=PwIye++KKnzv29yJts32SSn6Gvy8qznL42oGaGqNDFxOzUe/Ao6hX07zdOYcBa6g8D
         4jqbkDxOZShXDXH4VI7VTMprz5NioG7Tl4BsJD7SL0q5CsPOCAmIuK7E9j7S2FUo0nlC
         2Or1WI8kdmOfMMwycmQCwOxbPwgmV8VL3dLM0QA/c0LikSrJDJurwZwSnxs9ldLleAV4
         SUnHA07nZigKxGzWU7qW13XOU1Vo7aLKzr5O1DJKc8uGfqj5zAOiVPPHcVsHsPPBkNvx
         2YlflG2Vcb7/yxaZfyx48QtXYhYtqFFrTOzzlBj7eoYZMLqNpyyqAAwFgjgcTfAT2xys
         At2g==
X-Forwarded-Encrypted: i=1; AL+hErEWi+IRA9Q83WHbw4HMixkujxJsu1Gitv6U7ayvBJ20zj9Qz0512nV1EFfFWcoXOYb4ICQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uEuwXErkj36IdOH3mo4zdVT/hGkbZN8ARdVm2i3KM53zyHRXVQa
	0XeE/rDFalJ5wVpH560+NET7SVFdPjb2mjbfaqPIhCKfq1EeKvajnEe2dDv6YchcYqc=
X-Gm-Gg: AZFdTZe5E4nwrIbv9fSbNliN0pHp4cvwmzlydrjOU+PyS0M495YbHmxVTi2UV9WSyO+
	ybakGqjo4uNXKiqUt9p1qUwq0kNROoRgTbBzFDkG/0Rjmez9wycVYzaw3aimmdhTVJKuGVoDArg
	NKldkY8KLPuq0RFwWvOy6V1vwaQcbnxeHJYornqaNizKWEyU3t90/BVJuxwZlpcbBDZlOMmcJv6
	9wUS2UwCq+9Ekh1jYks5f5/PTntqmXtk8x1zc9npf3FC1GMhvWvwDpf7nQPbnAYO/MVBySHAXTv
	XVQ3vMSLhyPY/PU9+QuEPjmHDE0ZKodL0nO7i3CnZZM3wKNk7boEdj6eWgNaCdPvxBECtl3N5ME
	BE7Qf1OdQ3UJySL3TIh2CKGdLkMTMt0azQFUpdZlDqof2dGjuadGHmI/9s/Hx5GpGQ0EVcaS5KI
	HvFzJOGn2raD8cC0ZWD+OB5x6+McGUwbd32eKOMscsGz79z8fuDxFuuBeS5Uyt9nJ661TOxhv70
	2ADYzry6OCSTn4qDj982iWSLVDYsm7xs8lQ8Hf0CTUl/E04h+BF0gO2KthB6EcQuhpXWhue/oTc
	pglzDrSxLycVJ/aHs2UrCHa5Q+xqGUMMqucb+dZyj767lGDzH1T11CRDPObRYkUvxl+B4StIvxR
	TxyxReboZ0Q2ygvBQO0dAv83zAv/1hbmDr8HmjuA=
X-Received: by 2002:a17:907:d046:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c55f39aaf48mr712917866b.35.1797349466296;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:12 +0000
Subject: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
measures current and power using a multiplexed 12-bit ADC. Its inputs
are the outputs of the PMIC's buck converters and LDOs, and three
external rails per PMIC, each sensed across a shunt resistor. The power
meter also measures the voltage on the VSEN_P pin of each external rail
and the battery voltage. Up to eight inputs can be measured at a time.

Add a binding and specifier header for the power meter covering optional
channel labels, shunt resistors on external sense inputs, and consumer
references. All outputs of the PMIC's regulators can be measured
without further description. A channel node gives an internal rail a
label, or describes an external rail's label and the value of its
shunt resistor. Consumers refer to a measurement of an input using two
cells.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 123 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 +++++++++++++
 3 files changed, 199 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
new file mode 100644
index 000000000000..9533915acd57
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
@@ -0,0 +1,123 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/adc/samsung,s2mpg10-meter.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S2MPG10 and S2MPG11 PMIC Power Meter
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+description:
+  This is part of the device tree bindings for the S2MPG10 and S2MPG11 Power
+  Management ICs (PMIC).
+
+  The power meter measures current and power using a multiplexed 12-bit ADC.
+  Its inputs are the outputs of the PMIC's buck converters and LDOs, and three
+  external rails per PMIC. An external rail is sensed across a shunt resistor
+  connected between a pair of VSEN_P and VSEN_N pins. The power meter also
+  measures the voltage at each VSEN_P pin and the battery voltage. Up to eight
+  inputs can be measured at a time.
+
+  The outputs of the PMIC's buck converters and LDOs can always be measured.
+  A channel node for one of them is only needed to give it a label. An
+  external rail can only be measured if it has a channel node.
+
+  See also Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml and
+  Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml for
+  additional information and examples.
+
+properties:
+  compatible:
+    enum:
+      - samsung,s2mpg10-meter
+      - samsung,s2mpg11-meter
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  "#io-channel-cells":
+    const: 2
+    description: |
+      The first cell is the measurement (defined in
+      dt-bindings/iio/adc/samsung,s2mpg10-meter.h):
+        - 0: power
+        - 1: current
+        - 2: energy
+        - 3: voltage
+      The second cell is the meter input (S2MPG10_METER_* in the same header),
+      matching the reg property of the channel nodes. For voltage,
+      S2MPG10_METER_VBAT (0) selects VBAT and S2MPG10_METER_EXT1 ..
+      S2MPG10_METER_EXT3 (1 .. 3) select the VSEN_P voltage of that external
+      rail.
+
+patternProperties:
+  "^channel@[1-3]$":
+    type: object
+    $ref: adc.yaml
+    description: An external rail.
+
+    properties:
+      reg:
+        description: |
+          The external meter input (S2MPG10_METER_EXT1 .. S2MPG10_METER_EXT3):
+            1 .. 3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
+                     VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
+        minimum: 1
+        maximum: 3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value of the shunt resistor connected between the VSEN_P and VSEN_N
+          pins of this input.
+
+    required:
+      - reg
+      - label
+      - shunt-resistor-micro-ohms
+
+    unevaluatedProperties: false
+
+  "^channel@([4-9a-f]|1[0-9a-f]|2[0-9a-f])$":
+    type: object
+    $ref: adc.yaml
+    description: An output of one of the PMIC's buck converters or LDOs.
+
+    properties:
+      reg:
+        description: |
+          The regulator meter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
+            4 .. 13  - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
+            14 .. 16 - buckd, bucka, buckboost (S2MPG11 only)
+            17 .. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
+            32 .. 47 - ldo16m .. ldo31m (S2MPG10 only)
+        minimum: 4
+        maximum: 47
+
+    required:
+      - reg
+      - label
+
+    unevaluatedProperties: false
+
+required:
+  - compatible
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,s2mpg10-meter
+    then:
+      patternProperties:
+        "^channel@(e|f|10)$": false
+    else:
+      patternProperties:
+        "^channel@2[0-9a-f]$": false
+
+additionalProperties: false
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..d0c08afffe97 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25447,6 +25447,7 @@ L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
 B:	mailto:linux-samsung-soc@vger.kernel.org
 F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
+F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
@@ -25456,6 +25457,7 @@ F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
 F:	drivers/rtc/rtc-s5m.c
+F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
 F:	include/dt-bindings/regulator/samsung,s2m*.h
 F:	include/linux/mfd/samsung/
 
diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
new file mode 100644
index 000000000000..7d5e4b0a65c7
--- /dev/null
+++ b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
@@ -0,0 +1,74 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/*
+ * Copyright 2026 Linaro Ltd.
+ * Author: André Draszik <andre.draszik@linaro.org>
+ *
+ * Device Tree binding constants for the Samsung S2MPG10 and S2MPG11 PMIC
+ * power meters
+ */
+
+#ifndef _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+#define _DT_BINDINGS_IIO_ADC_SAMSUNG_S2MPG10_METER_H
+
+/* Measurement: first cell of the io-channels specifier */
+#define S2MPG10_METER_POWER		0
+#define S2MPG10_METER_CURRENT		1
+#define S2MPG10_METER_ENERGY		2
+#define S2MPG10_METER_VOLTAGE		3
+
+/* Meter input: channel reg and second cell of the io-channels specifier */
+#define S2MPG10_METER_VBAT		0
+
+#define S2MPG10_METER_EXT1		1
+#define S2MPG10_METER_EXT2		2
+#define S2MPG10_METER_EXT3		3
+
+#define S2MPG10_METER_BUCK1		4
+#define S2MPG10_METER_BUCK2		5
+#define S2MPG10_METER_BUCK3		6
+#define S2MPG10_METER_BUCK4		7
+#define S2MPG10_METER_BUCK5		8
+#define S2MPG10_METER_BUCK6		9
+#define S2MPG10_METER_BUCK7		10
+#define S2MPG10_METER_BUCK8		11
+#define S2MPG10_METER_BUCK9		12
+#define S2MPG10_METER_BUCK10		13
+/* S2MPG11 only */
+#define S2MPG10_METER_BUCKD		14
+#define S2MPG10_METER_BUCKA		15
+#define S2MPG10_METER_BUCKBOOST		16
+
+#define S2MPG10_METER_LDO1		17
+#define S2MPG10_METER_LDO2		18
+#define S2MPG10_METER_LDO3		19
+#define S2MPG10_METER_LDO4		20
+#define S2MPG10_METER_LDO5		21
+#define S2MPG10_METER_LDO6		22
+#define S2MPG10_METER_LDO7		23
+#define S2MPG10_METER_LDO8		24
+#define S2MPG10_METER_LDO9		25
+#define S2MPG10_METER_LDO10		26
+#define S2MPG10_METER_LDO11		27
+#define S2MPG10_METER_LDO12		28
+#define S2MPG10_METER_LDO13		29
+#define S2MPG10_METER_LDO14		30
+#define S2MPG10_METER_LDO15		31
+/* S2MPG10 only */
+#define S2MPG10_METER_LDO16		32
+#define S2MPG10_METER_LDO17		33
+#define S2MPG10_METER_LDO18		34
+#define S2MPG10_METER_LDO19		35
+#define S2MPG10_METER_LDO20		36
+#define S2MPG10_METER_LDO21		37
+#define S2MPG10_METER_LDO22		38
+#define S2MPG10_METER_LDO23		39
+#define S2MPG10_METER_LDO24		40
+#define S2MPG10_METER_LDO25		41
+#define S2MPG10_METER_LDO26		42
+#define S2MPG10_METER_LDO27		43
+#define S2MPG10_METER_LDO28		44
+#define S2MPG10_METER_LDO29		45
+#define S2MPG10_METER_LDO30		46
+#define S2MPG10_METER_LDO31		47
+
+#endif

-- 
2.56.1.987.g2ec0ab4260-goog

