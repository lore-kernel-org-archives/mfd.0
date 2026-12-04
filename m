Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364397;
	b=3iYgeDdy2lY9am+2sEiSB/xhG2mtwt0wM4PAt89MOSatpJBp6JBkV/XygqeZ7SaPMmgx
	 U0NlRm2lm4RwnFiZaxt88nIiRHelhWvq1+hO4h21yaC7Y/E5j2XAFsGviBIWjmbKXf1gJ
	 xTxfGf96h5j/Ojkj4Q6TgZJ+vLs7IBijZ05sAHxlLkApzb3W9N95N85Cttv052ZdOZyjk
	 f2a0jMVoNJaHSLr3hP1nNwdWnGgnSzC6UM2xA8j/TsdCO9Sv1S3ZANDjl6cAddp8jtZTB
	 ogD3fr5PufZRUyZ+4Bk96+YQFEntFE1UBpflm6uIFLF8cBt0gwZ6uedxhPuMKqDQDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
	b=Vs7WmzARpCTef1ZQXUmX29wBWkHw2F70zIiQxLfItURrTKyUY1xIY7AThyb2tjY29hhP
	 4vFEodAfJ3kMAyzwiUKOTxooiPIRiAo5l8ikbxitOCVJX0oNqcPPwcnfmyyzbkoNjCLHO
	 JhGIvMMzQ4n5MuX1ECDd9Q7TUK2eary7YZfwXPIFaBPBaOfQ8R0qO5Oew4RSQeBnzIfhx
	 lCfeMOs84475+/PAsmHTfkLGsGAq4l5ufSzZUU1pUPC7kLXE4F46+c0g/XCH0bZEboUVx
	 Mbpy4g3ewohKYzp+tBiJKsxbyaFdASRFPBrUkV+VoDzLyJ46T2/bNW8w0MvlBa80WaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOiu0jJn;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F193606A68B
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F193606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UOiu0jJn
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b00804c30aso369791fa.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364396; x=1796969196; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=UOiu0jJnUNgFUijAT4N4ndIE2SHnZ6PTwQjuqNwbL7ar+lCEq5CUztIEPw7a6EQ02i
         H4cw4qGt4FfQ9LYM+tKBHs2oQ6nmbOBgFNg//a0hqKBc7bjaxWfgBGrD1HaK7ANGDWCJ
         CSuDlcfCkTCxjusMIRqp4LO2PDUnO+64XRnKOvG8VbEj2oOnNeBAVePSW9a8Rqrg1aIy
         WaSAxFlpKplj7PkmERN8CLXwfJQK7ZvJnMVgmA5fxbHz6Cwh1ErYHUc+p+0MnUl8g++G
         kAx0lzYWtQbrVEhbXlBHhor0te7kQKfHeSNCY0dkZpphfGf0mWiMuBdLrRZ1+sQcY7Ek
         qogQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364396; x=1796969196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NNR04QZF/LWiSz9tcXSe4C1LZY7IOvJpPCmoesOCmYQ=;
        b=HHTnpmnubjaEDrfQwErz7hhbYpgxm03Y+OEpqRA0IWCN/oYuyheBc+Q667qMi8H2BL
         UGQLMMyk/3xRw0r4JTF0lCkSCxvi859suw2MTH5YePzJM+zCscOwIH3K4GgN3yhS1eo9
         E0xjvrsNKKtU0knDXR+wIoNB4n0qgqwxfgTTEMMWcoMcNO2yU1mMEiyrMz3r23vXeUZG
         NKXYnexWbTBnouo7dGDHRIFNMVVpa+2NJbguqHqN1DBTcmGFlsPkG/XAlsnVy8q+akbJ
         F2FvOqjFLD+h/vDPRo4W+jhYUT64NFPKf1skL+dI901ooOgKKX1TzQxrIo11OPvALlos
         s6TQ==
X-Forwarded-Encrypted: i=1; AL+hErE95USXqDUolQYUWYLzt5GjE2zPVb7YdhNqxTEQIsUjiZcILW1g0ToMX2VZ2xR/zuHyPjo=@lists.linux.dev
X-Gm-Message-State: APuU4Z+WISUxKgp6F1JVNhmBoUsTID9dX1Lj2nPnYx3641BanYp5w2qW
	ym8+MJKSJikwa8rZlLjVgnisHBq5axW2sbuGP/JztCGBKKVvwyAci3wP
X-Gm-Gg: AZFdTZcxRoEv6FZ+uxeNBwPKE1tpvYpBMWJvbKGJopatniLWbm+DvAc4MY4ZMPQuzTE
	qV3fGuhBkcS2MXwfIQfzPUxY0k9ty7hWaNMiJpxRndxUskzERN6RNMGinmBRSMfgBUeVZC/PNeL
	ILiS/vwHTshK6k7/XMVLJx+kQm8dgqIIxLUWIi/xUGgi5xi7Kjh25+v1NhRVBxV0x2qHR3fbep6
	LV83mYotmFWfgnhCWkuA863DxufqHkuuQOUGPWWZPXO1Hg4FQE5roQy+UVixRxIcICyO3Z7T9Ud
	j5bbppnR5t4s3pC1BKl5k/silwdEB3TgLngNl47NL1A2Dpss58Gb1Nm7zOf5r+UnidFpbBzN0UY
	ubrdFuoJq8A6RPhVw3/K9zdAXMJdxrV+ICYWk9jHAdZ9R9+1+Gpoi+V3q1n719bsoKTh0F4B5I7
	R1lx/97rzXWFRaPN5GPVReavzpPb54fLOJiaaFtEKVWS76U8RDDL3IA9JCJqu2CBFJAPof9g8zl
	sFbDb9plyuDxdMo8lQS9jSbfIrQ9OCBICrhqIEI9bw4V31c/GR0PDndoQhnrzf6zSo638XNLuZB
	l7utsh2QHZlN08hUHWMhNFRe30ocAkwcN1kyZ6WUkcFHm8bx3An7OpUXYk2oOnSXUqBWODuiCix
	kiTTYUZWFAyOmXsUkYjO53fSFUjf1cGM=
X-Received: by 2002:a05:6512:693:b0:5c1:5b06:27c0 with SMTP id 2adb3069b0e04-5c385f4676emr155254e87.3.1796364395520;
        Thu, 03 Dec 2026 22:06:35 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:34 -0800 (PST)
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
Subject: [PATCH v8 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Fri,  4 Dec 2026 08:06:05 +0200
Message-ID: <20261204060605.20688-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204060605.20688-1-clamor95@gmail.com>
References: <20261204060605.20688-1-clamor95@gmail.com>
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

The AAT2870 supports a dedicated main power supply input alongside parent
power supply for its internal regulators.

Add support for retrieving and managing these supply regulators
(vin-supply and in-ldo-supply) using the regulator framework to ensure
proper power supply dependencies and power-up sequencing.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/aat2870-core.c            | 5 +++++
 drivers/regulator/aat2870-regulator.c | 1 +
 2 files changed, 6 insertions(+)

diff --git a/drivers/mfd/aat2870-core.c b/drivers/mfd/aat2870-core.c
index f5409dd91efb3..9017960ee73b1 100644
--- a/drivers/mfd/aat2870-core.c
+++ b/drivers/mfd/aat2870-core.c
@@ -14,6 +14,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/aat2870.h>
 #include <linux/of_platform.h>
+#include <linux/regulator/consumer.h>
 #include <linux/regulator/machine.h>
 #include <linux/slab.h>
 #include <linux/uaccess.h>
@@ -307,6 +308,10 @@ static int aat2870_i2c_probe(struct i2c_client *client)
 
 	aat2870->reg_cache = aat2870_regs;
 
+	ret = devm_regulator_get_enable(&client->dev, "vin");
+	if (ret)
+		return dev_err_probe(&client->dev, ret, "Failed to enable regulator\n");
+
 	aat2870->en_pin = devm_gpiod_get_optional(&client->dev, "enable",
 						  GPIOD_OUT_HIGH);
 	if (IS_ERR(aat2870->en_pin))
diff --git a/drivers/regulator/aat2870-regulator.c b/drivers/regulator/aat2870-regulator.c
index c2d67f99498e5..aea9a5526a110 100644
--- a/drivers/regulator/aat2870-regulator.c
+++ b/drivers/regulator/aat2870-regulator.c
@@ -105,6 +105,7 @@ static const unsigned int aat2870_ldo_voltages[] = {
 #define AAT2870_LDO(ids, match, vsel, vmask) {		\
 	.name = #ids,					\
 	.of_match = (match),				\
+	.supply_name = "in-ldo",			\
 	.id = AAT2870_ID_##ids,				\
 	.n_voltages = ARRAY_SIZE(aat2870_ldo_voltages),	\
 	.volt_table = aat2870_ldo_voltages,		\
-- 
2.53.0

