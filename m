Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611996;
	b=jX5OFyhAU+giIZxmXwqHXej3t7S6IYr4fahzWsGGt+OyGPAvuPcXLNKRbT3uI4ZGN3pK
	 FqkmGcrMaM3CrF76gslepayvQw1eNh4hYceIqar0oyie677yvPflNnqpRwmGAppMRGYVF
	 E78EkCcBfIIZZXb6FAortYaq2r20YAsmqlxWCIjcuUmfirza3PdqVWn3QRju7lyGXSreW
	 EvEYKSuFkx+AnPnBCcIoRv8SarQVZ/BQaLR7Ge21QIqJs/JMJYPdAqy2/Jf4C4KVj7kIO
	 MjFJKVTTnymhyJokStION3IUV0f6AhwOg6hKt1DHgZnq4bxBkEEIyblx+x8Dgp+PubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
	b=H81iXSW8kaji/7oo2atzr7WFuxkRKIzqopOm+qwHDys9rKFXJVmPvaoAzoVRbhGkK3RB
	 EyRCIzDD8vE/LT9A8Kh5Z1WbuoppbBghhCzEY2iFcvKBca5e7oRl5CTjPh/N9SAsP7vL6
	 0UrXdNQHQDntUqmuhBcH7vFktBJaggBigx72Prvil1FbDktzHwFlaCgVJZOkMcWa3OCtw
	 Fx5gf0kSudNeAOYW14CnDziCTP9aHafdNqzA7oQn54wIV07DTvoiBDuOrMZTob7mjjeKU
	 9vwTi15HMEMZjjyJe//D2cqlFynSdaJx46lcyzDY3HRkGt/Ldx+ceVM0mHbkqN7m9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ov15ZTbo;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09D0606A6BA
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A09D0606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=ov15ZTbo
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c526cd606f0so332419866b.3
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611994; x=1798216794; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=ov15ZTbogFYrEZwEZwk+Rc3dfTwzSS/kkzJcIJJXmXzKCQD58bK3hxz1Rv7fqUR1x1
         q1mGgVQfi4D04uvRFY8nQXagR7rj6tZzIVeLaEK+n7XEgQNap/+6r40px6okdUaWMZUZ
         9MFNyvUohH2yetcbugc6Uq0hTpnz/Ty9/DjPXQeBFhdAdNZIE5acrB3NE4lUEKdtaPKS
         Rz1tHx/+sLnycKX/6xx+0eqBNqHNDJvy5NJatgEYz3u3CYG27j5kf/+Aqn5t6rg+gavC
         OIAm3Kxi+MFgKEiaDIrBF/eBT3pbVKDHjlkm9xFkMv4dlJJ0MF3bqD5qprPvWVeLSRN+
         NKEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611994; x=1798216794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVqVmg35pf6pouubz3OJxYwEu3wLbl+h9jt+jQvNie0=;
        b=PUEentoSZXfqrXSBohT+lYQH2tKuhcjHSVQth2VHJGjpjYnpdkBN11iV/YLVmQ3hQ2
         xedPFZOi3HxsU7MmAgQyWWBlELUSnmow1YInDUXnbs3vwanep1JFcPEYerJYrZiqg28f
         J9AuMwPpT1ZS0WLXnFxnQf+8HRRVp2fd5TI/Jl5Wy48H0LeE4lQdvEMopxQRuvmPzjqG
         dnw6G+A+GSczMO6JehIprwWoCzPoNLdHm1M+4U8U/hHj+XoDhGAoPEFt5IHV+pncluW0
         MMAvOMbSOF/g253ZOg38mclXbd+ocSwo0KFKqqJmf9z6vXjqHyfo+2tRNVHPKafdgZf2
         ZBjw==
X-Forwarded-Encrypted: i=1; AL+hErGDuAbkwuAGi4PkpRftNwQfSvMPU5RsGvkbCQTr6WZXOfI+LohtFwgibdYRAoZBiIhcCvE=@lists.linux.dev
X-Gm-Message-State: AB4q+uE8IvVQf5NIxRZGLdFIi7om4u/VGVGjJnzKPdpLZ9jVYXNVMlX/
	Loq8awTws86aHowDlqsdoS2q1m9PsWSFf8gjzqB4UwJWxLFpVhKgDF5o+1IL6OLuXw8=
X-Gm-Gg: AZFdTZcYLtQwcS9CeBbobZWjgyRaRii9ESgTyoPh28ts0IEIWCpzYoVvg+3GOPV2lsc
	qvIRMCJ9BiVT7QxILP7NeHVaYJNLttICXYZWvrYFjgooqMngya4Gdb7b9Pq/avUQSclnrpw5Wew
	UZq0NSItmQk63kl7SFLnYBvGiwwmiweVxIpcsPUhmrdO4FiJWBrA7/a+Od5PtGTZ4gC0W+qS81x
	F9lW+xugnqa2jkInMBmsFGsEH301QOOiyMI5yU/3uN+FjuToZEY5UjqUjz2BGaTOC4EyPCAqtMH
	GE/B31EllSznG+FR8UYIRTqNRAj8lCpLOMaxgMvgd61RkA/GuZJsFi1s/b/HQe1eDSkSw9dQg2/
	+bPtjokr+pwxcMkH/uZI04B+4T9Ir9SN+nCWHCfE1bzgf/DX7mejT5nL5qCN7imvRC+gWYAc6xR
	AuQbcaKJofjnYxN1bQD6okq9TI16vrXfv1Rb2APQQqizVVKWc665PObkDw7Pse8H2kHpLuNSzFs
	+fn9Pv4mJdtnCLMoN5rJyFsmmbALSqwyTavUfeQCe1/R7emVz6GsbMfdMyhsMZdAemmLuH0JGFE
	uaCoNEXmR9SLXBtIj4W2ho04r+TNLbEU/12UJoDGRxjFRGFg2tA/B+K6+CT89B87yQgwfYs3ulH
	xSCBo6jR8of0xb7oGGG4M6DWTNiMy
X-Received: by 2002:a17:906:d54d:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c56a3525c4cmr431805366b.12.1797611994077;
        Fri, 18 Dec 2026 08:39:54 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:42 +0100
Subject: [PATCH 4/8] dt-bindings: display: bridge: Document Pixelworks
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
Message-Id: <20261218-px8618-v1-4-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=3412;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=k5q4C5GgfGy3u0XK5u/jvQXRUBTtl7HuIvKZKDvQO0E=;
 b=+rndeqWwyELJtpafv6MUNDW62r3KEEVJUmIvYav4Y7OZvJYaKzLtxKnMw4sUyPUFiNhMFfwf9
 89bR6Eq48h6DVPFytaSBgBRAgWDhoo2R21GgQhLAuey5rXejU1P7lw7
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The PX8618 is an IC that sits between the SoC and the panel to provide
adaptive tone and brightness, color accuracy and HDR upscaling.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml b/Documentation/devicetree/bindings/display/bridge/pixelworks,px8618.yaml
new file mode 100644
index 000000000000..bb7616943cc0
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
+description: |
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

