Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343949;
	b=kFQRusZdUEAvQJ1xEbZKmhEjWvQl381Z+pY/kTeMccrqo+dahayXaMiR3dNbFZDyf4EM
	 zvQn/eTHKcvusV/GWqa/lEIpLIqY6oOaiXs1V8vR57gV5XR5/ITwHxV1VKY6BOjlSTVAL
	 Nk/yGvjz8yJ6BnjzJayULsFL6GKfxoO4sUcUaFkGS0tfU1ddXuGs0ghwhr6V4x5c/zOGX
	 zfU/ET9aMSEFu2AaT4XPNDPmt7qxvbHC2OVRxPa6Fq/KakXXP9MGX/cLVGQNOSJUKxyWt
	 o+H9yxuBZ0GUjPT5DIut+rXVt8H5EI0UkbibxNkuP4WRw1EMqEubA6ISOVrrZO9c2jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=jbakOPkwLxOazdH8vhPIFZ76/Wi1TL+N9RKf3tpkAqKzdZkb+RswjqPFgWCgugJjFtl9
	 eKoaFdg6zbOTQr7kbXZOP8XnZVsCLr47lLmPNDy/L9KxixvamZDmLGMaWZBJROc0zxWGA
	 nf2IEq3ho7RK7LKFTByCTILsrY1+5M/DQqzGXioI8pBrD/Wrcir+tyTQSIRTWpjQPbnYR
	 +rt6cc9m3BeUfxcR1MkKW/SZGAQGMhJK9p2xK1ZCqFME/DBv3M6brmWYRgzO/yTTTi4Cc
	 7B1k8QYelCcj1ilGFgLwVuFFWl15WRiTE9Noauh4Xr+wd77yAGXwoegXIZFrIOlfXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHRWHEzh;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80541606A327
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80541606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHRWHEzh
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso507994b3a.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343949; x=1797948749; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=BHRWHEzhMaSseprGkekzv2BJz2y9N9cFgdp4JN+PcEGsKzSgEN8dM3zwGVc4IUEdj9
         ipitx1BHneEUMWnNO0ZfNsjDpIRjnQNZ+tdHvS0jDuDyJz7bVfvc7RMZ6VQt+KxrB30y
         Y617R1bNxAYGsfZ+QOF+7rBgyOk1ZQCDI0M7yhYH/mGWzJKDvYf5zMIQ9LRssCUMD2Od
         rH3LujuAxKGcGvPMr5DI2jgVQ7hHznvCPNKt5q8TX6h63EuDD/6WlyrcfU484Q8QPhzO
         rfAxJyNV00WbAvkBiFTJB72PGxTuzFdc+4TAjdWmiB4m1/nywfdcJURkwB9ZTzdpBqGq
         XG/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343949; x=1797948749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=F+C1p+cxTAllKZHdo7AHF1UoGfaSob34CBZhi7IMc5Us76IF8qSYvCKNgekUw0d4Nr
         7KeGyMMGUan931bmEWqA5qURZNTUSYFOTNsmeZhLWYoiplmBeV5tGhSk7SJ8uPVypYtA
         tRtBhxoDSnnx4SLEt3diRh3od81AX1OnAKpHV2+Fy7hi7ma2+5suQgQs7OYz4YN7b62T
         2nZH3uGR9lFtLKfHLgGcZlPjKkNYrIu5jqQk/Mgr5AkykQ6D54rd7kP6JAkuWkxk9gd9
         NuCOfmsxH1q5Jp21HAuKzd4TAWu6k7mx4oXi7lQP1kyjbuJT1sf9oErS7N+zuDaw5wCk
         qdGg==
X-Forwarded-Encrypted: i=1; AL+hErElkb9z6rePwUPOYEGhcL0F8deBDeAQkY0C35zImRAUjpWoWK4DRjOoc2VbH/QQX9u10Wc=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1j48B1LWkRgktwWTUsMEmjqrqz6Fizc4Dt/39S9oS3Quf5rgB
	8k81NvC8rmI2NJuIV0ug3kV1VIoU2yHseZOHIvI9oigRmu/vnXQ9/K0F
X-Gm-Gg: AZFdTZeGLThesppvWunaBmLDJB9TQIGJyeBbISmKg28Aa27RBqX2Ys14V8L3c/NAmBs
	ssI5d/qRYS+4gViWE3hJj4cLDpauUNJKwBUdAS9iy2TJ+SwFmpB+m4xfAkBCLuLZ5amElAo/n05
	0b1FM1Mdsr5y3L5oaB1eGHqHce0qxeAArH77LyBzL2JfdWQjnEogNcn6T788aPNATRJ34M5ECpq
	Rf02jExR1NoGUDv90SWDfnPSgjV8MeKhh+VJJf7C5rrKHnp4A2xhMiRokkl0gSbT87y6JMfuFdH
	Kh+E+6pTFuCYxWLLIVtEnI/JkohTN2313xvspRSc4Ib9VTYRB9C4Qyg9AQOc+S2AxKImPx5sJdD
	ZaxH6gty5LPnJeO45LeRHOsBdoHNw0ZwvIQrfP8VQy9U+d/WrKGBpevdyft/gdNRdMq/jalzsAw
	TI0IaJms3D0YgGUhRBnTbWgFMRrxNCoaNCrZIDdg4kqCcuuocjoVYW2bMpA++mwDRrQ+6YiZoM5
	41s/rMGd6ElprnxEZPyUC+9quTDD3JdesS22r9fkYnfp7YZEbuso9sRMvR+66f14ybG/sgsdaVY
	L7XdQVIdt1BxCD0D5OxmsJQf+5Q3VqgRqZ3xOHCDpIiLurrWB6hAhXMWYPpFx7UvY2kHS37z0Jy
	Mnr8=
X-Received: by 2002:a17:90b:180d:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8e9fe1df4mr8714703a91.13.1797343948599;
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:28 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v3 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue, 15 Dec 2026 22:12:02 +0800
Message-ID: <20261215141210.617139-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
