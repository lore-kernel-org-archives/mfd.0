Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898679;
	b=m9sACjM1cFD2Lrm8nL/6lj/Yc5VIgChAn0DHsY77e6CQnwMDTO4i4E1VjPDhzWGOUbnC
	 ApI9Y8HnSknW1hTdP0emyZ1CByAoJPQ1PRsc9gem2UVRiHaQjHoMGqI15+FUGcPX1BwaD
	 LWPyxZhJyEytH1dmQwixJRXnP+VJj3vjPqGH1weCyvusEbjhG9LIKBva5rf1yAF3Cvvgr
	 DLXgvmMMgHcq0NBacjnKjAGWtYBG59NyYZ9lIoVVjKslbQyZ1gD2v+wcE5zUycA9CjFOI
	 jacamPZ7V1p661qoi5U+O1MYO4qSiZ+X1/C8OY970CKF2GYaXCAafxbNoVQA2Pz/NKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
	b=Wb57aphLPzD3Gq3vmb7gyQ91AZMn+53SsKBpzf1qT45kANsIQjPFCltGH0U5Sd2ex6b/
	 yA8BwmKHCFbq9D1v4rjxL1NfUBITpKBjhmwdM1TM3302doQs3TROkGVWE5z5XMo6VmoRE
	 otDTqQT2Y2agt11xnmN1cV9BiVcWb+WName3K/takMiWZ7ed63va+fE1/+sl58j5AKypV
	 zUp+lPp2E/krT6IFW/crq9bVXYfoG02EoC370/RTUVsgHX9GabFpsn9qwrMnfeMVw7pUF
	 laHeqZKOs1qtcP9svjsvHsiv40Op4a9/7a19yqlz5BB53s8g0pLOxKjfGqWiJ18eqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtVUKgam;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CB5606A684
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 14:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CB5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GtVUKgam
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f8c4dee3ceso5679515ad.2
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 06:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898678; x=1799503478; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=GtVUKgamTbyn+B/HnOW9THRsnAKV+k1D+abfI0gYhwjrsVZbbx0H3KBEe9sy5Uqnlb
         dWMQ+/1kk4PqmVrv/9Ft4Gs4hWixwvgksVwm0C1jN4BdIS/ROVI4PxFAqK7UycslmwSQ
         OV3CGVVfzegV8umlcTP7QiaewvPijp2mmKGTuMnhh5+W84UYhTER9elarwWNdXGIpiOC
         p7PRK9EmomuUr1CQFUEsk4nNWDcDKTXhKe24DP6rM28dWmf0m5gXq4Spf+5YASMdKdeq
         ajQIgLEfdblQKk9BzxyEe5K1gBkdyVECiERNivS/EbH56Mxzxo8ZgAeBie01oDyU4bkn
         Nm0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898678; x=1799503478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rxa1mT2Y9FnspYb4HohitfVDJQKSXzLInTNeLwZlvIw=;
        b=aAjtwUidfllkIjbQDuDg9LyUzSIsuYI/mysvUyECDDYA2+RG+NJxsouEM4h9CykAd6
         +lsObLUstbaxXwozR5Q2Sr5nx+zgHiS8betPm3Sy2hw2Iq/EoQbCoe3I04be+cfZhq38
         OOOuMN71m0iv3+BKgANLTWT02fm8LOBIQ8pQugYoTpIGTH+YoXYw4rRuLd/O5gvROgh5
         ndZAx4JmSC9BDZN2G7ocqaWsH+Ea/SC2nPuguBJjtTzyLycOI+xFWmGQEb6hEYeqbllK
         aFTKaPLRDD2DxkIBWAuh4P4xfbiC82gCFjbly9lmpJxJ4KN37wiPNYB/01VcjyMLKzYk
         70PQ==
X-Forwarded-Encrypted: i=1; AL+hErFyiYJEtD+Pwcz25xEpreGOmBSZuy4BUL//hQ8lErnU1iFTGt7AL0x6ePlD3aoF67Jr/Qo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHcx2329TDRBCvovpp1C882vjLVWUP5ay/6Sh2pQ/FcyODD9qgf
	uUSOlK9agz6V2Y9/kIfSDoVPk5ujPF1jBoIlKm4mVLaAw3BWLB4NyH4zpUrYaOaOw0Y=
X-Gm-Gg: AZFdTZcphfQ91DiXt/hE4EmVgUuPsdxtRcsiljciBYj/7ISSXPfS29StjltQ7JeL+ty
	C/HqMkazd//f7ffD+ykI8mQThoyoBusFk29vRGtDqB/wl7Q6ZTWdYdj8TZGCkfQ+vlkS84RqweX
	TFcWrf6ft8SM0yq0YyMwA5vbPA3CJSb8rAL3l+gyeScJLsk3YY60Z8+wl9zcs0CN2ciWTeJgc36
	vUIjK2dCoDfjgXwVsJ1R1vcErHMoqC9IOVv0gMGUJn4TSH96ijEXmQ9c4o0oKlc57oklC/KeAR6
	oDlrqxcezvEO6xfgJ/PjUK1kJ2iP1uNduNB9no3q94V9Jq08Q+b1vJAesCaRlAosRsqlKCo4J4N
	D23+2+moAbLrKXyy5zA/t/IxBKJhv2zK4OCJO1/wj7JZYKbV8AkVgYxkvNSofJTU1fpjbf3K4zY
	6HG1Ezrmr95MrDvH8kcKKdK9eymzZg37UIC0o5snQ15UyNIBkavwqPo6PvD/7BAIdaheWHZZUei
	Dktse61LajF/Ah5S6lO47fl6//xpVpWi6e3yUPEM9MOhWLwyH4fs/isLdul/njZsk7jSnC+f0iA
	0erwtDht/XaHIKrwFNgIlZnsWKWRuf6sQp7laJu6NBf5UIL7FubRSTVbA9jG5SNLl1QLVY2Iibe
	iiQMfHLJzZH2jIWYJ05cuWlMQ5S1UCxIJ6GMWJp69W2fkBnU3
X-Received: by 2002:a17:902:e949:b0:2ed:1b26:2bf2 with SMTP id d9443c01a7336-2f77210b946mr260972935ad.3.1798898678004;
        Sat, 02 Jan 2027 06:04:38 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:04:37 -0800 (PST)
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
Subject: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Sat,  2 Jan 2027 22:03:55 +0800
Message-ID: <20270102140417.1204477-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Changes in v2:
- pmdomain: use designated initializers for the BCM47622 power block
  (Florian)
- Collect tags from Rob and Florian
- Link to v1: https://lore.kernel.org/r/20261224073316.285601-1-hjf3108@gmail.com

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
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 44 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 299 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.98.0

