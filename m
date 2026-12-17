Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546856;
	b=wc+6j4pcHSQxljldQe4F9cqcISg5tNGLnS/V5tGm2Zc+bN2iSUa2/cHAseXB9RU8FkAV
	 9I9Uvgk5QktOWQxmvvTAmon05GUz95qsMv0otxbk3KeQbpliC6m50GR04kDAueTB6Nobf
	 qcbeGb9ud6Y+UiJNeI8je3peIoudvjspb5ouVNiENvdB01LWPeVUyGZhHlViYT3Y3iHpz
	 bzFma1tXi2I+WFVBTUKbNHc614geerLaKlO1koJ2sb9L1XQTNIWgsL5GMv8EweC46N3qZ
	 B1vsWesTyMsC5J2H4sht+ijSBCVyXKFbT7MRzcvHqrviC0SMX5JHW2Acux4aiJifOUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
	b=wUW5IPywfngb3cGWya8oaB+ZgJSksHfOv7aOdd9whpkzeO6TXwyagpvwQ4NAVHG5qgQW
	 Im4giLoGpD0Jix/nWYjiesBVaT0xXVOKqaqZI2iszVvomICbG9+7QOXCqZBqBoteJio7e
	 pNMmXfin9YbuJPd0L86RhoxVIqOhKe7bC7P56unRU9wEFA/xG7g7K0tb9ejnLeSOb06kX
	 8iPVQgnA23KKFonxlmLftZZbsa1DowEa9mMy3hbyzlQHSSAafoCoNBJIcFezSXf60+loi
	 9zuXc7y5y6j1cjREXYXsIdFSGw4Ag3FzPWcFe51K5koPFAStPvsFhWeqvT5ax4unlAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="JIDIlR/E";
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F62860A2620
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F62860A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JIDIlR/E
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c567956a12fso237887066b.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=JIDIlR/EkkOfqJFgfHd5l3GDTA8NyE1orLfNJlfPtnNoExSKXI9ukNyRA0pAIvZ1j1
         VGjB+CsRcH1w9HF9a8PtkNHHdLwC8mfyncNPmIyNtJ4VlzKYayl0wm14W6n6RMRQ+1hO
         2o+g+t2UOVR25WpTLxY1d3jReJjTuXlMkfNT9/8yNyybzNpEiS2sqNMLRGdea2GWr0nW
         /6yR3ind5Z4loED+Dld1KPodqj/39YEcF5MrAGJe4mTaPOgdT4pyuk8LCRN+esrM9xRP
         lX3U+ndCzOASjaKvBHuRr/OHsTVULt5vepPurT4WZ0eTm0SIX/h/oYUR0bTgfFwTLDTk
         iEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=ZRj7HAA9V1B/Lqb+QOuBNI6GF5MHrekkZJkDgYl/EqRL7CQ8obmyEzxaLH/N3SWcSV
         H82pe2YeW8d5POKjJzZOwDQqLDvxSccalZuUMCqutXoWnii2u6WbW4WSxWka9Jy0zpsF
         wnwRH08eHE1aHwtAKFDpXSQ2IqPUGKow8x/g2ACOGJ3gGsgu2dL/cLOb70jYA8c35b0y
         p16YsuPCWEVoOrmPGOlRaq8UlmzZWP32jGSJ5sheV2Gjv6wW0G/RFYrop+39j8bBh8If
         v6Blj1QKjlMhT0GGYDHuznKCwpz1gZe3RmztEtWlGQu2AkeyO7NOl4TQ3IO3UFsC3N1+
         /eBQ==
X-Forwarded-Encrypted: i=1; AL+hErFQ5O86TJPPvLjWz0RN+Q5s1UHqG/NS0q1RuJ//MDluiAUkMFYWcBm/OXoeudVTvINJgDk=@lists.linux.dev
X-Gm-Message-State: AB4q+uF9ekRmyWl8AKbEgimWRdIw7W0xg/bDlmzxqFT1Odkb8PqylO46
	uUBU7+Xw8uHe6I2d/umS1PodZ+fYWe4EeYq4ETSwLCMoSY7LCP/lo8i45YJfol6xhMo=
X-Gm-Gg: AZFdTZfeKErvpXpcQHtXg42dkfVM/JyIhgA4Q1k5S7hVI0lsKEsPIc/y9b2hHqDS8C3
	WY6AZNv5eqZi5BKaw3G5xQIUJGTmXO7vTnn0rWbHCFQ2I2ch4/GBlXV+MQ1wqrwuUShYjudqWtj
	EWI+hVGp2f+rax8UWhH9DVj1pxuTSmZ5hHZRdWOiMjco0uQGI5gJD4qho+WVCJmzCJoznGsmrTX
	GCspFio+lcqmZrxXyccAdP4U7uZFTc7X/eA8cSMALVTZTsAib+If5EK/m3XhJLHcCxp/Z0mHFSS
	nD1vnVYgd/BpjArPOLmsM+GYlJkbHP/CKSCbQf358PCl1AuvmGIHxo8iHEdkzs7HWCkn0SpFzCj
	4yfimIn+BYa9w+lB60OYkP4grut2txwKLtS2YhGzBPIHnutXuEhTcLgxEXFfkuHnryoy2K/OlW2
	95liYVoW0rHCkUH6zEvdJaUE0RS+AF/CVhvH7hQGk6pIhQ3H5ast6DhjsPwBimRCpBtK/F8xXl0
	dYbLqXWrmXBaDe4pmC2PUmAZbbrg8k9vH4Y1PtH2tKq2FY9xGOZ2ysyCrmpaYuv7qDEKNZ6EDxt
	FwAOUCjbx1J5rFzcnZlUU70cMpbuijbmcgVngstIUewMiCdU4uuuw9qzP5wmsRI0yhmaThKxNac
	cRkCSYMXcKz5i7g7I+Kg4131atHi2QqyXDajKHCw=
X-Received: by 2002:a17:907:3f04:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c56a36fbaddmr236906766b.31.1797546853946;
        Thu, 17 Dec 2026 14:34:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:09 +0000
Subject: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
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
Message-Id: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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

On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
undocumented 8-bit signed delta-sigma modulator (DSM) offset trim split
across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
S2MPG10_METER_BUCK_METER_TRIM3[7:6]. On oriole and raven, the boot
values read -26 and -23 respectively (with idle modem and RFFE shunt
readings clipped to zero), and each trim step shifts non-zero S2MPG10
external shunt current by about 1 LSB while leaving voltages and
internal rails unchanged.

Apply the same +28 offset on probe and restore the original value on
unbind and shutdown so rebinding or kexec does not apply the shift
twice.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 79 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 3bdb4bc1ee60..2929c02472f3 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/math64.h>
@@ -105,6 +106,18 @@
  */
 #define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
 
+/*
+ * S2MPG10 DSM offset trim: an 8-bit signed value split across
+ * S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and S2MPG10_METER_BUCK_METER_TRIM3[7:6].
+ * The downstream driver adds 28 (saturated at 127) as an S2MPG10 power-meter
+ * offset workaround; on oriole and raven each step shifts non-zero S2MPG10
+ * external shunt current by about 1 LSB without affecting voltages or internal
+ * rails.
+ */
+#define S2MPG10_METER_DSM_TRIM_LOW		GENMASK(5, 0)
+#define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
+#define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -139,9 +152,11 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and @shutdown */
+	/* Protects hardware register sequences and state below */
 	struct mutex lock;
 	bool shutdown;
+	bool dsm_trim_applied;
+	u8 dsm_trim_orig;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
+{
+	unsigned int lo, hi;
+	u8 orig, adjusted;
+	s8 trim;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
+	if (ret)
+		return ret;
+
+	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
+	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
+	trim = orig;
+	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, orig);
+		return ret;
+	}
+
+	st->dsm_trim_orig = orig;
+	st->dsm_trim_applied = true;
+	return 0;
+}
+
+static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+{
+	lockdep_assert_held(&st->lock);
+
+	if (!st->dsm_trim_applied)
+		return;
+
+	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
+	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
+	st->dsm_trim_applied = false;
+}
+
 static void s2mpg10_meter_stop_action(void *data)
 {
 	struct s2mpg10_meter *st = data;
@@ -340,6 +409,7 @@ static void s2mpg10_meter_stop_action(void *data)
 	guard(mutex)(&st->lock);
 
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
@@ -360,7 +430,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 		return ret;
 
 	/* Accumulate power on all slots */
-	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	if (ret)
+		return ret;
+
+	return s2mpg10_meter_dsm_trim_init(st);
 }
 
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
@@ -731,6 +805,7 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 
 	st->shutdown = true;
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog

