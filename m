Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097620;
	b=JSqB0jXhQX/vTDDzixymtLNnylZJ/MfRDHmdIb0z2eupIEP1aW9FF1Db6UYgSqNAPgaM
	 YzvqzA41L3AR6NxmnF9CdfPaRx6YoH6GnaH3MFs4OlaUZqEUL5bTeZSWNkzMRihFpa2v4
	 8LP3x0yi3BvUSBJdAckpUTPQhxVyEU1itfjChkVRnvOIV4lD4mx/M7TN7kqC0ukiaLfwP
	 zr1PTBBydZmqutbHzraOfcpNyrW3SRczXkFBg9OFukm38/Uhaecg1Son5UlTGvUyOOqqD
	 Jp5wDrTuyGu5rZibzq5Vn+xuegDurM6Uh2WeilTLM8bXdiaQrjiPhILsZPxlq8ReUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
	b=ZeMj72sQxAsOYRqNYlrYXkBFPVjsihxLH1TJD0k5b7r8tjxQ9kVxzN1gJ8QczR5PBW50
	 Ptj7uSiCb/ioJMSNkozRM/ilHlKNhEK+fn/Ut+HKBeKbiEa9iwpvx5EvQzkJnZdAUkrr4
	 ZtsAAO9bsThXYdtinPHxoXuLN355g/CVV/wgjM6EnYo5F6AskZZLBBeuyZIfTm1k3+xjU
	 cJ1RLsnn+GNnE9ZypGXyVK9iwtGAU6LO+Rf1YHGTtp2IMKGFyBhNXRt+9s9JF+uk98Qyz
	 ayG+IeLSGXlwPuuLmc2S5PQ59I+QM//4e/q95eHJziXpo4q999hf8WsxzQNfIZPWAxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDK85KpO;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7CF606A333
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDK85KpO
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2894262eec.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097619; x=1798702419; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=eDK85KpOveqfSK1x1SFkhZM3A23kmHCz30n5jrGAVOow6aIFlSVug0kP9c45luIDkr
         UvSVKq4r482FJY0eixGXm3+JX3wqK3Bt/FuQx1Etp04FKUnMSSK6GO1lc6Y8sj5mcN/u
         +mCp65gKRfncAy0DbvHpw5rpB72/DhMUvsEHZhf+FsK8nSV4Pdj4jEH6ZQYX83S7JrNM
         lNgvgMdljysI7JXWJJADR0B01unx8AqchayUiLDY+hdcJnenZ51pgyBaHB4WI5LKPSc3
         pnoZJX4Y6ii9KN3bwh2O2JQbPwnimXrw3Al7QAk1ORc+0PG86vzqqwL30ySdOHjflYOs
         EnCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097619; x=1798702419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GtnmjCXr+Ips6/QfJKCzxlXppa6EL7qT7pYK/Ne1Jr8=;
        b=2WCECL/gTZQMNQUmRWI4239mQ585C/Zwkh4gPLLDVxoQT+tOmToU9KwoVoaaMnsGhg
         CYCt7hMuCE8GncKGboAsEE5mJ+EZ8rPdoBVSZOYT2IduenRlGtbvNLRS2KLuHjYYKtV+
         9/oTlCShwpHlVlcIXQcwW7aR1C6jeEY5mn/eKbZl67L49mQwgceoNUiq14Oo+1E4yboq
         xw9dMoWHchFJwnuPeg35BwI9LbcPj1xM+e7Ee7fJncWp46OoCsKgWM5dHDoOFnyEXW67
         fgaemz9qVilvDUDBYlYIPvw2wEytn/qwngp6wV92IK8avh9MwPvlJrkX/8m8mser2njT
         yzaQ==
X-Forwarded-Encrypted: i=1; AL+hErFeW3Ct3AZAjW8sfpytG2cBEvweluOLQibE2W/gisepL1Bsh4F00mFn4rW8t2kC3DOdQw0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGDt8vXSPraAY50Ad5QxqDI7kp7xgc/rpftLXCiEs1SxiaQJbq5
	7t0R0FO4RD5xzbo9FH3X8ldYSN4XmpY1Whda4N1UuWdTevuWvHxL8et4
X-Gm-Gg: AZFdTZcmGsTnyF1qzg7fJwGSyKlMBgEPMyh5X/pFQ8piwRyiMNdrMT47M55NKJEJmE6
	HbXVSMumilY0rlwqWQqs2j1A4/O0AsJUrH61k/qInEXYGIwWtGeXh6pzg59um9L35r1d/wgKPjH
	P4YTWgA15LXJS8fpdlbql1wDgJdvjNX5lQKwsVAoFR+81O9jYukjzXocU4J+mEjWOmxLNKOjlY8
	cMucj5InhWuErjaWn0VEIAMaqVO+m2xBzzZdL/4OAlfAkcgUHdUZgGlv7GSyOFssp0yiGmv9K1m
	px2PQeYiStfCXg6A8FUm6Yv2nelkRp1kBtMBctsm986ixoDFjdJhgjzdtr0ZTyeUZQXIpBpG8Cf
	3hgCnRuwqhjFzEaE2J4iuEqZaRR6SWOPHSI+0XTcVtVQqh5xNP3l00e4heBagqUkEf0XLHSTSBL
	zBxia/tLSxMf2ycFVha15lftj0uwEzkpPER7JZhDbKOsl+GFWljqzNmjmKyp96xBp9CrOmALYMt
	zakUSr9BTv94H1PfeREpumpf/4LlocYJ8u05vBdFtTKotRD0k3bBO9ClcTht5MwA37g2OLWg9NP
	dXwMqrO5bIYiqeWK9968AWwT2FECQgu64wqhIbVJoSPkn9CJAEirWhIQdiG/ewW7K1IINOALJBb
	EbpFuy0a+/suA5s1eHgS8N9DBc3Ycd9YUbRoY+Rb5FJzAYhv/c2GVIXeFdyPWnifaog==
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr11379192eec.20.1798097619184;
        Wed, 23 Dec 2026 23:33:39 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:38 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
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
Subject: [PATCH 1/7] dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
Date: Thu, 24 Dec 2026 15:32:53 +0800
Message-ID: <20261224073316.285601-2-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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
2.53.0

