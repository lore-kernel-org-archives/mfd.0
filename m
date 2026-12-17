Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504959;
	b=oS60dVyC0JG6ZV9itwb4ys2mCBzmo2ygmOZ0cDr+na5jPw7ccypO+XXsMUVZCj3Sa/rt
	 13+JovkLDjKijeY+YXqLpozOoG5NKD53b8YxeBT/zeOPTC5pfkECN3uevZ4nvr6M+FG0w
	 lAwQMZqMoT5vFjPrgVdFHYIimBbH1rwpsDl88Tb7JWhJxf8AeSyLsfyIfzn0f2wv4Jnmw
	 dF9qvbWIxAArjprnJSEY7MY5f2ULk50w2XW88dyGIjgNDKAzmHQx3qamhxxsy/ry/e7Vb
	 /J2hOoLEmGlogySzHw7Y1DyQfvavsXT1dDxusrMTf0XicqQOKLM7CJ73EdULBTczGFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
	b=o3fXd0yB5+o4vqNRBMQuUyZeKeXGu+a76zMIZeZAHRlVZfQNxQQt5GJ2Tq9G6MFWybEX
	 YAAP97WSkxdRYeQNH1AXpPG9Y8vbklS+clXp9gsrJK4cikuGldu6V0j1adrQCdiP1LRD+
	 iua8ZNWyEXB4dg/qDhx6MaIsFDWnGdkHk4aaY5mPko/XhER2YSu/x2lD4BI2ZZtRN2x6+
	 sGXK8wn3FhLOAqmWwXszBzYxWdPYDjqlpwd6sMSuT2J4L/cn484POGy3sleMHSuc4ZCf9
	 +JLQx+JI/qJlVJXdc/5SU712p/HsOUbLqAihU7mO/joEzX9mJ+MovQ3L9cdYvMVlIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BjduokJZ;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2CB606A331
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2CB606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BjduokJZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so715509a12.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:55:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504957; x=1798109757; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=BjduokJZJdhoKD1dXcVRoyRUjW8W4Bo8u6RGoFKyXDmSm4cG5C0G+q2X6zQvxAPBPy
         gL0GM5hiVBadxHlmSUWFlJnZLSFPdACE8OvZ81NWEX6inlPRo3iaFOfvD0RxuG23RE5U
         cX9OmJc/1vwJpK8rpxbURoF2YSIjOdhW04FJ0WBrDWkXFXM0Ckk3c9rE8cbR5A5Tq5La
         j0IB11kTjppkqLJk7KzWV/ags5f/FugYmZ7+i9HXqdMgfsdl6hki+nj1X8CK4NNiTTCP
         LecKijre3zKot8nqg+fbzwfYeIIX8ObieJvF7iVAomr4144s71009RsBtoXmipaqb6Gx
         8EJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504957; x=1798109757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3jK9EdyROMqCnNaqCF6g0UaMyHRnBLCsnAbPurXeLI=;
        b=kqSCbi7+844QOETNzdhOM99wbQF/YRw5IlWYfm9V6Opc0qn4kuej+caLDZDk2gryyS
         dzFgda7gOKPisyRF7fL8Cn305KdYhFbOVeJkTO+C+S/4o7fNkvsIHL7p4ykuJ7KscTeT
         pEZ5WaURJfRxGsnVjsFNTddrvaomBnEkPFYsLakIhvCuu6YjceDYMXk8DGzwZ4z5Sj4e
         AjYkxXIA0JsXMUGylei3TwtewT25tre1kdUyqQjK+AZ3k1dT+vM70MY0LUiecbweN+kD
         S19EGNzt8myiZMkC9P4l9KZ2K0ct82zwh7RFC5hleIFHzpv7JKERG/5Jdc5ur5OFo/fs
         VpQA==
X-Forwarded-Encrypted: i=1; AL+hErFxpkwPIhrWJLotWfHmTnF8DDJ1mv24CENHkwNcPZGDIi+fu82CVBD3Fd89E0nNEpK4/k8=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfyGoBpImFaikyf9mS7QJDghVrX0Ht51jJ+9GBluKD+cAZvDoO
	AjiiATf4eIp+KdORX6tyFyeizPcOeSxAsT8rJNtCBmRpGMqDE234ruDrrSz1AU9AY6MBFRbcy1T
	HLu5ie/Y=
X-Gm-Gg: AZFdTZcdKAUcYlrERfmXVtCpbu92jAlV197UX1dbY1FxUPrqX/EzcZwkh483G7V9De8
	DEOfFggEmPNoYnSk+7CQq8xNQRUeb89ZSteUrMh8ShAeocec/8HtnBXVZiKytwWkT8bi7B4EUPB
	gXQaaGqimP6DFXvY2i9cvBB4xjOxnxqFlXTb4HInObRJ/NhXl7wo0r+5ZCu3mDgJWDvvORc9qUo
	CXh28uuplIfb3q+dTnhkzqv9U9jG6ArIoeLZERukG+OlYkAr1onKBYRKyC+s/eFDo371rHtOHvr
	mRvxqLMixafTTMTAruYuh5t+Tm1EkqQszUfZDktJtsP7R0C/I/SahOZE42AezsAtxiT8PcpXz2E
	fmTkzaoMKsjjZoAYj289slbxMk6c+BmUt0csRaFIAFc6bNqX92DlGFbgfLibrxrY7feRxsSxHrk
	B+EZ3lVwtelDs1bBEG4+MYToqU1tCHY+8YLIn8z1Y0zyfKs9mN/eS1nf8oNenR4aNE0vt30rkNZ
	ZEHyjE84I/DZJcD/fUks8++JhHCkvEaIk9zc+sM3OuJTptUqTx0JA1r689K6VUs/oqSr9fGSMFw
	H0XDVlOSVKo4XthQOYlQv8ob/S4CYSozDxNwJpG+A3Jd4AQoD2dAPH33jZDdWjwYhTWRo6TqfFY
	8o9ffYlfYrRbGlZFdIQ37wu2swrPdl9YPiFrZWc6eFVX9M0mQA1kHWPZPTBk8
X-Received: by 2002:a05:6402:4506:b0:6c6:7b14:ebdf with SMTP id 4fb4d7f45d1cf-6cb34ba2df5mr910194a12.33.1797504957194;
        Thu, 17 Dec 2026 02:55:57 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:47 +0000
Subject: [PATCH v3 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261217-sec-acpm-fixes-v3-1-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

