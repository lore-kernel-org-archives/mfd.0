Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.248
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896914;
	b=iXONspfoMkYJtaUj56/oqkRyvyf82thB0cECw7JPbRn3hmkOH6E2wX9wXUNB1a9+iexG
	 syBXqybr7SfIa5Hbi1GtmtZu3hez8GcbMfxK9glI3Xpa/S/xzwnOE/XsgHmcbn1Bb7QTb
	 AGd40T+grlHiZz1BUYMm5vDlAQx1ejCPp8wjXGs+J3xYju+6eE7lW0Qair+hDsV1UDZ1l
	 cXuzU2TjjvXms7FJQyqzQKYbPWbQtQB9dTmU++tgfxgGSmR+wgUFNzmJTLAKn21MKgRnd
	 RdARCzxz5lb8olTLk0Te4Txxb0PFcnz6NCNG6B1TD7uDsyFzqQ1DokZssLNXNvilBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896914;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Ipjv6DOjB60QR4PdVQ4ZZ4SUJsPYMWQmGOONLIfhTzU=;
	b=eq08a2sQ1nZ2hPgDqW7mSyZzDxZ6TP1BxfAYKFb9HoMvcj4I7krttGIgt0QEl4lca3Q6
	 RPlC9RwQlau7Pu3822bZI7mxnKIvGGsatz2rB+Xz3o8fwuzWNq69uxzypYVlgx+BDaxzr
	 sOTVM2bbfyzwuWaXrq+P/cEClT+Rv75ohFXacmE0Sk0MUcUGUy3RCzqQppft3DY1KMbLy
	 tG3Qn0r2pL+QJbtUcdXRIqPnkhXggkaC6PAKzY5nNgKDwzPUYQSn0pHV2cRDUkizfgSFf
	 YNs2ps6lXteoBm/WJv5f3oG/pd2wnD+rbW97MqdA2MbqS76S9uY/BZml0rI4Rtv2W7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NA0UJYuz;
	arc=none smtp.remote-ip=210.79.60.248
Received: from mail-m60248.netease.com (mail-m60248.netease.com [210.79.60.248])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B6606A680
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 10:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6B6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=NA0UJYuz
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707279753;
	Thu, 10 Dec 2026 18:01:42 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	William Breathitt Gray <wbg@kernel.org>,
	Lee Jones <lee@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Amin Gattout <amin.gattout@gmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Michael Riesch <michael.riesch@collabora.com>,
	Alexey Charkov <alchark@flipper.net>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	linux-rockchip@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v7 1/5] dt-bindings: pwm: Add Rockchip RK3576 PWMv4 controller
Date: Thu, 10 Dec 2026 18:01:27 +0800
Message-Id: <20261210100131.2726134-2-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100131.2726134-1-damon.ding@rock-chips.com>
References: <20261210100131.2726134-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa25f66cc8303a8kunm07bfe31b135f9b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUxJVk9OSR4fH0lPT0tOQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=NA0UJYuz8dY58CDr9+cPOh9uYbjsnDL6C0DV9KaPsuQKal46tlKGH6unZLrYTRHQfRD/h0M47MkTExWnMETZh1ZozIbi7BNTk7qjQu+KORQvsMUB2R1DMmvDsLR1bpSBU9qi/WAX1lydVf1hFg1YM7AWb/f8CeO6Wnwt6PjWvVI=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Ipjv6DOjB60QR4PdVQ4ZZ4SUJsPYMWQmGOONLIfhTzU=;
	h=date:mime-version:subject:message-id:from;

The Rockchip RK3576 SoC has a newer PWM controller IP revision than
previous Rockchip SoCs. This IP, called "PWMv4" by Rockchip, introduces
several new features, and consequently differs in its bindings.

The PWMv4 hardware is a multi-function block: PWM generation, capture
and other functions share the same register range, clocks and
interrupt. Model the shared resources in the controller node; only one
function may be active per channel at a time, selected by the
"rockchip,pwm-mode" property.

The controller can use the "pwm", "osc" or "rc" clock as its working
clock. And the interrupt is used to signal events of the individual
functions, such as the end of a capture.

Also add a MAINTAINERS entry for the Rockchip PWM subsystem, which
takes over maintainership of the existing pwm-rockchip driver and its
binding.

Co-developed-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Model the PWMv4 block as a multi-function controller node with
  function child nodes instead of a single PWM controller node.
- Add child bindings for the PWM generation and capture functions.
- Rename the MAINTAINERS section from "ROCKCHIP MFPWM" to
  "ROCKCHIP PWM".
- Describe the clocks as controller working clocks, and select the
  source statically via "rockchip,clk-src".
- Drop the Reviewed-by tags, as the binding was substantially reworked.

Changes in v7:
- Drop the function child nodes and add "rockchip,pwm-mode" to select
  the channel function out of the six hardware functions (default PWM
  generation). "#pwm-cells" is tied to the PWM mode in the schema.
- Drop the now unnecessary #address-cells and #size-cells properties.
  (Sashiko)
- Describe the hardware only and reference pinctrl-consumer.yaml, as
  the channel node carries the pinctrl of the active function.
  (Sashiko)
- Move rockchip,clk-src after the standard properties. (Sashiko)
- Add the pwm-rockchip.yaml to the MAINTAINERS entry, and add the
  remaining files to it together with the patches introducing them.
  (Sashiko)
- Drop Nicolas from the maintainers of the new binding and the
  MAINTAINERS entry; he is welcome to be added back if he wants to
  continue maintaining Rockchip PWM.
---
 .../bindings/pwm/rockchip,rk3576-pwm.yaml     | 147 ++++++++++++++++++
 MAINTAINERS                                   |  10 ++
 2 files changed, 157 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml

diff --git a/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
new file mode 100644
index 000000000000..f972927eabfd
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
@@ -0,0 +1,147 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/rockchip,rk3576-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip PWMv4 controller
+
+maintainers:
+  - Damon Ding <damon.ding@rock-chips.com>
+
+description: |
+  The Rockchip PWMv4 controller is a multi-function hardware block found on
+  several Rockchip SoCs, such as the RK3576. It supports generating PWM
+  signals, capturing PWM signals and several other functions that share the
+  same register range, clocks and interrupt.
+
+  The node describes the shared resources of a single channel. Only one
+  function may be enabled per channel at a time. The function is selected
+  with the "rockchip,pwm-mode" property, which defaults to PWM generation.
+
+  The controller can use the "pwm", "osc" or "rc" clock as its working clock.
+  The interrupt is used to signal events of the individual functions, such
+  as the end of a capture.
+
+properties:
+  compatible:
+    const: rockchip,rk3576-pwm
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: Working clock of the controller, from a configurable PLL.
+      - description: APB bus clock used for register accesses.
+      - description: 24 MHz crystal oscillator clock, fixed alternative source.
+      - description: 400 kHz RC oscillator clock, fixed alternative source.
+
+  clock-names:
+    items:
+      - const: pwm
+      - const: pclk
+      - const: osc
+      - const: rc
+
+  interrupts:
+    maxItems: 1
+    description: Used by the individual functions to signal events.
+
+  "#pwm-cells":
+    const: 3
+    description:
+      Makes the channel a PWM provider for consumers to reference. It is
+      required when the channel generates PWM output and must not be
+      present for any other function.
+
+  rockchip,clk-src:
+    description: |
+      Select the clock source of the PWM controller. The "pwm" clock comes
+      from the CRU, "osc" is the 24 MHz oscillator, and "rc" is the internal
+      RC oscillator.
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, osc, rc]
+    default: pwm
+
+  rockchip,pwm-mode:
+    description: |
+      Select the function of the channel:
+      - "pwm": PWM signal generation (default)
+      - "capture": measure the durations of high/low levels of an input signal
+      - "freq-meter": measure the frequency of an input signal
+      - "ab-counter": count edges of A/B phase signals
+      - "ir-tx": infrared transmit
+      - "ir-rx": infrared receive
+    $ref: /schemas/types.yaml#/definitions/string
+    enum: [pwm, capture, freq-meter, ab-counter, ir-tx, ir-rx]
+    default: pwm
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+
+allOf:
+  - $ref: /schemas/pinctrl/pinctrl-consumer.yaml#
+  - if:
+      allOf:
+        - required: [rockchip,pwm-mode]
+        - properties:
+            rockchip,pwm-mode:
+              enum: [capture, freq-meter, ab-counter, ir-tx, ir-rx]
+    then:
+      not:
+        required: ["#pwm-cells"]
+    else:
+      required:
+        - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@2add0000 {
+            compatible = "rockchip,rk3576-pwm";
+            reg = <0x0 0x2add0000 0x0 0x1000>;
+            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
+                     <&cru CLK_RC_PWM1>;
+            clock-names = "pwm", "pclk", "osc", "rc";
+            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+            #pwm-cells = <3>;
+            pinctrl-names = "default";
+            pinctrl-0 = <&pwm1m0_ch0>;
+        };
+    };
+
+  - |
+    #include <dt-bindings/clock/rockchip,rk3576-cru.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@2add0000 {
+            compatible = "rockchip,rk3576-pwm";
+            reg = <0x0 0x2add0000 0x0 0x1000>;
+            clocks = <&cru CLK_PWM1>, <&cru PCLK_PWM1>, <&cru CLK_OSC_PWM1>,
+                     <&cru CLK_RC_PWM1>;
+            clock-names = "pwm", "pclk", "osc", "rc";
+            interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
+            rockchip,pwm-mode = "capture";
+            pinctrl-names = "default";
+            pinctrl-0 = <&pwm1m0_ch0>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..48c06a37069a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24349,6 +24349,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-rkisp1.rst
 F:	drivers/media/platform/rockchip/rkisp1
 F:	include/uapi/linux/rkisp1-config.h
 
+ROCKCHIP PWM
+M:	Damon Ding <damon.ding@rock-chips.com>
+L:	linux-rockchip@lists.infradead.org
+L:	linux-pwm@vger.kernel.org
+L:	linux-iio@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/pwm/pwm-rockchip.yaml
+F:	Documentation/devicetree/bindings/pwm/rockchip,rk3576-pwm.yaml
+F:	drivers/pwm/pwm-rockchip.c
+
 ROCKCHIP RK3568 RANDOM NUMBER GENERATOR SUPPORT
 M:	Daniel Golle <daniel@makrotopia.org>
 M:	Aurelien Jarno <aurelien@aurel32.net>
-- 
2.34.1

