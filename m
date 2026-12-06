Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585735;
	b=eVVCFmQT3yfYH/Y6tRAS8ZtYjvYG2HL1YF9Q8ooyu0pLw9qM5l6oCLZ7GUHwvmcVC27f
	 eNmpjFEvnL3PML4Awly4zY4MP4fYYyCD5d+9eOOdi1xxVSV73XefqBWIS39ZyWygtZZLS
	 E0r29CYs6IsTmML3FUIHOWrB1HU8Eo8/kft9Wtj13/NHNesqVQgdDJAMoe7M6FrVj+4WB
	 o2JUDfu5ifm3dbgB1GTjxQcY/G/2uZgFq8uHk2YfbzxAU/v37r050HhFDm5YFyn0xi5Qv
	 oAA0vXJxwriqUQcr1EGVlwfEFFxzVjsMNdC7HX+XjpCJuCm+eqx99iYwl87ICteO0wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
	b=m4WHEsJcRf0b4+xNL1JRooJKt7iREGGVdN5oQy0xtuQR979CjqXTRC5j4Hah9KtitLDI
	 7kpiG08/zLpUGAEmpVpu/tTZo48gglM1GPgTNDEGyPsILsMIri4YeN4s3M71gkg1YP6O1
	 CPDJBHAJkuyFgw2NCMfNZd1xoQJ41y04xsRB79OLy4yrpCfH61koktcKobymm6OMwVGHc
	 l49aIwDdavpPxF13qoAP0tmkktMEveY5xI5600HMOI6IgCeBdzd3wIiuH3k0hEwpLLnaf
	 G/LjM3NmCbF6tDjf9ilQGky8cbFw/ypGKAN/ehYi+wlLESUwMZ0MRwOkdFEylekJ9VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeIZhgYZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14309606A321
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14309606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeIZhgYZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2715241f8f.0
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 11:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585733; x=1797190533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=TeIZhgYZej4jRRIzjCHC0ArQga13IDnu+eP0lsBQZp7ZB3GJf5C4UEEAJ581mNbfde
         1QwMnH9Ypu/y+c4BulqYplZFlPgcsgfhBKeoAifFFYGhNUwVj+4GSAvRUVonCGiAfIAZ
         CKSWWpWY0XJA6LnmslApu8SY8egpdpED83al9JLK+xb4Ub91ql2yWLA9dz/lxxjKClh2
         U93+VExiyQJALxQYl9FuaDTkkpcFETkhiDw4vCk/tH2WWV643H9542uTpFRI+ryxcyYp
         NTqLKfWQGa16jXmkn2TUBt//tqjW74G1+KHpLbOhcYbT46mFrdG9F2yI/8756nYX3pzV
         9jFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585733; x=1797190533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RB1vxklt+qaLBZD8k285CWMMAfVFrFr8Rnrc/NAezOc=;
        b=aVLbVgNBTXlwWTE6/jrJZEBWHtQo+rTiN7BhWszGfWn7lG/ut+j85p0rBa8DY6xvsD
         st9OY3KUn63oZbYntK6dSEvpJd9s9d/45UHjxNNkLZxolaqh88T2Uxai0vN52l8gVUhD
         18yZsjJyz1LA6dWhOZYruTXrRpFsectG0B4NJOT41Yo6TC/zQr1KwhZz1Wh8VLH80cjz
         VfXhUE8SZd81ZLj97xWg7uQakJmD4uGIUktodDV+ZQdX8+s7l9p2F6bndLfXSzYrFUgm
         MdLi430rXs0bDhftFmWXZ5Z2Hpw2Cv8x2YS0DVVM1dHLEnaWTsGNXcvX4i9DnoBAhhhs
         cefw==
X-Forwarded-Encrypted: i=1; AL+hErE4VHa7LRD7fS9GtzpH3/SEltU4h7qxKTvlm2xoMhI16l2N6CPILtO8WqtpdugMTdXujYI=@lists.linux.dev
X-Gm-Message-State: AB4q+uEo3+CZJ/oy7vgZDCOyoZccIUITxXugPLOf7tF3TlroWDq3T8/F
	zd4QhTZrTF2twnNlqSSfZqI8I6I3PFQRyeWDeRInut1Km/t6CjcPrblK
X-Gm-Gg: AZFdTZdEDQObxLRBe5qR4YEJB9b+tJ7t97r2Sl8oFeBgosUbJ9zYzM1ZIwJUaNVuBOx
	+mpraYALoAiORtOH1VSAINrxc8TgqBMKNcryHOdL/fh/pAfgPKdY2e2PjmP+zUTSg12ayf7VjG5
	M5v0ypW7u/vts2/rBhgUkw3CJD7n8H9Aepo0ckTNoP5Ty5w7rp49xKWpBWIMJiJ2GjMPcMahn43
	LJpzKszIFkmuA+a4oBVdycbgiCfghrvBlLZFDdXf1jZHrH5oSORkmW9LPZZFQfCYRFmXkjX04Ky
	zOJO8XHAxDIuearkKhEkwdkt3svd1L6Rv12ibrsWKFx+MWidEmGLSMk9Q/59cTUpffBKeR0xgLz
	edaxkdABbXMFAlUg/2ZvhHiNvlKmBMT6k1TLZd8L0SP4ZqlnJ+rwZZcf9J1d3ua/O9Z0b/VeMOI
	OeBtIuCpuZCDBe2aQ+bZyyJe9xlHQ4aZ0CwuiYHfL2eRLxsWX7Agk6SXry464lAqMFelPODpc2J
	1/rwhNcSs2H6rQAK+IqXLWVfSdSGuG46k5g2BL+oXrJFr0WFEoqh3SgNtWDbOdRyBiAYHF/LzbO
	OruDzauuNlVPzCERm1q3NaRRIS6Sldqy+lqX5WR+P0aUYz6p
X-Received: by 2002:a05:6000:2f87:b0:4a6:4ac6:d950 with SMTP id ffacd0b85a97d-4d1ebca0b25mr17409481f8f.39.1796585733376;
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm19032861f8f.33.2026.12.06.11.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:33 -0800 (PST)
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
Subject: [PATCH v2 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:24 +0100
Message-ID: <20261206193528.136838-1-wafgo01@gmail.com>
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

SMP needs two patches which are not in soc/next yet:
- Linus' "ARM: bcm: Send the BCMBCA CFE wakeup SGI directly" [1]
- Jie's "dt-bindings: arm: cpus: Require cpu-release-addr on bca-smp
  secondaries" [2]
With both, all 4 CPUs come up on RT-AX56U (tested 4 boots).

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only). The
WAN port works with my netdev series "Add Broadcom BCMBCA SYSTEMPORT
driver", its node comes later together with the binding. LAN (BCM53134) and WiFi are not done yet.

Changes since RFC v1:
- drop my SMP binding and code, use Linus' and Jie's patches instead
  (William Zhang, Jie Feng)
- DTS: disable PSCI like on XG6846B, cpu-release-addr only on
  secondary CPUs
- DTS: remove SYSTEMPORT0 node (Florian Fainelli)
- DTS: MAC address from CFE NVRAM as NVMEM cell, drop
  local-mac-address (Florian Fainelli)
- TWD: document the larger register window, add reboot child to the
  binding
- sort nodes, use BCM6755 compatible, add board to bindings

Partitions are still fixed-partitions, I will look at
brcm,bcm4908-partitions later.

Thanks to William Zhang, Florian Fainelli, Jie Feng and the Sashiko
review for the comments on v1.

[1] https://lore.kernel.org/all/20261202-bcmbca-smp-gicv2-v2-1-da89fbb5dbb8@kernel.org/
[2] https://lore.kernel.org/all/20261205080738.1477219-1-hjf3108@gmail.com/
v1: https://lore.kernel.org/all/20261204151052.393800-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: mfd: brcm,twd: Add BCM47622
  ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
  dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
  ARM: dts: broadcom: Add ASUS RT-AX56U

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   8 ++
 .../devicetree/bindings/mfd/brcm,twd.yaml     |   4 +
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      |  29 ++++
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 5 files changed, 174 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts


base-commit: 21f8531821461fa0c05e4605c01d8d56d28b514e
prerequisite-patch-id: ce4a9efb01e7fa9ccd4d540618ed8248e936b5bc
prerequisite-patch-id: 976421534cfb14af967dfc2b1ba8f18d6576f2b2
-- 
2.56.1

