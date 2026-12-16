Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430638;
	b=m3VhwxmR7NnbzH0WCB9tDaSCRv0wcyPzNhuQfOrkSwQ74pKXQUTVcloRyPWH0qlCF+ls
	 18TO0fKdROIPrtBbmTWLa74HSGePB0mstU8DnEJpFgK53BJ3i0QStYWOyInqAqowEx1+N
	 pvqA+MoXIOd4Lzmm3FDjn7Rey+JGpU5ar8kSafywVaXHMB99GzqHzlTcRLnwVm3E50149
	 AGGzL43QhAg7yNTbao0xxAb+AnLKnWPc2CheaMRmhikMZ5Y+tscaISdxWzP0eYNvmKlHm
	 q0UfZrYVtU5+PANbUnqVPeiSlKj7Hv95mlVJArW65ullYm31UhQI2w9C3dtxJishS1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
	b=ClWIFwFzlZm43G1elna84tfvp5Zf9Hoauk1+iKPOtO4gllUXwHY/qCMUjXi64pplHtCZ
	 gc7CchK47jyfTdIDsrDdx7uzp4shTw1ZY2ytQvggVqGLxDy3y1LWVbuic28VyzIT9+lzz
	 kYtxZO/q6piAzkcMS2Z52sPiDUrRNcBzteZebtoPBCr8wEtczanJY6CFFo3fIC8ohHKGn
	 qvJZ/G0HmkVtGWm0v0lBfny3VbITisSsKReD6qgZ0b5N/0KX31Q+/uGu/1BC230nYb3ZH
	 AxTJhpVOuwvDPZbEZfPk6As3WOP3qVuSzun4YisCV/Ke+yyqdoWrOTblrxoFbzSxDwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="LApT8M/T";
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A530606A336
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A530606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LApT8M/T
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c55abbe80d3so184055666b.3
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=LApT8M/T8aOvrJsHGkoE+nuzz/tOhrAj1RBvokeDl9HDvWeCwmX8nhlfq0tvEmkYGf
         4UN+YhLkoT+2I5ilJbLJnRsxcoGKFyHfUzOw28tZ858q+3vdlFXtXQljpFhxhHfRyIkP
         3CvVr/SdeLDA2Ns3gz4mxgyn2bt0lHHnMMDVzu/i68JahDKLwPgKDKHV0aKtDv7L+WLW
         7w+Ojog730yJwHfOHbY4yx3A7mJ0la2czKfZKdH/0KU7/NerSY27iWUQdnkMmZ4+5Yk3
         s2NiBVg4skPcSNzXkJ2ps3nJK9FF/i30UzwfSPQ7soZVtCLr/reOyp4jNUl7vHREFIq1
         8K+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mOOWXuy2FuzVeev3aq0McnAdhnX9ycDwtRSD03TdA7o=;
        b=TZjlCb+DWacNyHGlggp/a5peWijlxqcwTyw6GvCFMZL99Fq7Z/Uzelr3gpehTe1SzW
         IfY2SVbzCI3HUWcEOTQj7uT1/tcZZF/CTIvVtjhbv8tPqfbZ+jL+UFWEF+2SJjdJThmN
         3kucQooiNS6z9iDEV1X49aIXBGP/CpGlqJB3Yn4E4/YxPMuC/aAGY3Kzvlt9Z6yBljQE
         ffHLszJj0TzjiJaI7h1L6zHv91w41XK2D//ky+7qoe0rKnSmKJXSvzjWywn7TEnB9hWw
         kMPNTpqNMlBzRQSXhXGQlDAfLgWv5QzvmPruadtwwusM2RFSlnO/rHXliPQXWeEDelbe
         dxTw==
X-Forwarded-Encrypted: i=1; AL+hErHB0OtPMp6K4kJSHfqnJkmurpZgVgK1BZtIyqALq7VXIo3nNCYD8SnmK2qWRfX/1Y+mbi4=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9HRZR03BYHQnjtYhhwxiSkJGfVzhCPz7mhg+pS2Wt5kF2dOrQ
	e1CqOddPLieKHqVt8kCMnH5F12k0x87q9DanEfoJ3PA7q1olXpnAs3BaygNOXDULdUA=
X-Gm-Gg: AZFdTZeq2TMqh9yiCXsR32IaxWQR9y2G4Q3sO4LD7mGMye6mpTOiq3IGjdbx5yk4ulQ
	xQhB30DVSizCNd6H0liMtR7c0Zt0BnsVg+CpPFLlcSUkczYNU9rtKTQhywxYIZWuRJNpwh7h6ko
	/G3bQ9zzqBqNwPLpqFN0qwCzENWb5Z0lqmlg90pCO9OZlyy4Yc2kcVJ/Y9kcF8NxfTb+HVDfked
	bHTThNvpzyTCH8hVkWnp1kPVbsCqoC0mUdtOH+yBE6uPNm3k9yZNLKUkLv70g4JQUqS3Q5jVHbc
	ZFjn/vS7kMRJNgBb1gWW1VeYyV8gfB3yk6kgusf+9M1zef1pxXbk7WYMHzFAq8zbS1o42FdyAzW
	cbiRzO726YNQTJSj0QY7ENcpoA8xyS42dXU6rOvZTi/dcBJvUrbfo/aaFtSBV5TgDd7JL6lCENl
	uhuxCaAtW7RmAbmTm7mxIGSEsyKr/8Vf+Oi8czw+/DwBQLyfLVvJ6atrcwc0f+381+r0nqhOG/w
	6oUrLDFnIuM08J6HVkETCrKZS7j4gdU+gatqaGcbPlpOxUkpRW1v5Qb6GteKvgKUetSL0DB63il
	keBMdEj9dLPu/ypG6MpAYRHVU5IzX1sey28GnbUI4r5GdODH8W+jCy8hucPLoZfX+4BKN0bsZct
	cWmjD7GAF4pRsRJYSlasDYNbGl7ymZub/PIzWHSI=
X-Received: by 2002:a17:907:86a4:b0:c52:5592:14c1 with SMTP id a640c23a62f3a-c566e61ef51mr255673566b.46.1797430636661;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:00 +0000
Subject: [PATCH v2 1/2] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261216-sec-acpm-fixes-v2-1-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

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

