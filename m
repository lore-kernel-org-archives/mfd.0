Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485064;
	b=OeB2p3+MwPKrP/YWTYWWp/XKQsvVLd0RdceYZ2pD/DF2A3p+5dpusK7GKRJSJJ4fLVKo
	 EE+PvG0S+5szQRWQBeYeJH6mFCiysTqG+1oN8DygrXjBaR+//8/q8jOxEB9J2uclymOLY
	 qrmUBl/z3lh6beqeBzzjMjSubIWOSL1PxJkfvK45uBt8TlQriEnKig/iZLom3GsKG11pi
	 Alqbw5ZDxmCzwOSjGMGLQYViJuYD9wERKEAQ4peVNfmBQT8zhFmR7rf8TlEMo21FAellq
	 kjeBohVHmMu0968kDD2ITlj4hYwOVT/Y5VEvIaOK5HLgmeOEHGr078C19GsPPZFPTXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
	b=D3DFMeF2oolyozhMjI02gdFG1x23oNUAWtwCluaT5Ux9adCTqIuT1oK9ZockiVYU+kNO
	 vH5I1K0izRbkc+YdaTTGtgSoUbwxvP9xcnNaSghXsXFMeoZwIj/lJSq5avKTfRKc/JMx6
	 bWES2LvCvBTuh5ZGJ7LW7kOlirmAngITTzhh7JQgZK8ZfVSllD6GwnKUDYGJR+OFm1Y8b
	 tHVtnttMxGenmITp/rkNBkVlUXqrDbrOYVdX+X6yk5l9XyMdmvghC3IomkyndKU8XnN5y
	 AU5YSHXE+aRNUR56bGz+yEaDL1JWM9elLBy9UG8JONFjqHyZgMJayRlPC9DA2V7nJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=rDvc0128;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6720B606A330
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 15:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6720B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=rDvc0128
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1607910f8f.0
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 07:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485062; x=1797089862; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
        b=rDvc0128PV7CDQmW6dbhG5iHlNUvlDtK1KNgkfFBMWAU280Ys7fiF7U5/WqL+5GR3u
         NhWruEZCR1aSZPsp0CyKpjSUbF7SJHFgbaJrbFhcy9PFkvsfsvXqcCuJzO+39t2k77B1
         otMIqUfWv8Ss2u9hlLt/ujvwr6MVXIXjC6QVKuUX/tl9/fjhDWtvD800VWp2JXLGKSqK
         CEJqTY85oRRghvRfYXNcHDwtXlmg0XZXUjz4/OEe+dIy8tZ1upcj1T1/MCDP9Ujj1quV
         lEITPi8qX/fhPHcDof9hGpRYh2dzAu/Gr76sWJ23u4cx7pVXoZYsXp9d40uMbvid7XDH
         T8aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485062; x=1797089862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hmf8RdjyCBcV86sCHk6kcYmSlYMNPLur7xdABgVa1EI=;
        b=bWZiCDj+rqqW2vEyrOY31FWU2ariEt09fhKwqICzukg8dPAJ04y0wfGESdi5n4HNyk
         5VJUgngOUxZ7Vw/SLYJKK6Y0Lz+HullJjm8X0xJqZgeCnZJJ6ounNTJJYdl5ulgvEOUK
         TNeqfRjDBk5eahEuU75XxNJH8evD3blqjys+NE9QcI31l++qVrsTpQiIANUhQa2hbtjN
         CQKbYsZEj3dbtbxqE+Meu5/Yw0EPqaUW90Ega404r7Hroli1/jmsUUCKWVS8BXPWO4bW
         pHqUwCsiTT5cExEEJv59hSmEFRe0E+3/MWJyU1aS9u3eJ9kelm3qQDleaeJO98g5Zk3f
         vQuA==
X-Forwarded-Encrypted: i=1; AL+hErGbGKEBoZzqp57WtBUfANtj7MmQhICEGIoUq5iwX2k07oD3W0Gr5WMUbxaHU1/8Y1abr84=@lists.linux.dev
X-Gm-Message-State: AB4q+uExY19VRZa1L5mhdZvkB8MeAuzVXhMn5d6h37g+gVBV3wr1ff/T
	yTmjUeDQA4Cliqo2ySWGChB1b7XCwvYloFlLRcHj8yU3E+9OIwtvyxzUDpEDArKLk2E=
X-Gm-Gg: AZFdTZeD8weuk546BoHHr0+Gz0RwM4b9TWlYWwvS1Au1wvnJ9I+Nwo6a72m2Nn4X7Mi
	RyeOgpVE/ePm+x+Tk81vQjzEaSVn4iS0/eVALDEjHXk70FOLLl/7YNk6MgeGtJ97SPUcECO3s3u
	cJ1nZ+OKru6JJORdaM+QDE25Zbw2eK0Z5j73XlAvfFzwRyntB7cWKWQVuhauX8A2NwStGDYNG2e
	YWNYdV2qVyCc8Ug4hWT5jvc6PTctFFfsquJu+g9ufS+zxHUCwP6W30mHNxHWderfO+Dvp4qTuHF
	8J3t0vG/w8vPuodalC0AjdDwmeSiX6DBIqO9dZjpCFfZEnd5reZhGWy3xvhG8jwWsAAN7H0Ipix
	+DjKks7+5EiPv8MvXnuGnj6qH+TQfFu3wHDQi3Z9kl6lniWxzhuz1aPdK6TBjSpHxOVzar/ind+
	xAtGuZYCiyLLneJT4B/iAKqtwxnrFCnVi822GvY9z1N3MiMtJh4dUYs8rdHtFoT4RlrG49U94oa
	mSek1y+e/wm6N5DH8IfzwB4bvQknQStZaByw6V6Ug4ogk/pOkvBLdEfbbG9YmlnVh7zbiIJ0pHc
	C0p9/U0U5ym2B7qkg6jkMZekNxeP1UHdnDjkjkDT3ngevk9s9Q17S2FZ4sW7+QZqR2aczS5F44K
	2DhC+suVB
X-Received: by 2002:a05:6000:4310:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4d1ea1d5eaemr10294074f8f.31.1796485061686;
        Sat, 05 Dec 2026 07:37:41 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:41 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v3 0/7] Add support for the X-Powers AXP2101 PMIC
Date: Sat,  5 Dec 2026 16:36:17 +0100
Message-ID: <20261205153625.21329-1-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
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

This adds the AXP2101 to the axp20x drivers: the MFD core with its
registers and interrupts, the regulators, the USB power supply and the
battery charger. The PMIC is on the HiBy R1, a music player built on an
Ingenic X1600. It follows how the AXP717 was added: the existing
drivers are extended, and the two power supplies get their own
compatibles because their registers differ.

Chen-Yu found the datasheets [1], and v3 is checked against them. The
AXP2101 comes in two variants. This series handles the linear charge
one (AXP2101 datasheet V1.0), whose SW pin drives DCDC5 and whose
charge current goes to 1 A. The switch charge variant uses that pin for
its charger's buck, has no DCDC5, and charges at up to 1.5 A; it is not
handled. The R1 has the linear charge variant: DCDC5's voltage
register (0x86), which the switch charge variant does not have, holds
its default 0x13 and reads back what is written to it.

Not handled yet: the PMIC's own fuel gauge (the R1 uses a CW2015, and the
AXP2101's reads 0% without a battery model), the power key, the ADC
channels, the TS pin, and writing the input current limit.

Tested on the R1, on v7.3 with out-of-tree board patches, again with
v3's register map, DLDO1 and termination current changes:
- The rails the stock firmware turns on (DCDC1-4 at 3.3, 1.1, 1.8 and
  1.2 V, ALDO2 3.3 V, ALDO3 1.1 V, ALDO4 3.3 V, BLDO1 and BLDO2 2.8 V)
  read back at their stock voltages, and the regulator registers
  0x80-0x9a stay byte for byte as the stock firmware left them. No
  voltage was changed from Linux. BLDO1 and BLDO2 (2.8 V, the LCD
  supplies) are switched on and off from Linux by the panel driver,
  through bits 4 and 5 of register 0x90. DCDC5, ALDO1, DLDO1-2 and
  CPUSLDO are off on the R1 and only come from the register map.
- "poweroff -f" turns the R1 off, through COMM_CFG.
- Unplugging and replugging USB gives one VBUS_REMOVAL and one
  VBUS_PLUGIN interrupt, and the USB supply goes online 1, 0, 1.
- The charger registers read back as the stock firmware's values after
  boot, and the battery status is Full on USB, Discharging unplugged and
  Charging after a replug.
- With v3, the PMIC registers 0x10-0x1b, 0x61-0x64 and 0x80-0x9a read
  the same after boot as with v2, and regmap's debugfs shows COMM_CFG,
  GAUGE_RESET, WDT_CTRL and SLEEP_WAKEUP as volatile.

The series is on for-mfd-next (93360adf2793, v7.4-rc2), builds with
W=1 at each patch, and passes checkpatch --strict. The bindings are
unchanged since v2.

Changes since v2:
- mfd: the register map checked against the datasheet (Chen-Yu):
  - the writeable and volatile ranges split at their holes;
  - COMM_CFG, GAUGE_RESET, WDT_CTRL and SLEEP_WAKEUP made volatile;
  - TTE_H and TTF_L dropped, and DCDC_MODE_CTRL (0x87) with them: none
    is in the datasheet;
  - JEITA_CFG3, THERM_REG and CHG_TIMEOUT added, so that the writeable
    ranges follow the datasheet's registers.
- mfd: every AXP2101 object placed between the AXP8xx ones and the
  AXP15060's, in the header too (Chen-Yu).
- mfd: the commit message names the variant and the datasheet, instead
  of the hiby-custom-kernel driver the v1 and v2 register map came from.
- mfd: the i2c_device_id entry uses .name, as its neighbours now do
  (rebase, and the Sashiko review).
- regulator: DLDO1 goes to 3.3 V, not 3.4 V, per the datasheet.
- battery: the termination and precharge currents capped at 200 mA;
  the datasheet marks selectors 9 to 15 reserved.
- Acked-by from Krzysztof on the three bindings, and from Sebastian on
  the power supply patches.
- Rebased on for-mfd-next after v7.4-rc2.

Changes since v1:
- mfd binding: axp2101 placed by the order each allOf list already
  follows (Krzysztof).
- usb-power binding: the AXP2101's input-current-limit-microamp
  constrained to the six values it has (Krzysztof, and the Sashiko
  review).
- mfd: axp2101_cells is const (Sashiko review).
- Acked-by from Mark Brown on the regulator patch and from Krzysztof on
  the battery binding.
- Rebased on for-mfd-next after v7.4-rc1; no change to the code.

[1] https://github.com/eggfly/AXP2101

v2: https://lore.kernel.org/all/20261115171150.64431-1-olivier@mgcrea.io/
v1: https://lore.kernel.org/all/20261023100401.67592-1-olivier@mgcrea.io/

Olivier Louvignes (7):
  dt-bindings: mfd: x-powers,axp152: Add the AXP2101
  mfd: axp20x: Add support for the AXP2101
  regulator: axp20x: Add support for the AXP2101
  dt-bindings: power: supply: axp20x-usb-power: Add the AXP2101
  power: supply: axp20x_usb_power: Add support for the AXP2101
  dt-bindings: power: supply: axp20x-battery: Add the AXP2101
  power: supply: axp20x_battery: Add support for the AXP2101

 .../bindings/mfd/x-powers,axp152.yaml         |   3 +
 .../x-powers,axp20x-battery-power-supply.yaml |   1 +
 .../x-powers,axp20x-usb-power-supply.yaml     |  12 +
 drivers/mfd/axp20x-i2c.c                      |   2 +
 drivers/mfd/axp20x.c                          | 117 ++++++++-
 drivers/power/supply/axp20x_battery.c         | 222 ++++++++++++++++++
 drivers/power/supply/axp20x_usb_power.c       |  86 +++++++
 drivers/regulator/axp20x-regulator.c          |  88 +++++++
 include/linux/mfd/axp20x.h                    | 114 +++++++++
 9 files changed, 643 insertions(+), 2 deletions(-)


base-commit: 93360adf279353f5518e4afdc79a67c256dd352a
-- 
2.39.5

