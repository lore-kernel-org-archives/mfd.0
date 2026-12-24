Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097609;
	b=pGAY09IMcu1UIEah2gr1o5xw/L589pOAXreYzOc4PvEuLR34fQzBMuNJVVnV+dPQWAzy
	 VZ9zwqqoz57Icwuy7fCU36A4BWHX2+XiKQMtLVkkFfDmyynZPyXtpuZl8wMyPCkgXRGYx
	 EqMSdCMb10WO1U1u0eLQV+S1pMh1rmbyYjnj3vQA7XdNR4DAUD8Ax4Ue2J85nTf1UXlRq
	 XNLEzkY4ZVK/5JakjcyL4LFzxhpsmbRpNGG+KzN+XcCJyyoi4sgIY8X95VKpLgS8qWaV7
	 Akk3LNgaGPs1f8NuyVyHr2lZMloWxbDlze4/7MTbEaKr9B1zUzF2zz6tMwvOAgK9s9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=ikh57V8brtcCuLgaZTyydqwRAZhpI5RSms32+PcdLKyESk2w6rujT4EAs62zYxiVTTB3
	 YirkqcVtshTT28ntiuywdSWhaY2TGiLTCFvbuxlJReYo8Y9j/S3/drBvbh8+MIJdtHN3X
	 XKnSV0gcH2OfU9pEQUny3Rvb1XsvT95zKC7uTm+pNPqnXzS/N21EojzdCTyAyQCsWSVJz
	 hQAKQjUI+PUwAui31TKpjN/AyzbYbE0VA40CyGgzibtqYNS6buVe9S2XgX0IyYixbNfBW
	 +GuZ7+AgaroqQTN5xdEmU+zPB922lh9tHctPsoNCU9VdBXyJNn53xPqVSXmCbRPHbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gayBtIG7;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87294606A324
	for <mfd@lists.linux.dev>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87294606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gayBtIG7
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041918eec.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=gayBtIG7qHyDas5MDTJwCO9f+mU1YNfFwR23YG/kYSXd1T0NqQILd6xt0zqAA/0uFm
         46ie07fUOQagOQgVLvp+KWdc6SxoyZMChqa7C13ggOyUBIH10Rq/FjQMyKURMh9rL052
         Fcf8eMmYBj+y3hZMvZiNg6HZAKleiAQCqKtXK5FNWkTctzqDqhLNb/SzndlF/SY7g8/Q
         rX5B52OE+LbKSQLpa4GRQmT3j2ZC8DzFTIzhHEo9wR6rwlktFDmK4iT5RdbsmS216GXL
         TuOFQQMVIACAvLQd4YkQE9wjvGKfQ1xqchWZ2hFmXub1cVxJHHLjAqx44bzywdw6XNt+
         Q95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=iekIFMqt+PjzcjtygiQgOIV0hJbGCOhEgdO4rcMeXeNrycawr3BaywzRuc/S5RTxrt
         ujp+5LObU+S+SzDJcVNcJVhUYM2nyC6V3hW5aKPXv2ufzh+lEwxOKFmk/dJzg2Oe8Qcr
         q79HYVV9Fi6VmjX+y29GVAXV8/qVw7LC2FBOTrhGkfEck5r2DTe427f847MZTxQr8tIF
         QS6fRU2kukwy7Ut6mwPtD8Hjb/HzZ2gfwp//kgnwnWmLiDJQSVF9vJnphTyxlAdpiIGZ
         YZK4xUF20RY1sETE369gnLbqiUhXxvyI1Tq6hb8KVntKyZRNQUYWpoPdieSm+FwVS3gx
         BIdA==
X-Forwarded-Encrypted: i=1; AL+hErEkpKRQCX7lc+H0uiGq/sHUlWuqzDUCRQfN/wpvk5zg0JBafKvk5pY5PJ2oN9Qnh7I2Ul8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHhKBfPJ3OFQjoO3/FrKga7H9b9SDdb3QPxJbAZ2IIrf7FH3wsY
	/26K7cONHBhgI+G+5oTCGRTYEx/kAjz/8c65mX/njCZmY7Vfem+kYY47
X-Gm-Gg: AZFdTZdNXaG3Jf8AV9E3+LDf96X3ZNHABziZm1mnJ+m+9LbeRWKpptSKrzwUjD7I7+V
	UmW82pK7c1MmNWDr3QyU3i0H8Kmf9GUYE+MXEatWZFxEtwBH68BqB+lvaK6VcTypr1m3gTFwEOP
	pvDeIibCbiDDlqTLRzkIGgElWm1Uv+DMbV5PI4TNJei1Po7nnTJbTOEvxUNUm920+kdRwjCOe4R
	aEH3bRdIFKDzoBw64NcfiLZBtBbrKvYwmCNYCRMe2UAlcg6f0fXSawoyqg3kxvHASDjnqPXFVzR
	8Z2F4+RRG7jmOXm5zUbvfMDqm2HmKi+qrezLJRpvYqzcWkC6Msuf1FG1yyhsUUaV6+vKQCopFJ1
	rz6LIAKP06N6wQWZi/kCspryjAvc93A3QtUQX58frlmawo1p2ZaTc23EbHa8krWLTqrNZlyrKnR
	LfsrO1JLfbJepzkd4RkiR0rRrhCc/LbK5u3D/7XKcdJzVG3KiGoYMZsJP6y7D/hu+3j+UOzp/GY
	frxyAv4faXbi77dIHTWfkGPCZZfCXJwjBSCkOtmNnh8W/+7ThGlqdMw0oJRBtbADARKK48lh39o
	XGy9H579E2XubXfBiFqu9647SRtgA/FKCwA7N07pNhOxmMxmNZtdJFLv/FQb/qj1bgkbGvaSMwE
	lE11oS3JVsm0quEflUx+OKWwh9QlpG/rxcXygxVoeaZgM1676L91tsjGtHt3h1HDgLA==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

