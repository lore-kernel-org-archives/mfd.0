Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546851;
	b=FG6cSkqgzIMEyMN66VB89ljjdsx1KEgsiX2CrboyTre0Qucl7ez8mFQj783QbAqiBN9O
	 PRTU+q+Hw13/IWiFqCtcBsY+NGHBptxZH0+k4CyQpMjtoVpEn26VUBJ6lYuKyN2Qq5eO1
	 aJlxl0zyNXfybv+ZaOkE5ZmFUkng4NXGuNzniDtK0vdKn0GeaDIBZrUrq7y4vwG6pNXa1
	 NZN0vvwLVq+eMFRVz3g+b/fvgZ7VCfkEBK7DC2Ch7qhg8tMiQO8m18/fP2cB7EBrX9q2i
	 u0UlxsvlNDS7PCXVkd3j3X7Y6lmiAYQt7D7xC+xjhpPhTz+QBN1lGP1Jsse9BikP2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
	b=wUrXUjTcY4XVkQrVDZ62U6aZbd0+PX3eVIi4g/79hOCT/JvmMOuZWGnn/p9UplRDkbI+
	 TTByasGLaSmBZuX5KgF3WOpSIYz0bpDCNAcFAAiBWvGawTDWBhrg8jEoM3jawkj5z36bQ
	 RArQlowcJs9jXGzoHRGN4zEWyWA6mArHoltwF81yf+tDseNRpAMKQ0nQrth/Hq55xZbK7
	 bdl3w+ASnfVK78aPbgKjnkL1uvpKusL5Y0RgYAYSSHzvnOyI8xtrLI1O2cbRWC9V2mmRT
	 TwDqGNHJs754TN74CRuxRnokzQg7nH56P/0+DZfW1kWATHLRX4HQGoPg/srudu1YLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pmLdJKBA;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331A7606A69C
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331A7606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pmLdJKBA
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5552e47aa3so191156366b.3
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546850; x=1798151650; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=pmLdJKBA4QNZToZg4AKM0ZtAL0TOvibOjjSq3SMAnV/d9u1dMr9MuzhFq/evhpLsm+
         Nd6PRAphI4iHRDxpy03LwLEWe8tBhEi7g8WU9FG86dMUfV5G12dC7kFOlGZvw6sRygH8
         TZsZiglkZ5e4wgrei4lCC2REKviSVjFD37x61C9VzpnmmbrFmREeNavQuczeWGsg5Dty
         VMSN3vvliupTAuaHcsH7PkXw+hXqsIPG81wu+x6auRhpcUeVo6ndQDxSUsmBMkgiDhFw
         B7uWKAXhlhpsOF/CufQHgrBIfSXk2n6NOGu9UTe2gLhddXWucWbbNozhOFbCntYjBG3I
         N/JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546850; x=1798151650;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=BVCZjvF9yLElDd2tqnnrAUCw2sJJlBzCoEd2ZWFyJPxgQ/BcsYarTAMrYKDvyVXV2U
         e7sNJLz6yIYesleVE2ag4+5wBc6tuHqvgLkZrhtHRFE2OakuQEK/V3uHmtIsmfHA74GG
         /7oeqWLAzttSsWpHQFDgMO5cTfF3MdZVH6l8oBGUNAxdaxgZzbolkSPHXX5kNIBhvsAR
         M4f7v8N5o4f02krxX83WcaNLv8ue+Eh5fFUYIw278oNfg71HE+303L/07CN6uypibDaX
         xSZd+DdZ1V5xBron4FtKIISSTaVOXdIw6d9DL7eoXCgJfcNZ/Zgomm1K2qxqhQyt9BHd
         i40w==
X-Forwarded-Encrypted: i=1; AL+hErGVbooYKT+G+eem/sJtHp+nPiIAQzq1JVbFQtjvX4cnnjmepy1gvbU+8oJMJjx/fhmUeO8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGta5KHNSM1geMy2AYh5Cs4Rv6hSnNlhambu/yTtOobQ/BgRgeK
	JwoblyHpBqTWd1NDqS69S5qtkoHHw8Kz7g7eoCX3RVlzBAdUjfYLpiRfIOhs6ga4QDM=
X-Gm-Gg: AZFdTZcwKJk5VssjXQAhJQMeEnL3E+R9pplVTP7gqCwOu3d0w1MOXuTo0VuzIYq3tSx
	ETrcvcFvNu3bJXQHXrwrr29RrhPxquNr95PXZUT8vvHmo7MiMbjbZo+v0tz9a5UBzpo9IRaYiwS
	9zJf8qpV8NFynhMo1IKIQX51mIWugJXRs7HWhevjxBXISJQyaiy9I0zT8kOXddwX0xQghWQ5Q/B
	e9WJNOKxYWAFeKWrtPP62Wz3Y6OySBq3Uo8eA1XBWxnjdFU323gKQFxWy0D/CIgJ7Mymv/2trEs
	JSRQKjmKdIcGMI47iV5zNwg5wTaDJzAWV1L/WnoDB6F6t8R9c4qG3eWKA2/bXyFFTD4Mili6ALG
	o+jg68hMPE5PiWkHGj5DlWadYpQfKD3byXLlDhCdcXYVA3ixUn2xERmIlbA95LxowhiR8VKnnvK
	C9iWnYZhBdxSIakP60h1mz/qt22tf0a0aMi7yUwt7mYTMxtOwNy4dJTDoXX4gf3V6VqbIbM3bND
	VjY3gg8WKNRwHzeyPFWLx+VITExN8pqsiC+CPns2UKd+wHdDZ2oIAwn8EPpbxSJyCXWzCytY7RK
	gL9pqKrAP1qiIJbk65CB+SSsddAr+9vN1JZFpvrYpbJiTJPBT2wvEMuYdjv3TBk3MxZa1CjWtW3
	wInIRFuC30f1DNi6EOV8lFk4O5AinrUAWQ7jLry8=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.98.0.rc1.299.g237ac43ce3-goog

