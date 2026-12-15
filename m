Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343944;
	b=3N7iykNEUL28I6tIKVYoKvqebhC2vYrtS+j8K2kdRm0vLr/tCAcdg2izzsB32JsJSu6H
	 A5n/PvbHKXLDpHO0NXJs3ensWAWtrTaF+dtxl2lMAQgypcHSeaA1yKWbTqvpBPk76Uq2r
	 5UfMSGQ0+73AZI4OqmrZI0pl1a1YOSciBrA3hp8d8A5A4YWF6ECGpCbKDcfEDcGQ4hZdM
	 ZNqg7cblsJ6t/U3ShpwCDReQenaIe0H1Hm2gspJ2nsioqFAAU9XkIwZuiH4qOkPBXhURv
	 AQCW4RGoHjQmwT/GCbS/fcklvTPJlDK0NFODzgOBbdd5KTcE7LnIVylKT85DtVSqhiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
	b=PrJyPLIdH7lNwVLEDhTdfO3NFS4pPAdrPeOshHYa0Aw8W0xUO5xIm6KUiLPFZHcc2cEX
	 wnZYEn5sCkBYMlRaUVjo/C8TWodr2zJlp3jfh7ZrInIO4SEDtljo/12J7ZAcYJFDnRjly
	 9flbNOO0OlT7MS4WIEsEF6/KaHpYWWTmEbeR/wXFG/MPM+62PyDyH5/czGIwfmpPdtHDP
	 FdODib+WzURMglcXY5/O4NzRNmZXH8GwpZN7guv0bRyvvcslyK3dBwady7Zr3eQE2mCn2
	 7NAjsx3AyuKAKAuR4TKEFaypMeiTqpeEAoliln7NiGw12CSu/CXI6KL9rF4jTXoWBiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM9kXxfN;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83734606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83734606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM9kXxfN
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so392720b3a.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343943; x=1797948743; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=SM9kXxfNdaF1SqxiI+NDP1hd+cp+zrGpKZR8xAi6Mh2V2wvpiRkmEDACCzJR146Qkd
         qUSabOfbelfTRt8LlR8KtEIAUSNIFdMqZqvBGnNeCFBoI/GwzdquGH7JkkXeLiw2Cd3m
         EWE+pFTgj0eCDteB2+fpcUPRk+A9judN2YlQsDeNzYaNp+gSLydPX7LNsqetkkee1nyC
         xVjlge+7122tamm2idT4bX5agAv57hsd3I0Kz3nL9/EeeISc5J/0APO8xBrTYQ96YfkH
         KozGfClsO9LSg+Nb//vJgOFHkm2N9dv4K5Ei41tZmj1qD1plBTREXR59hiZYcG1Acr5T
         x4cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343943; x=1797948743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=p0GLLeQr8qapHm7zLgWu9kbMjiV7Gtd9H9j85WDIcLYZhVwHIKQzBKAWXI9x0DUeIQ
         VGJ8ISyqzvW351BSNaukV1l/FZqImmFNbqCFvfZg2q87eY2pggEfQCNztoPjZPSWG0uU
         6rinR3OaXxIvxGwTWb2/R3hf1SuuoQbxL5JAKaG9Mr7zYcAeMzk+p4aq+fshr7dZghp6
         eUC9/Kq611ylYxLF1M/oWzpbsCX1YJ+nfXkYTbcECT72j2JQeA41nCfvAXP4QWds8x9R
         i83BsMnzvPTZwsb5CJQZYUnaKvAWvnBcHvNICkFNXnMLdowqhxM45ijCuQ4pA6zgY3SS
         LFHg==
X-Forwarded-Encrypted: i=1; AL+hErF7ObRuhIe1kJ5n1Al04E0Q/4v/UfEsXkC34YWo/F8lV8yj85FHZjdLrMiDfjU5DQ+71Y0=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5YcKs2j4oiB8tRcGwMabOq1OQlTbI3UTmouPO3Fu/4SVn1/iQ
	XQzkwvmqJ24s82v/+n0tVDfYWSkeI83ReAduwNTeipoWm265ncN5dZqW
X-Gm-Gg: AZFdTZfjqeaLhJnMnVLwf6LhhLH+aNdpboJHMBufyRpl0pO581MwOcg9J5ml9Q+8epD
	pDVh7IeEwV9R+h56hWJ2TiuZzp+cXSfaMErKELD/2TVwKyBucrMWRewetCwyqGWZDtUvAsgG3KP
	jp7dR5jNT1kKI1OfazCZ+cpg9XOC8is8IGwVilzEJRARIZpiguLBz8s/yyf8ZrFaax8Pwudzr2H
	S4nIYzvnCiNrRYGt3p2GgCQr8qQqOu1IbBSE6K6tYv+YfH8sfKRIP57zqqPgUrdYkoXhGYGA78I
	psK5cpFIw07u0RQ/tyKDzQgZiJ6j5o9IMquLE2T8eheS/lT1EPxXv75eNtYzn6LnmrfK3gRg/eL
	62GPUdQcYXZeiS6NHcdy4Bj0tHoswi0+Vh6+CDZOyCKht/fChrErFBN7jUBX0MOlmNcZktETwLU
	n4bQAYgKXsUlhoCeeYmpcrPaYguVbpBvFj108CunGd0btWvRd+8bVOwFYyy5nwEDtuMVQewPCBi
	kkSd2msgcIUemUSjJMdQdXUjvIqrArlH5e+EttmgelrijTLMDCifAwMbqLGjzdqdUNEiEHuaFmi
	YSmgL3RRws4IidpiOajIHWSZHmF6iQTQf3fADzzs0dRVZDbwqlU1V+kwKGV5J6B1JrFCFF8A9w+
	E5w==
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7496822a91.33.1797343942643;
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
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
Subject: [PATCH v3 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:01 +0800
Message-ID: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
 drivers/power/supply/bq257xx_charger.c        |  75 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 210 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 426 insertions(+), 4 deletions(-)

