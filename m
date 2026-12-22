Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949947;
	b=V/F2XyL5LuFGGLVYui/yHH7vZzXlwC/3+kdURo7x4Gwa8/qyl/5OqbFlVpFbkixfKsvB
	 hf3Zte4RhGE22gxaT4bpcbV+BHCc3SHwrlkHyCnyivfmRhZuW3pLkIlO6gCPaYLCayBqP
	 G7QsawF4UkV+jEeItR+lVCnfiPbCje8BhCR2YpjUjRPp1Fo3ycKhS2KhZjfVmKAC1/ZSA
	 1NEk89a0OVRHvxIMmcWFeJcYSAh3qSGpTjtIqHLHe+KgXBelomxQJ2NZg/9qCrKqTJ08z
	 SOVU81DLLCX+Yuqv/LgUp/yX1NmQITxZza+Rjl/rIKVOHqZd1lRlV/AYU30fIN/CthQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
	b=3WgL64ohLIN5i2BBOP7oHjZk2eFXeZ6sCGv3Rz9H8K6xc0wc/n9S4S9u2WDcvYKauaIA
	 FXZjSGIxGC62hV0uvQ4UGVGcpK+CgV7q6a7MJSGEidngatxpvrwWvI2acuC6agYB/OGoI
	 eIOxD+FFgozqZyVRehf75phZoTxBYyA903Y6ZymI2+vfCr+x0BgqHYoLBWyPWnS3focoj
	 y7lKWlpMgxDDw8KQoWIA3YvY9HyTimB7tRLBPM74bHSIMonPl7O/EcMoBfDJbMlbRtuhP
	 UdJTuoeKsWIWlt9r+VqeUo09l2EWgZJpm+CYZ1/w9rY2hDyzNuNx5RGmzsthsaRlvZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YMsVUwMn;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52152606A6AB
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52152606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YMsVUwMn
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c598e30a5a8so132263466b.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949946; x=1798554746; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=YMsVUwMnqF5ixs3FfCB41Wda3MMdtKFr/fOAnCpf3iDPMErpBnBHcbm6FQr0xF6Eht
         xO4reXNIfuOswjwJGZd4vcLqn8+9YmI4pkj2sYXtav2aAoq3oLiwsl9ng+i8rBzpIWju
         Io+h5px+HmRUUCkeVWPLRWs+zKw35SEe/7189sU9zh/eopYxnE2RWTsx6FmMF9k7lSxp
         UQZzBMggmk+hSS9tf5ARcMyueMYkk2P71l/JrKL5PRTwKGJfG5Lqs4bhtQNaxrs+0Uiu
         E/3BbTt+Sw0DwldHtmvtQPaPvgiWuK/c6zml01wCgO7g1Uiv1HLg8JVOHMJ3xnUPhsAm
         lhEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949946; x=1798554746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fF4sHlNBiHOEqBJ8SZtqFfSwL21M974AoO4U1+gpvlk=;
        b=XrI9HRC2rvMahbf6/2Plctenfc0Hlvy2lmZGXYUdkgyEyH7gJ2xwvH10aD4ZgeB0d5
         XlGZs7o7yHGO4qStHVkXbtlC9YNFj4HZ5v1U7uQmNgVeTdFTp97wQEvfIoAL29bFbJIJ
         bnSDCN6G07mn5cQQYaNsk3g7WnU8r/5ih8OpfqOjGDAyYszaWCY/SdMG0sH/WITgWHBd
         CD4kNMMCQTq9wJH6mIvmGB1QP+i7HglrFVZ5WXnk5KxjU7g8TaR0Phr1IInV9CgJYuaK
         pXkMzw7eTeVVBFP90OWLa4hx+ZzlsLHWWoRIJk9/eEfW3dh0R+OchbHRjCJFk6KVuY8G
         R93g==
X-Forwarded-Encrypted: i=1; AL+hErE8HUOxsmB/j5wFWd9rN90IpK9+wPRJj8K1vO6K1tHFRlqlBONtYhv3VS1nY67K5kMAktA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEBIQ9YL9VqIK3F+BCTkDl8KoDG1YBGtkIs2obf5x+yGgGW7jVK
	OH4zH4nQ381BPCS4vIJGwFYRBWjrv5Rm4Ln/feIHtkfEx1CswgYP82a/aXJ2ygAhPXE=
X-Gm-Gg: AZFdTZeNBPP8g7d/gVwHG+t7yJRA77rCEtOeupe5AzQSB/RYmei7W5iGGsg32i3Q8+G
	LEGCGhIx7SR0nPNP3a8vkKU+XaygsD9HmIElNDbDdVY3c2jjp5ZE5UIfD6RiGTnFs0i0j8EdIhg
	NpTWG2QIvZkVKjO0Bv5jKmmxhEeA5MYWDbkG/QI1XRgSZYdS/Yv7oEWNzmV188sRIxATu1xjity
	CbonnnRyE8MrA8yOwNu9mCYtnhmDPxAB+fRb6hEu4UAfZFz0HmnLOeIPG1CoKTwQLUsyWhY0Ehl
	bNBEPfFdFAbPj9jh3Q4b55lyXR5zDzPF2F0G6HaFBFyTD7BGTW71yYWyCLgAYxsjJRmKd31YFBj
	geQE+tM8lrF+mVLcvzrt1d6qH5yV8NbgNGT+EbYBbREAIjih0ctNfN8qZ90WvvKF4mpDIQERsKn
	Rgb8jA06QsJPAAyvON9pFLm1t1w4smC+UwbFCjnWRZM7LtQofXBfp4nOOkBWU2zpkMNE3pwhp9m
	vFX7FGc2VdT762VoS8eJDxDuBMo0ab99TlscQIIUgis6ghqFhpp3k+7YNriGEeRhQ3GlKwEkyNi
	Z47Zmb4qAr8aLS+Vsib4gbv3JErWEFmQMJDLWb+STi1jjN8J5zTHsEr22CvgZp3Ne4bnkQZetTf
	ZytwpRKByjZbpEqTF6B6Zm1OPTLmS
X-Received: by 2002:a17:906:478f:b0:c56:bff3:7741 with SMTP id a640c23a62f3a-c59ea923795mr166164866b.44.1797949945676;
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:25 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:19 +0100
Subject: [PATCH v2 4/8] dt-bindings: display: bridge: Document Pixelworks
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
Message-Id: <20261222-px8618-v2-4-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3483;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=IyYf3RBIUB008JijrECAvqNTttiKCCR64IBkbhSCW7s=;
 b=sNmATVcfZC91lX6iZawW6OECB6P2kPPiluSSucy76K8VSzMuCegN/76njm5LTqozRfomaOJRy
 Wcr7nsc04ADCShcX5jN60FS4TFr+lL1R1ddKLEnorE4YoRFkr4n7Nio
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
2.56.1

