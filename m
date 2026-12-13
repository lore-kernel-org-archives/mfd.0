Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156272;
	b=m6KYi0wvgePPEOy0cWaR1zehzpQrY2MMbW8Vdf7QzH0v+USUVeTl3BzPHJ4iTvbBLNtk
	 JLKojMrtHcnF7f06CH5rjHXMO3BDS4URx/wMLJaE+fy8eZ0HjYKnmtFoG99mU5lFg8rhV
	 39lahgGUC4r7dD4ykQZZCTrbYuk9zGZ4t1z3YbIu1KPr2SXHh8xz9KvryPzcEA0xZRK5Z
	 cjqnhPhYnFBW3ZtlasEtsQkpkK2M7CdEZ3RGMt0xKNmVHFRT5cybDBOJsBV0VF10AJCKi
	 8MNEWomZ9w1pKEiI9zX/z8OwRNRmTRGUBhW492RKn0tUse6yGN37JKzcRuZjHWrKbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156272;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
	b=rc2l02cDKpYJBIVB8loWmCcY6hMPbnO2gK0VGg/EjLeuR+LGieJLV7kttcl4u0E1dgFn
	 r2/iW6CQC40HK8cD9gCLcu5CXtZy3lTkIYAhoLlB70CrsCDcAVoWp8mc0ao0qIYcOJREw
	 4dhnlyxZqJy7n6fe6zRxB7JcZBlEeQe8xT9EBWXia3BbpMrL/p5QhBHSZLjUH5t/1w+Dy
	 hRXQsHO1Ebm7Z6fuE5KVDYj8MgPlG5E6Dj710Wbin2w269HI2bRwVnbd+ZKziOOH55a1w
	 zFoFH1MxnVDUuiu1nOTpPz7dvVSCPgX6FVjmzj3LOi2rmhNPlabEPvwbP335Ng49BOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3954A60A2611
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3954A60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354295e9.0
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156271; x=1797761071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLGqYXZOFq9r/e24FNusQ8MBSOlAbQk0PI7XPMyRJqA=;
        b=CLaSV+0FhsowgvsHGBHsud9GTfj5Q3eIUrrcM0BChYfOJ0qRc+aReXcgh4LYsrMHNc
         1d5yrtoV2G13Fgltoa9eV6wvaRd2H1zGum9ohY+OG3mr/ZS6hRx8IQT9v44jD6NZ8FyK
         oenT+/Q7mdDBbrMZT9wT9ZYUOtdoryXkSDiU/mtWXQqbf8gsgWuGsVPQ91lAJlDF2zC1
         d00f+OOE/DKjdGihzSOgBsoa+9ACEAqbkKtq/vY5Rkeu4vqYj6mcaO1cC8JzOcMwHfwM
         Zn0XQEAg3vwItaSBSIeyNy1RlAUiaQqCY2k/nAqnsY2+pYoz/d2DsckJjbUD6xbG+MrU
         s6aQ==
X-Forwarded-Encrypted: i=1; AL+hErEqwJ7s7nLtzmASHvVy0/OXl9asjhImAJfyTUTc5Z4Nu9KdYDSXxS/1Zs0ztjxIjYwbXJc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+H+K/s8p0v+B3hQ7+cOXpUqtDKmgBZ0CdpOy1BSjCgVA9pIOMx
	8idyfknwsMnA3tBOANgCf6EemSXGQo/wUkOnVUwKkwQSlAf3lLQli5ga
X-Gm-Gg: AZFdTZcpTJP7gv0J2zm2atjljulA1V66ccZpJob2MV9b0iMvwWwHAEsmm1yuz30P1Lh
	ZNPiY+qLfZReyOmHdwJcbta06mqG6urkqHDqJrqLFAtAnasvEJgYwUfXafaY1febqjktYhc/oIU
	1Bw2NhWAiaVPqsc01sBjUZYDk/J23kAYb8CrCBzoPdiOdI5N+sRYeaUNuhd7VJ12W7iAMvMd6hm
	VIaP1B+Z/ipua1O8/S5acgYqEDKqkRQEjiiNJSBzSZ0Vsr2yLCVJ6kNNM3vnYPtHVT1J57H9qxh
	gfpjQ0ubXYV6Iwcq2nxyT8mlCSM1m6X+3DBNhPs5PqKGA2Bv9mAU2f+eL0lbNCsM9Yg+wLibXGA
	Qqef32C7ZxM0OTty+n8E/yI5mUoWE8JZHvuWPity61UJAwkZ8E+0OPYbA92mVJX6qM7Y0Xi7Scq
	/XlX/uSiyaij5VFf3tvvIK0CnoDlm1RBLflei4O4HD1zvWiVh58rCoeqcxmeGdDm8jKV9rHNcgy
	6x9XeP7RwXPXWvFP0iX+YGSn1DzZTfjk2N2D0qhUHvOebY4F4rKxnoJwnaDpC+IrJxGPaadcN/c
	+5cLRARxh7nJY58bWN6xHbSz/1gTMnnghu9jXqmJ2G1x7I+g0pWD+g3l9htFli5siHFk9vHhT8+
	YbivalKt+3eGje5yK54RMoJXp
X-Received: by 2002:a05:600c:8b85:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bc34d1a582mr61042955e9.9.1797156270714;
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:30 -0800 (PST)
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
Subject: [RFC PATCH 05/22] dt-bindings: phy: add the Amlogic T7 HDMI TX PHY
Date: Sun, 13 Dec 2026 10:04:04 +0000
Message-ID: <20261213100421.907799-6-tanure@linux.com>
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

The analog transmitter of the T7 HDMI output has no binding. Its
registers are in the analog control block, next to the HDMI PLL, which
has its own clock driver. Without a node of its own, the display driver
has to map that block and write registers that the clock driver also
owns.

Describe the PHY as a separate device.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,t7-hdmi-tx-phy.yaml  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml

diff --git a/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
new file mode 100644
index 000000000000..8fe27b1b31d9
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/amlogic,t7-hdmi-tx-phy.yaml
@@ -0,0 +1,39 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/phy/amlogic,t7-hdmi-tx-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Amlogic T7 HDMI TX PHY
+
+maintainers:
+  - Lucas Tanure <tanure@linux.com>
+
+description:
+  The analog transmitter of the T7 HDMI output. Its registers are in the
+  analog control block, next to the HDMI PLL.
+
+properties:
+  compatible:
+    const: amlogic,t7-hdmi-tx-phy
+
+  reg:
+    maxItems: 1
+
+  "#phy-cells":
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - "#phy-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    phy@fe008200 {
+        compatible = "amlogic,t7-hdmi-tx-phy";
+        reg = <0xfe008200 0x18>;
+        #phy-cells = <0>;
+    };
-- 
2.56.1

