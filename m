Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796369887;
	b=QGxmQc5esnq0qQ3DxHXVXaBD3C3PNs7kVSijj8lMgJ/CRyKVv85zOYvEedg3AI+ZR7yO
	 /NbxSsrpAjfohrRgQFTUirs7aRIwPetIBKGukNTSdylkwYV7f/BT4t7qh0RoN3u/7cD/E
	 V8hpFQToqMHkVH5l3XWzjt4AtiNpNH0TaHcVh66nZStM8ebnQ5/tZL2yxyt8L9Aq8+N0w
	 miqze584CCuNFNnYonvEiXC80DbJyhYWTldp+XXKH0Rho+1D0QWvIm5qkQkJAtQ1UuGwQ
	 PpJCgEdYDUbOXKJLSWhwAVrTWzJpHAg3m1BF57bQqUS15L7+/vGdh+026RkZt/0LqCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796369887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bkh/Omx+HWDDJi5KY7pJxbEQH0pumD26t2Jt5ZLoD7Y=;
	b=tuEbXAWhJELwrRfvxpjM9/IW9JiAvmbDUKqBotzQPMD0GgAU79ZJ5lE07FeLHPRMblrc
	 CYOZulBexYXwfiGBQcRxYj5ErK1lgt+qoeJ0hfP12auTL1d2/Al+lxM3lltnq2gT1aKlP
	 DnPE8pw9ACJOo7Jr8xqhEeixb95v5Sr+K76YX1787JPjHlSEpF9+U8wujAGG1npPvdm/9
	 eBuBYqj05hH0aXpgvwLbifwpf56gjf97qMwgeKpXC5zMcAp6B3tWLkWAJMnSozUKJ5gO+
	 ss2e25SrEJljgkHhkzGu9S9KaqqQofaMuLxp4yQ5rcOxR0gKvjjrgQ2jz6ogyQOHd2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mab48I9m;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2EE606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 07:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mab48I9m
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso508826f8f.3
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 23:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796369885; x=1796974685; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bkh/Omx+HWDDJi5KY7pJxbEQH0pumD26t2Jt5ZLoD7Y=;
        b=mab48I9md3bJSpJhXQMh8pPDVypUMiH28whWSa+nVTimP4mSVW445IKAW50F394zJ3
         0jicVs9AmOgTbc4OnJZ7U98B/h3x9LHvUdM3on58ZxnGlyljQtkFwNKDjdZ1z50+e0XL
         J+94EZqIEEOGNa1t9m/w1G4xg/ZTFV32sxvwAZN9FKxRA5ssbzMPfkPr0iZG8M1c6Ato
         3bI6MbY+ugzzClt+dOZ0BS2dORk5SnUYUth5P5s1iY/CVsAR0QQOaw8heFi085K5sycq
         afKwP+mBknGs+tM11++JNBsG2DUyHLaHnQDWUZy0WKNOOazDA6d2Z2Qxg4XlX3CxFiYs
         ZJUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796369885; x=1796974685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkh/Omx+HWDDJi5KY7pJxbEQH0pumD26t2Jt5ZLoD7Y=;
        b=n7CJEzt66Ax5NzvN7Lfg12Tz2j8ggHAykjeC7uOqFq2nLgujrkUC5WoOsLyj7FxDpT
         yyWWjpKBghzfefNJIgizlCoowxyK/nap+mfZ8DtaZplT7o2F21VnKo3w0/XHeTTUcJxL
         Yqwq+z8rmLO601Air/khUGeIL+2dP4LIW0HQUh+CabuVgjBeDxg75qRE9l5JgiMvw7Wx
         H0650G8KXrc9s36pGepyqIE+Sww1Bd4KxQet+OnYXRUngJ68TVVaR7uz8FhRpWMR8Ibm
         6EpngcX9HjfMGxIjOSzktitsF1Ubya5u8QESek4zKTz2OSEM32un/yDsopVjhY8X3GDY
         8zUA==
X-Gm-Message-State: APuU4Z8lV7ENzznTeJXSvwxH/Opw1RX/s4uUXOI30HI6W48z869KpIaZ
	o5bOM1t6HpSDGpvfVZSSBmAPIXMwewNOj7T0NETP2YOgMH1ltqHAPKihsDEfOz7X5F0=
X-Gm-Gg: AZFdTZf8iY9ndP400di1DuX5iX+BLuzwDZJpkU6W2Imh/xXEszyrJPKidQ/zupOzkO2
	a9mqHHFofpSxJKUfFnfv5Ppq3br1aROMZR1ifLRucbreoyngu6Iz85R0qOR2QtSR9GYavJ2PFIn
	PacdDNrU0lYRO+tTlgfO+GUbPmGWvODEGOhJWjqf62tm6EEbj1rUwB+cPDCtS9/4Z1yfPyw577+
	YGTGGTIJGqNB40k+ca0O87mJkwzqLS6azTLcQiJYyfEE0vTbCrKamkazN1LbpKUxvVJeVFjfI/j
	IDityV9NZLevhwIB/qS37jIZnrCfJgHmQQv5dlpWTrUCi9prG4ADdHX+zoYkvZf4OTERJmMhAVr
	0XqsQ2K7StRDDSleWadKzMdWnJIQK3aIRgPo2UXU+LXTrfsQL4X/00wtuzHdxKVA6axxayDcfbu
	OfyuqbP0S7N9Y36ShGO2MsMtyLgdtPz782MKE7PtyBc3ndivuNBNI7qZDaxJhIf7ugF5HjiqWOq
	h20H5Z+7DoT5lfKuN1/W/UoJ6aiOnm+yth9xRRm5WDXdZLVF8rzkm/r4rHCkvWE1bqewREwJ3QA
	c4QT/AaoR4sIhFFB77uhKyYF4S9kk+kRDG8RyLCbQrfhbnC+uAH4JyCOJ1Wj9pX3brrPHRrDY98
	aPgYmA6jp+l0=
X-Received: by 2002:a05:6000:1866:b0:4a7:c7bb:5291 with SMTP id ffacd0b85a97d-4d1e89e5bc9mr1974849f8f.19.1796369885405;
        Thu, 03 Dec 2026 23:38:05 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm3986669f8f.22.2026.12.03.23.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:38:05 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: mfd@lists.linux.dev,
	lee@kernel.org,
	sboyd@kernel.org,
	tony.xie@rock-chips.com
Cc: Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v2] mfd: rk8xx-core: Don't stop RTC during RK809/RK817 probe
Date: Fri,  4 Dec 2026 11:07:56 +0330
Message-Id: <20261204073756.13896-1-arash.golgol@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RK809 and RK817 have an internal RTC that is managed by the
rtc-rk808 driver. During probe, rk8xx-core stops the RTC by setting
RTC_STOP in RK817_RTC_CTRL_REG (via rk817_pre_init_reg), and
rtc-rk808 later starts it again in its own probe function.

This unnecessary stop/start cycle causes the RTC to lose time
between the two probe functions. The duration depends on when
rtc-rk808 is probed. When both drivers are built-in, the interval
is short (about 20 ms in my test). However, when rtc-rk808 is
built as a module, the RTC remains stopped until the module is
loaded, resulting in a loss of about 1.9 seconds per boot on an
ASUS Tinker Edge R.

There is no need for rk8xx-core to stop the RTC, as its operation
is managed by the rtc-rk808 driver. Remove the RTC_STOP entry
from rk817_pre_init_reg.

Tested on ASUS Tinker Edge R (RK3399Pro), which uses an RK809 PMIC.

Fixes: 586c1b4125b3 ("mfd: rk808: Add RK817 and RK809 support")
Signed-off-by: Arash Golgol <arash.golgol@gmail.com>
---
 drivers/mfd/rk8xx-core.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mfd/rk8xx-core.c b/drivers/mfd/rk8xx-core.c
index 21182df45d1b..d4dd36b71057 100644
--- a/drivers/mfd/rk8xx-core.c
+++ b/drivers/mfd/rk8xx-core.c
@@ -203,7 +203,6 @@ static const struct rk808_reg_data rk816_pre_init_reg[] = {
 };
 
 static const struct rk808_reg_data rk817_pre_init_reg[] = {
-	{RK817_RTC_CTRL_REG, RTC_STOP, RTC_STOP},
 	/* Codec specific registers */
 	{ RK817_CODEC_DTOP_VUCTL, MASK_ALL, 0x03 },
 	{ RK817_CODEC_DTOP_VUCTIME, MASK_ALL, 0x00 },
-- 
2.34.1

