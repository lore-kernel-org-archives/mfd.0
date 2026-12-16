Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436794;
	b=KJoEV/KD1i4bcn6hK4OQR4TIv0gzjYW9uVqIT1s23D04XmRfUKBzUVxKmeaivhfLZtuB
	 z1S4t4UH2ZLSn1tqzGIOnI76Qpad8WHD74yYymQoGI0wKdrmpC9Tm6ImC3tqmsPYUVC0y
	 E6fFbRRj7luspa2cHHpdtxfflceHNU0o/hOOKyYaVVRaiKi/HGSKGLvo5JYXOPQCr3x/U
	 GN45G+90yq3flM77/+guEyuWeQ1dT6449b+Y6r4yyGNZsXVc4n95GyHhRRgf1Q8Dc8cRO
	 6tv4XvnImYdOfcT4brcwHAW6bSI5uPveB+tRf3+0LUxZoqWLtLha3ZLGjPw3PxCsdJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
	b=VMYtoU7Gln3x3tmpYVBAn1qIMxqmTZEK6/MJkyGeIlZGoHnyJH7pqpjRWR/nKbQbwtwo
	 sEgCUzTT7iQ7dFqHkIgYW9YxhqT3/3axJWPRPMO+HOphd07hSAqi/SfxQ4uzAk8mndRTY
	 C1ZUHdZ0bjQaayPNqFmTsq9woeQLEuPeCAziPNEujYx5BHCUBIPBJT/VyQtG2Dv8VwpFs
	 rTTCJEUN8YByRY0EtJ8OeOAXh5G0EwTsPcUd369CB1KI32HAJodseZoOPBK3A+pKUaK3X
	 WO/2PIBZUo4OyGoMmNVpxs9VFfcT/AhupKMSVs9C/aThy2/Zg/6A2x/XlgwvXwJFUBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/D0Rl5n";
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008D5606A33E
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 008D5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/D0Rl5n
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39d5028deso1668369e87.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 07:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436792; x=1798041592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=J/D0Rl5nubawQYVrdn6lHT8L+6NOF/Hp1NlTYu6dwgybXl1alSMVmmPPpewvd9TV5c
         Ci57E/EEgC90D3FYPTQHo08lGbcc0kjGK63u7oVoO2HQuVPcMuS7PNKiSopZ0F1ZPAlW
         qUMcELdV04aew5yoJz2zS3+kav4hhj0DGQjvrpuLC01HaAW3Yd+7ATizO+gbEDsfGOxd
         9GQNGnRGdUPNQAx7/rrUxlC9p70u/lyUf72JjbXtheibF1GU2ZKC1SYUOGvYNsVhjt9f
         S3jBc53mGDVSmzNT4louDr2ErfEPJt4jvcWnYNmwLDeijtfzg7N6NxnrQF3ynU+BNcHD
         Q33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436792; x=1798041592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qy/UT9wWP5iwsqVWhmrxDBwuBH+65SnuA3qWtcNQOoA=;
        b=a+0CzIvXZc4mhHHZ7gdZG0fYYEiyc94bs53U9Q20Ou/Kk37lOtE9IdRpcwzBeQXZFj
         qGpiScz6e7gcruXO6Joc+sokdnNfbuHClfaUe7eIF6u6xXCpMQDovu3PZ2UcGPMA6xmS
         p0aUimMtL3NocEmEEzBrevut+XtyiLUD7mqWzB/XTXHjdWqVWH5cA52rrpmDiGgv3gZp
         WdroGuyMMeSjkJ/2j3BfonBWoMXhrNIBGGmVJDHar4y986iTRpmpUlrHEj+V5rs0R7tF
         jPlBaOGqc6e9GxYM3QBrdndXXJS8dZ9hAoz13oXq/yNxAio3ljLhloZtSJPDmqli/uHO
         aNWA==
X-Forwarded-Encrypted: i=1; AL+hErFaKK9+IYiW7KaUU3l/w7JOtP++OR1ZEZ8Ro+/4yBCjVwFJbGzQMNA9OKrph5tZHM3njG4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFWdTsnvrwwrF/XMOigUVLrtS4+T0MHkea1i9plnpKMIfezZjRh
	5efMRc6Z0K0fmVoYLYVAz4fkwbox0JRb20PdoKS54UL6TbgG8aGXq19z
X-Gm-Gg: AZFdTZc+LQvwwgPUgswLTFgr8n6N/5U9uK5iVGNdZg367N63phq2fJLXqd8rQi1xthy
	JMMHsdAKrZ6p+tFyP+0u3LA7dppjuwebegZCnklUV3Xmf+CKQ3vM0zOwf53Yw94+LTdvbWpxpE2
	660HvQm/rhupYyH8BDX/Nk6Ru+rL9P8eXaKbzxyMAxaXSVDMB1ONL6y7bKFFwMRscTYZV+LxGm3
	gMkrLjk3To97MhS654RJkXqjY+nhd79hpqbHxroVNmFfITmhPP4Kw0w+WndPnlNGkTzaSem6LUN
	HITeyvgj+uwo8BBGmzDsXskR8YcGkCT1qpyC9gUeaCeyq68QAveKqduLlZijPx0rSDDrIMy4Ee6
	MSPAeLU4mAb/uJyqFkASGXkU/sxJXAcdjt1Kakgfpv1F/1alOx+s4MdDy5gGIZ9McvHzb06VPyV
	0vsqEHzPxC13jxfSyzcR/kvQzBA3yn1hBwfID0CGB3SpC9mgKtRaflRmXyODV26d6Yo7OK6nFRy
	ACAlLpdbYJOVjj3qOlr+NgRWEznITJYRyH6E3qb4qm1AzAfz8xpoCmTeY48vljCcSY918Hws32o
	aV19UnIJtTfeszvTt0xUbTMs4nd+GkXB4dlwHY9wIERq2NXvTaOhUCfJl7Mwbl1HV5q02RV4aah
	B/zrsRyuJpbCR1a/X6vNd6C6LJgP/CTE=
X-Received: by 2002:a05:6512:10d1:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c54c02a6eemr1182206e87.30.1797436791313;
        Wed, 16 Dec 2026 07:59:51 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1289434e87.70.2026.12.16.07.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:50 -0800 (PST)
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
Subject: [PATCH v9 2/4] backlight: aat2870: Derive brightness steps from max current
Date: Wed, 16 Dec 2026 17:59:29 +0200
Message-ID: <20261216155931.420378-3-clamor95@gmail.com>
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

The AAT2870 allows only 32 steps of brightness, with this amount defined
by the maximum supported current. Remove the need for max_brightness by
calculating the allowed number of steps from the maximum current.

Reviewed-by: Daniel Thompson (RISCstar) <danielt@kernel.org>
Reviewed-by: Griffin Kroah-Hartman <griffin@kroah.com>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/video/backlight/aat2870_bl.c | 38 ++++++++++------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/drivers/video/backlight/aat2870_bl.c b/drivers/video/backlight/aat2870_bl.c
index 4fc2febd07b25..304f036414373 100644
--- a/drivers/video/backlight/aat2870_bl.c
+++ b/drivers/video/backlight/aat2870_bl.c
@@ -20,22 +20,9 @@ struct aat2870_bl_driver_data {
 	struct backlight_device *bd;
 
 	int channels;
-	int max_current;
 	int brightness; /* current brightness */
 };
 
-static inline int aat2870_brightness(struct backlight_device *bd,
-				     int brightness)
-{
-	struct aat2870_bl_driver_data *aat2870_bl = bl_get_data(bd);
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
-			     (u8)aat2870_brightness(bd, brightness));
-	if (ret < 0)
-		return ret;
+	if (brightness) {
+		ret = aat2870->write(aat2870, AAT2870_BLM, (u8)brightness - 1);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (brightness == 0) {
 		ret = aat2870_bl_disable(aat2870_bl);
@@ -128,18 +116,18 @@ static int aat2870_bl_probe(struct platform_device *pdev)
 	else
 		aat2870_bl->channels = AAT2870_BL_CH_ALL;
 
-	if (pdata->max_current > 0)
-		aat2870_bl->max_current = pdata->max_current;
-	else
-		aat2870_bl->max_current = AAT2870_CURRENT_27_9;
-
 	memset(&props, 0, sizeof(struct backlight_properties));
 
 	props.type = BACKLIGHT_RAW;
-	if (pdata->max_brightness > 0)
-		props.max_brightness = pdata->max_brightness;
+
+	/*
+	 * The maximum number of brightness steps is determined by the max current.
+	 * The aat2870_current enum maps directly to the allowed brightness steps.
+	 */
+	if (pdata->max_current > 0)
+		props.max_brightness = pdata->max_current;
 	else
-		props.max_brightness = 255;
+		props.max_brightness = AAT2870_CURRENT_27_9;
 
 	aat2870_bl->brightness = 0;
 	props.power = BACKLIGHT_POWER_ON;
-- 
2.53.0

