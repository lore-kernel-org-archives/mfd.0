Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697299;
	b=2Auj3NdI7tpA43R3+QGDSAyVTsV34QIc/0DlWX9qgrYBq9G0kw6sa16bHFQ5IjNhdZ5h
	 rlKaeLE/lgdn71h7V1VwSVAHEfpLldN8kB/HZCEHasWN86XkPT3hfQ1BV/sBeopNy9QQc
	 wVTR4m7t9e4yzdiG+uk55G3wfSvjBCXIRrxSxXas8IFNCZnT3P6qP3Vz9WIipbI0N+yCT
	 BF/kbHNl6MPmR5CmZWBfRp2RZOKtGibKnMt0W569kyCIDmTxvaY/+G36GzW2kzMzo/+CE
	 zKclz7l6jqvBjeWkyZ2bd6DoGICpLFhH/wBUPkUOVlpwtG3ahyLeEqMIwkpxBcI8sEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
	b=Im243XUhNb3z72/dIkBIlUU1RrhRpXGUfnhR5VEqPFJBj+Es3AQgM9oyjP3T8iudKjq9
	 qPv4y4yDk4BqR8DsfC5WZklaXcJSJkMpZSOJ9HEO6n/K1pbkow6D4Vw6g5NncF5+6PlZ/
	 tdKhHMBodTOm1dwePHPkoWf1teDiJHm2gTq2/9AT2wbTQV1AfIo0J0WiZ8/RWUqQ3NdFm
	 cE1QWtv1xBI3CVoP4CsD9+YmpVbdqkQvBu6YGYCr9U1gwRtzqKpcTWvsxJiTw2Ijv7OFn
	 r7TvUpVKnLEd1Ivi3+q0uIf334tZv2XXjSlhldHTApYGbls6wdwQ0gMjCuZ26eb17Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MN7tMuaK;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8524F606A6B9
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8524F606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MN7tMuaK
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949589c1495so274785485a.3
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697297; x=1798302097; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=MN7tMuaKT/19up9c8dR8RxYYOGjX2ggTxeCCP90A8C+qgCnQnePAhOraH6NkO+m/TN
         UvF513I0B2n3imz//ryRjTYTvNxkTsELH3fFH3vhZ9xQovJK+2JBm8d26P1lucSSaOmb
         qNpI/o7ND5lCAvPj0doAKDK79bESyWaQbsIOG3zmPYDlkmjyZ+eAFoZ+v1AI/THBXeKt
         6hSPdl3W86MVTQ3MvX5B0Z9FAQgasWUsgqZ+Gl2KHTi6uQvL2KXas9s557h/4goHLI2A
         hP0bPyFk5t4cKJ6T7Seml84EAaQIqm5+TljQE/WxbxEUaFZjHjM48t2LCZL9u7R3oQVy
         ukaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697297; x=1798302097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QegVW42k+680LZjPueREg95aK8x5qcaD/TmMY+/OVq0=;
        b=yOKe1ZDaFmjzUeZAglGYkHnSTIjYCfUYEqoixt5KIecC6yG0pqZOCf5MaydQtuzas+
         E2cxlZ1AznEk7H2ToR8hnPaF3XoRNbQXP7kKo8UMB6Yd18U3s+1IjGUiG4ldPbq9yaXV
         Fy9423WnZCkFnzUYdxjvafanw2AZRLqYVW/YdY4gBGS18Ulq+DLQaDwPbPCQilQR8czB
         66328LKe+ihAXd1DfWoa50ll8VWsmqJuUawbjfdliHPlclHGP5PKLtL7jP+2lAyxmESQ
         CLfxERWNE/HoM/iIDT8FzovWwv/Vyqb1orqMqLbgAA2Tvgh00Qx5/lca/fHgI2zzuA7I
         wJyA==
X-Forwarded-Encrypted: i=1; AL+hErF0IOyuqHC+8fTk0DG0v5gSzHqisQXRvwbOsWdbyhiY9JaHXauoloEMs42eic9SkfjhYu8=@lists.linux.dev
X-Gm-Message-State: AB4q+uE6Se3zy9l6XYssF70nCNzj8vhuqqtnEXM3rYQeJpnrjm5oGyz4
	7V3+3WtLPPa73542hENzS0T+80sNS66ljFY4VqjaArLLZsHHHXeagZvT
X-Gm-Gg: AZFdTZcl6QoyaYh0vyCYbMWiBATUUkk0V0uDeFng1muE1YMLiXb+/9W6Tt6lg1gh3lG
	WQ9OdNtI4Pox2wC8mD+2THjWvRyEQyEy1eAFEb6OZF48MhhhKFaRKuyrAwKVyOhH1z9AcKkiuMm
	XpR94KjWUOqbv78ue5T8Kcr9zL7UnO5uBXzZy/RaNo9/qkEcwHZesCRo0w1pBaM67nUZWZA0gpA
	mI6Def+DaX6gUmriPLXzqtniE+LctdT+uO7FmScYxL9XuwvmTBByKjan2t1+xW0ryuXtSANrnYE
	Fb+MzJhdSNTAR1uo16LDOsHAlI8h8idD8hZxebx6BkLT5hN3WKXk/jt3BKAABNKUirRX3U2f8sq
	Ksuta5G9PLql2c3wjGxPf2HEILmn6uvt+f+BntKZPzDLJ/2UvZoBFHLQdbyQXOQOAxU7rFnsnR+
	bWj3qWHIkduRT5cx3Q1oZ2YZ6jpPxrVN4yRWb4DFur6ll9RS3Xj5U6MMQuCse4FASF5oP7DTkyt
	82CUEFvlexRpDhhRlCYL01BeUV4LdUiRHwQPRWqWmDimLiX9HUIAEZvdjA6WBxw2rtoAyGwvdzw
	WjMfg5HJwAlxzxLmmC2P2kqKICa2ThhGXbM/lBCzYLCGSLkQ8m86th/OJCqP7gaQbE2ENqlTlxY
	E
X-Received: by 2002:a05:620a:7001:b0:949:7dcb:c7af with SMTP id af79cd13be357-951dea60d44mr368850685a.64.1797697297306;
        Sat, 19 Dec 2026 08:21:37 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:36 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:20:59 +0000
Message-ID: <20261219162102.25791-1-pmazzini@gmail.com>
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

As Guenter asked in the HWMON_C_REGISTER_IIO RFC thread, this is a
simpler starting point.

There is no API for kernel drivers to read hwmon sensors, so e-paper
display drivers, which need the panel temperature from their PMIC, look
up a thermal zone by name.

Register the voltage, current, temperature and humidity inputs of a
hwmon device as processed IIO channels when its devicetree node has
#io-channel-cells, so that consumers can use io-channels without driver
changes. Only polled reads are supported: no events, buffers or other
attributes. Then add #io-channel-cells to the SY7636A binding, after
moving it to regulator, where the TPS65185 and FP9931 ones are.

An earlier version, using a driver flag instead of the property, was
tested on a PocketBook Verse (B288), where the e-ink driver reads the
SY7636A temperature through io-channels.

Patches 1 and 3 are for the regulator tree, patch 2 for hwmon. This is
based on regulator for-7.5.

Pablo Mazzini (3):
  dt-bindings: regulator: move silergy,sy7636a from mfd
  hwmon: register inputs as IIO channels
  dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells

 .../{mfd => regulator}/silergy,sy7636a.yaml   |   6 +-
 Documentation/hwmon/hwmon-kernel-api.rst      |   7 +
 drivers/hwmon/Kconfig                         |   9 ++
 drivers/hwmon/hwmon.c                         | 138 ++++++++++++++++++
 4 files changed, 159 insertions(+), 1 deletion(-)
 rename Documentation/devicetree/bindings/{mfd => regulator}/silergy,sy7636a.yaml (92%)


base-commit: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
-- 
2.53.1

