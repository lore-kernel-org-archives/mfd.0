Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662570;
	b=zKJpz4QJdWSD+DDckZrzFc5uHIx3+XS2QcOwDPC4Lmvwo1U1yuXel26wc6daCv5rEEPt
	 Ks57W1Mqr6p8fUEyxTj+8MUZRuco7oe79UUkNiTey5s7fpcF9fo8pix+3HR1uVmoUO9Z7
	 lrfs6u1eWDwzTX6CPFKQa6SyS/gAl6zXHBdRooVePIQXmdkXKT+rPbmAkN5R3QcxB5oYo
	 6kr5gAiteQaaLFFgwK62Ie1J+AsdBYVQFwcQjKKj8es2mCAkn57e4S9EymPOIku4SD6kw
	 AetiTIGhl0z9Eixg0F3rm/2nOZb34oLq2k2fosLyNDgOYWjNE31p3JFJgAnUpq0Nu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
	b=bkavrgldHVkkvsfhzJdSvMK4jvc4Lem3VEbIVklywKdjRS3dZn35lCJiog0hQnnMpdo0
	 td4mh5cXb3MHg25RBP7BoVcc/YrGHvV/rKdummOC7rJkjNzDDbCM3B7Q/HPFCjDfrpU/D
	 oXsRXMdOpXQ6WhDTlWN8BqGv9pgBooifBD41GMkK0948HQ5IRbL9BRTFHaMmTbEGG3foK
	 dIWf7dh72p3aVF0Azv0WFXF3RoMz3BCr7+k8rk4BrlQymp8YMe/tgW0V404raUo1o/r4z
	 AevUwFdeqS8s8tPLDu64XKIXJJ6XVX1s8FSjHHLxxwZRw0STRRviruKVRrMlYbtfGbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaEotJFW;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0341606A336
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0341606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaEotJFW
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso22661515e9.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=OaEotJFWzHzZbqYlOiuTT9cTMQz1WuoEUN1ZTtHr+AM57L8UZS2Rt8V/t56dUeKZNT
         rXeXvIz0GTP5IMOq2KT2EexpKNWn4Sw3CnaBtB9EYk54/GkmJm/JLRc7hC26opaSVPe/
         TpZ2uKZ1NPAFhbn0mikjXN6QbNv7j8H0tx0r5OPhdjFTPVeP/1SnECfDnmz9qmImehN3
         kPCu8hCCf4qkHdgbdVmAXT5yhoqvRWGRoQe0CuzckeHEp+gnB6zK4iofMk+xssDN1+hl
         fPhG5dghJWZj8oPD2vcJgK4NWlOxPE9HghtmlCHIf3LfKFTvNrbrSNCaOih9fRnvnIp2
         Gn6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=WEIgWanBSkeDgbT2EiSTJSl4rP4UQIL4lZunazWCYAw6PMvaA8IALVZbDNfrGermAA
         JRIJFpXnR7YIkTEXKhrk2lf23gj5aoeb5yOdeFiNQcWWWhiMi3ZsdWqqy/O2RZfge5Tv
         Dm/HxJoglJRp1kSVGQyuRR0LAc5dU5hcwVMs2QZF1gnhzxtgfdcMjWgftTa2CkDorZIt
         MtTp5FZRH1nSBBeKlATW/+Vhx9LWJ6ATSbJJGjpoGwOIbyNuqvAS7+KWBuuSltFK4tuU
         J1/QEBJWGmfuujpEqBp+dz9vWV/G6nuV1gS2LlVTa1u2qHWmF80s07oZh3krr2crELuw
         KCoQ==
X-Forwarded-Encrypted: i=1; AL+hErH7I8/X7aPsVWt+MVEAL9Q2jnrwE6Fn4mIQMGd59M9SaT+DW6N4XJExPVTrktQB4a2XFYo=@lists.linux.dev
X-Gm-Message-State: APuU4Z/L94dgnPEbrbL9Inp3w9f4F8gzWE/1Hs4vGvfOxFLPSe9F5/qK
	nP0UgAQJQ7Cb7Gfb0gxf5z7o3C9WOPHFvpKm/zGn5A9yGgnSbh3hoO9y
X-Gm-Gg: AZFdTZdIQNM3EE5u9fRAZoXgQvbWZxPhZ50b/BN2MxpNiRf2Yf6KTHcPR7yYYYzq1gs
	0jm4PlXopeRAtNrLEykz8kcZ04X2xYoJ/fEmhiaaKuRxth0KP2Ry1i2567c/2sSbw/Jf5Qypjor
	RCNMPTvNw5aRoqHbhmgCyMjA/n/sjFyS7f7y7NWssqBqAjC9qt7KeS9b8w6K51O6Sb5MEQ5rI07
	wZL5t/8fGWxhYpKRi6n6h6uQfq7jbE/ICmoVpt9VEuNYjfgM8WELzqmx+l/xp8XHtHbaDy0e4Wp
	m3LibdbHlr+aeTVdQDs8ymNF4cchpi7ZZaDLbLRctLTPQlnOISK7bX9ZawybrxXgIfj2yfwhrtm
	45cfRrKeX3aPDUr01F2R0HGCQQzbBQBhqP5jVDG697pJ0eBfG+lCoxrq8jEP5SMhRSV2GNy4F4U
	vSF48i6iAvbsvIHXxP/6PTYpy69cY6tomfMEu/pG/sa4s29RihI2iCIjmAvj0/kEPjbAdbJueao
	gSiJgsxlZUKylDdQJvopw4L0lD5fFL52R2GRsMObwWp5mXy6mvQO2Z186Z7Xrmn2ktxxmSy5c+2
	w0d1HPbVte20DY+YmPb4+4JMDB7HKZlYM41E5Vv9QqE0LbIcidQY5lukU9kQvhtpKL9toPB30f4
	AF7lMGuZlpIlAVFBvPA==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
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
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1

