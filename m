Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803594;
	b=Kkpq6iurgaRMuH3ABAQldYjdB95iSSmVut804R9Nm1EpXxb/eifNgC56QRwuYDL/ccwA
	 wS+NYipXRcnajGhG12M2tqTghrBJdl74mtIgV/fC1mdNAXjVyeAcp3HvWQjL+cXeetomy
	 P0pEzdnb83R+C6jX0xSgJbvevnVwIV2KIF/2GbseYKcOtQrDee1f7k4+C8LVxOx1uveVS
	 ya7HcX4W6p8VywxIbRhQoCPip1TxzstVpYC0KUtzs5eegnCqoDoDo9N30iIWelOtVQ/oB
	 2ctSJse7dnfci1Tu46qkdebPWK2RN1gzx2lqAORlJEq/2qSLQRIxZKv4AYnmp151UFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
	b=ujcmz2ihIZkDHq8+3pQyBkv0dlh0CPgMJr4vy4rPw/wNh6SE5xfuqtMpadWSLzLvSCQb
	 LR/U4TjzfX7HxvAwVxjwfnsjHDa6SkD5m3KQXTt0wj9OFlM7q+8gFrYg1WU459whBeph4
	 vzgJ1CMBnlbE9/kYKMIBgOZONacje2Q8X0Bps9jbhy6ouCrwGsTChVYurBGfTAM93lv88
	 bKSjuPWq1STmlV6jmwCHp9rhRQXZZXCUpFm+s/SERK9shDkPlI/j0a/BtfMSWapfs8Z38
	 ehsiwmZJoygGtlOJp5u+8+nMEFoYxgThMwGpCRYx9W9GAS1k20Gi89Sko7BPSnHbmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcwOfZrg;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056CD606A32D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 08:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcwOfZrg
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5552751333so84030366b.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 00:06:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803592; x=1797408392; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=DcwOfZrgUSsYjDBi0ovqxmif0uQui+v/vBNXFOpCUuM3bJVAn87wDZA5PzW0atB1n7
         5asQhvUG0+bryLqiqDOpkK8shwypKDSHKJYObOXTHt9K2ifyCdW5GNfype2OcSsE5KOy
         J7MisSpEaFkMXyeq7q0Uo2xTuiahZs082fe/ga7Q/imzsmAYHt/2Dxn3LQbPDwBKtHM/
         V24SgHzBGYiQDaD8oD5wL/Vor8Cci+gPNpIu4sXvCnZvxpooQYz0acoQJr+fgu29hGJz
         3iVjuVKEEbUipXfEfc0nUyrGzbza6LL4pQkZxGQ9J52SWt33GtmhBD1lYxpzOmumE6PE
         brDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803592; x=1797408392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGpOsgfn51gozYgcFTZhO+QGvT95YaVE9eC+jyDcdUM=;
        b=XZrNCIwEF+bLkxX1WtMfLrTzdnC8xrojla9Cok4sRMf0iCCn5pY0ieRbf1L6onQCGN
         CFTt21mZLVaTIxqInPvmNTxxxKNAwlbmTUtZMEAhOISBnr6b+8RKs2Nxg/Du3P7gJb6O
         lE3AzURS205JLmS5uPvv90C3J8PGEWkIg5Eu8DSLVd3Oxhf/B9Ew08NkTQeNWrLysxYy
         A0/8v2If3Cdvm0aNC5xUDdmsRoWoG/nT0FC0Qxgy+QXNKIM8dfQxyz3T+evCfSLsrezc
         i0zuFn/y8XiqZ+cwDQr2GPnedEz+pKdntzRLxTO8LMxwIajq8x4kK3fPd5FFesG324cn
         dYXw==
X-Forwarded-Encrypted: i=1; AL+hErFTh/GhxT/E2g86oLc+A3kP8zDv19RPkZTFI+KBdefHhd5mZKyOn0TWf0zy8QxDCboeTaM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHxcNzNTxIJ44OvQD8XLblf7aQDQ0nkGRp33J7AHPX1UxJ7+uR0
	NyQN/9WCghTK3tjzU/vRu22GF3uvq5PDmBW51cYur/chvWWqJwBK6LBqOwePoePr
X-Gm-Gg: AZFdTZdPUs+XEkm7DNGC++J6PaAWxI9vIQ9Uu74HIb6E198bd43bADBa9zjGnpE7+m9
	ptpUyJWKON2pZ8wndcbtLFvlUrpu4nseAHu+S/QO6j/npkCTxlfKKTN6djpiXA1VxWPQt+Wly5e
	Mlw288jMYbPHzG2AWoB/DoPZ47dbTTrw8e2rPNU00ZqYcHVB/USz541Q32UEjQgbfoxB7FmaIpM
	V0hXj2rt1KpnybiOSjjFTp7+Y8frIkDgvMDsaHh4MIemt9cREGT59FyUKTXspvMJtTTFr/pv/yr
	jnkeBGPnZ468iY4CzwPYZdIaYsKWMoyZk7d5t47g14jhdj1nYcL8NPfv57kloHp5DigFSZ6nzPF
	9RZL+26cJ5rNMMmCddUKsU9BBU1MLaPmOwRsG1QyFIVfHINK4Z4lN/c2N8lob/Xx33JEpO9SoTE
	XiAhZ4U3BBvr9rQH9Q5QcpgJ5d9Is5InyOuKBFnQ7aVQEiYG6blvG++R7mnimsIluCtkKpaItlY
	j9LeRbZH7cC7202gQVe8NEJz/DQ8fSyczgeJ39cKa3GzYJkUWXAaI92pkpSj7M6W08ETuJusf1P
	elO8VdFg8EWjNJz17Vk2wv5+jlVVIkwQI4p35S6DVDA5OSB4Dg==
X-Received: by 2002:a17:906:1982:b0:c55:8df1:402d with SMTP id a640c23a62f3a-c55965eb806mr101579866b.35.1796803592046;
        Wed, 09 Dec 2026 00:06:32 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c7d484sm57291866b.68.2026.12.09.00.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:31 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: [PATCH v3 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:25 +0100
Message-ID: <20261209080629.24676-1-wafgo01@gmail.com>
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
family). The SMP patches from Linus and Jie are in soc/next now, so
this is based on soc/next.

Working: serial, 4 CPUs, watchdog, NAND (read-only). Reboot needs
Linus' watchdog restart patch [1], I tested with it. The WAN port works
with my netdev series, its node comes later.

Changes since v2:
- drop the reboot node, use the watchdog restart instead (Linus)
- rebase on soc/next, the SMP patches are merged

[1] https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/
v2: https://lore.kernel.org/all/20261206193528.136838-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 +
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   1 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  21 +++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 7e987df82b4e02d4c742dfdf4185593cc0536302
-- 
2.56.1

