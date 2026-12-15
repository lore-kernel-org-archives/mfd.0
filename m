Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349467;
	b=ebhyEcnljvg3pNwk37ZQ2ZYMSjG56UZsQtEBp/pT9qaKWiFu22KnDS1yBH1cfqLqZlcu
	 S14JtTzlBTqrPHMlM5PaYxdzu8oSlpgCS5/yORyJDwXErbE163XHlAdpTMy3W2Q8Ga6IY
	 RS/u0NEKFVmpD+CfIh5bpbMXSeFjr4VVWSnCSVgy0eHrgUcd/3kvq8QEy3d3owYc6jmTM
	 kMRoB9TNWyx/3OsQBW0rHEESmuibuz2ijdOSbtRghSQFuvhmbX6GIkVlw9YmGuhF5EN7e
	 vyT75g0MOosI//e9W/ej3YDkIIdK1pQqXILAZEAN7eY48sVqZmpfO4ZLcAzA+sQC4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
	b=ZodaaS/XYNeYUa7oudkpfB64UrDYDMD3tBCgIu/gylD2WCeFy8PBniMeswGKizkRCyxe
	 mQ0UlUSVQ1JCVBPIJb2Qc2RuqYPcxoxlPQqxWLEib+jXv5GR0anPfSvau/G74+1boOetQ
	 n+HqHhVl8vyFKna94JVnwZgnQpVJLO0iW/wtMOWwxvdYVJ63rcB84ExsuZIHfFF+/R/nv
	 4dGwI7pzP078J0rkVAuD2OZsXayLR0FELhl5ABujAvhClqM5xXVnazXKzr/eXPlkL7CyO
	 Hw8X8ZB1NSnC3QtDH0F+R646gHRP86kWOkdwjHkyQTq5UATXDuFaqICVwQDo3e8RmVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jUZ4bcVl;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F564606A334
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F564606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jUZ4bcVl
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1005245a12.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=jUZ4bcVlSohTbq9BVDg0P9OUTQfiFDbHSa4pSev2C/9qzi9NiacK7kP5kc7TD+gtgs
         9VXUlKxhljIcSGqBMVl9BqkdaMlkWRg0WJLON0aH5s6lzpmIt419o4lZKNhmZgewq6eC
         wMS4X21Y+ML/D50ajQRLtgQvNLjqEl51sgKQdHUesR3j+6mZFozMkkmZWrrful14V89V
         UFz33o9l5z9NtdO/8XZ80YiY1GJhHAf24uPxn1TpAQX++1ck/YNkXWvmT8Pfjxm7vSeB
         KVUNA0GUxlQQLrtZRXCQiozzecSaWn6ECAJEi0fGptoJAleqLJqspM3JT5/hdXj2CaxF
         qzUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=PoJI61HjlLM+U+18qb11ArtZT2OuR4TNVhXIfHD1PQ62qhz8QTKppPu0GtNNU+JRLU
         LCmYsNRkotBr2SWEGT8YLZ6DQaMctLotNtmewkuqpKfINErVbpehwR2Zk6bbU/ISrjTi
         FrnYJW8ynQnKAxg1HF4COb/Ja8kaZxdo8uyaTwdxtbQQXEiDPsEZtk4gnjvSLnepF7Vh
         NOJqJrH7eTwJSKJWG25kfAdX6xiCrbL+i3hVE0yONRgxDp3mxuDlMeWJoDcrIkqlrFjH
         xzWjbgT3Xhi8o+TPaOnGKANC2rLrNF4yKM9JSjFwhGx3HRsEvSL+dt/MG8NQbbLnUdJg
         3Z7g==
X-Forwarded-Encrypted: i=1; AL+hErEiplO2B4aQo7GKdGyUstqkyKrsKHApOIrqy+BKi7SbACWWKQRDyAOBIPdXlewdmkrHASQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8r0HKj0GTkpNCrNb/toQ4D3+Qhm07sNYoFnUvNr992a8hg9AKy
	AYcDg8gkbUuk5lqvV6OEeBHiK99Wt91tYzsZ2RlsnsuxxjfAoaf5EFv2wgQPxWhwiug=
X-Gm-Gg: AZFdTZf7Qcyhg3lBjYYqzBUDmaxJi3C1imjKpDFBSH0OadRPIGWQaL6ikvVd/g+Bwws
	AhFC1aQMQSNr3mSAsL9UDBfj+2TXXeS/hF3RyNW1nxecmcaaY15fFNgn413SekcrH5TH1dPqnAm
	NypPeufn4QQLGEiT4ixfp2cTToNoOX0JJb6qQCdHC5zXtiXtDvHoqsvpZQc7SrsWUxINcLHe0eh
	CGeiV7UnvLXHZjMtmIkaq++WsQLvzMR/E/LKbn3McQ75PAaI7jDJoBEQ7nrqqoz7vtgjuQ7iheW
	OMqtCMQIEg6FKGyynmaLrIpQGt4Ri29i0+m7VaDxFCQho8pdgiI9HXNlqinLLjVC4fC++EDVvTI
	UmGkNG4y8bLNQMVeMwBibLszKsfM9Xjael9kTv+krCvV1qyahkBY+baSoPjOHkXb4mmZZ26Gk5A
	7Xcww97iZFF3dXsxwkSu/wwHtnpsLyaZyM7dkRV9Jn5cau+aZupEv3W3FlZLfTYlkNpYISxI7FX
	J43IytP7txr4OUyuH3SjkIFh3xbd0Umly30LY0XPKpIzWn0TdUGh5lx+QroEMrCn5nixyS1zLSe
	GVVnz8BQqnG/OcZO9kwWTainHIWMfYGInkOQkhrkQvq+SkqSkecBSvU9BQBAqADqElARxm3+XhI
	V1lQL8R1WYANFpTpQNjgV0E57WdRqQBKrEc9No1k=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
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
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog

