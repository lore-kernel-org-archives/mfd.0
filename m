Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742115;
	b=5C3cwaZ6nSw8ABXUtBnv2sbvlRYxYU92dGiOJDmOjEQtCqdvgfrIIPzGbhHEc7AOvxPg
	 fI+z9iPpHwUZy8LDDBY6qGJvFX4XGHwgwtnRKOITVvS5vcb83MsUXRWXiAWFfcCj9KRSq
	 3c/Kde+SxgANuhDB82bUYaB6dRwyz3JpXMEigpL9SZ4HcsoFzf2hrDj4A2Ac2J5xWjRwV
	 tj8isn3gIYx1rODl6WRwulDo1FgVgkx5fc3LLa7A01uuzJAGVMdcx0/LqN5po6anRfjc5
	 xD1CQyKbTvXtwKZEfo6i6BGJ4dqpXYA0Cv1d3BT6irRuP33PI0+QKDJhlfNALcaMGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
	b=FZinBCglwKXmbssHLWGKA6t4dJ6Zeu9wt2uKI4MLCEivolOLjOBufSvdDUSXZgoXL1W4
	 rFHFPubxmSM+DC5mU7xHlQLXVLZaMJJNp0gAQsmA20nzaKBjZXFWbQ91l0KWeTX3nD0pD
	 6rA4KxzCEgoFeASF/INZVrabq6+v4dIFu75enD9s8ScDPToq1kjz/l5qY7SaxA0wlmhvz
	 WVZOfPWXzzcnaR6n9kFwYqaF5uFyD49ciZJs5GbDFotqsaOdbUv3tzX6L9+LdNr/Wp7vs
	 T2LfLBXcAFiAkRkGmLTOovRI7dKIjtLAKIngjvSBzBiqVQwHxAgvU+/f913uaAtWAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fc8Lr2g5;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CFA5606A330
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CFA5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fc8Lr2g5
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b271e573adso2181967b3a.2
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742115; x=1797346915; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=fc8Lr2g5d4vq4+yEk3OvFFWEFpetnYtuI9jCzpXNssnmBXHIZFIamTtLX99ROxgp50
         s0QrdKCMyVkF7iLpOHbHclV9XIAfTAuHYI8tLdGeP9Ni4hgFdBXRXSXI2m2cy1aRXkKU
         Og/c+kr+/fJVf5mUbJM8QkFE20Y20ouj6t3/QE/i8xUEdrrD+k43Wd3KfGeqqI98S9WR
         Yd9E2jlqpU3j16qg6So//Assp9JTP2JaMZk8/jPmL1Q+IbEUGSzTzzxzvb3uBTuoNBut
         P53ukfzkTrh5bNdCEz+obuvakeBzdZnBHB/k4nGTwaSjU/4esTz5FGdFlmJYXhq6t1BR
         U6qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742115; x=1797346915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxOGZKM6H0I9Gn3uT09v9oY2EQZQmG96nKqaTM8yrdI=;
        b=cPLE8PDhLFosZ/zNrOz6ejynvEO3KigC+E2uvHI92JpgdxioQsxeBEwUNqfFfgUYyu
         PqDweAAG1Bl7dxUv/hlhM9Jr7jPP8l1EmX8AqMcG8zkrQsKATSESCzrBuD1xi/JvKx+G
         Vu+kgWEtrk65eAdFVdOARIIDPxh35DzEI5TYiIMuMQ8t+DDFyTRcJz77HamiYjCrv3om
         /jrDxY6L2PjYokKnHqvLyxSkCAv+8i7ANzNOz1Vf+IvxfnyAHvzbcXuyqPIb7SvYIeR1
         8nDCPt1RP4pa69HcDPGf1ka42pYRQ9Uf44VmqwS7NAJQvViMvzU+AceF0dbhP2vc24YX
         +gwA==
X-Gm-Message-State: APuU4Z/MgdZSUVbhKcJnTlMncC54nTMFRwGvXUk05O9Rgk9NFlLe0OTt
	8wcyi8VCUEqEAx2vHYlVGUC0ohfGzLtwwM6ay/3Qxiiknudj4ntAQuyO
X-Gm-Gg: AZFdTZe/OY9gtx7y4eV9Tdn+G0Z6QP+66yK4Ryn8rovAt+gUj2MiSXdemwlVHBlJqYY
	K7TIrGvDAtTobBNZWlKi15l7l7cdIKp6J4asIUqOXc9MzTYN4+WhafD2zivQHuD0IxnRvqe/VGQ
	3POBc2upIGxxd/K3vaXNHu0VsruWEw3F1NFw+xh9SQ5PZg/F9BNu0YLXThIMDP+Z9ZBLWkmeDnP
	MQFK6mf0TqVqaIXZ0tdBBBG5I2tiYZyygdLKTK7Oc8wBvxKXjzpPnixhnS5qFVntHKbAKApt8Vc
	BfFONzmZIVctC4F7gZ+UWjWtTh3qYCdiLBpcL+VkfosIuJD5e9WjDk/h2NjXJKfcw0CrE7WLq8W
	wRCipi9te1asvMtZL4wGf/ru7aI5wBs7Gzo++LZ5PukGU51I8A8UkQaLlNqUZp9fjMLNfBo3ZLY
	s7RVeXUrcEg1mjtQ5+N4L6H2m8jf9tW8/zloHozsDE77Pb0B7jdmB1twlEfUQE47DoC10g32/ax
	Jd1uDsHtoyd12YxQFIio73SN/6wOmlTmbTfm4Ri0yMDy/LSUxll4Qs05/aos90S4Gabwxa9IQrh
	cB1vCOZtQ5azF+7Fvlgi6l66siFqBRwtQe5Y6FAaipIPMeZRigvcKXuAn6PSQDeDpd1YwsNpGgj
	O26htZEVc2Geq4ozv9A==
X-Received: by 2002:a05:6a00:951c:b0:8e2:d40a:b3a5 with SMTP id d2e1a72fcca58-8e2d40ab45dmr4788195b3a.3.1796742114159;
        Tue, 08 Dec 2026 07:01:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:38 +0800
Message-ID: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S is register-compatible with the TI BQ25703A battery charger,
though some registers differ. Its charge voltage DAC is 12 bits at 8 mV
per LSB instead of 11 bits at 16 mV, and its OTG voltage DAC has a wider
range with an extra range-select bit.

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator selectors.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886S can be told apart from the BQ25703A. The last two patches add
platform device ID tables so the sub-devices are auto-loaded.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886S
  mfd: bq257xx: Add SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886S support
  regulator: bq257xx: Add SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  31 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  42 +++++++
 drivers/power/supply/bq257xx_charger.c        |  74 +++++++++++-
 drivers/regulator/bq257xx-regulator.c         | 114 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  23 ++++
 6 files changed, 282 insertions(+), 4 deletions(-)

