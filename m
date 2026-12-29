Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527660;
	b=jjzxw6ASHvIpfj9zL4qLaG00fg3Bt7ZXWn+jAZ+zv/Kplo1kC3JcDeH0NjguotAAY5yf
	 nxotNimoLxNQIPo/75CTYTdi53ShSVc8dcM4ycztjM0KjgDdU+iMVEVVHfhR5xLUiQyz4
	 iy7Z4jemKD0c6OjjWEKrqK827m65en8rAYovMZ+xcL56ymo8TFvqWk30Dc14UVGfPOnwl
	 ugYmdoA6/8/1uOXBeLAazZ1vopqWNS8zqKH5j3KROsZTEf0FaqwTuIkz3u7KPAUF0XQOE
	 WmosGPJnIoZRD2OvtSLw+q36rsJxFyhva4EFah0N2A7om82o+ktcm80h0pNmVslPGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
	b=shP3Q+HSrtTY8Fc7vQbyul5HNPk9kuQ1RDFfFGneLTNtErmGbSghw9BaClZ8jpUd1eVT
	 nsjK52NY7eZ5Ob5sw4cRDP5x/A9t9k2w1xN5bfAOlznGUetULMIdif0tOYIUcZvOEjbGx
	 TLf0zaZN4NdzcEpBBoJsk+EAsLbGkzo/Q2tenJ8+tO+vLRttzNwqwX+w6qb1D+bPRF+op
	 6VY4NlGLmjYxZnyhJZNUX/4REwtcTWLJ2L/HR0BJ7Bs2SE/gmrxOU6ofwIQUJ8YIZbw/x
	 QCDW5slkc2rzGz2uJBsTXoalk6d798lxi0bFObjk/W536gCTmX4tyx/jfS0cY0MThnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vOuGOd/L";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A71B606A330
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A71B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOuGOd/L
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so3636331c88.0
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527659; x=1799132459; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=vOuGOd/LCwhz8UgJVgj2g3RKGvNE5vwsO6smZae8akq/7nG8ebaE3SmhF2KsvBcAf2
         dVcFsQLxBDmSC2ab3BIquUag/hAGet9WZ4Zo3jO7Sribz2mtfvLSPCTSSd+el8F6VLo+
         PSELb/lvj/q25uLd2D2nyiChahSTuMilyBQFAXa6+05fyE2TUHPGap0LkYP2TEzLGRJk
         fMuHrU74Ly7mBZ6NAc6BehrglMqf0luqyAIGpMMPKGE0N8ojUap6D5fNhc5CD/fAy2nT
         ObLosz2i4mKcqcsAD2tb27KiQo/HV+Fe1YzbIqkdSmhP2PljfZFet4C1Z4G2Hx4cZXnL
         IoWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527659; x=1799132459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=votLCPfVSNhoONZ9Qwv8JbsPTac8He2PtGBzGbdKElNwpRZuHPpWiO03c7tnu3aoaj
         1Ni1XH69a3Edxa25QXnosZWqidB9ewqEUnaXMDgMpJYhh9XIdJVS6ZpsY91HO1lv8qAB
         yi+3n9bqS21hdKevgK/BZHKCisOAuBN3hLqFeYZixqylTMh9/aP+OWOwCZpzxLw5uf7K
         tYoVeBOiL3yjS0UwnJhO++ZKMSTOHDMVcYHxWf0rIwK5Ou/oAITM3NT540k5OVc+/zZt
         qprX1MUJjEeSnt961MB/hNds5fDCfBABsbVzXf83JL4VWlQPJbGaA9qOkZnaFwCc8SKg
         xl+g==
X-Forwarded-Encrypted: i=1; AL+hErFzLUgKKhZDfYIArV0TMaN3fsz+G+4QCNSpXEvTxVVm44MlI8ups50wGoF3E9Q5ltrgA9s=@lists.linux.dev
X-Gm-Message-State: AB4q+uHdZSmTj386GqqtYmnzOjrVI9lRmsCX7u+8TVWiWBaLA/arWcrn
	NQRmIamThzc7I/UIq0PgW9zktZKj+MMW7aaT34sN1ZdDu0YfVzVKy+i9
X-Gm-Gg: AZFdTZeOWpIgJos47IoM+/xpmjzH7nEhsB4+0bxBblNyexkE9Lp3j1OZkv3XY4e5GCQ
	KRW7Bz0rWL6QgDXig8osF58p3qq2PPtf1+A2k4QwsmkbO37UvtYZHEy6+soi9OhuQ+ieZoJDwEC
	EvAIvm7L9XKZCIeOMyTuoI44H+nK7C5HYq1tNQNZfB+LWRnGp97lGkjG1pmYJ1t3oT4eQfxH9KO
	eml5FgPgoQBPLd8Y/p8+nh78IwC1vbeGBEgP1CFNo9j47HRunkNvT6RJNcNXEbRDhHSUhl6Zs3Y
	6EeTo7EGup4ZXl8hSAhJxZqGtlapEM0hBQTjCGEpQbIfmDHacN6SYhJa3JRZ8D8nAlup9LwlX4c
	zbt/aX8ale+IzQrhVXqXEyk+aVxO/vwjsWxImAUzl0D3fp0sdEObT6i6UoEmkInEUfSgCgQQVoW
	8FAlF2V1RFPCv/E4WTKFjm8TZOh9UMOqLMv+dgTrEl3XTnQ5k8B89W3dHE8VADZvhey8VNmhTvu
	VlQAvY2SaEE6m6gSoA0YjIxao8xHOFdIiVDyYzM+Vg2HYjsygikosCH1Zr+x8jXluPhi/zgcfwn
	5mdxzn8cAsEiPiH47nRQ3OUR2waJXhu0GFBEHRUORe4JWj4DqiihHEl3SINqJb4Q/qc=
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr21809979c88.0.1798527658579;
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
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
Subject: [PATCH v8 1/3] dt-bindings: mfd: rk8xx: add board level power hold GPIOs
Date: Tue, 29 Dec 2026 15:00:23 +0800
Message-ID: <20261229070025.647-2-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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

The GPIO array is bounded at two entries. Firefly's vendor kernel
handles exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and
its board files use one or both of them with an RK808 or an RK818.
The delay applies once after the last GPIO is released, so limit it to
a single value even on boards with two GPIOs.

The lines are released from the PMIC's power-off path, so they are only
meaningful when the PMIC is the system power controller. Require that.
A board adding these lines is expected to switch to the generic
system-power-controller property at the same time, so the deprecated
rockchip,system-power-controller spelling is not accepted here.

Claude Code and OpenAI Codex assisted with this patch.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
Changes since v7:
- Limit power-hold-delay-ms to one value for the whole GPIO sequence.
  This changes which device trees pass validation, so I have dropped
  Rob Herring's Reviewed-by and would appreciate a fresh review.

 .../bindings/mfd/rockchip,rk801.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 ++-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 43 +++++++++++++++++++
 8 files changed, 66 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml

diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
index 7c71447200ba..38108fef749e 100644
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
index ecd9846dffec..7c35e9878a11 100644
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
index eb5bca31948e..5ca76ddf6a5f 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
@@ -136,6 +136,7 @@ patternProperties:
         enum: [gpio_pwrctrl1, gpio_pwrctrl2, gpio_pwrctrl3]
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/spi/spi-peripheral-props.yaml
 
 required:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
index 50dfffac8fbf..d51f815790b1 100644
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
index a58d9455a1a5..c0c8decb2dc5 100644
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
index 2cb6d176a84c..6207c426835a 100644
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
index 90d944c27ba1..c9b863a9813b 100644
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
index 000000000000..5f6ad74044ce
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
@@ -0,0 +1,43 @@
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
+    maxItems: 1
+    description:
+      Time to wait after releasing power-hold-gpios before the shutdown
+      request is written, to let the lines settle. No delay is added if
+      this property is absent.
+
+dependentRequired:
+  power-hold-gpios: [ system-power-controller ]
+  power-hold-delay-ms: [ power-hold-gpios ]
+
+additionalProperties: true
