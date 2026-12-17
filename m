Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480883;
	b=h7pUAY/yeVXkbr2gNc0DcX+Ib3AoJimCImfbo8DVH/KhN7/ybfR0Yr8krouVlFcyy4iY
	 saCdnP9IrsVWBah5hl7XQvRsbdqN9OEGOlbicy2o4YTS6LI47YWZ78QKuasBga/aV4EED
	 JLx7PlEhwC5cudPkKU68AMbliQ3L9WvS++JIuvRghe4rtbach2cQ09wm2kaRiL9auHaH9
	 biqowPuCC3R/FirEOE1IJHha9JIyiyQRr0CClT1ZBh+zKMH2tcuTdtHV53MsV2wvHdNpT
	 hdKEf0ia2Jqy7HRuTW46F8I4gz8JYLIO31EPwkxCD18OZYH5wRFCg9dIYXa8rHUaa/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
	b=Gj8Jh7ThV/IVROQzlT7zhNj/H/nzFirDS89yg51oA4i0fVMvoa0qrHD2/FjE0lUWJPLc
	 1bUunW5rqfljpbDqf1QpEwWfMS2DEk7as2Mun4ScfrF2JSt2CLKWlaEdXJknlJqUliQyj
	 xei4ZTcwQyCjAXAgTeePACxFKEcWWKTTnbqlG+xO1nDVftvyQhWVYfmCMCMBdBL2vzZYw
	 TdLBZwSirW3LJ50ZE9LLIE1YXu6/aH3Q8y6a6NiAIeABuaHfDF7SGssZVoJC3M3W1BVgd
	 DefZnzTKk1tfk1XYsKfwO9eQdkPS+8lHxZHKk8YXxC7InJaIirggsXtIQVWrzvqY7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHWQh8nd;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B3F606A321
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B3F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZHWQh8nd
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so595129eec.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 20:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797480882; x=1798085682; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=ZHWQh8ndoS4JV0szTj8IgoYEgMEdA06biVXQltvR8xVN8pwb7pfdZdrzEEvM8IN0Cn
         20iZvbLltZaPwmlzVwSlncbCELBiCTqHDGJecktXUTINrSZD7irfaMtOe573Ejp3uu6N
         Tll6FlIOsrJLgKIk2HAtPlUYMA/tqNJ3iLPcSzIG8oNP44rizkAG4A9tSST5TUegL9UJ
         1q1HT8Gdcs5ygAoALp33KVMyat0nqajq6lnPmMUxMKY6diUV8FLQPypm7V+IKkmcJd9G
         9txXH0k3RI+Iaj+EczjaEkac6BreWXy4GPHvvLODTfkxo/1tWYMfZIfpAn+dldUMpUkT
         6FiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797480882; x=1798085682;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fxk4QCpJrUGZG4S9hTe9LB3jYSTTHAEkGlPJyb5VVqE=;
        b=dyrozNb1Wq0ofDDwRypZsBSO9CKEu2FPnc8XeXvGGKeeLYXyWbFlDn/E75A8ysZDMe
         iALsn78DDXusrqlQQK9y9iF1p7p+pejVdInC9/InnMrKzLmCGdPA6ALEoff3F94NydKb
         Brs2XgX+nqLachcl7DaJK3lgNftmNoLHV13Tf+D4Ea4qnPQ4N+UtOSAPwguuJ5PgVM16
         wJjjY5kxDz6BAebEdZgI6b9QkKLwMaTTe1y8vRglH+/Yptm8AI5z9sqSJP6wOeUnZdhe
         zJUEBgiadNAc1iEZ3+CcR8l8tnOu0k89wX/YNIREe6NixPjvcctq7A3FKkrX/oeN2ygP
         S+Aw==
X-Forwarded-Encrypted: i=1; AL+hErEuX3KdQ+HmmWQ7CdMWyIMtJKJ4a3QHbZu6iazARvvLPko2KZSQPWU8Hlz6FixubG4oYH8=@lists.linux.dev
X-Gm-Message-State: AB4q+uEqHOJtzOxWO/ZMtL62TmigCGHzakvl83TRAQj7L3qygJ7QQaoE
	mbZpzIHZS1l0GP546Nr2GslhulacFRbOQCwwUBARLjoPfhX2K98WMEVW
X-Gm-Gg: AZFdTZf2GipU8b69WDKd2B/r2o5VwAZbD5o9gukJemCcnhPhNhJs+gLKcrjVp42YTTS
	DS1cpQXFaQaUnpnkpKmu8mSu9TxlrDjT7IBaA1GAXF47NtyH7QBWaEhkRJms7hLckuYxdH0ZtVI
	ElaFDOuATekPDO5Pg6lYicXIWDnap057DmEt+A914bfDqmb02Dmyn/RcR5QSJ7jEChMcnHdZ5QT
	KdBAchJTZyIuY2M3Ssii0PXq4GuBYnABroC7B4QsCEXgLn/pjtYbZSoVWCzwDlJ0fKI3pqAAwYy
	bUHke2D+GiUzk4UmTG4GdsB8p+F9ADWz/X0ax0MNRwWIf1dXgt9jlx8rKpxhvOBBJcwywmp39me
	e3RJyMiO37IYo7CD7sg1sKYCTML3VSLYhFoiwPdnpVLyPOQqpAlPd5P7E7bbR3A2w4SLTorXcOF
	QC2mqDWjvhjK49t3ZsTCjRloghN4XpsitfIf4ZJhU8wNWmD0vWX6+ngGczLUV84EzJmHSdkPfjy
	uQNWWnAs/aI0crHqAnQQlox106JoYcwq+sELaBRMKiMl7AWVEzE1yu6+YGFHH6DA1JvBasVk2w2
	kzwvby3N7gGG81Rr4cZ/pWkulKiMiIjc29R7Vc2BIzFlasscn5sFlepP89gLkrQ+Dy6YBNnxkSH
	Jib8vEcRaVROzJA==
X-Received: by 2002:a05:7300:2146:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38a7258570emr706282eec.5.1797480881734;
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm18143399eec.27.2026.12.16.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:14:41 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Thu, 17 Dec 2026 12:14:23 +0800
Message-ID: <20261217041427.926-1-yaozhonguwl@gmail.com>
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

On Firefly-RK3399, poweroff can bring the board straight back up.
U-Boot reports a power-on reset. The vendor kernel drives GPIO1_D0
high during normal operation and drops it before requesting shutdown
from the RK808. This series describes that line and the vendor's
200 ms settling time in the device tree.

GPIO1_D0 must stay asserted while the board runs. Releasing it
prepares the board for the RK808 shutdown write. The PMIC still
performs the power-off. A gpio-poweroff handler would pulse the
line and expect that sequence itself to turn the board off.
Keeping the GPIOs with the system power controller lets the driver
acquire them at probe and release them in order before the write.
The 200 ms delay follows the BSP. I have not measured the minimum.

The vendor also releases GPIO1_B5. Mainline assigns that line to
pwm-backlight, which deasserts it in device_shutdown() when bound.
This series leaves that assignment alone.

Changes since v6
----------------

* As Heiko pointed out, the final power-off callback runs with
  interrupts disabled. Move the GPIO operations and settling delay
  to SYS_OFF_MODE_POWER_OFF_PREPARE. Keep the PMIC register write
  in SYS_OFF_MODE_POWER_OFF.
* Shorten the comment in the probe path shared by I2C and SPI.
  Declare the loop counter outside the loop. Register the prepare
  handler only when the power controller has power-hold GPIOs.
* Carry Rob's Reviewed-by forward. The binding and board diffs
  are unchanged.

Testing
-------

I built the arm64 Image and Firefly DTB and compiled the RK8xx core,
I2C and SPI objects with W=1. I booted 7.4.0-rc3-firefly-v7-adb with
CONFIG_DEBUG_ATOMIC_SLEEP=y on a Firefly-RK3399 with an RK808.
I used a minimal initramfs and the installed Armbian DTB, which
already describes the GPIO and delay from patch 3.

With DC power connected and USB Type-C disconnected, the test
recorded the RK8xx driver bound and GPIO1_D0 held high by the
power-hold consumer immediately before requesting power-off.
The activity LED went out and stayed off. The board did not reappear
on the network during a two-minute observation window. This was one
power-off trial. The log ended before the power-off syscall, so I
could not check for atomic-sleep warnings during the final callbacks.

The v6 cover letter describes the earlier comparison with and without
the GPIO on a downstream kernel. The previous versions and review
history are linked there.

https://lore.kernel.org/all/20261101154053.3874-1-yaozhonguwl@gmail.com/

Claude Code and OpenAI Codex assisted with the original analysis,
patches and commit messages. For v7, Codex helped address the review
comments, build the kernel, prepare the test harness and summarize
the board results.

Yaozhong Li (3):
  dt-bindings: mfd: rk8xx: add board level power hold GPIOs
  mfd: rk8xx: Release power hold GPIOs in power-off prepare
  arm64: dts: rockchip: fix power-off on Firefly-RK3399

 .../bindings/mfd/rockchip,rk801.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 +-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 +-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 42 +++++++++++++++++
 .../boot/dts/rockchip/rk3399-firefly.dts      |  2 +
 drivers/mfd/rk8xx-core.c                      | 46 ++++++++++++++++++-
 include/linux/mfd/rk808.h                     |  4 ++
 11 files changed, 115 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml


base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
