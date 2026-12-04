Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397065;
	b=I02t1+igSlBAhoyeM39UfKRxQvo9Y9ilabyv2kmfR5/4gdu6ePro1L3C/oQ4nbFoHiZs
	 2eI5M0ZUQgDr8sFy52kjo3Ddeq2Hy27MNwNzdK61RkikpdhKA5o9OOer+k4ZvYAgHMt26
	 elzeF8nJ/c0EuSNSY2P3GdcVRNp2TYJSyBHWTI5L8OVx4dfxpjcOPAZ9PQc782wk++dzf
	 P1ENmSmw3eig7DMBhhQ/pDfb8xeoq+47yVTrPYzS7IjZOCw9Q71YQBTuVeeG6/YoFoET8
	 5BrFayI+vlV/W21DKlaJk0Xmv3B82ZTU6q1m1ZTDOMsvZwT68RviaI1+PYT6fhU7tIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
	b=dld8lZBH2Nojh3FeuIeBbOL89xTESM3tj1fC0FcITsDsnHH53rGm07hCp/uLS+8HtHuI
	 9OYvCGdy0ekzbxzsyEeuoIQQFGZ3/wMLbi+n8kZbx0GT40jcGOCJhUTrlw6Yoqjh6O0v4
	 u/CEm3gWqm8Wn8VEINqWksFBbfgIz5Q6r1YeYMSZwwxVPBaNvyaFYKm9JPa/Ll3e49qbX
	 KqMJpwqbwfscPGgW4jScMPcR+05znkrLmstrzyRntr4p+pWAP3Xk2lHUmcSq/oZTTj/QY
	 kIRXIaQXo6n9PxiGqBoo+QuT4GyTzyTsIyNogsTN60zb/vLzkOb/Lax4SJ5cCkEuR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/dDQ5LS";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF85606A696
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF85606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/dDQ5LS
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c513a854320so142954066b.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397064; x=1797001864; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=b/dDQ5LSq+ZGwJQEuJDSMcw28DntMldanYS6SHVxJcsoPbxXxx2lEGqcquHS9PnFwN
         1JCyOYeCvzvPp3kumSuVqqMd4v5OgVX8uew5b1TlAyzHSKm9LVA1vHzWKi5Lmk4xp/Er
         fBSJSDjrCX5e/sGkx8MO7wD+G31fP8NjvbKJCBg2s7eu9HAiFFCZklTzQhy+7jam/iPh
         tA1K95rjQta74rtG64gdKHCUDc3yyKuJZUcTsTeSBxgJyYToFD2yQrfaiLBoi915lftx
         9LLfVMNvcDj75lfFB4BO4ODKcGFisuePF+GlPbWg8nPAbESK5A6rEI+RxJUpCd9pvPXw
         xbZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397064; x=1797001864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66xh1h8hzta7axLAKiDUpvY+AzhSjbHrQ4nsFmcvCOo=;
        b=hTCZC1NsAc1mxJhKwlEYknlle/SXNh+wR2sitfy+LLvSQyL+KCGEqVNyEaHesOKSoO
         THzhNmBcAOY59EXogT81BjzykXN40tX9Af6+hm67+6nTmd+icKaz9TQ6SCuapMJzkbT9
         z2BG6HmMQFHoZQPqPNl8xrYtFpxp7Wu0lelTmGy22tshMkztKdzjwFbePWmoP6808hn7
         4WM9vWzrpWZEExJXf7ayroCLcHczRuXRJXaVCMAEju6qZJVsnJnhtdJz2dY2KYv5cHWK
         riEysasu14DumZtWRevWcJrK8nkYcMv/8bZRuJN8GiFfYM3w+5AztWv6UCzD6ETAx3fb
         pf4g==
X-Forwarded-Encrypted: i=1; AL+hErG2a4yN7ERs+vgeJ8HEoXvMdBohaj8rZxEBPvIPj0vTCO1eJyx+VcbRdue4JGxnI5OjBwY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/ae+I8RqIbLE02rIfMCA9M+bKLK/TiXQbJ7e92djEC7okquXU7
	fqiswHt2uV6sDGWnfFnBnHRMA6mPcXnghPI2xiwq2OQ0S4C1UlQjrpsR
X-Gm-Gg: AZFdTZe0aRkBrDDQlhm1L/g8b9hcDD/uGZdg7SwocJHEst9mDnWzwIHxSnyMAa3Eumc
	yWvoLVewDZOon65X9VGvBdulNGz2GQl8p715hTePK+aSSrp4iy9y8BxNWK43DS272xSDjKZArJf
	rGUWinp4M4Tp+VD81pt95SL7rkwwymlo6pEOSKvdU+Sh6HLlNKmcWPZnRGG4U/alfQFzRGgJWpV
	2n36wGKUNc7iwTdQZfYPYTw31zmL+D2aK0RGR4Jo4pFWcsyCEO0N9T1SDzj1308udXi9r8IuoNQ
	b94zG+s3KgdW21+LlUJs1K7fifapXzd8i8ulM7Q25Jo/ZxLD3/qH7R2fqCoHMunE8IvTr+ppbPC
	ddcUkzFkbAAXyXDfaouGAmL5ks1/7I/oYPHkOdw59Eeq4vS0C3deSQjl6V5w/HD1+XzwBhM2z8Z
	pj7o3ScQMdVT1XPJosSomxy+e2djrXMtJx9sRO80sRWzO9vbmxrxa3+mQdEVEuwk/XTL+Mr9bdN
	mQLa6W4CXnoQu/ELAZIYBb/uZmXS/keugE7XCwBVGeWsOwOJEvTh7avib5iJ52XGQOkTS0NY3an
	udWOWu8XXnI3ZDm0bqsdr4f4PBas
X-Received: by 2002:a17:906:4789:b0:c51:4ffa:d934 with SMTP id a640c23a62f3a-c5261b3b04bmr159667366b.2.1796397063599;
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c527089f2e6sm55002666b.87.2026.12.04.07.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:03 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 5/6] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:51 +0100
Message-ID: <20261204151052.393800-6-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420..3d957de74 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,6 +25,7 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
           - const: brcm,bcm47622
           - const: brcm,bcmbca
-- 
2.56.1

