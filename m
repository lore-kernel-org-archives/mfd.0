Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704854;
	b=zMXHCxmCaf+CGIHHwt0IMS7gFyi63mqY62mYCzfdg9fLS+cG+/3CVOMPy6L5fwcw/g6K
	 ISBPye/cqCtCRPDmJiGh4h8PxTbDhNlGXTFlQf0wv0e9IIrVcLZ4m5UJ/Y3Oj8IkI3PUw
	 1j8ft+nAbz0IppE8rBVLZa2XZE1/1drt+xYpSHckvepqg7USItgK1omlGtVeaqbMDeHTo
	 lpLBLtnztAuAYldojetaTqhLjmHimoJ3GrRjXyKOf65CmXJtcI19yCVdT4yKVDnn0IylT
	 JDB6LmAFcZuLNuNTiCcWNVpWF04zpefB9CApOidtWljYYkYbmnbgS7y3ry2ZH4TXxIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
	b=m/BFAq3hnSsU8FZPBCgF8OgfwOSBy095BjQKMMop84Zd9vn+dTRf0D+CQc7jbs09nwKP
	 aZ2KsGLvRvH8VWSuHoKQotrEYae2Y4qtL8/R4VakEHHOzco0FLS1rods5wlCu62QNF6ja
	 gPWUQijkLLG1nHR8cWeGewNoj5o9WsEs2sSN80ksMNLVx9C6gv0rO8oH3cVnaEIS/fT7w
	 ZHsuPkHMp7awdJIYoyWVXEc43D/q6Ah1cCEpK+4lNCU/ERNmIE4FEsCtF/iYJkp+a3OkZ
	 ZynXkBbJ1cOzU+heOH8+br8ewWCFdYA0Wx/i0jb3GxP6AfVZUhbtW1gAMphbM5vo6bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=UOQMCnrG;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06CB606A696
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06CB606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=UOQMCnrG
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso8814891a12.3
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704852; x=1799309652; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
        b=UOQMCnrGGDZzZfLo4fsshrfAXJ8tr18ik7Z9rpwwsKUCEGSVe2e4sRWAHfMi3vVL5z
         ddiltlraja4uZy5PNjzVRhxnfbgvNrtV6Ewa4YJ3YDw30UY5HYmVhBrywV40ZgaYaSd2
         zg1zFa57iX131W8jbN/mSp4OjCyCf/F47eIk+TBHxq1uoTOdGhsY8URdxCzjYXIC8xWN
         clB+McDu+d/JAI6PnO3QxYOn+wKXt0AO0XGDVlKAYRLCRiGSEqqVTjcPRgHq+hTjc5ho
         FJzq7NWLyCaF4ryK/VhUA0jlIJG7qqaZMPyTCckM1bUNnHUSdqGGqNc78jDn3WNFWT6t
         THXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704852; x=1799309652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=btvJxy7oEoE1h0OnRYQJauh5BFLWY+1qaPEmMi3wEYs=;
        b=fm30CyBJTpTt/yMA1xx3USAVgweCZ9EhUUNa4LMHOVAd2W+D3M/l7OnUocMN0Uv97M
         jk8C+2AAHDsLGAJd6UfwtbZhiiNrVNaF3iWhZoti/SZRbAGfrIgHNTNlKEAWsTu7pl9v
         qQcqN6EFeF45fEBkZ5C6aAJcZ7n6IjRC7qTJaEUTpZIT05vCUZQ6lsOXkUrQsgHuj897
         DMp8tdrTLoyJjWdxaNujSWQem+j0czbFAhSQg3aFTwR37+JI/SjIasV32YK5DV1bD099
         YEdUr5WbMfTi6tn6j+TM2xLfj7tOfvUK7K/B4UEUhuDRaRELcctJY4DoLXcWfh83a9fH
         ndPQ==
X-Forwarded-Encrypted: i=1; AL+hErHESRqt2QHrDxOI/CILsY0SRkMZdtdZZYoaa5PmTnyPu4hTB4qD9cmhspA12jn5WejNW34=@lists.linux.dev
X-Gm-Message-State: AB4q+uH7vsHrPj+oOVx5k42Ta1W/Iz6aCV2Lp6Vj0ZDBadxZEJ0KTLzs
	LxfZxgBWO1BCy1ei6mKj3N+RRL9QGp4PiXzBbCY2QJA8IFjzJeMnL6l+pjcwqCGy0SE=
X-Gm-Gg: AZFdTZfzGDL9AUcvMSuQw/n6GIV8BUpM6T55N4u6hMUKQGTVwUU3ZVjAlByS1d/kuxM
	72XElDtnX93qJlkVSoJJKVrO17L1lk5XrfdjapCYrei0gge2zfg3BIPiB+48E3EZ35vGrDS7VW5
	dyoxiHwIpw6JTkFpFtf5jiXvuj9u77QZqis0+90hxgIkQ+2KqAM1WIjmKR/nzPIqcbWcK8JiMVX
	epIfBKSjhVYPRF+TLEKTgp3kfWsSOTVGW4mIZZt2gqXnooIka+3bGQSMk7uneXLjevHZ0/Gu84H
	5WqDvgI5/85Ogr2esyWIiPe0c6G+x+HR9B8hjoGjir+HxbxToTgsP+CZovj0QKZvfqxFT5OihbA
	/MhNvzNW/OIH4qnIM+UM82WdBAe6jZw5nZ459tYvmAwmk5wmvzZneGsVwRt1CRzNy6OKt8w7Hsu
	LTLPVoUZ+PDchFo5w8QrCfP+ArCloaQB9pJzXRI6f7AN65sYjFtpkD2PKT4peaLHMiQ7+fXrpal
	XbTYhrkIUXwtHrObFXrBHtprc5a6NpOuFvecuT7NSPvIm2/N9p2tjOSlZxALE6c9D9xp80jPTpB
	+SQxdiMcbn4r/CRJClPwFsu6NVNEcmUgarWt5dgbKL/CEClD3jpeel/p0DedEdtnXbtBs9gJkiV
	MeS5h2DVwZi9+yQn2RPi5EH+cmgzojYAtW7ntthjNYuNXEYX7jCs/AlN4F+w/vXCmv5YZ2Zk=
X-Received: by 2002:a05:6402:a6cc:10b0:6e0:c64f:7ee7 with SMTP id 4fb4d7f45d1cf-6e0c64f810bmr1447801a12.24.1798704852239;
        Thu, 31 Dec 2026 00:14:12 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:11 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:02 +0100
Subject: [PATCH v3 4/8] dt-bindings: display: bridge: Document Pixelworks
 PX8618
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-4-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=t6DmSFlB1U+CMAz9SVQvs4kecGpKJrPOkNg20a7gnBw=;
 b=TuLY6OKPJ9K7rJM4NXbE7wBPb2nCMwyt3leie9R9kbvj5o+0flo0hmdfi5qScW5cJ+QgUhYP0
 bScQaxWz+I9COaHsB2joKKyUpKtX1ujRidyqdIPs/r36LON/NWLmzFy
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..34334fcb9896
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/bridge/pixelworks,px8618.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Pixelworks PX8618 DSI bridge
+
+maintainers:
+  - Luca Weiss <luca.weiss@fairphone.com>
+
+description:
+  The PX8618 is an IC that sits between the SoC and the panel to provide
+  adaptive tone and brightness, color accuracy and HDR upscaling.
+
+properties:
+  compatible:
+    enum:
+      - pixelworks,px8618
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: Clock connected to XIN pin.
+
+  reset-gpios:
+    maxItems: 1
+    description: GPIO connected to active low RESET pin.
+
+  wakeup-gpios:
+    maxItems: 1
+    description: GPIO connected to active high WAKEUP pin.
+
+  ready-gpios:
+    maxItems: 1
+    description: GPIO connected to active high READY pin.
+
+  vdd-supply:
+    description: Regulator for 1.8V power.
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+
+    properties:
+      port@0:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI input port
+
+      port@1:
+        $ref: /schemas/graph.yaml#/properties/port
+        description:
+          MIPI DSI output port
+
+    required:
+      - port@0
+      - port@1
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - wakeup-gpios
+  - ready-gpios
+  - vdd-supply
+  - ports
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
+        bridge@26 {
+            compatible = "pixelworks,px8618";
+            reg = <0x26>;
+
+            clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clocks = <&pmk8350_clkdiv1 1>;
+            assigned-clock-rates = <19200000>;
+
+            reset-gpios = <&tlmm 40 GPIO_ACTIVE_LOW>;
+            wakeup-gpios = <&tlmm 43 GPIO_ACTIVE_HIGH>;
+            ready-gpios = <&tlmm 47 GPIO_ACTIVE_HIGH>;
+
+            vdd-supply = <&vreg_px8618_1p8>;
+
+            ports {
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                port@0 {
+                    reg = <0>;
+
+                    endpoint {
+                        remote-endpoint = <&dsi0_out>;
+                    };
+                };
+
+                port@1 {
+                    reg = <1>;
+
+                    endpoint {
+                        remote-endpoint = <&panel_in>;
+                    };
+                };
+            };
+        };
+    };
+
+...

-- 
2.98.0

