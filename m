Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607240;
	b=mjWqL5DNDLe/q0ZmCUn5me0Ui5RogG8qO5GSWQSFlKw4/BtNqsoeNySOc7pqjSu+SuEn
	 nD1IgAuPd5jGNsDwR6uawBcYbv0SJSdxQ2wk9A3t/XTr8XxaaWV1+BCja9doMvVycv1wT
	 dn7t1kpqR0UA/9Bj8gYDc7+ggcYZ3cwlPrrRynXuxnhsSvoS4wvfQ3pRO4MWl2xfu+fhY
	 droUIGwzELn/KrLb6hPNbQe4T/sBLxOIyh9FGH09kOn+akWRGqYDjfMwrga5zjBXCoemS
	 KDn/xhpU5UQ8oKOjRK0eGBHmZ4+7LpDPm+51Oz3Za2DgTmMLl/fk3o55WHNOfECwN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
	b=Y82pxvfSIbotJYMzR2ydYQOLlEMEXN/9RoBvYn5SByklFrxUk8ysW4vqeLxfRoocwqng
	 ImFiMZjY/DORpRdqjuLZtaX6OswEhkEG72oIPaXeUjL5Vgh4ljDA578mGQXMh4psHA7nT
	 aKABnoVHB3zHCbF6xRZtCxXkdgDKf8rUSquDddQ5EdA/2+4QYUT2HEtrUyIrrWdwtTPxk
	 V4VVsRvlGkiAKBIEbNmaHnoRKo6D/FYN/BgBM2omHKgPFEAxWoNNfqEP/xVjIj2MK9YZT
	 Ak3EB9SQ69nkmuzec3sa5gUDAjfgjOi1iCAMB+Ua6C0bvy/4PLiWlAG9f7hkqpcaFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsawB8V0;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD4C606A684
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD4C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HsawB8V0
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f05bc71e01so12202935ad.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607239; x=1798212039; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=HsawB8V00EzIM5jTlPqJSUGljjky8r1qcdI7ZOMPifXend7+clRV5ZAUEzHnLaSJ+V
         foh3Jd7JYyvxdU3m+ExQiWGjvth+K5nmFxxYroBHFjx1rSXC9B30AhlXTiscLWURLlcb
         91zMrUpE1p0i9O8ZkxjIFGMqL+YxyutO7yMxZiSD4bSlwTVLek3fFf290fqRFqqYrRal
         9GMQASEqbP+ax+VzcihdmJ3c8j8rttlVdn4EQunDDkSQOczgJFMchwgYnKlIYhMPOT2q
         lKbbuf6WUQIK3GOn2h3LfKGZYPhSf1A8+nqqsA3uREUXUmcXdXAidmFskGOl5bcBxlUp
         jflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607239; x=1798212039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwM64OxjPfzf2zUwuAKFVLgzmmjY2X07Sb1vQca99c8=;
        b=zIDvcefXZqYUyhcjSnZ2b51QkLCaSwPCI+auFzEKekpaTrgrNn5+MNp8hVuvlqsWNF
         R1AQOZyq++FKy73IgIiLlg5PKQEC6yv6qec8I7Fuhjs0OsW3XSvagN+UxolLlDUhuP68
         9oDLBCz4FJliryOynQkNazkZ0RR9hIcv3i2ZAv8ElL5fwiDMDQG1R/Hlgpm4x98KMygr
         15VReocvcXfdjHZkXr9GdnCRfr3fnq8WYGmO2zz78mct38MRoBbpXhQgz68Rwg2LcIAA
         YK4WjxqHOAamaSeQ5AE8JVlW7hM9FnziDF4noO8PrkG+QrPISlNjVqtp+hyDfj/vao+T
         MOWw==
X-Forwarded-Encrypted: i=1; AL+hErHjp6KZJP9bHN8aFEVaz5KyjsHF9LifbIFMBGzzwWNuSK9h7LSajdUtqiabaT3RCWNwH/w=@lists.linux.dev
X-Gm-Message-State: AB4q+uH1IofuY6pWNiv57yn/eRLBUpFeN22FScFuSHtraX5Pq7mnlqnq
	78/L77hiuP2jGzRgzIgliMhZ/dmP5PNMPrpdzHWPa8CWs0bryT9TBIWo
X-Gm-Gg: AZFdTZcrMuEU1jQm2M0HOX4o0FpDHogFm2UR0LNKinQtUWcMzguRpQuZFy9ZhCxOPYu
	buRv5zaqz2KdikatNFinZxY2nz1gbWcrjG5fNiKFgNw1JqLSYnbPPkYsIkbtEM1AK/7ZVdyxhOa
	JNZja85UXv2mfD8SlJRr1yaVm9jxPtdBkhGX9D1B/PHyKIBawfhP0gYjkU4R/+XXL2P4dQx13yE
	i9zf5ENL+De8sLms97QW7xoe0/qL7COHqYck+kswdd3rFC4UgXwy4LGt+JD37ZI/dlDoAue4Brq
	afPrgLEFEz+cEL6u5g5parNvYHHIBmyEFTXwAKkAXZISLXd2Zd77zgZ8LQsbfkivK1RwKsCNHxr
	hXwqLtXS5uV9DzW+8uOnHas+e3Lsil2QntPgU8VMTbjMyDQxI6i9dzFGdU8PhS4X2dMiAAfu41p
	at0BT0TaeWKa5GPhKY9Q+3kO/f1cM/Dzlk+XbvYs+vVWjHboFqzs1QNP2m1bFP4D+qt+wcS4vja
	k5LAYV70Q10CpJNaExnWvTYWLQkhKRNE5ggbHEcpSNkEP+gI1SLXjnI6aeqn2BkR1oNlpvVd05E
	xLQw4a6uBqHFpbFAdhRr8xuEUH9ssJQpvAzuFZjvc1O7L4beN1LmrVdqDIFXxscbT8vvJCrfZDc
	QXcngjOWxGfzvuOKjEFLNy56XBjKep4PAoUlzorchxaMn02/pUqw/mf04pwdOZssxGwCWX3jzm1
	qk
X-Received: by 2002:a17:902:d2d2:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f548cb1ebfmr52506455ad.35.1797607238440;
        Fri, 18 Dec 2026 07:20:38 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:37 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v4 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Fri, 18 Dec 2026 23:20:14 +0800
Message-ID: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A
battery charger, though some registers differ. Their charge voltage DAC
is 12 bits at 8 mV per LSB instead of 11 bits at 16 mV, and their OTG
voltage DAC has a wider range with an extra range-select bit. The two
parts differ in the manufacturer ID (0x01 for the SC8886, 0x03 for the
SC8886S) and OTG voltage range (3.00-20.80 V and 3.00-24.00 V).

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886 family can be told apart from the BQ25703A. The last two
patches add platform device ID tables so the sub-devices are auto-loaded.

Changes in v4:
- Return -ENOTRECOVERABLE from the OTG getter for out-of-range DAC codes,
  including the 0x00 reset value.
- Correct the range-switch write-order comments and changelog.
- Add Tested-by tags from Weihong Guan and restore Conor Dooley's Acked-by.
- Link to v3: https://lore.kernel.org/mfd/20261215141210.617139-1-jerrysteve1101@gmail.com

Changes in v3:
- Add support for the SC8886 alongside the SC8886S: same charger and DAC
  layout, manufacturer ID 0x01, OTG ranges 3.00-19.52 V (low) and
  4.28-20.80 V (high).
- Name the shared definitions and functions after the SC8886 family.
- Drop the Acked-by from the binding patch, which changed, and request
  review again.
- Link to v2: https://lore.kernel.org/all/20261210150003.853955-1-jerrysteve1101@gmail.com/

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
  mfd: bq257xx: Add SC8886/SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886/SC8886S support
  regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886/SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  58 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  52 +++++
 drivers/power/supply/bq257xx_charger.c        |  75 +++++-
 drivers/regulator/bq257xx-regulator.c         | 221 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 437 insertions(+), 4 deletions(-)

