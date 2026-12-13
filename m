Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156288;
	b=RD6QqgQl0UjpPcSgrFfRpLP4d0ZOmRsLofeBGwiOWiltqKQfnjM76tGEmm6MMxf+B0fy
	 9ZQZ7zjKSuIIMRnQMhNoHSXb2Ol93/ZcsSpWmGVJak7VDdrGMrnBEgOmOd4+t1n2lmHsZ
	 6soV4OKyLPnFv15od/i6uCgKSxmr+Qd/PsclaykzfD0ng/FceYU7v2DPlODLghFQ5/HjX
	 ue0U7ipZXvd7C2RQjR99POKsbFXMdkthRjjpZ7RhoueXTziWQo1W5/XLEmTHYTd0z111Q
	 sTP3XfNFv583TBPJY5kkgWk0J5wVQLJb/pEj8wYrsZi9R4fKTey2KoPSJSr6rR84kfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156288;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=37uEqHpH1S8CZwajaNjrhdZZsHGWjLDR/ZE9TPXG+dxB+99SFDaaM0Om26iSIzpFiRx1
	 Opk76AXV/acE3oilz30WI5D6Rie5X1ZQd1vLsVltPsB1veFxMLTksANEGor3fP2S2KztL
	 0NwYRrodxlscXcny9Ama513IvTQU/RPRdWQutY8E7TiQyMoh4aZIPU6BZtEHvZQfhKWqA
	 +0l53DrELIJrKQGjW9OJKhKmX0QWAerIftsT5ddNxRcONPbiy9g7RbwO6wRj+WDXXosMK
	 IkoHGnJ1YBgrGrQLp3Rx4SKNJEwAL4BK20oegpnBaTbQqPmF0bQzbBfdGNR+jJBsjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68948606A334
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68948606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16276035e9.2
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=uLT3Ooad9pbwRWIWcVFgGh66D9kanqtxvm/kEowV0ewEzgK7OTPr1+yvvRerDVgLX+
         WrW8qbev62EX/UvBDtJUEP7s6g0hOxjCv7grBou0mzFAoY2LDs+VAVZG1lwVpUpQ1W7h
         Ia/MgVAGMvTiMYqEp48Ny20KI+3Z7VMcdkLeDt9/+ec2E2JoIlFbeOQKyl2rcAftAAkM
         YC85GPvN9uySMUcUee9wO6b34uUOlMVd+XINz9SMX+bPGenDaXTmUujPe+WGFRXoTL6f
         L2YCMwE6enueorrd6wdUPVI2v2Nbwq0IHZDvpP2uriEeRYYOR1l1FWS3ID0IJ7VUYD3b
         CVlg==
X-Forwarded-Encrypted: i=1; AL+hErF1idttLzXr9lOXLjE/OtNSYMv7G9pdiTrIq1EEbeveDovsdKT6ZvmiwjzHHe3i0AUGwWc=@lists.linux.dev
X-Gm-Message-State: APuU4Z8o1IU6+CxGW8u0rbpw24ebt1PxqHahOxSsX63gdGil0dU1f/XP
	6dLCsG+EysODPLnSvo4QFqGqgKn/6yLxGDnOQGHefWVHmV5vBjFBdPAc
X-Gm-Gg: AZFdTZfwm6fxPeBpriv7ko6QJTspoQYi7xWJknfhoLobLPEfx+q2MtsUdqT7euzoTv7
	rHLAsWyKqzc1RjedoyNj1c67vFOERnvrpix9ofmBy05VVXKU8J+5K/g/zT0tN3YlDEeFB4VRA9p
	RKtgDKt8xhdqFudYx6X3WtdDbA6AAagQ5Y4fWQmvWZnLAMTyU50JhFyk6+fmPVTR09m8ik6FfTO
	VKrLoln+LUI+A0REdpkHLk+uiGNoKYUq4Le/8ADzILaGg2C9cGYOQLcsvfbv6Fmm9xtwtywE8lb
	aA+zOcD/1qy6j8qadOe8rWyVWHnMPDIny7XLY647Jcz0NJRDMZAzOKkD+ElXRNs0hCFQagTwuH6
	IxPYzB1AUPiqNR62KYcLp19pGTyvQ9ZGLllNSwcojTKVt7Y1wfy9b1+Zpv3qLLOwlkNq372O2wh
	N3/z/KvBeVytTROBORgKz54gqSCo4TdO3lKLmoRGiUI9GUDhELMYIANTrKi5QRd497qE7NwNSYj
	uI6IVn0TXFWA+bodhufuTesvVctAjz7LoF3RgEZjRIgHYYhZ0pN/+wX+ylKCzt1FbeF7XMtQzAc
	S/vT4zJi/l+0Xp5jiAdu8pFHubVDlr3xANpOhe/NgA7a7AlPQFpBWwLEEmM6KtnP/Th6Xoj0QDG
	Pr3WjAHreyUn6LBaAxFPT/c6X
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

