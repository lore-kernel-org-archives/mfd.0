Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898720;
	b=Wv3xdF7JyplmnGTUSCemvjODVt57U/8+eDrTGqS4e9LsdE0/DV3HPYsI7hov/JbfVHl3
	 dgQa/Ka3Kt2PXxYoNW+y+EsdLXeTBRyq1W0/0bTKMhn9IA9tExVKblaEafzX3JWf1sGY4
	 IC2OI5/SlunTME03XuNnDLY3n8+OeUGZQOwNWB3O54pIDuam1TuwW3XyToAua0bPD8fEc
	 Rud0eYu0YaNZg63cxTNeAblyCmXUoFCYWu2i2k+csfmEyIqxPElrHdYVBbycvMCthNL4y
	 mJkCmXaWccv4BLX2v5VF7hT6RpWHBW5FabivmZQkyRfl/dAFwldO4IPbosTXHw+6k7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
	b=mT/DKXGcoV1pJf0/ZOCAGajlLvJhehR0CA5ZoUBlO4aFTNonDKsN3I8B28GpscVcqQmN
	 9SYA95lhn2vcJ+TAYxYWNPIXDVYsKoFD8AEghXDTQ19QoXu0rjNWw5295kR5hXl885DTv
	 pHKS09oF5UPfr6H2yiVmJnsE0GeMdtkuCdnrfRkl4Zs/WKMfuPtf2vc+fO0v8Ry2rym4v
	 TRu3eE98I7Ws6PeNW3tUIJf+0BXthgwMkWRn4SGKoAknkw2szskOFpGDuKlkLE96qPp1R
	 TMuKObn5EzT6lWcgJI1hIQ++HNy4L++6VNZ/6y6nq1qLyWe6Tio1kDIkV+88lzrTDnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fyx3/v+g";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60887606A686
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60887606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fyx3/v+g
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71743cfafso53738065ad.1
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898720; x=1799503520; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=Fyx3/v+g4TKQ1SncwmQ3ZIpGbirFFiKvy9wpGoIdIm/qZPkKpbKl3KS0bYjuDvAbCu
         2MF+z6j9sEmHbFlzSmiPK1VohYwopbCFmwd783pHAx1/foxcMRtwJ7VMErUcClFsz6xM
         e2ok8yYWXLzUF4gR/yjWvBBdp2ilWu5HCT6lLr0mIxQjHLlBC5dITRm3xuOSjRTPVm4c
         NVv2vSXB5le/hT5E4lxBgpk7l3RHq5mVRe1lxb8EHKOkso+ImJif2e8kOekcHQ38l8WT
         zQIjuY5d8arDq9K5lDaxTzbr76gZ7/G2u0vfQRommUWw+B+piPYq9Pxe2jRvidp5D3iy
         wHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898720; x=1799503520;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9G1h+t1NNyp0CdRuv/f3ejGaTsQOVqt7rDka0EcL2I=;
        b=d855TFBmfdcc6pnF8oKxNpgFs+h4dNKUuNaVa6f8rJ8Wk7IudUG4aj1ZH/387mXKz2
         RWUlmHjj9AQW/tg0ZzYq47y5EqclKiioNAbpfrr6VSgjviJxC80GwuFck0i4CAEmOZR8
         lhFty6asnmp3EeB2n/K7ORCNBNvhMbQ0O36pdAhojB94N12pDpvbVxp187rptgcgljyM
         Mqn8pu0hf5JWioUXAihBCQg8TLIjc4nG/TTVMEl6uPd6YMLL9OtvCOsdTz7BuLUA6MZZ
         B3TaIqco7q0ZLHOahdf0h4BURFXo1zkKIdiL92I+rerLcpa6al2Pi5UXcKd4CAiS+vvg
         9zTg==
X-Forwarded-Encrypted: i=1; AL+hErFhWv2QbQmArehuyWrmWiWN6JuOYBmxUFxHSin43/bAhXNZwc1G65Hm7sYzPnv9NJ5viNg=@lists.linux.dev
X-Gm-Message-State: AB4q+uG1x1L5cTKVTyXLqpZoao3AWCch6EaDFysiNhyN14GzSF1o02Sd
	NErlfdZYW2tq0KxowVXJouKBSHjQ5D3JAgFUXk80Wtr+ob4TNL/HA0Pz
X-Gm-Gg: AZFdTZdzE/sdVFZqTZEwFM5zvw3N8nImpQ22bNaJB0ZLWMIjY5iTRXnGiWC943VDWh/
	ZBuxhQts0bXIgoIIBKRv+uWHrtkr65m2ip4YHuJ7TLh4nAh1ZyjGauLitkHVuumAQhnn9Cprkd0
	vnNdN8kJ9IcxQMZt06vMEGlrdILcxe8EwAV0CkJoc8GuwzciaL13G3zXc/9YN66tI4f7q3x+rXG
	AgneUQ8vWt/LEI570Sg1tafNWiInqDnq1bUUNl71t9qg/hMkNJnNW9dzlxlVp6vErqO8Naq/GgY
	zFb2sAYBLxs2A6WFt5AF1VejCQPoHHZG74RxH1oKhAbUueFITlhqgfaPTKftNag8jy2xZTcfeNM
	RdPZc6YtfHo+k/4H03rkkQmU+cL0QNIxyL9lf3uCSRuSRFKUcszxLa2xCSmJMf163Mh2cG5zLd7
	Fb20N5/0wWnh0hASuLMvasIpjGJl/hXxd3kMNqkjjHC3E0yLKuMc6CLIFEDFcPOMrIsSGmkS8Lq
	q34JbMuYy9Q0TlYe9yfeIrpIMIkD0QPn3eiJs/uId+1A4TszSZkn5UkY+CuOwefcPIQ9hHjrG4s
	j39V04Fsbic8wESkPpDugEqlGM2vz5+sF2SG7Ms9p69KJNW6nmTTKP3e3ccPXu659IcZsBEpHtU
	8+dO42c4igJrRto1m9ocyOV8z+KfN32XN/NWb6qFWj4THctGwDA==
X-Received: by 2002:a17:902:e84b:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f7722c9b9dmr288973445ad.34.1798898719467;
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:19 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Sat,  2 Jan 2027 22:03:56 +0800
Message-ID: <20270102140417.1204477-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

The BCM47622 has the same PMC3 Power Management Bus as the BCM6846.

Add its compatibles, and BCM47622 specific data.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++++++++++-----
 MAINTAINERS                                   |  3 ++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 +++++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 +++++
 5 files changed, 53 insertions(+), 9 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h

diff --git a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
index eb01797f8262..fbeea0a01e17 100644
--- a/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
+++ b/Documentation/devicetree/bindings/mfd/brcm,bcm6846-pmc.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/mfd/brcm,bcm6846-pmc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Broadcom BCM6846 Power Management Controller
+title: Broadcom BCM6846 and BCM47622 Power Management Controller
 
 maintainers:
   - Linus Walleij <linusw@kernel.org>
@@ -18,7 +18,9 @@ description:
 properties:
   compatible:
     items:
-      - const: brcm,bcm6846-pmc
+      - enum:
+          - brcm,bcm47622-pmc
+          - brcm,bcm6846-pmc
       - const: simple-mfd
 
   ranges:
@@ -46,7 +48,9 @@ patternProperties:
 
     properties:
       compatible:
-        const: brcm,bcm6846-pmb
+        enum:
+          - brcm,bcm47622-pmb
+          - brcm,bcm6846-pmb
 
       reg:
         maxItems: 1
@@ -74,13 +78,18 @@ patternProperties:
           resources required for system operation. CPU and PLL blocks use different
           register layouts and are outside the scope of this provider.
 
+          BCM47622 domain IDs are in dt-bindings/power/brcm,bcm47622-pmb.h:
+            BCM47622_PD_CRYPTO: SPU crypto engine (bus 0, device 1, one zone)
+
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-power
+            enum:
+              - brcm,bcm47622-pmb-power
+              - brcm,bcm6846-pmb-power
 
           '#power-domain-cells':
             const: 1
-            description: Power domain ID from dt-bindings/power/brcm,bcm6846-pmb.h
+            description: Power domain ID from dt-bindings/power/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -97,10 +106,14 @@ patternProperties:
           are defined in dt-bindings/clock/brcm,bcm6846-pmb.h.
           The PLLs and crystal output use a 50 MHz reference clock.
           Zone clocks require their associated blocks to be powered.
+          On BCM47622, only the PVTMON acquisition clock is provided, with
+          its index defined in dt-bindings/clock/brcm,bcm47622-pmb.h.
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-clock
+            enum:
+              - brcm,bcm47622-pmb-clock
+              - brcm,bcm6846-pmb-clock
 
           clocks:
             maxItems: 1
@@ -130,11 +143,13 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-reset
+            enum:
+              - brcm,bcm47622-pmb-reset
+              - brcm,bcm6846-pmb-reset
 
           '#reset-cells':
             const: 1
-            description: Reset group ID from dt-bindings/reset/brcm,bcm6846-pmb.h
+            description: Reset group ID from dt-bindings/reset/brcm,<soc>-pmb.h
 
         required:
           - compatible
@@ -155,7 +170,9 @@ patternProperties:
 
         properties:
           compatible:
-            const: brcm,bcm6846-pmb-pvtmon
+            enum:
+              - brcm,bcm47622-pmb-pvtmon
+              - brcm,bcm6846-pmb-pvtmon
 
           clocks:
             maxItems: 1
diff --git a/MAINTAINERS b/MAINTAINERS
index acaf7ac989b7..5c61a65f0645 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5465,8 +5465,11 @@ F:	drivers/hwmon/bcm_pmb_pvtmon.c
 F:	drivers/mfd/bcmbca_pmc3_pmb.c
 F:	drivers/pmdomain/bcm/bcmbca-pmb.c
 F:	drivers/reset/reset-bcmbca-pmb.c
+F:	include/dt-bindings/clock/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/clock/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/power/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/power/brcm,bcm6846-pmb.h
+F:	include/dt-bindings/reset/brcm,bcm47622-pmb.h
 F:	include/dt-bindings/reset/brcm,bcm6846-pmb.h
 F:	include/linux/mfd/bcmbca-pmb.h
 
diff --git a/include/dt-bindings/clock/brcm,bcm47622-pmb.h b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..53eece780500
--- /dev/null
+++ b/include/dt-bindings/clock/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_CLOCK_BRCM_BCM47622_PMB_H
+
+/* PVTMON acquisition clock */
+#define BCM47622_CLK_PVTMON	0
+
+#endif
diff --git a/include/dt-bindings/power/brcm,bcm47622-pmb.h b/include/dt-bindings/power/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..62ca88f27b37
--- /dev/null
+++ b/include/dt-bindings/power/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_POWER_BRCM_BCM47622_PMB_H
+
+/* SPU crypto accelerator (bus 0, device 1, one zone) */
+#define BCM47622_PD_CRYPTO	0
+
+#endif
diff --git a/include/dt-bindings/reset/brcm,bcm47622-pmb.h b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
new file mode 100644
index 000000000000..4d53f16b564c
--- /dev/null
+++ b/include/dt-bindings/reset/brcm,bcm47622-pmb.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+#define _DT_BINDINGS_RESET_BRCM_BCM47622_PMB_H
+
+/* Process, voltage and temperature monitor analog acquisition reset. */
+#define BCM47622_RESET_PVTMON	0
+
+#endif
-- 
2.98.0

