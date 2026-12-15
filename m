Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=kj1n9CWAGwnJlEF985AnrreK7gw361DW9pNaqGPLPZt994DCU7HM3g1iBDwf/xxw5wt6
	 DItWC5Nd9Trzr/IurwYWLZFmPpFW0JZa8ddN5jh9K54H6sSSsyfPts9lL3Sll2RQJNp20
	 iaOlSnU0GgEARCXwAzPcYPOxOa0or0BXtEJHMQyAJFW4L6mEvFeOx0V456PzpmPc8Cfzx
	 fgclxhWnrrHvn0NKsSaES05E4mHXCequPBuztLzMnbawdFTJlETUwkw0KYkQZ9LnoY5h3
	 SVi98xdOiSXIDI+FwEobX5sdYMMmTau1HEbYB5a7Tzz8/rlpn1g4rMHQt2FdEG0e5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
	b=BDw3EOprw2xYFj9bPLj1AG8woEgzgm0sV38icufwoBfXauOFUlXIQQjvyBSbAO6pa+F6
	 0zydRTtGwniZG2rrF137W6RjF3pvZBdfYWknMIbqLC6tqiag8zqloFbW1E529FcqKTFby
	 4wmcdL/KzscL5dnWaGYvSws+Da1iucdlHPWCvwC+F6VpzfTSsQkJGc79fPwF5dtSrWGLy
	 HgboP0bx9f+CeLVG9Gt9iKbgatR+l9UJOXk7BQL2ORBcTnyUqWuDmltW5jxMtdwfTHNv6
	 7FtV71zv66SrZ+A0VQ2ixNQ/1pW/tpWdLmusXRbS2dVPBBS9METHpd9PGzKBBRaJ/NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g80tIUII;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66C1606A322
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g80tIUII
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5198302d38so157937366b.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349465; x=1797954265; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
        b=g80tIUIII4y7fvwKNg9c9le6EFWIgtoqaYJLeLFj/xJl34wupb8CvaoZOPl0KAhA5k
         93vFCh89jfI/2nqFir4JFRWBZxvNU/M3LZjFzFDLWHzP0aT84T6Q8dvV2BOX5TvhZdq/
         Uk3cB31hLJ1f51IMKKG3bAf5KNfARn4cl8VT0noy6RY6hzKD/TRrF/hPABkFXqXrOjJJ
         x13lP/qHRhakkzyFX6h/YvbN1mrnLs8WhYmjG6xiG5+Klsu//wzO2Jj+ZVxjf81nNkg7
         8OI7pmP3ONeQ3619MHIYpsdgI1xN4yxfzXBrAKwG2a+LSCkBlACslg+FRNLVo4fVvwX4
         poag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349465; x=1797954265;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZOaqTCQfBkNE/aSMriMIxlw6Dv1tKlKkUgSVZHna37E=;
        b=HR1G/Rh3VxK+V3ZyW7NmryZ2xI/jzXtZTJ/NDybAX3pf5UeOY+H1hX2VJnORGrc5tP
         da7oNrTYBunQLsehPqg6ZCOXTIR/P4lXA+sYMSiO0QQhy+DFMgVN8XYk90T8oJ5IaRXD
         8QdW3P51zVoaeCWiQ78WPFvE86qoQkHttUr81woLEHaXNRu6VdFEATlwXfAyQoQH8QMk
         ywT1TnIkME/8zHw1RcsfLazXEKHNaTkcp2Kv+XiuCCxOFzV3mtWYsfhrqwNEoLy5l+Z9
         A6/FIRjBu0yfahCbGjhqMvZpI+m4L6uvC7OInCcLWyvRIf0UU+NUbJKLsxqDJN2/atuv
         AJKQ==
X-Forwarded-Encrypted: i=1; AL+hErGvcXBGofSpzfAynCBH4rC1uXGO+St/xsYMEnwctTiLLYqj+Bb+DfBHbiOlGKkg5s9yXwE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFKuscsEKYMPP5MEsgkIEcz2evmw0OtM4j7YucEj9UqlUWiEut+
	wbO8+bLz2drieYcXTWNCz112dI/fs0xqIYjGvW8TGWzJs+zP0nvmDTfKnOzwJV9dKRQ=
X-Gm-Gg: AZFdTZexhKe6rPZUSwghx7A7s7q9JxMPvHlDl7Uz8UpThpGQ+8Tor4Es7B9qLVsVkih
	lp7GiVrbePPJSBkZ0sH+PiipGuFWS7ELCKazOlNXChu3N3PJoLMeKBG6UVRkb7BJ9fzP+WIb2Io
	hz9lXcr3XRllrFCb6UF9IONybHyurxjjxb7A+dBI2/1aF/QXxY2w973pp5c4DwNeqN54fpzo953
	gJnldXs58lVowVY1Dm6srlOC3B4qbk8JIUqJwe3JxjayqGZfibLxbPw4Vuwzi2WyI1BxnQOi7nw
	d0nUPPh1XjV5mmSYl7KQ5/VdKswflkdvtfz8CNhyWn3b/7Kh7kX7cOvaasQPVUj8QOwOO0bFIwu
	JmSf752yeUEBujOppolE5gqvRUl2urlJ7ql0IN6kBLP2slNHVRVkpV/Ecb7NRQ32edybAgJDG8+
	gcnCoq+gVG4kyUqWucdjtsRKEuzpmtoiCPmzoiiS0qzHEFKMk3lwRhB1i87EqnAybx5aQUssjA9
	juxzKCoNkqbbZQUyTklVxK/czxf+OpuHSONEwztdLaTxSJIDZeutJ0exxkP3p+NemCghpXWe0df
	CesX4ez4n9+ZRq8s0gG5AnuplAZVxTLtmKYeYcLUfNIH9kaVOvPLNh17zWoUa3tyY2pE3rRNNuT
	wSoadtXjudHLAr2IzboIa8dDc62LTMe5O3T+FJ2Y=
X-Received: by 2002:a17:906:c103:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c564b34fd93mr260638666b.20.1797349465045;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:24 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 00/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Date: Tue, 15 Dec 2026 15:44:10 +0000
Message-Id: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAEpgIWsC/x2MQQqAMAzAviI9W+gqDvQr4kG0zh7cxgYiiH+3e
 EwgeaBKUakwNg8UubRqigaubWA9lhgEdTMGJvaOqcPKZw7uxrTlE7kzz56GhXqwJBfZ9f530/y
 +HziiHLReAAAA
X-Change-ID: 20261203-s2mpg1x-odpm-232022609a05
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
measures the power or current of up to eight of its buck converter and
LDO outputs, and of three external rails sensed across shunt resistors,
using a multiplexed 12-bit ADC, and accumulates the power samples.

This series adds DT bindings, an IIO driver, and Pixel DT support for
the power meters, providing:
  * single-shot power and current readings for all regulator outputs
    and the external rails described in DT, the voltage of the external
    rails, and the battery voltage;
  * a triggered buffer with up to eight inputs and the accumulated
    energy of each buffered rail;
  * hwmon support through iio-hwmon nodes in the Pixel DT.

Some behaviour is not covered by the datasheets and was measured on
oriole and raven; the driver patch has the details:
  * The PMIC sample clocks are several percent off nominal (between
    -5.9 % and +7.7 % on the six PMICs of two oriole and one raven), so
    the energy uses the sample counter and the time between accumulator
    snapshots instead of the nominal sample period.
  * External rails read differently when only one external channel is
    enabled, so all three are enabled whenever one is measured.
  * The datasheets only give the maximum measurable shunt voltage as at
    least 30 mV. The driver uses a 32.5 mV full scale, as the downstream
    driver does; measurements against the battery fuel gauge favour at
    least that.

lm-sensors shows the power, current and voltage of a rail with the
rail's label and their units. A sensors.conf can name them differently
where wanted, e.g.:

  chip "iio_hwmon_s2mpg10-*"
      label in1    "vsys_pwr_modem voltage"
      label curr7  "vsys_pwr_modem current"
      label power7 "vsys_pwr_modem power"

Merging and dependencies:
  * Patch 1 is a fix for an existing MFD commit and is marked for
    stable. The driver needs it: without it, measurement data can be
    latched only once.
  * Patches 2-4 are the DT bindings. The MFD bindings in patches 3 and 4
    reference the meter binding from patch 2.
  * Patch 5 adds compatibles to the MFD meter cells. Until the DT has
    the power-monitor nodes, the MFD core warns once per PMIC that it
    failed to locate the node; nothing else changes at runtime.
  * Patches 6 and 7 add the IIO ABI documentation and the driver. The
    driver includes the binding header from patch 2 and binds through
    the compatibles from patch 5.
  * Patches 8-11 describe the meters and hwmon nodes in the Pixel DT and
    need the binding header from patch 2 to build.
  One way to merge this: patches 1-7 through the MFD tree with acks from
  the IIO and DT maintainers (or patches 1-5 through MFD as an immutable
  branch for IIO), and patches 8-11 through the Samsung SoC tree once
  the bindings are in linux-next.

A fix for a NULL pointer dereference in iio_read_channel_label(), found
while testing unbinding with iio-hwmon, is sent separately [1].

Tested on oriole and raven: single-shot and buffered capture, energy
against the sampled power at 62.5 to 1000 Hz, accumulator overflow
handling over 20 minutes, device suspend and resume (pm_test=devices)
with an active buffer, driver unbind and rebind with iio-hwmon
consumers, KASAN, kmemleak, lockdep.

Link: https://lore.kernel.org/r/20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org [1]
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
André Draszik (11):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      dt-bindings: iio: adc: add samsung,s2mpg10-meter
      dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
      dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
      mfd: sec: Add compatibles to s2mpg1x meter cells
      iio: ABI: add power, current and energy attributes
      iio: adc: add Samsung S2MPG10/S2MPG11 power meter
      arm64: dts: exynos: gs101-pixel-common: add power meters
      arm64: dts: exynos: gs101-pixel-common: add s2mpg10 power hwmon
      arm64: dts: exynos: gs101-oriole: add power meter and hwmon
      arm64: dts: exynos: gs101-raven: add power meter and hwmon

 Documentation/ABI/testing/sysfs-bus-iio            |   15 +
 .../bindings/iio/adc/samsung,s2mpg10-meter.yaml    |  123 ++
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         |   29 +
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         |   29 +
 MAINTAINERS                                        |    3 +
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts |   51 +
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi |  342 ++++
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts  |   38 +
 drivers/iio/adc/Kconfig                            |   13 +
 drivers/iio/adc/Makefile                           |    1 +
 drivers/iio/adc/s2mpg10-meter.c                    | 1705 ++++++++++++++++++++
 drivers/mfd/sec-acpm.c                             |   18 +-
 drivers/mfd/sec-common.c                           |    4 +-
 .../dt-bindings/iio/adc/samsung,s2mpg10-meter.h    |   74 +
 14 files changed, 2439 insertions(+), 6 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261203-s2mpg1x-odpm-232022609a05

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

