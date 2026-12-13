Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156282;
	b=KzgKbUIX8b+3ZaigVaevXmfR7/FOOiFwdyXJM3LKwiyNxeS3L2QX/vWgxt//yMSRC/DZ
	 3bl3sCZNjZpgAEYggibAMhYh+j6tepgiERgNbMeKejOZimJf9rI3FZ2/H07osXbUni7pZ
	 4hrptcK6HweB4x0N/mWaz0REYITXSz8XsJVLX4iQsNazmkdeCEU6ntAfSDfn7Rx+IyVHx
	 xjeh5suP0sWvYl8UzNURUEIh5jST+AiKtGXnN3yrBYKwp7S4lxBoNMY9L/EY+90/AJ9CG
	 i0lCJtbP60k4+FC35LKAxBhJG8sR560pGiHrvi8Zms80xg5UTHiIG6bzv5dmsRPPhxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156282;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qMDpnnqRF+ht50YxV22f3zS0QiOXejjSt22GQIJcDZA=;
	b=vy4zI7vSj8BSchjs175oCrJe9jTBiLy3bCBaNy9WSEvixicLLXgUb+gL5PFmv1sUi1bF
	 sBvr/MWkqp+j8pJ4Dn3VWrMWgHUzPlcCWEDWlbMeb3CNMAy3BzSYaUDUXjvPH8DpXuZzQ
	 U9iMs0BE3iXljJ51FKQUPLG6vG4XfyaZ1yqLymQsZmVPzYCTP03WcoqKr0IGxNBtYYvwc
	 eP1uEJa2mft5YETo+AB6uFS79SwTy3omMWjEgtzevZa+mxMuPDsehe2FEdY2VclhXti3w
	 WW7tY17w8sHwhBPMA1qQx5GjRtimNE3BIGWv6EtmKX+IlMEpgkbMw0QliaOb1YVdP3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5032A60A6F55
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5032A60A6F55
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so3506405e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156280; x=1797761080;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMDpnnqRF+ht50YxV22f3zS0QiOXejjSt22GQIJcDZA=;
        b=LVvqM4QUYrJc5QkN1790ssHRWHryOLhp3atuuH7Wsy0u+6Mqbp2TkT5PQJMexWkwCG
         D7MW17R+g8KzqQen4YkzRuN7mn6XIbJ94NX26dvlKQPRq2KEgdIJMOI059hx53dK0UyZ
         vkazpzXD5Rr47P+Z4FuUu5sK5sqRM8erJw1inZF4oxAn2Za/DH7wWuoRgbtv1ELVnTKh
         755kt9Y//y58KbrGdKMOMn4W461hh7Y0Fr+Ddxjo5r7lgUqt4Zp/cTi3iT+FACfiJhx/
         Yg3upyDmk8zEumlD849MzQ5m0B5EJQvSjDhU+5tKEtxxzAJK3JXDVHszT7Tc8QagihwD
         myxA==
X-Forwarded-Encrypted: i=1; AL+hErFCF+AhBlcgvqf8jotEdQGOTGT+iDIQ73hTI+HeD/OwRa1sRKIVroWfNlE7xh12oooI3tc=@lists.linux.dev
X-Gm-Message-State: APuU4Z8r5nLoXITmr7SSdnyVBxqzNBgyuuf5YvILB6mTDbzfUERGElEQ
	X4gK4l2feC+gLWsDYl11WdgP2CUnO/NPWTmyQrbsLoQNPoxbCx4APeiH
X-Gm-Gg: AZFdTZeTKuA4SShwNSI5C19Qavhr/o9h+lFev0XkC3mxFKeMCSaMcpZ6Pb7nYJi/cqY
	doaBtZEBIkT4bhVwFqMa4Fpl60L4GcTLPMkkqgJjK1MbJwo1OgERlbH99beHPQKR7BeJ3bCat64
	5ZQBdm1NX3Cw0uxK4A/X0tAo6CT9edhM1CBww5SMtYE1CZrZXykDhxiTObd4NO/COy3OHKZ2QNd
	5cArBTSKTGV/agVpk1tn3idMOlSEu/5Aztuiup/NPGfkbwJuawEECl8xBK/hPyXGthcxWqTJf60
	UjNqxyLsqZuE7K5PWaTeo0bPwoIoluMLRLTugszdhaTuwuHm4FvC6w+FBk29gOUmzylm7mfQzwc
	K3CIZhNa4zr2+arEPWrChYbb7ktRc1UrSQQtxt37xJ4yL4GdVh5wBY6rYi+qZX/FM+wfPkg3HlA
	bVFv69xJtVKk1HgEVhI5QZnhZG35k0Vi+NyzAQD/ecOoUfOPL+kmL1EXBgpj40y0Nn1ar5H86pQ
	0OZj7tm2+kCK+PDkqTKa9GEh8KLQEEia9tBhMlffJRJ4vEI5BRyziNAk4fuFhNIUC5pJRswWjIe
	j3+j5c0bERbCWBu8G7PtwHwdM6ffQOoO+yEcu7HYdCuMdaeQ7Zn2dVABg6baoMN1H+A5896yQj8
	wo/MBZm/wXZalyoMSvUJXLBwxj42/C03mB3ChdfEzFo/sqQ==
X-Received: by 2002:a05:600c:8b21:b0:4bb:6f41:39be with SMTP id 5b1f17b1804b1-4bc3688acf9mr63675855e9.15.1797156279743;
        Sun, 13 Dec 2026 02:04:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:39 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 13/22] dt-bindings: display: amlogic: add the T7 VPU and HDMI TX
Date: Sun, 13 Dec 2026 10:04:12 +0000
Message-ID: <20261213100421.907799-14-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The display of the Amlogic T7 has no binding. The existing
amlogic,meson-vpu binding does not fit: the T7 HDMI transmitter is not
the Synopsys one of the G12A, and the clocks, power domains and encoder
routing differ.

Document the VPU and the HDMI transmitter in one node. The transmitter
has its own register blocks, so it could instead be a separate node
linked by a graph port; this is still open.

The secure firmware selects the video encoder that feeds the
transmitter, so the node has a phandle to the secure monitor. The VPU
secure bit is in the system controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/display/amlogic,t7-vpu-hdmi.yaml | 179 ++++++++++++++++++
 MAINTAINERS                                   |   1 +
 2 files changed, 180 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml

diff --git a/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
new file mode 100644
index 000000000000..748614e7fa2a
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
@@ -0,0 +1,179 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/amlogic,t7-vpu-hdmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 Video Processing Unit and HDMI transmitter
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The display path of the Amlogic T7 (A311D2) SoC. The Video Processing
+  Unit (VPU) reads the OSD planes from memory, blends them and sends the
+  picture through the ENCP video encoder to the HDMI transmitter. The
+  secure firmware selects the video encoder that feeds the HDMI
+  transmitter.
+
+properties:
+  compatible:
+    const: amlogic,t7-vpu-hdmi
+
+  reg:
+    items:
+      - description: VPU registers
+      - description: HDMI transmitter top registers
+      - description: HDMI transmitter core registers
+
+  reg-names:
+    items:
+      - const: vpu
+      - const: hdmitx_top
+      - const: hdmitx_cor
+
+  interrupts:
+    items:
+      - description: ENCP vsync
+      - description: HDMI transmitter hot plug
+
+  interrupt-names:
+    items:
+      - const: vsync
+      - const: hpd
+
+  clocks:
+    items:
+      - description: VPU interrupt bus clock
+      - description: HDMI transmitter APB clock
+      - description: HDMI PLL, five times the pixel clock
+      - description: VPU clock
+      - description: VPU APB bus clock
+      - description: HDMI transmitter system clock
+      - description: HDMI transmitter PRIF clock
+      - description: HDMI transmitter 200 MHz clock
+      - description: HDMI transmitter audio clock
+      - description: video clock, the pixel clock
+      - description: ENCP video encoder clock
+      - description: ENCL video encoder clock, which drives the encoder timing
+      - description: HDMI transmitter pixel clock
+      - description: HDMI transmitter front end clock
+      - description: HDMI transmitter PNX clock
+
+  clock-names:
+    items:
+      - const: vpu_intr
+      - const: hdmitx_apb
+      - const: hdmi_pll
+      - const: vpu
+      - const: vapb
+      - const: hdmitx_sys
+      - const: hdmitx_prif
+      - const: hdmitx_200m
+      - const: hdmitx_aud
+      - const: vclk
+      - const: cts_encp
+      - const: cts_encl
+      - const: hdmi_tx
+      - const: hdmi_tx_fe
+      - const: hdmi_tx_pnx
+
+  power-domains:
+    items:
+      - description: VPU and HDMI power domain
+      - description: video input clock domain 1
+      - description: video input clock domain 2
+
+  power-domain-names:
+    items:
+      - const: vpu
+      - const: vi_clk1
+      - const: vi_clk2
+
+  phys:
+    maxItems: 1
+
+  amlogic,secure-monitor:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Secure monitor that selects the video encoder of the HDMI
+      transmitter.
+
+  amlogic,sysctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      System controller, which holds the secure enable of the VPU video
+      encoders.
+
+  "#sound-dai-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - phys
+  - amlogic,secure-monitor
+  - amlogic,sysctrl
+
+allOf:
+  - $ref: /schemas/sound/dai-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/amlogic,t7-peripherals-clkc.h>
+    #include <dt-bindings/clock/amlogic,t7-pll-clkc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/amlogic,t7-pwrc.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        display@ff000000 {
+            compatible = "amlogic,t7-vpu-hdmi";
+            reg = <0x0 0xff000000 0x0 0x40000>,
+                  <0x0 0xfe300000 0x0 0x100>,
+                  <0x0 0xfe380000 0x0 0x1000>;
+            reg-names = "vpu", "hdmitx_top", "hdmitx_cor";
+            interrupts = <GIC_SPI 197 IRQ_TYPE_EDGE_RISING>,
+                         <GIC_SPI 204 IRQ_TYPE_LEVEL_HIGH>;
+            interrupt-names = "vsync", "hpd";
+            clocks = <&clkc_periphs CLKID_SYS_VPU_INTR>,
+                     <&clkc_periphs CLKID_SYS_HDMITX_APB>,
+                     <&hdmi CLKID_HDMI_PLL>,
+                     <&clkc_periphs CLKID_VPU>,
+                     <&clkc_periphs CLKID_VAPB>,
+                     <&clkc_periphs CLKID_HDMITX_SYS>,
+                     <&clkc_periphs CLKID_HDMITX_PRIF>,
+                     <&clkc_periphs CLKID_HDMITX_200M>,
+                     <&clkc_periphs CLKID_HDMITX_AUD>,
+                     <&clkc_periphs CLKID_VCLK>,
+                     <&clkc_periphs CLKID_CTS_ENCP>,
+                     <&clkc_periphs CLKID_CTS_ENCL>,
+                     <&clkc_periphs CLKID_HDMITX_PIXEL>,
+                     <&clkc_periphs CLKID_HDMITX_FE>,
+                     <&clkc_periphs CLKID_HDMITX_PNX>;
+            clock-names = "vpu_intr", "hdmitx_apb", "hdmi_pll", "vpu",
+                          "vapb", "hdmitx_sys", "hdmitx_prif",
+                          "hdmitx_200m", "hdmitx_aud", "vclk",
+                          "cts_encp", "cts_encl", "hdmi_tx",
+                          "hdmi_tx_fe", "hdmi_tx_pnx";
+            power-domains = <&pwrc PWRC_T7_VPU_HDMI_ID>,
+                            <&pwrc PWRC_T7_VI_CLK1_ID>,
+                            <&pwrc PWRC_T7_VI_CLK2_ID>;
+            power-domain-names = "vpu", "vi_clk1", "vi_clk2";
+            phys = <&hdmi_tx_phy>;
+            amlogic,secure-monitor = <&sm>;
+            amlogic,sysctrl = <&sysctrl>;
+            #sound-dai-cells = <0>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..2e1279dc9eaf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -9086,6 +9086,7 @@ W:	http://linux-meson.com/
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml
 F:	Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
+F:	Documentation/devicetree/bindings/display/amlogic,t7-vpu-hdmi.yaml
 F:	Documentation/gpu/meson.rst
 F:	drivers/gpu/drm/ci/xfails/meson*
 F:	drivers/gpu/drm/meson/
-- 
2.56.1

