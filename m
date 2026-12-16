Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436789;
	b=CQShVtf8wQGbvTRkvg0g6fcM1smSDClyL+K8d5zYnip58/ggSN1KWg9N2BcCelxsceKs
	 tV0bTp+cPMspAaP+0DG6FDy5w1/FonC68ojis/gRYwOX5n7fZC63WR0ih6aew9ntv2U6M
	 b8U3I0px02GGg9spSdaFWeF67fn9YgdH1bl/E05cPU7t9zJXWeZYjyYffVw7zQqTyIi7/
	 ZzQw7wBncnjnkOlC+rOhdqOTRUQ/OvOdcnxFFK+xZVDJrO8WRf0l+nKRtUOoW0TnCRVhU
	 lt1XGOvD2dcwd+sLrcjt/b5G/6Yc0Dj7PFZVsEuVX5ftWUUuvXb8bh7YzhBf55ExhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
	b=lq+VP622TZQdNH49ZG1yTtrx/di4ie5hRsmK8xiH6042ETt9kYWVH11WbVe8nlEpFvOj
	 7Cs1JAPkQUeKNewhXwRd8kHeVgFLOg3Ggf5wcWTK993ZrdCp52HVyVsHL6WM3ohVLCzto
	 20SWoTsF9qEMsGEULSIUC8LhyzpCcvzqACViwPfzF2rqZLW3693wGKH7l9ux0+yYwQ50F
	 GaZuDHTfpDZTIWvX6u8AgQIEj5ZEe5UvG2UnnBK+Uy1VQowfZ8JjL3yFNAYlULNF0I+jW
	 kAnQA2w3t/Y5ePssAgyAOrbUCUJwWKfx1SKidfM9f0GceIrnwkTc5ETJST0/4Enkt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzRhTwGA;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A2B0606A324
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 15:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A2B0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SzRhTwGA
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1546053e87.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 07:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436787; x=1798041587; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=SzRhTwGAhGoVddpI2CvpcVr3aZX1AUAcsLj73yXVxFBEEcHkaOg+vS4LO5HKOAoS/Q
         i8VuWl2sOqHKofbHhV2L7kLmEpfsOSh7KwqJKzKFhxPb58lL901OXO4wEpjmW9TZN2cd
         AWOQQPF1fPNgWgHd352iWMbjyxdkIvTXbQC8SCFvHKAjTa6Ud7ftVcfmMHCACaL7bEQx
         UuESqCamf/t6CC9xalCRiPX2/BxXlMEICxGBBuaiKsGNgDcGrqW8m6rmPrUycvmFhEkX
         VPx+cD8TgTQXWaGwIf6R85Z/wIcRyBMAeRx5AwFlWsUH6XduHXHjoYwBg+7GD+nWfoPb
         alfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436787; x=1798041587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDdHkvaWUlr7ALGPl1Ad8aCf+83mKNzZSVVmbA98FmY=;
        b=t4GGXpYK8tqm+sZY7KLH0nEdnXV19Xw60Cbr8uIV68kcmlrGO3NxrWKzH1oNwPY4/k
         DXuvwX4qo2+X3wWw9ZoGS9kEBJdxDvByNxvWvG3LaD876+DsxpkiT5qEodJbh9ZjVaPy
         xH36v2d5c8g0XdgTvA4TRHZp/sO8ajBJVMahl7PTF71fJ/ugebhpKKKd863jAB8H7SB3
         bLy3/jQEWJxP+Hpqb3bVmoX1LeDF9qwBDkGCqkNmYYIoWZ0v+W6uEDrCNLT9meBIiKpB
         YRdaWbzNHUtF427+9N9FImkbaPnL1KsyTs82BwpG1WIUh/RcptdQE9Z6bRLdmwAo2sLN
         hmIA==
X-Forwarded-Encrypted: i=1; AL+hErHEjZcSeB6pnecyrntY5qTB1MvFZU0p8D2vvlTq4WUw1N567WV/vBwKJwpT6Oqm5SNTvQA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHqEMxKXwdQHAixvphb9ywf+RRIRYE88yOvUn/5nnZxfy0IcXVt
	t2HL3Kc9eLfFhrae7Y7TS2rQ/ToXW/m4RYYIt9sJttcsYLSqsaxP8rQN
X-Gm-Gg: AZFdTZd6C1CmTSAiQU30vSayrkaGBntKw13tpUKNFnwN0MH/Y1rB9FQOOLNn7/FC6fo
	X1JvWzGjWZqTUx5Ro7WIgLS1GgGnm7ueqSOP8NWYswcPGr36jVacfArNnhBk6B4gfSQiJzCZA4L
	p/Mtc+QMEn1ON4AhlMIbkN8u3+tHEZzHP6TcYvtLoiDZt/WMCoF2xNWBvdPjzfRj8IypFppTLSD
	oONlU8Tbe7Fy4pGPELA76Lk4CzGAe/5ca2HfmezvaiNxBZJ0PHYoWbL+Wy8IWgFbRCvRmqlMUL7
	qL+598q5PS8nGVgtmxjkZ8ZUHPR+7Du3awIaaawBK2AAx/gkfuH9uw2FrhZWcFTjionKlLjZNs5
	bUzZ+87xO3v079IpQ6IakwG+Po577ZhGQ8amkGwhnLvQZknPm2MoSL0PxeM7uA+XtiufPLGL+bD
	IV3HU5J8A2pz8sTCPoGMFI1d6IwTwNuRoUqFEpGw1h+aLYmk2ZrGmz/V6uVt1Pg+A8c2l1nyVid
	jCQHI/yJfhQ58qsfJfcJi8l8RtsjXxxsINGsg2aE9mhDN9CwEfhaMzCRnYjkDOyhJkWIz6RSPE/
	EuhhUlgGptLw9a/0nvY+kykCw0gec8cmwSaUmemjlQktRw7sjAA3jdiBVb4Ip8AXAMStPgaboM0
	/oaIQ+q0f6H9B9suvm4CiXGSIRgL0crDIPAlFUVQz4mB/VsQFknEL
X-Received: by 2002:a05:6512:3c90:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c54ba3f6dcmr980516e87.0.1797436787088;
        Wed, 16 Dec 2026 07:59:47 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:45 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	dri-devel@lists.freedesktop.org
Subject: [PATCH v9 0/4] mfd: aat2870: Convert to use OF bindings
Date: Wed, 16 Dec 2026 17:59:27 +0200
Message-ID: <20261216155931.420378-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Document Skyworks AAT2870 into schema, convert existing driver to
use OF bindings and remove platform data, add support for
in-supplies.

---
Changes in v2:
- fixed led-max-microamp scaling
- fixed max_brightness parsing
- fixed regulator init_data and of_node passing
- of_platform_populate > devm_of_platform_populate

Changes in v3:
- removed max-brightness property
- switched from dedicated max_brightness property to dynamically
  calculating brightness steps
- update regulator registration to use mostly core regulator framework

Changes in v4:
- set max_brightness form aat2870_bl->max_current instead pdata->max_current
- switch gpiod_set_value() > gpiod_set_value_cansleep()
- constify aat2870_regulators
- max_current in bl switched from int to u32

Changes in v5:
- drop max_current from aat2870_bl_driver_data entirely
- remove legacy gpio and mfd core headers
- headers in aat2870 sorted alphabetically

Changes in v6:
- led current set to default matching driver behavior
- max_current initialized with same default value as pre conversion

Changes in v7:
- rebased to be applicable on top of devm_kzalloc_obj conversion

Changes in v8:
- removed GPIOLIB_LEGACY dependency

Changes in v9:
- set led-max-microamp  before skyworks,channels in example
- removed MFD_CORE and added depends on OF
- dropped .id_table
- rebased on top of "backlight: aat2870: Initialise driver data before registering backlight"
  https://git.kernel.org/pub/scm/linux/kernel/git/lee/backlight.git/commit/?id=92253b8e7ef7ee6251f149888e1b9b1c31ac4add
- rebased on top of "regulator: aat2870: Duplicate regulator data per device"
  https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/

PATCH DEPENDS ON https://lore.kernel.org/lkml/20261213175227.3606620-1-lee@kernel.org/
DEPENDENCY WAS ACCEPTED BUT NOT YET APPLIED (as for 16.12.2026)!

---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 +++++++++++++
 drivers/mfd/Kconfig                           |   4 +-
 drivers/mfd/aat2870-core.c                    | 133 ++++----------
 drivers/regulator/aat2870-regulator.c         | 168 +++++++-----------
 drivers/video/backlight/aat2870_bl.c          |  79 ++++----
 include/linux/mfd/aat2870.h                   |  95 +---------
 6 files changed, 263 insertions(+), 340 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

