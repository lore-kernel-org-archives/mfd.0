Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364388;
	b=xCdzq2N8cVxtkwK2iq+G6pqK5HtKFHcqcgDqTm2oWn8Vz8CQO0igwM9p9G09XMRsmopX
	 nf5CIxMRawFSNULaUAdSZSDUTKIqJ7Is6BRdjnsYGOxN8ZXccKjTy230/2IfTx54my/FI
	 H4crKYEyoNpRtiX9rXYO48W2kG26BPktHo0eAjFQdDn/tTmiW6Bs1NOXuJq9GUxKx2quX
	 FjUhyADKfmQoeFGPB4vr2q4woPLJaLHCT+j1wR8ZGvEduq1xTMJa2vGQkErHgTdVjKSMy
	 8racARLDQFs6KkInPZ46XIrwwsTEmEa2pJoMWgFwOagCVT7W+n9vi7DLya24E3zgnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
	b=vi+6GTqwauL3rARKF9sBj5iLMC+DrdK5oblZhiPE+GEkX8Nsw2j5y/CTBGUowbcVgITb
	 4omPRvHV3VBn4RT8xNAqN0Pel0FO/Ek0MEPWbyqFRDQkvwNrUstV8u5TsXEAvzwx9Yh0x
	 rzwfWRfiDlwT2K3K9t7HbwE/aGOVSdSYS/MBnB51HkEBB2vzg/7WUn1XlNTcW1Xn78MCm
	 fNrGeN3s6f2q+pv9JMSkOysR0ZSaXJQdrWcvscCuwz51rlNNM4pygD+c2z3/8DaRn+Yw9
	 MXV53haB9ugbpjCKkiLuvP095EW7PNkLExiDrv402rhGiz3F/7R0skX7WwwCzZ5pcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuyyXIAS;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B99606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 06:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WuyyXIAS
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c10dc41270so547381e87.2
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 22:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364386; x=1796969186; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=WuyyXIASaJfq6VQJQYCCZbsRz3HCe4Y2cyyClc79cFqbPts27TtFynN0OqmKk2/xaO
         td7HMJdcV6xwu2XsTV0v7X6Jk5IWepX6Szc3CdeBGKd3wb9ErhOgTuXG4utjWGOfV4pG
         imS5mtQkI/5yf6zeGyimuhNOCWBooL3SINrkwJkFl5JW8SbmEzWKN0/cf6gGT6TYN3qI
         hCRmTDg4dBHnpe5ZjhV+NcSYumJEEsuzNGWibYNWEgQs2XrrI/baqptgFOX5mO9k6pFe
         9dUt9z4B9ln480amGF0Dku7/FK4giQVa1w+AHfyFUt8hG9G++owAxFXGAAv1VOWINDIB
         7rOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364386; x=1796969186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTOsy4eZlBWwASL42QAqLXlsd9Rb887ffp7FN2DUMMA=;
        b=GCJmLw5yt65aEQgB3fI0CSoPWWhiw6Fuug9nSFK0r6FXj8Isg/EEciENNWvKYXTize
         gyGDaUPArG8121SERZnht1Eno9W45AdvSepjacygfj3nSwIKuqtl7j+M6tcgNaou3s9E
         OaHjAUPOn/yxp3j0E3B/k2MteTIS7CBR+d4M3ZxbQQY6ZqMbmr3RybsCWk2oFTZLNdhM
         5m6ROks+j966UKVPhwiDmB2vuDcylLFJz22ADDcxRlocKrR6r7PV2sAThIE7qDU8xBdo
         7PfP99NzWXWxqmrJFnRFB9PjyWb32DGwUkfIMXONb+uF2yEPQ6wlwmoG7dQSlkCUX3Dd
         iaeg==
X-Forwarded-Encrypted: i=1; AL+hErEi2DqKgmahoBRfcwhe/K3NO7fcvZl8fdyTLHlOm1h4Jtvhv34KMBI02od3Ep/yQTOOCNQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z+c/7ZQfjQpsNYa7glxB9lIgSA897lob2tww6Ce/jLDQ3x+A7e/
	XBiKkI3OcYyVlhB8pFqi+OoO2MGozGMN3NDsKNYm+5eZTS+JRWDEYGn+
X-Gm-Gg: AZFdTZd+Rspe/L/IUAFIjqLn1gC1GSvc26x/5pPnnLi80EPJJ6GJS4xx3sIWmXkm94K
	iTLn/RV5Yy9nscHtYvucW2IXa1NLeZFfkVOjDumd3qbeSiiM7WAi7nxpaTj5xeDNyfzC++wpUWW
	oGypiX9kkUJdvvys9pEGM9Bj06uvRBsxyNsnq0GMj6gou4CrN9h52GLyfXQrk6b67SjVEyonnc7
	zTKn0JFqITtNcUELbiqVkRB4kKbJas0vIRpsfWZXLdlYcD6DDG66GD2eXxUkJUtFtVMv4LxNwkm
	G1nr0IC/lLx6kmaGO11iUksxO5ZybqttiCQkt5Lmpnz9Qa6L+aXAWSNqO7F/xOgfsI8LNgaVCo9
	MVrdMycfrfBhWIY1trGgQ1LGeMukzbLBMcqr69KuC7ss4KVJH79ywoxmAMocrSg+VLhIfJZT2CN
	0mArP/FtvWLQe8AgKHkgRQXwDpdIkN5it9WwLm78bf8x7ES5aDc6L0pbf52FWVIESyhpi/VxrZq
	cdUsg8wfQtHcsN4cTDI/7Q+JCA3l/3PxIZFJFBignmA5W/NCK6pC8i1WH73cF5XBRNtv7sLYNBS
	VdjzbhWX0V8dcKQGVZJMWIb/FM7UB5U64BkTwqHhAYqlgDRXpNZi2SXyY1C0dcF47e5zodu89fp
	ivgTHkI8YOw==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id 2adb3069b0e04-5c3861cd7eamr212788e87.61.1796364386084;
        Thu, 03 Dec 2026 22:06:26 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:24 -0800 (PST)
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
Subject: [PATCH v8 0/4] mfd: aat2870: Convert to use OF bindings
Date: Fri,  4 Dec 2026 08:06:01 +0200
Message-ID: <20261204060605.20688-1-clamor95@gmail.com>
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
---

Svyatoslav Ryhel (4):
  dt-bindings: leds: Document Skyworks AAT2870
  backlight: aat2870: Derive brightness steps from max current
  mfd: aat2870: Convert to use OF bindings
  mfd: aat2870: Add support for VIN and IN-LDO power supplies

 .../bindings/leds/skyworks,aat2870.yaml       | 124 ++++++++++++++
 drivers/mfd/Kconfig                           |   1 -
 drivers/mfd/aat2870-core.c                    | 133 ++++-----------
 drivers/regulator/aat2870-regulator.c         | 160 ++++++++----------
 drivers/video/backlight/aat2870_bl.c          |  78 ++++-----
 include/linux/mfd/aat2870.h                   |  95 +----------
 6 files changed, 264 insertions(+), 327 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/leds/skyworks,aat2870.yaml

-- 
2.53.0

