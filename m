Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480888;
	b=FlVsXx5SepiIp31GX7SXuGPVGV0TngbPCCIKV6J9D8zxYtU4ZzU5KOQyBZEXcSsHH+3i
	 XnnNbsJd8tpLDzSS07SWdlxXouFynLp+N+vppuSeSnEpbONwp8q9kzA8mkVoz2RjrKe18
	 A5dAaOUtX6GkBAXiBwu3GnuurDGadXz8O4lZr549o7PhL1g6fSR1VmVzxSKqeghb9QMoz
	 nBV0X+7/NUv0CzntWOVFzMWElxb1eZv7j3u48DmGsaz85isZSJMrxob2JxoFuX/kGkB57
	 xW55IJQziqs82NDNiY5qJJ0meFla32dPDCT+XmABSJdHVcBpN9LvoC8zpGjMNmU+2vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
	b=bNAT3hPWHewGW7OkYy347uhB5FE8pWp81LDeTWetGmrWlZdUpEBilg9shUzadc+cSHXv
	 cu0ZLJXwl/ITuT7yjiBEFKiYlym5oro/VQArMdI6qLsIzn60MrknjAqGT/dc+nd6JSPyc
	 d5Ra+/DoQz4EjxaK1L9WFlLg5wox7sY94jnqjeypTNqkZxWjvlbhDe+SsvIZf098bP3B2
	 xkEo4Gefy3ggT11OOY3XqnSDXALaGwa7wnoJ1K3GT0g3hos+Zdn2KpxYBadZ7xeB2j/qZ
	 ql51nMO4wbRJLIY3ds+W1JnUWZd39fdSAi95vskp/VVX5bMO/VdRND7DnR1qqskz4bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjePVEOQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB14606A321
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB14606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjePVEOQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf7625cso389644eec.0
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 20:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480888; x=1798085688; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
        b=vjePVEOQ845UPBd96GhIs/3/SClFXosApz92qGHTIAG6Tpr5y9/NyhcBiZl5VWL5Yi
         0fTY7wouYO3yFh+Diqt/GrIHCFSz+zfYiS/A4jc7laRIWCZh2a3ri/PIhQUJS6YiEv0B
         Yoy8DazSl5Q62RWEs+umeckQOWjb8vsdgkK6r/GNxRPSZ7G3p+3I3m9tWqFR33dpaRYi
         6qnsQflwk9NUxTWMJbuLiHVJ/VU6FAW0V0JMSkYbNXEWsp1wAMDfPDxSg/FlyKh4cskF
         A/YM53W+HdbddSwIEwI8Y/bbR7DwFwd2sgDC3GuLcnwXRuU/XxuMZyheZ098UQfWJ3iX
         bxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480888; x=1798085688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7EMSOj2Ra4wcJ7asJH8tJErjb8imbU/i1MXYKPdA6Q=;
        b=NZOiKe5uIhH0/XM58pWtWqZdNDwg9ETx23zBl3Y1uyva2efR4g4tpySSc0TE71BgHI
         YemUVQLpCnibBo/53WOOhtnuqkDxJcPonloZ9pQRPgkYSHnKpN+yTEmPtiiycaC3vPh6
         S8lFbSwvWCGK/o//pypLhm3xfdQeF5WDGsN0iX146UdEEFUzHzF0j6qNOIdJbifvJydR
         L6n2WHWWsfxdNDJ4+ycBdFapXTV5KsOAJnmplcWtC4lwTO0q4skMiSzABKiufuSUROvZ
         xjKjdo4l7QG+z496D3usMPIFBQo69GEWK4eqLDTVbn/xcUlzvmADR1nJuRuaM4/CdlB4
         N6zg==
X-Forwarded-Encrypted: i=1; AL+hErFhVSoI7MMtBahyqma4FluaG3zytuFqddb15tZ4BeIkOITHPyzdTPQb12QNxo0lWsraOME=@lists.linux.dev
X-Gm-Message-State: AB4q+uEeKoDgX2qyMS2gPEcovNRIgVbokADI0ENafFeoqvVsIjFU/n8v
	1uslTOKrWiTaqmhgMMcQnlxQzZLN9kttX5h+I595JEEcVgDTIsScWIf9
X-Gm-Gg: AZFdTZfJWh9OEeVyEEsEuMVfeW58DTz0Ua/+04bber9o/Mo1xV/eYA1nIASmiYY/Qt8
	8anxASjuF9DCG5OBIAyb8XdwCfuxEXCjIFKvUGgBQOVwxNfuC2ii6Okyso9lwFebwrBM1TYBa3w
	oZg/Nx9FKOGi+rAgpJ7SFVPRfz/Z2vCbg/3iFsk/4th6NQ4YyS0I4aDvIgF2asDLyq0gdHMb4EA
	KzvXhjfQo3nm1dk00LxJ36MT3HeBW8XGlCkudobTX5p/3Xovk/o4QqvWBg94OXapChycHpqDQer
	t/K5/cnsi9DNSs5FoBXKU2v/0GTXeGu49La9N6Orh11RLaj5S7CcogQ/EWJJG2crJGx5xWBuvyV
	6HWr674uEJCla0sVgITwoghHu4PWU0mXy/LHpmlsG5ui7jTjDsdloF7tQjbXjo0OdGFfK9AbviY
	t981Ai0hiUJSPXwHsp2as0AJQLVRpIM4EwFGX8Xmdk5O4MeN/npiTMm7RRJyfBJGfETHdj61Hl7
	NPBujKT/mogagTWS5Yhm9xp5FHi1w1XkN/Pz7pDtghQHZVow790mG2m2SaapFxSeQXiHkBBv2ht
	2f1+x+/17WUKxQiLUUHDsBLSaWuyGOovjtGamxuyC7dllmdliqV1OvxonY0AWn/FNRA=
X-Received: by 2002:a05:7300:7488:b0:385:1e1c:9ab5 with SMTP id 5a478bee46e88-38a725df985mr636368eec.20.1797480887408;
        Wed, 16 Dec 2026 20:14:47 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:46 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] dt-bindings: mfd: rk8xx: add board level power hold GPIOs
Date: Thu, 17 Dec 2026 12:14:24 +0800
Message-ID: <20261217041427.926-2-yaozhonguwl@gmail.com>
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

Some boards route "power hold" lines from the SoC into the board's power
circuitry. Those lines have to be held asserted while the system is
running and released before the PMIC shutdown request is written,
otherwise the rails can drop and come back up instead of staying off.

Add power-hold-gpios to describe those lines and power-hold-delay-ms for
the settle time. The driver reads them for every RK8xx variant that is
the system power controller, so define them once, in a schema shared by
the seven RK8xx bindings, and reference it from each. The bindings
switch to unevaluatedProperties: false so that the shared properties are
allowed, except rk817, which keeps additionalProperties: false and lists
the two properties: it also references dai-common, of which it only
allows a subset.

The array is bounded at two entries. Firefly's vendor kernel handles
exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and its board
files use one or both of them, with an RK808 and with an RK818.

The lines are released from the PMIC's power-off path, so they are only
meaningful when the PMIC is the system power controller. Require that.
A board adding these lines is expected to switch to the generic
system-power-controller property at the same time, so the deprecated
rockchip,system-power-controller spelling is not accepted here.

Claude Code and OpenAI Codex assisted with this patch.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/mfd/rockchip,rk801.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 ++-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++++
 8 files changed, 65 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml

diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
index 7c714472..38108fef 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
@@ -76,7 +76,10 @@ required:
   - reg
   - interrupts
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
index ecd9846d..7c35e987 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
@@ -129,6 +129,7 @@ patternProperties:
     $ref: '#/$defs/rk805-pin-config'
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - if:
       properties:
         '#clock-cells':
@@ -150,7 +151,7 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
index eb5bca31..5ca76ddf 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
@@ -136,6 +136,7 @@ patternProperties:
         enum: [gpio_pwrctrl1, gpio_pwrctrl2, gpio_pwrctrl3]
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/spi/spi-peripheral-props.yaml
 
 required:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
index 50dfffac..d51f8157 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
@@ -119,7 +119,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
index a58d9455..c0c8decb 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
@@ -107,7 +107,10 @@ required:
   - interrupts
   - '#clock-cells'
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
index 2cb6d176..6207c426 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
@@ -55,6 +55,9 @@ properties:
 
   system-power-controller: true
 
+  power-hold-gpios: true
+  power-hold-delay-ms: true
+
   wakeup-source:
     type: boolean
     description:
@@ -157,6 +160,7 @@ properties:
     additionalProperties: false
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/sound/dai-common.yaml#
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
index 90d944c2..c9b863a9 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
@@ -111,7 +111,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
new file mode 100644
index 00000000..6be3e1e1
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/rockchip,rk8xx-power-hold.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK8xx PMIC board level power hold GPIOs
+
+maintainers:
+  - Yaozhong Li <yaozhonguwl@gmail.com>
+
+description:
+  Properties shared by the RK8xx PMIC bindings for boards that route power
+  hold lines from the SoC into the board's power circuitry, which have to
+  be released before the PMIC is asked to power the system off.
+
+properties:
+  power-hold-gpios:
+    minItems: 1
+    maxItems: 2
+    description: >
+      Board level power hold lines driven by the SoC. They have to be held
+      asserted while the system is running and released before the PMIC
+      shutdown request is written, otherwise the rails can drop and come
+      back up instead of staying off. Only meaningful when this PMIC is the
+      system power controller, as the lines are released as part of its
+      power-off path.
+
+      The lines are released in the order listed, and power-hold-delay-ms
+      elapses once, after the last of them.
+
+  power-hold-delay-ms:
+    default: 0
+    description:
+      Time to wait after releasing power-hold-gpios before the shutdown
+      request is written, to let the lines settle.
+
+dependentRequired:
+  power-hold-gpios: [ system-power-controller ]
+  power-hold-delay-ms: [ power-hold-gpios ]
+
+additionalProperties: true
