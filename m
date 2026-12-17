Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546849;
	b=l8tqO/PDQGEUHMzffoDH0i6lMXlR3zT4elfA0E4UFz2ElrEQRmZyqekqrDFB2ElcHal9
	 qz4Aey0vAY7gmLEqpVLQVJ6Zzu/r/D9vWpaLezVzF1yPzIn//HNMxhYS9YXw/0V5kNs25
	 dFrs3LYTNB3VW5eCNNUmwcn5tJf+DD3HqYkib/8eTsDluvawUPWJ+douVqZodjVc4hnAe
	 RsJfhEXLxkbXTUfVfHDqYTLwV7F+Oj2PcWjqBuYuYr2sPpJ7k2mLUvPOV848zIjBQRppi
	 SNA/ZwXrhClx9k7sxZieNSzDjpjL5EnFCYIGM6J73Evm/V2lMMif4wSPUTjUNStCj5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
	b=ZEX4GyaoKGMhEg9ajJSwaTYXzjTfgA4bpaYHNFAUIUGuWrko3BuCZ2J883fVsa3xiafw
	 y4kS6o+1aPN49qV7wEUFxJIBjxbYxMGaOezDtA3jBV/J0QQPIDqWXM0p6TzD2CUMZv08a
	 uBmMdvt4QGbemuxEttF/qMS8Fap+Uiz4soIdKmWIbqH3EqMU/0vSXd25wzbJ1CBPeJe+G
	 j1LOPmg+MeFqCDF4DVtzz9JURmrRuscLEKldPLLYXCIXwpUS0RXyD81SZ9XuetPsndu9p
	 WlgdgW8nWw6buqchEgdfhAJAkszqPRFiSKdFeVd/hvVsxrwhEUZ0PAcVngzzxHa5jOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Iv7uoTvW;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7FB606A337
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Iv7uoTvW
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso235949166b.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546847; x=1798151647; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=Iv7uoTvWkcJAOy+hJjF8a63se8+CGPnlhC07WNL9RTB+Qu/DcNw/IRUZpHGsX2xWmz
         rJWqulKDvCCkpDJb/W3Lmt2OnOFq6PjcZE99sdgPrvXD9KTR/lFxw7GNi4RaZXQE6D6h
         V2nmima/j/a9ZUuZl4LlB8he+gHUqoynMVS2QmyOC8aWW7D35NGTx8N98OdMYDXQwECk
         NKOeq/Pyvz0gf+opr9NFGUf6yQIiI2dwrPh3Xj+ogTUgEnBpxyesFro/kH3McfM0KDuC
         xX8ChW6+VHCQlJ6r/BdUd7auNfxzH4KKzql1SKnzsJPa8COmMgeDhTUrHCVcODuctkIG
         49Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546847; x=1798151647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u5JX5WOvFzkMtTRhpvQOx7s1+/DnyIbG7WGo6DVb280=;
        b=acTWMVE9jZWNBXosDBAb4s85DknSsMVfBd/lmP25PMOZ49Z9ei4NH7pxyefhUPqbqC
         BkRT96yik86yMGyN7olrlbwMFG9M6r4m0kAI8Aiabcsk+Lfo73zyDrLhkaXsaYQEYURG
         qCQYBc1xAqLbtCe+ThAMoLzo7UialcKOJMoGkSQHHXZF4yMfCCNCQKF3BM9qnJPwNMqv
         ADY67Y7JHy/hgs2A2/8uWQbFVBAvR31mMP2tOTCdzXuGtGgSsrPeL5yNqoHYGII7Jp8L
         0UBT5RPxVZzlyaNQhulEGMjpMde2hgCgTZ4xpyxrslW7mLmz6fXr89zc+pRy9kNrm8xK
         mf7w==
X-Forwarded-Encrypted: i=1; AL+hErGru4eWFt+aM5wG7X/0FDP22FtSHQ+oQjrwca5jHvVBAd5RwALIGFwsGfzYs727kCFykH4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEEtqbKUSFxp2R79QKy1CA9ts1oal8DMbCs90O1ewUHHgnjAlny
	bAXsfzwd3jsgr/iZtERxb/AI6FeR1BS3fhe1KIaf3nPbTxGRXnZvQ4/yJaGE3mxbvKQ=
X-Gm-Gg: AZFdTZdHMn9KWUvxNpQ+ywGkPu+YmDTPrgFqpfCRM3tssfFLn8eQpD76mJ0YMmA4Jv6
	gpjuowzrcACZ2C8pMUDFr7b4/SYb4uO5HagbFeU8WlRlteEjWTxa/mscOR7EZmEAZCch1WF2nSh
	uLTBmcFF6Iq88XEjSBZYHIEE6Fd0axABM3TLYU73I8L0BnZ36DvaXgLOc0jK5HIKt+W/EytNTsW
	nm0IbC3HczLfeBHT17j0WrY5WAa/nczCWzpDR5+dRyPOcjlCMwSX62fGOEU5ZwlbYZ0qk69cDTK
	N+BHzCK8K//cw8Aa1zwwhMkySuW/a2S4X7/6hiSo7J8sobIQj1Y0HgH8WAqNqDkAfdtL/pA2FTG
	zrKfNfw+CYRzGmvFd4IT9Qo4w+S5yE/pkUZnqTCBhQ25KgGcatWxliwDpipc7pQx/fTlyqd99G/
	aedFMAKBvF+icTDpytY81DHhkGvAN32HUjlgQM/ELeeOJLONkuJlCw3OTG4SN0pXpmKhmfiK1Iy
	9ptnbg+TgNnqTGgCsQGql5cLUyf/nWOA5YV/8aJjpNCLA/Qd170rEwSgTd3wT/+RVsVilxj5FUD
	eFGF4g2ksRjIdukU4a8S8rsLaN2WQuw9jrLmFm9pgQ/YSg0P44WTva0CfpzSV+KHjWb1wVIMxo/
	IwjFxjdIqf53B0l5W7WKuBp3tWmQY9BVksUgEGYM=
X-Received: by 2002:a17:907:3f9a:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c56a379be25mr253688966b.49.1797546847494;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:06 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:02 +0000
Subject: [PATCH v2 01/18] dt-bindings: iio: adc: add samsung,s2mpg10-meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-1-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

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

samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
compatible because S2MPG11 has a shifted meter register map (an extra
control register shifts BUCKEN, MUXSEL and LPF registers, and moves
LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
with different current and power scales, and lacks S2MPG10's DSM offset
trim registers.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    | 124 +++++++++++++++++++++
 MAINTAINERS                                        |   2 +
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |  74 ++++++++++++
 3 files changed, 200 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
new file mode 100644
index 000000000000..3c0dd444bc75
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
@@ -0,0 +1,124 @@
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
+      S2MPG10_METER_VBAT (0x0) selects VBAT and S2MPG10_METER_EXT1 ..
+      S2MPG10_METER_EXT3 (0x1 .. 0x3) select the VSEN_P voltage of that
+      external rail.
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
+            0x1 .. 0x3 - VSEN_P1 / VSEN_N1 .. VSEN_P3 / VSEN_N3 (S2MPG10)
+                         VSEN_P4 / VSEN_N4 .. VSEN_P6 / VSEN_N6 (S2MPG11)
+        minimum: 0x1
+        maximum: 0x3
+
+      shunt-resistor-micro-ohms:
+        description:
+          Value of the shunt resistor connected between the VSEN_P and VSEN_N
+          pins of this input.
+        minimum: 1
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
+            0x4 .. 0xd   - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
+            0xe .. 0x10  - buckd, bucka, buckboost (S2MPG11 only)
+            0x11 .. 0x1f - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
+            0x20 .. 0x2f - ldo16m .. ldo31m (S2MPG10 only)
+        minimum: 0x4
+        maximum: 0x2f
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
index 3166920e959c..4bd92938e87e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25493,6 +25493,7 @@ L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained
 B:	mailto:linux-samsung-soc@vger.kernel.org
 F:	Documentation/devicetree/bindings/clock/samsung,s2mps11.yaml
+F:	Documentation/devicetree/bindings/iio/adc/samsung,s2mpg*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s2*.yaml
 F:	Documentation/devicetree/bindings/mfd/samsung,s5m*.yaml
 F:	Documentation/devicetree/bindings/regulator/samsung,s2m*.yaml
@@ -25502,6 +25503,7 @@ F:	drivers/mfd/sec*.[ch]
 F:	drivers/regulator/s2*.c
 F:	drivers/regulator/s5m*.c
 F:	drivers/rtc/rtc-s5m.c
+F:	include/dt-bindings/iio/adc/samsung,s2mpg*.h
 F:	include/dt-bindings/regulator/samsung,s2m*.h
 F:	include/linux/mfd/samsung/
 
diff --git a/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h b/include/dt-bindings/iio/adc/samsung,s2mpg10-meter.h
new file mode 100644
index 000000000000..9a2c377c0647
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
+#define S2MPG10_METER_VBAT		0x0
+
+#define S2MPG10_METER_EXT1		0x1
+#define S2MPG10_METER_EXT2		0x2
+#define S2MPG10_METER_EXT3		0x3
+
+#define S2MPG10_METER_BUCK1		0x4
+#define S2MPG10_METER_BUCK2		0x5
+#define S2MPG10_METER_BUCK3		0x6
+#define S2MPG10_METER_BUCK4		0x7
+#define S2MPG10_METER_BUCK5		0x8
+#define S2MPG10_METER_BUCK6		0x9
+#define S2MPG10_METER_BUCK7		0xa
+#define S2MPG10_METER_BUCK8		0xb
+#define S2MPG10_METER_BUCK9		0xc
+#define S2MPG10_METER_BUCK10		0xd
+/* S2MPG11 only */
+#define S2MPG10_METER_BUCKD		0xe
+#define S2MPG10_METER_BUCKA		0xf
+#define S2MPG10_METER_BUCKBOOST		0x10
+
+#define S2MPG10_METER_LDO1		0x11
+#define S2MPG10_METER_LDO2		0x12
+#define S2MPG10_METER_LDO3		0x13
+#define S2MPG10_METER_LDO4		0x14
+#define S2MPG10_METER_LDO5		0x15
+#define S2MPG10_METER_LDO6		0x16
+#define S2MPG10_METER_LDO7		0x17
+#define S2MPG10_METER_LDO8		0x18
+#define S2MPG10_METER_LDO9		0x19
+#define S2MPG10_METER_LDO10		0x1a
+#define S2MPG10_METER_LDO11		0x1b
+#define S2MPG10_METER_LDO12		0x1c
+#define S2MPG10_METER_LDO13		0x1d
+#define S2MPG10_METER_LDO14		0x1e
+#define S2MPG10_METER_LDO15		0x1f
+/* S2MPG10 only */
+#define S2MPG10_METER_LDO16		0x20
+#define S2MPG10_METER_LDO17		0x21
+#define S2MPG10_METER_LDO18		0x22
+#define S2MPG10_METER_LDO19		0x23
+#define S2MPG10_METER_LDO20		0x24
+#define S2MPG10_METER_LDO21		0x25
+#define S2MPG10_METER_LDO22		0x26
+#define S2MPG10_METER_LDO23		0x27
+#define S2MPG10_METER_LDO24		0x28
+#define S2MPG10_METER_LDO25		0x29
+#define S2MPG10_METER_LDO26		0x2a
+#define S2MPG10_METER_LDO27		0x2b
+#define S2MPG10_METER_LDO28		0x2c
+#define S2MPG10_METER_LDO29		0x2d
+#define S2MPG10_METER_LDO30		0x2e
+#define S2MPG10_METER_LDO31		0x2f
+
+#endif

-- 
2.98.0.rc1.299.g237ac43ce3-goog

