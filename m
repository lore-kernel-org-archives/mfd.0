Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397061;
	b=yzt0WS0l0g2Z8wuFG/LJ0ugim4ZPlZ4YhvYXGEczjsJ81EgmUvRmBJ4RmpQpDcpZKw31
	 CR8hpAkYPSeas5F3oT1ny3hiIi7svaKib2mIsJDedNbrR/xqm4UkSjj/7kLlkvZTESipI
	 Aznw6T3pvBlyp/G2iR8Xo0KvUSobx4ifPCasQzqQTkB487Pl57FqPbaIkrzmTDPQqyYmN
	 W00i2sE9tbkFq3KBH6GxMXsaDYaNuT9mXLW8aRjmHxpCeJ8OshD+6V4X3OK5ryHGPcB/k
	 Mx5k2cZ0XzxXgPtzM8e8wii0fg5mAfx1zFyRYNptwOGKnzqILAY/XjEu//dis0qmGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
	b=4dZTyx+RTT3fojVJNnqriKD3eYb3fFWlXYMV91Q9LfGy8tuzIuQlAnW/Ntlz5vjid43X
	 ncgiErrHYMTVZ/muN5G25sCYwV++fWaVi7xp4Dk0dmqPWZiDITNmi5HnBpLT1a7wPn3Y8
	 9yw5hgl8HQAExMvZZ3yKgo5oIc68RVSpFwNVaRYcw9xXj9YYZcQe0wjaeBPOnAIG9owR1
	 QUJ4LxHb70J2YScXvdr/TtByD99TBXYZuwdXA2wzRUbk2xezSXBh8v3dhq+b34ubchypN
	 iIGaRHfrKURbxoEL7OFpfa6mTnrrZCeibGgYYZOyORNXFD74oawvRLTTVNXCYJ9XHFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvEGWjY5;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A687606A330
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A687606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvEGWjY5
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c521de65d01so182451766b.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397060; x=1797001860; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=XvEGWjY5cDKEtANL42iBHHiJa+QjR/VAuV4uxyLM+9GRuCnhYCaCJspnJr/xw9P/Ju
         4OXfyz7ko1lynLlzR5jOK5/+w5i5OPGtn85BVLzGMjZhEfvBeY+/XK6To8CilfiiIM7f
         uQesYfupZeyrEPF6n65qhKkv/KbKaNiXJJJxq9ZNf20TcLcqlBwYw+J/NVmlcyxV0pvp
         Y+gJGZ8vkkeJCYb+kJt0OOQJ/0lXQNHZxvRTMbggbSDQ9FlbugaNT41yvPMtK55uv9tm
         zKshASTWZhW27X9QfuSULZ6R0Axvw7/mp1Jiq1X+jo9xtlN4iqMSFZI0rCR0LuKLIKeb
         k0tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397060; x=1797001860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=D/b7NNidgjvNoEnxd8prJKBQft+Gp9rh1CSn3dbOYAtwjBDw2gImYtY5El0QePkDlL
         b/YaqTiIsG/bAVlA8O7iuXLmK7SDFAyTUsVJAPgPYZeZmQa5Vili6/9Jc4ht2cvLPIg/
         IfXTcdMeVU1RerXid6JlBuyPh+gIfqkgasQW7xJGR9S7tBr8eYmbXNF3riqdVFZnGk0k
         6/b7AlFHhfvFQCaj74fvUNOI8qlKBzN1ffl5hJDAFvdduHS1/HSLkgGXE+dhyieNvBQJ
         31yx3z5NMtqyoADZpm3dWUfhcQYG1UsAtqpH1/8ETPsHESaiO6b/f+th6grxVRPYSeJO
         N5NQ==
X-Forwarded-Encrypted: i=1; AL+hErHGwbkSVkSbzaYih+pkwy6mVpVTYSD3UxItAYeZo10uYKALaIMw9Jb0gdek7kBKSBWmOyY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8mOjHpbvAEbtHgBa4ZdnmvbIsFS659LsaPleoSB8XAU7uHn+7t
	8xR6jzqzy0fjYG2rhZM8f1ZTuc7LP7Fh0NyeD5dAI9LZ/ykAKC5qMV0N
X-Gm-Gg: AZFdTZeoKaT9rKJ7G1XoU3JfHZkobDhf0UkDB0MfKEV9UY/Dfm+EVGjnKqLdVqWCgAg
	NooFnhfcyjg+cj/+OpuZrGK85Q1oNCRuRPH2SKZkAofnv8ytp+lVYXypDuM1FJry366yeFWhpx0
	c9jiFMG43FyPZmNbPm+75usSP9LKP91ViOoVmYBqomu2tQ7S9v7u8m5lBVidEglzW1di6f6fBZK
	2rxi6MxtOUJ6V1kPuGtjcKNN2ykPnDsh9VsL8pOxYa3RF5ds+5UoMTAnMaZVI7GrU3ar9sCcRoD
	pcf9vsljYpe5ISSZYF5u9iJFqZlXBUq6UAimJ8KSE0xT88CZ9m2vP0WKttAvXDdMPWKANR4rO/Y
	AWNhbkmPep++daaBe29hPhHNVXlz0N4+6YY0KY8AA1BHkk7dDqFHOMhu1SOxPPI5Iq8PdyQsonr
	hjG8UsGAydzdITL5zluZ8GUKrpZvFT/CBIhP/RtyaHu7UE+nce6UNVP89CKXMSfJBuHfveHytJg
	7SHKZn+mURm+bdjd/yhd++HreJ/bL1uk3MD8Y6fiJrQJB9yqxxzpbYfKc9hcnL/s5AFBJ91h1bO
	pbz3A8L8Xp3ABDuNah1d8jWUhNdHFz57Ep3yg1okrh7rUTg1
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c5262489860mr172850066b.11.1796397060030;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm128254266b.70.2026.12.04.07.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:59 -0800 (PST)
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
Subject: [RFC PATCH 1/6] dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:47 +0100
Message-ID: <20261204151052.393800-2-wafgo01@gmail.com>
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

CFE on BCMBCA Cortex-A7 SoCs (e.g. BCM47622) has no PSCI. Add the
enable-method used by the Broadcom device trees for these SoCs.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70d..53cea935e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -263,6 +263,7 @@ properties:
           - amlogic,meson8b-smp
           - arm,realview-smp
           - aspeed,ast2600-smp
+          - brcm,bca-smp
           - brcm,bcm11351-cpu-method
           - brcm,bcm23550
           - brcm,bcm2836-smp
-- 
2.56.1

