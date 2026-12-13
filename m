Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156270;
	b=dX1IBl+2kZu0gxH1D6cWJfrUWqCtnBqz9tJWJ7XS17Xb0SVbqHwdJUujCkTUmMx5LkrN
	 aV1w4SlwddkoSuD7OnVcOn0od5p6ba8uAsP4Pu0wwiSuYUoR8oLxpJknZox8S8dg4o4Ni
	 2+5IrGP7EQMqvhE2wEBmrpMCmdXe4cf4mqfuZWcxKxIuLNkIhxARn7fqf9A9ycP70OBQr
	 ggbrp7NlREvkWw5PU920YhDLOpQLkmSxPACEqfmGHaZPMxRKgTiLUW587m/UZVb22MP2E
	 wGp/beiFKCmcem7CnvCs8UYV2n7o4DzNwhg3aE8G7WTngbZ2OWUXsD3fJujckaNzsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156270;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
	b=JgQn35By05AFTW6Uf/IVP43rEcLn6NV/qRA6jsxVE5JVe3zAUfCCt6/oxZV62BbVPyC5
	 3M5FRg6PBMum+RvrCFzSfIW2QOTGcfFfrgxNTnYj1lMcb5Ok5JBj7CP0NbbDiwLjRjyqv
	 +o7TudvUhhJT0tgeKZhfQeRHT1PtLbfkDxLi+zSOBeCergfFqGVV3F/OkCYtDfoYl5VAT
	 oPxKSwjKz760wJnuGIa6DttxNzrYnEZ89ldxU1Rq4/QBNDAdfGgx9lWfB+XTlZIwM63YV
	 LdFMc017qzra/Vd6lEp/dOm/mykIUG4kA89b2smMwHS5FGr5bqxap3/X8sdLUtCkOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCAE606A689
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCAE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so13595155e9.1
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=OscO8DiSv+aZVRk8ZwT7f7lpBi2RU+e+eLd42mP23PEtSLX3PJ9wZ9y/+NzXyX0C8+
         hMy3TCwxaCFobm7QBhPPejodhx4RKqr7+rW7Ujs7WQaEyX1Vvnk/tV5Evp3Y0AN2Zi6p
         Y0ZPMs2oEEhVS4GOu+con0HWlmoa4YYfWy+WS+cF1t8w31v8VHe55ezW2b1BrZNNgT7L
         UGav5ufw/MJ1bITNGiqafrcrdVM7Cwb4gK5gBLa6kyMAzODGYSZ0DYybZlifd5Sow1eO
         UqfmVKwAe69FMtCpQksRbQ8caE5Ku463U9uaikHbMxgRa1SRfPgnTtxoy+owxyifKnix
         JInQ==
X-Forwarded-Encrypted: i=1; AL+hErHTDFIQ/FyO441MvjVnb4DOo59BBYNCv7Hooqzaaj5hDaT8pBWEzENa1K7R16MG/a95Fic=@lists.linux.dev
X-Gm-Message-State: APuU4Z+v4xSYjRKNqWMiwlzIPpVUPr3iDfLTMhEMs+0B6OeBFb/Yb6qE
	TZSkToQ1VmLEW8Ol5tl6+QlacJftv9L/ITqgevIugpTzbyq4B+w8mQhC
X-Gm-Gg: AZFdTZetRaQKQGOcgE28GEB89iTvW1chPBITYU2bOvVdWNCsIgZG9RSCnvgCxT0L7KE
	xLUwAPHlzgF2NqZXgL7ovZafbx1+qaCHbmlBXoTeiD58MwpwpZ8m0c5FANtMmgL/VVaoCB3Hg4B
	v8YcSCBuLZSO3EreXisV912B6da7phR+RBgAs1nV/h4/WPdBqdi8szpHmIsFWIMwA5ZPE6x0gT7
	31xjaYYd29gLm7ACOOWgigJEtRYU8xKurjN1mMAzfHUmD04CQakJh+Oea+Y1jjTUGrsOKE+8toj
	IS6+U+a5llbUYI4gztx80QHbGcBnmwgYt/ImIBj5lS8wSCSXegrytY/WEzZ1W8O9573aMdgUcs6
	y2Ar4zo2krygMyBKtTb5+MPxrqaOHt8kq1kUU3ZxK/3ExWwbehSrbs7cOwYmlm+k/FBsqiSlAuY
	dqI8R01QgVFnpdmPmRJIpdtFqf2GGt/TMloUTkGB44MP5tGUjHzWSlBrfsw4VT8UOXe03e6K3wq
	NFuqeUiuJKwdEn02uqydXnoVbwGjH7NQr2C3z4fqhHh7mIzGwKt7IQxTRpW0sf7jBreeEJY20Ma
	8THNYtb7+utHOI6jS9LJxiNrMashd6qeClVIJVC7WdjWAE2i+8FAczk8Jon+RJka4MynxJYRUCf
	2jCIp1n7OSUbZyuJSq5ZGSo45
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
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
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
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

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1

