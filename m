Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397061;
	b=LMOdehgp+u7pKadMMrs1aMt8oEaI8eUhFCQCHgeO9WqTaNmxxrv/hsgYfPTK/h4EtudV
	 3M4USXkq6oDRbVvQaEYXyxksoL2KYS0/6NOsC8fIaaZvB78jgoINS6ede+kgORrO5jl62
	 5Q9SdHC+AE3RAE1HmnUWaZhcIJggmT8aC1XHrJ/v4BwkhHsIdJSBxWbywSzh6dWn1cRas
	 Cx5Q9t9mYAfRC1YevwnEQkacGXaofXPjmsjzq8dqFZdIhbmZl3tvvcLK11JMr0B70xCQ7
	 XRzEIRlUwyh40PpOsfH6/syLy7tX+sPkfd33bqqy8+6dGE1uL2gbgIFIJDrOMYjWIzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
	b=Ma1fG2PslBNQ2r8pUI47+/FEq1mdxY7S5aZtuPyq6iimFpuyojxxSBPMJIweBl0rZT9a
	 w4Q0Vojl4E+0IZ3Wqb/PFb9s4zsSDoMrPqB0Kk+vaBr8I1IysJO4Z20hxfktFut4cRPIx
	 yfTEF9zmNlJxff+dygGQTVGFBvafg7NZs85PeIYe4Q0BOXKBmB5ReJnrty7WoItQyHhb/
	 fjAj6O35N9Vcu5BLkHWg7GvajZH/Md356vLS+hf0Bbx74ESA6kU/yk9EXb04LmUHoR47V
	 3I7pGsfT4IKIuYuOxS/I4oEZMYSRFXZeSFJJwUjc8MGDHX1vnwPvbs8FopiG959HInQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcSqXzTO;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A830D606A32C
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A830D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcSqXzTO
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so176629666b.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 07:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397059; x=1797001859; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=hcSqXzTO5ECsOEbqIC5mAG5jWszoQSO9afRBKIeF1e0s3GfYIcwB6+xfkY60n7hNEJ
         qk2MQlfoZZDqpfCKwvR9f/dWCBsSf3D33i/HaCWdZSzLHrZk1nRod05XuowQrbVJEfE9
         /clBwJvzayfhrBYEPm+cCsIo2ovpIfaFk6yGYcdvBf/BKUV/jdzdyoscsHaC0I8TzfBg
         Un5FfCufYLig+TzIjpdws73EBAz2PoJYsAsDsL+0R6fOoGDX+aZc4Rxe0EehdK1h5QAU
         Z/nEKZX9jQCoMP3UWldaJXaSnObF8sdrY6f6PhbLufOLCUZxwbsn+QMGib0cXLG+dv2h
         vGyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397059; x=1797001859;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EqeWCnItlA/xze6rHFQ/3MYXDekk4izOK0Dn7yts5w=;
        b=PN+6mvm73NKcC4wIVMTbfaRKR/eH058LD/UHc5OsFvYSPr/yEkxBW/n0Ht2j0cIofU
         HusqBXP/t4faBxfPRKmxUVDncrFbTdZS5pQFDJk1M4bIgnLgjSqi/+OEXvU3PDUrTOqB
         +p6j2Le+YBr+hl45KMNIp7V86gTAikQAzI+nuXIn7QSGzn6YNzo5pUjp/rNE0wu808oM
         wRE7Zw8tE/Fqd1tyeJ19g628lc+DGOEQVI+M43UZaQ+Dcn4f9uBuIP+pMdlKtiBA0/k1
         H1Na3NIf9IfO3j4iU/d3kJXMoZGDEdQI71inddQd7QBQTqdnwpacf22GpwzOpukJtFrB
         0onw==
X-Forwarded-Encrypted: i=1; AL+hErGrPb2oTDvNt3xzM+aB55Rv4uDvstdJGL4cVoNxSusXEARwdgUHGtkAnbuo6d+V6hqOc1k=@lists.linux.dev
X-Gm-Message-State: APuU4Z+0JKJZP4xjcL2YqhEECWDYcVAp3pfhb20XZo9clS/XPlTXl/Tq
	viU6X7ZUx3q2TOBWYd6DyWBWemLPpmNi/ZDMMgxS5VNgQRZ7wnqT8maX
X-Gm-Gg: AZFdTZfG9faTCjs1OYPhq965Kk8zXUqJxlGyBCAwk64138LxvNWbWYKXgvTlO7/6D8J
	wKZRwqgyz308FONsD4Xbsu97PcvQOVio0QzpVerQ4j4WQ5ia4bjlHEjf5okfnCBrhV6eROfFgqA
	AeY0IqhEVdBFB+ftfNOWThpqEUlHnk/pTVnP7vKt3iHCY5xS5hki+BJ0jYlmYZ3ioXkfdYIHWLe
	4cTvk0u+T5V5IzBIfQGaJEhaqFmIJtBk6EuwVH5bnXxhYCRduzXVTXjrwuxFvhq2Rs8drS0bzQQ
	8Bxcw6rqeQLrZv+/+xKcia8CUKPxCu5NP0MgL9lbf+MOhFcj5TR8r7aCgbge9cuAdKb5Ik10P4O
	wXTZfy7naOSrHBzga0YLjRZNKGRvVtPpXnhxZYlvLHtUhKt+KBoLd5qBHm2zNdXeds1EkBvm2Nw
	GUdL+5z9HuaR74zqi0DporA3GergQcWTwqdWbIrESfi8zesO7tOisGeX6z/1cmV0J6Zz6wT71d6
	rF6aC0NLFJE1nLthT2m6iRzCeCLTeDahKyvxtDIqzVZ/ExQ1WuAmn0l/k0HXZmrLLjPbnUfO1d/
	57wMCkGqSu73MDHhJJIQv3CkCUI=
X-Received: by 2002:a17:906:ecad:b0:c52:76ab:1f26 with SMTP id a640c23a62f3a-c5276ab35a1mr20686266b.21.1796397058895;
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b7050sm130371366b.38.2026.12.04.07.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:58 -0800 (PST)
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
Subject: [RFC PATCH 0/6] ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U
Date: Fri,  4 Dec 2026 16:10:46 +0100
Message-ID: <20261204151052.393800-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This adds support for the ASUS RT-AX56U router (BCM6755, BCM47622
family).

The stock CFE has no PSCI. It parks the secondary cores and releases
them through the GPIO GeneralPurpose register, so there is a new
enable-method "brcm,bca-smp" (same name as in the Broadcom DTS).

Working: serial, 4 CPUs, watchdog, reboot, NAND (read-only) and the WAN
port. LAN (BCM53134 switch) and WiFi are not done yet.

Patch 4 uses brcm,bcm47622-systemport from the series
"Add Broadcom BCMBCA SYSTEMPORT driver" sent to netdev.
20261204143652.386911-1-wafgo01@gmail.com

Questions:
- Is "brcm,bca-smp" fine, or should it be SoC specific?

Wadim Mueller (6):
  dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
  ARM: bcm: Add brcm,bca-smp enable-method
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 .../devicetree/bindings/arm/cpus.yaml         |   1 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  37 ++++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 124 ++++++++++++++++++
 arch/arm/mach-bcm/Makefile                    |   1 +
 arch/arm/mach-bcm/headsmp-bcmbca.S            |  36 +++++
 arch/arm/mach-bcm/platsmp-bcmbca.c            |  79 +++++++++++
 9 files changed, 281 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
 create mode 100644 arch/arm/mach-bcm/headsmp-bcmbca.S
 create mode 100644 arch/arm/mach-bcm/platsmp-bcmbca.c


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: 515c03e1389da18d7b6c7fd771358b06c88f58af
prerequisite-patch-id: eda30458b90e0f926a5e6b535feffd678d7136e0
-- 
2.56.1

