Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682008;
	b=eSI67GkVHrd5zTQp32u/UNHzwGRP3wuyin2e1/dY0hxtAAfqLG6neaOaXPG+sA/+rcPV
	 Cf3447wgxkTLcCNNGo9Tl+wRvoN/RhuhOsalwlzdrtGKqBTk37DwRCLJEC84lxbgGasBJ
	 tHQvC0c5kGIlyeYSpOEY8ddL8jReCEoyPwuGSuU4RG8IE3FN8IK9f5fiXeViAKV3l7l9s
	 XmLekurzi0K4m0MGrJMcze39BRs2/KY5EyAsfo1cTeV+3lo9VG4gkXv5xjLATxZqEd8b7
	 +M0qNPNFFmmKSo5J8ta1QxbdzNUZ3+zwdz9HB+oXs+QHeTbuxDjOfz/4ZtMXfMhXcJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
	b=S1ia7eXgJASI9MtteEUpkvIRMEnf2cuZzoMQ1y30S7zjMpfftHlg/dZT8/86+Kn60OzY
	 odRYy44c3WfKIeBB1wQ5LcDYc9PHNgKrP+g8y1DU+T+n41D4Tw0qfMKt5denOCyfjgfvy
	 /St+TqalIcN8bx5DpTaJ8CDk1aj7IKR2r52tohvCbZyMsRxGM8mna9Xbd8DI2WE8f1XDe
	 QNNLIv1r+s//v9nyvmTdJA8qoQiyae+DlAChVumsH4PcshK0aiFtZHopVDT/hH+3NmsBZ
	 mu3+K/82b65nbbNfghKFTsqyDHG0KWyO5zMFqvXHEDGStBRWARo3kRFnF56ZjWtCw1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNLWnDP5;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4E0606A33B
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4E0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNLWnDP5
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so242733c88.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 14:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682007; x=1797286807; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
        b=MNLWnDP5eUBQ+59Ga3qHphCK9xCzwZZqntqbdKNBbrPa1IGfo7X4cHshNTBRCqL7Kr
         RDrhLNNDgGSgPPYGFzjOdoXGbO6zgF8vi31juZQ+/EHT/kulLfxMDak5Or2tCgGGA6JL
         mLJhDVZWrQ0e6lFkqjKDTh9Uidh2QXWTTIAtNxuSKzl0kA6dza/UiDOltPWgZurif8ZU
         DOp6bxA89fsFNlNHNu3Qjjt1TWxz61fFlQjRY8Sgn2t9thD5pAIkS7CDKa3ARe5KPQ+o
         w4RVX70iCMSO4M6UcNQhoYMV0rX3yRUGOjlO728qD0qH6YTgmQM0fKHDpZ2qBydd1GHf
         sVhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682007; x=1797286807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JoBKAT058uQpVEGdb5MZ59jfN5y7OWKCkUeiRs9Wr0o=;
        b=kisetupSE74ww0lczW1MfUop3lrdClIvtzRX07t7WH3DVhhRt41QJUKL+CAfnUrO3y
         YDgf9gG/p7scIQv9IJJ3l0p/U6zGF5QKLilW95fs0tjN3Y6k0LqU/7iB0R5ihJIdMwmi
         HGOzMWIEkmM50qFH2+P+q6IyyQS6f0++WUMgY3ImiCd7WNVj4kH6m1dDRs/w9yPTCaWG
         njrNC+miAbYsl8gD7+cWXGDzmIr1kVuy9hOHW9d8UAByQqEzPcteCfeWNyzjSCVTbhNk
         eBWj9+SM8Xp+4k37sUVj8ETABJdAQWyfDaovLyiLcvMNhReQPJ1AaclmS+eU+GAE6qYh
         pkNA==
X-Forwarded-Encrypted: i=1; AL+hErHXFIrowA3cQ6+KQBvcy+f48hxvYCZuxn13zNPGJkmonoeh92pWXslWwqQ22yCYZ0CyPdo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+faYMwSskzr+gUgVMsJKIk4XF5e8T9591pUnG7qeSOURsZlOer
	WOFFpcoztKcK4oJEcWPvpVuJygr6NU6wiMkjwJTDMzqbEcqGu3z+8nhj
X-Gm-Gg: AZFdTZdpZbpQeQOwxVESCu0rOnhSBUNr89QtndDjP7m7ZDnfGpIGDtbky6eLs3wMDhn
	7a+W5dxZEH1fI7Gohwad9h/SC3IXITsLgywHC6a3NjHvjc7BSoDg1kAjPLKqe6GsJjeHSomlBOz
	471tGceh+tmw79zeVPA7xKe2tWWILjZ3qp1khs4sHArGJzlS44yqn3P2AM0vKlBDQQLOwQH5aBs
	30YR8j70I30GjstrSl/nM9x0gmAnZWKlFSqkQqyqTISc/QAJ6BgiP5QwYkks8ZePlMRtwXiY3Gv
	O+9Wx0ZjA74Bvkh18g7z3PBN3gTJNz8nE92izz1KSp1QtSbC9B0xfbJvy27zjfnFfytEwYnU761
	+LO3wKg4rsTIsraqAYPur09PFD9Dh0YuukPDi4pP5VS4EJKk4/0nVuzzBiermPvGAmR+FGSXsAD
	rnufp+FzD4WHSeiACIsMftgY52+CH8hHZPhKRzBpnyu5QgJwpGFeTb+mUy3oghufS+oCDalwWro
	8IAjQfklNvlOiAyP9KWdUNF0IglbeF+n4IwIf7XqBbxWZI5jyGavvzjlHrwXF2waKW5JuGMMvoo
	omCRiixTX5SCDYXZcN5XsYJMA87eYKi5kCxmarDskmnC4o4hFr2AaWZqAZeHwjdek9/Rp0C/SJ8
	7YeRihA==
X-Received: by 2002:a05:7022:284:10b0:1b2:6b17:28e6 with SMTP id a92af1059eb24-1b5f37785cdmr862036c88.9.1796682006965;
        Mon, 07 Dec 2026 14:20:06 -0800 (PST)
Received: from shaunak ([103.174.30.139])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm40004447c88.14.2026.12.07.14.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:20:06 -0800 (PST)
From: Shaunak Datar <shaunakkdatar@gmail.com>
To: lee@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: aaro.koskinen@iki.fi,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	Shaunak Datar <shaunakkdatar@gmail.com>
Subject: [PATCH] dt-bindings: mfd: nokia,retu: Convert to DT Schema
Date: Tue,  8 Dec 2026 03:49:02 +0530
Message-ID: <20261207221902.425000-1-shaunakkdatar@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Convert the Nokia Retu/Tahvo binding to DT Schema format.

Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
---
 .../devicetree/bindings/mfd/nokia,retu.yaml   | 52 +++++++++++++++++++
 .../devicetree/bindings/mfd/retu.txt          | 24 ---------
 2 files changed, 52 insertions(+), 24 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/nokia,retu.yaml
 delete mode 100644 Documentation/devicetree/bindings/mfd/retu.txt

diff --git a/Documentation/devicetree/bindings/mfd/nokia,retu.yaml b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
new file mode 100644
index 000000000000..f3570cae4ff3
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/nokia,retu.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/nokia,retu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nokia Retu and Tahvo multi-function device
+
+maintainers:
+  - Aaro Koskinen <aaro.koskinen@iki.fi>
+
+description:
+  Retu and Tahvo are multi-function devices found on Nokia Internet
+  Tablets (770, N800 and N810). The Retu chip provides watchdog timer
+  and power button control functionalities while Tahvo chip provides
+  USB transceiver functionality.
+
+properties:
+  compatible:
+    enum:
+      - nokia,retu
+      - nokia,tahvo
+
+  reg:
+    maxItems: 1
+    description: CBUS slave address of the ASIC chip
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    cbus {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        retu: retu@1 {
+            compatible = "nokia,retu";
+            interrupt-parent = <&gpio4>;
+            interrupts = <12 IRQ_TYPE_EDGE_RISING>;
+            reg = <0x1>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/mfd/retu.txt b/Documentation/devicetree/bindings/mfd/retu.txt
deleted file mode 100644
index df3005dd3e3c..000000000000
--- a/Documentation/devicetree/bindings/mfd/retu.txt
+++ /dev/null
@@ -1,24 +0,0 @@
-* Device tree bindings for Nokia Retu and Tahvo multi-function device
-
-Retu and Tahvo are a multi-function devices found on Nokia Internet
-Tablets (770, N800 and N810). The Retu chip provides watchdog timer
-and power button control functionalities while Tahvo chip provides
-USB transceiver functionality.
-
-Required properties:
-- compatible:		"nokia,retu" or "nokia,tahvo"
-- reg:			Specifies the CBUS slave address of the ASIC chip
-- interrupts: 		The interrupt line the device is connected to
-
-Example:
-
-cbus0 {
-	compatible = "i2c-cbus-gpio";
-	...
-	retu: retu@1 {
-		compatible = "nokia,retu";
-		interrupt-parent = <&gpio4>;
-		interrupts = <12 IRQ_TYPE_EDGE_RISING>;
-		reg = <0x1>;
-	};
-};
-- 
2.53.0

