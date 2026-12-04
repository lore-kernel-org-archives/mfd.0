Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364392;
	b=OATVmsrXkMMIfPECPvmMrZ+6CCPSNpY4ZL6S4Tve4coMZYJEsWY4GwpAABpbnL2jlbhP
	 d0/aqKbjUwS4FW1govcpIoTfJ4l2Y6X1RS8ursftJS6NEA1Lpot8yVwM+Ne1rYK94rtOe
	 uuEsVTcfBrdBNc0MJkM2cKNAy8IuMTXh39WWBrT5PMtE89STeLvUpDv0AKJqdUnrYyEiP
	 avtnBiiOCobbtrxsEP2cW2ewNvwQ/IB4bRVxI5HXbyJ83W6g1RlcldIxP0+2G+tZOUpaM
	 IDCzL/i2sEJR/ooS/9EQr7N3ldsi2+JQNEcLBgWq94INqNEaTU1J5VU3KTVhNa4r/qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
	b=BlWiBU1DOjqiE8A3gWXJ9V6mN490fb5Smk0grQqQTQDV6y0bNZHn7iI5RZAbwYVVcyQf
	 lbWebNq8zYt8LN5uqR4S3gOaBN71GD5a6RM1ZgDT6nlHy+UZ7ctcv8Wt8A6Qu4i1RnrQ2
	 2BExrXTr/KM4YPyHSXMX63IWPXxyM1VrJmUJFsZBXY/pYZL+xxmSbe8FEFHG/wqEwMFek
	 5RHB/6JSrkyCypd7bAzR3gU4/h+vy8LkchizrSHXYGfoH22MWyTCI+NxmBpv6gy40KcJP
	 4EUyvdVLZo+r9pxLFkvdiIribpvhdJwjdprPQUB9+Y2XCcVnnO1wiqLsglRSWCeu7Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EO7sejIi;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F91606A330
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 06:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8F91606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EO7sejIi
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c1b8120565so347698e87.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 22:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364390; x=1796969190; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=EO7sejIiRaeGw5wg56NuM2GnIEsaAo+03OO2y1PUftlINgPMptQeKGzzj7LoN0fZfl
         lMGfn80FNHUjrZllRBVViNCTmE0k5IQ62PwlrCjS61bFZpMqOSuz8u9Bb5c0nwn9t5LO
         G690VHbqjIJ+14RgZD1XFBhqPUC7j1nuxKTmz1uAuy9MIZqaXDx3aVtCpuCi7TlIzKgD
         NvAiTPMwthxw01OryXE+FWOBsgv29hi0ZwFfxObqU7BVVPjxByXefsYWXCllaEznZ5Wk
         CVtzAM/AYq+bz91XS+BHLMpYUpY3otR4sU7wPjDLSmfQjXpXhOiGyfyqjsQzlfsf03SQ
         4eXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364390; x=1796969190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lX4a0Ka8ixKkPEy+ySSNBY0xRQ2Dwb5GC2sClh81gUM=;
        b=r5cAFgANknW6aQFJOelpSeme4i/0lW8+4FyBkkarEqsNH4nzJlqk0pdHRe5Vr40z9v
         Fkwe+zRIhOvW/lu547/o0i6vpVLt4OwAW/xRiDRdKU+sbmTcDnRPNEsqGMmCpM7zWFBn
         w7rGSxI/7RKOi5LjIXWxHIkwRCcYEUjgfE2emC5Rpz//XiZ6efnrQxVm0GhIzsuFIb40
         G9ALaLbQVcQJmdn6bH0VIhZwAaqxv4exeawU0yBSi4j9oTyyYNplIb0622uUtskkcLfR
         tT1S+5LyHjA48Y+OCsFDHXtzO0c6WuSJCWQi4aWDs3cDu8FoLNNr9tMJDYQja7DShog+
         hruQ==
X-Forwarded-Encrypted: i=1; AL+hErE5tDLkw84TEIm+/TmdjaHI4CKaDEinPo3rMiYX2MxE+HGN8sBhdQ61m6d/qC60MGS+qdU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+t0eStTnpe6wZ9nWD4o+6BVLmG4UPinm/rhFLBalqQVjS2oXdE
	vf+syCkwmMWUj+BoX9Op/0IzyL+Rr79NjK6xNBTrbfIG5319k36XbIbk
X-Gm-Gg: AZFdTZcHQODe93FR7rpmxa2B9yHKAkRKhyiulIoj4WT1ccvCEZPdhLT62y/75x3A4Q8
	wj3jqrioO1jQO/E6pQqdjoFfQ+P0eWkF4FB96+0+K2c3yqwu9iextYQ+kVayzrBHAm31Vq47sjD
	jLbfZtmvvwBgJfhgWM7mayGiWNZlAl4/NxJtQLqfk+50iIN7YoHfl0ETkCiQ+HWpDgPOw+HyYsp
	xi/NCOVO1qEj0ixjM9mNreJkYtYe3GbjbILCfY14pcWP+cd5H97NJWMRogkm8ycZ/GMd6/wLr02
	fhyll06WbFA4Av0YvmgFoHZPhgox94HJBsmtk5laXtNMzyTbMjPtpZb5NLQ7m/xAm7MrR3iqDnO
	DSVLlJbK4WYDvyQAEHEJ5wWsX0qPhzkfGKIRWTgCbJa/PZldAhFznT99cjrwxtiSl1ppSBSKbWA
	IsRHglmJ1hEbqhtnpusRS9Ka2u3boIAHLYo2Dpz6XRInmwduIouo0GPoxe1J6gO4sCjGvM64b9E
	b/hinn0UtwxkkqJ5q7LRWwewll4kqxH8iPjeJbc22xVw8Drx1SuuRgx4JUWSYFLnA0sxWW87MpM
	TxoKCOse0F59tXRYlhUTq4H6M7ESeA3JAY7M7IYaIkrx3/qXeA0Lfs1Ga1c9PcnETaGA+dSoTSL
	Xgv5sETr5Fg==
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id 2adb3069b0e04-5c3861f4118mr167260e87.51.1796364390158;
        Thu, 03 Dec 2026 22:06:30 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa35a4sm340857e87.69.2026.12.03.22.06.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:06:28 -0800 (PST)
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
Subject: [PATCH v8 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Fri,  4 Dec 2026 08:06:03 +0200
Message-ID: <20261204060605.20688-3-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 35 +++++++++-------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 5af36d3784f11..ea955b55bca18 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct aat2870_bl_driver_data *aat2870_bl,
-				     int brightness)
-{
-	struct backlight_device *bd = aat2870_bl->bd;
-	int val;
-
-	val = brightness * (aat2870_bl->max_current - 1);
-	val /= bd->props.max_brightness;
-
-	return val;
-}
-
 static inline int aat2870_bl_enable(struct aat2870_bl_driver_data *aat2870_bl)
 {
 	struct aat2870_data *aat2870
@@ -69,10 +56,11 @@ static int aat2870_bl_update_status(struct backlight_device *bd)
 	dev_dbg(&bd->dev, "brightness=%d, power=%d, state=%d\n",
 		 bd->props.brightness, bd->props.power, bd->props.state);
 
-	ret = aat2870->write(aat2870, AAT2870_BLM,
-			     (u8)aat2870_brightness(aat2870_bl, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -143,15 +131,14 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
 	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
-	if (pdata->max_brightness > 0)
-		bd->props.max_brightness = pdata->max_brightness;
+		bd->props.max_brightness = pdata->max_current;
 	else
-		bd->props.max_brightness = 255;
+		bd->props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	bd->props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

