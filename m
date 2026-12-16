Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436800;
	b=gTR3fZFamV75joa39LX7JAeCfRFPx4DlWwbqfyVInCAZZOZsohbtHHWb02xvbCPZjjSw
	 dSur83VAE71EcGcdSOO4dwPUHcyFPj3USak82BoldrgjtfxZy9sdQx+gvHTmScM/BPjIh
	 DDCIQgjLFIb2H+nnY1xiV1F242zv8oF5SNSCp7S4LwxaHmap5Wbd3ULrdK0NFpmAWgf2v
	 BRhiUHXrx+jQMKR68HTzVblnFi3t9KbeFJmtJgqxaZGotJbpcDXQXwg7sdESpLsF7NEQ/
	 ozJiSNUnTPXtWkrIT+F36SqOVn15zSC0avscpfPBKjZpdYlFHHNnfyv5TPzuLzVxscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
	b=0Cm9WPhyvW08RUJQb8Q5WUpuTdLfYk5Wtn01kCnqJB5Pb8LxhrRNUXrx3hVs9byb0fVb
	 QzUG0AL1+UfrWGdrCvJDX9swFinbjK7wrhv7gH5PG5csJo5wFdPuHLrSt0et7lWidXRGZ
	 SnYr9cPEP2Vj/y16ZoMRYME68Bzl2rmHKzyZPKjhBYf6LBLN1EguhDTdtAhn6/KsswoaD
	 9DrJdKaFSoQ2D1GXgU/e5JDsUa7x/RiwPgHyIu8fDDltRyrZq1CFMt1Papz9MA7l7tU9U
	 RnUPl3RbdFOXLrIrZYX7bqthz6w7E67ZsYMJFT1OSnA+jPjnceFNdv1fn07B7SFa/tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCH1VoU1;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD61606A32C
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 15:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCH1VoU1
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1346018e87.2
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 07:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436797; x=1798041597; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=SCH1VoU1oSw/LTd/5IL7/NgnTG2mJI6eIs6m394pxky9+Mu5fG+XRCO/AOgXeTE7Fe
         kyPYXOtc1dhHSUkFUZYtm+nOLL8R76JsHR/je2+Kb2QustRMKJMAJr1ZipZFv8obMSkX
         7Pje0A4sL8jGn3ETutZsQPZTq2hzWyYCayos55OixM0aPMn7HJbwaAzkOfvpcKH8dG/W
         rHxFiSuJBW2jZbpeDte8dbopV/t6M+7jcdNwLpqB0l+PhrkRuk6VOLTvjH5tNeezWVx+
         P0Lgz1HIYh5CU9Y2aiC5LsYRJc7KhNPwl6ZZZ27nXScmK642Vhe7zqLUYRYZbj0OkbyX
         ZAlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436797; x=1798041597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va0O006c+K/39+TL2Ad+MJT/IAIwVvaWixO7sN+PkJQ=;
        b=gpPvx4cK5pGkxuTsZZAJWZSpwv8mRH/Fi74JpRPKUylfJmFYyESYXxHxWZO1+OppVq
         yEAK4gAQqTGbh5yXhm2iGQrtFHuUZIvC/OtUeS8hAWe9VIQFMZwZ7TzLX1kC6iKUs17P
         k6T/QvMO9Vl45lHhnn81DaDQpTEAQ7C3ATm7kOWlytIkdaw0DF5GFO3fn8fW/ZTxaKV6
         7RlB5kSQrGhfPX8nzpj2aeSlidrDmy16WxZ15+RaGGEC/nbAb9lY+NxS8AXMRxU7E64n
         /CKCE0NJ65UaXIncDfwu64nQ6g8vFs2K8jJaHwXFfCM79RSYtCc56h0IDloLEYkgiKe3
         xOeA==
X-Forwarded-Encrypted: i=1; AL+hErFrBFIeSxPGmIzCPAArLfo6Ob2r/CRlD7J7LxsMxUw0bGZNlo4NXJWsWUIS+LYEMdPgdb4=@lists.linux.dev
X-Gm-Message-State: AB4q+uGdaBrp6p8klrTCtXflRdISyj5/ywywuA5l85VLsz1B9VlULnAu
	/3KbNhzvF5W0WNql3vC9lhOcpiSH4BkXBiZrd1+x32UG2wHQz1WCYILy
X-Gm-Gg: AZFdTZc+VW4lLuG7369RYKjwMcy/G9IcqpKuJIdtxFCofvk62PBrlQAjm/vbTZK0V56
	ZV+SFKTMTQwsa8XE6KEhs9CVKBMunGXx+wLUDnS0JNgvPE8JolMQj8qYYrtYfAJqTDwP5MM0jH5
	6ydUbHVdcwz3AXt6x7tku8l6Be14pz4fmmdlqBFX94E8sjH8I/AVc6wUgkGSBIsAj9hQBKjvoDC
	RxegR09WFolZDPwBJt7oswO7SgM6U6pXqELEKCHOiDsPHEkm8TzBCCbmbyJlGGk95Kl/v5E8onj
	X9493zn7EC9N9EZ1lxyZ7Phi6GZ2iEJdUWX+4vLs8yUwbqZKHY+t4Q2ic27zXnFSD1fOZXy0M6E
	S6Sgvji2fOyY3gjDeWPefaIwKT2KDLgMhL4h3iaF+KBmRX82I0Y1xCGExzX0mMUUtL44ryTRx9t
	mcA6T6QZ5sN+4SItCJmTamVHR7v1lHRgTsBcZnbXyciH6cTT8KfmMtgkIGWZT9pY16Ol0f3bTuK
	XCZn9joiFuoE2nZiYN+ZgO+Z3JExf1k2EB5Lt1OXlrd/wBc2AnyP2OUyBiK88dVxIqKep4qHRG1
	53rfS1eRXyvglsEx3JJQ2tE2ugAdpKhgeGIKb5DgcfoTceCGc8kCthkw+KgzY0TIc5vgbIiDmPY
	ThFdXDZL8QzraXYUg7HEHy1hxAQhs3Sg=
X-Received: by 2002:ac2:4c50:0:b0:5c3:a0b8:a66a with SMTP id 2adb3069b0e04-5c54bfda37cmr876750e87.40.1797436796693;
        Wed, 16 Dec 2026 07:59:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:54 -0800 (PST)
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
Subject: [PATCH v9 4/4] mfd: aat2870: Add support for VIN and IN-LDO power supplies
Date: Wed, 16 Dec 2026 17:59:31 +0200
Message-ID: <20261216155931.420378-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216155931.420378-1-clamor95@gmail.com>
References: <20261216155931.420378-1-clamor95@gmail.com>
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
index 0fc9e18cae85e..183115452004c 100644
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

