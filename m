Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839646;
	b=JgDLlRkYUHpGKBYGHG2Yfxd1+nH7d+wee/LcnO/SwSGmnQladS8KC1QFQ8qYCIrGYcmh
	 ghYZBkQK5TlbvjYufP3dtDTicM7efTE78fo4T62Es3lQznuvbJsabdZQxM02wx2c4sfeU
	 XkLLwDWRYWofCS2HNRGNF6K3yDqN3qVbs4mE862TdrEl2TtJOsVv9UsawAk7tKIiopiSa
	 oiKvDwN5zd0eQH5k5ksaE6LiwM+KKoIzfafHS4T9Cw6i1rLfVX0hkfmQRqpVMq1h+IL/5
	 uUIsKVGn9uB02SnHjGT48OP3qnJ0bYpDsbtDVDtgfUGROial7Q+//mSLku6sfywC0AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
	b=Ob5POP9HlppU+ndIk2shUrgThUa3aYFw7vsvW8K+upiKagxZTmMUSYxyMCBxZXok08dQ
	 FPm2bYF6KmWFUgbiPpuIHmXs6w7Iky8E0ZUbp/bZn0Gn3dc3Xg2uG9AFoXmqTvG5BlN7o
	 eqqG3zICXgBcpGOjQCqHHXWidgV/SwbjbQFsKLvU0dJrMdkOvplHatXR/dpNR/5v8Z11O
	 yIRN81ppXQC3BNWb03LbjqLyViNl6xyE0nR9HW23xYuyWL4VRiDYm9m5mt82SwNj27iq4
	 bnUELrkWScwTUz8FSxUISnRU5xgYB54F45scDook3+FNbRv05h8dv37APc6GMFt4ixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndsgkhKg;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD42606A330
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD42606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ndsgkhKg
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso1306300a12.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839644; x=1797444444; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
        b=ndsgkhKgECQANlk+mAYPC9l1fd2zl8kgkvKCKHofHXziHkwj+Wn7qF1vOB8s6LI8pO
         YhCKMzuEZL0pwCUtY4EAnjZkexIxwthCJNem1WjpQTOhSn5r703jSZMMhyizhOaRQRD6
         JAtci0FCed5PGy4GnkoTIGBZ9caiUFeYa3STWGKrjOvholDUUxFkB2BYg9vSX8D9+5Kv
         AXoMYlwdQK0bzeWyjPU26Ie8jqprT3VbOgHSupw4O2fHa7wVcq8aquE0SpCVMKwm3G8Z
         6ynsJ2htHdBkSFxFO5IUCUYzcqW2+K5lPw9zmpwGOXonpvfM3EsTHu8s30vSe31/8l8F
         DsJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839644; x=1797444444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hEWue2H9an5GAxZ0Vt4yFf6Gfx81Du7iQ5IBvCvK9UA=;
        b=U8GzK2QOiLfzFckanRHMU0EAejYARnY1hq/MpfbPzpUJ5H5jalOHm87nTwpaVgyTKk
         Ye/Nr/Jp64/L/51AnEN6uOWTm1JPDn+p6Tlrqfp1Nbp2hWwaHUOjI31I2Cju8Kq/PSZ0
         cMWb1YOIBghDr5tfb0TkAehD9WsN+Ez/+ucdADsbYKR4gvXgtvLkBM9d9umi7i6TGa7O
         cr0VqzNMZHAuODbEnNJ+XOHSMulhroZEFe5DjEBlxGBmtISKT/1uVLZiVqmnzdbDArwl
         9XlhCs9gZ3lbHSaVowQkDYfFbhVn4EiRdkEKYNuNiFATekgP/DYkfC7yUGeiLeyRM9s1
         dOLg==
X-Forwarded-Encrypted: i=1; AL+hErFKJidFgj7JDm4uPUyPLkmHaNuaHKlR6mpVRao7ab/e4v/5Hd46KgWAQVmQA5yVMimq8CE=@lists.linux.dev
X-Gm-Message-State: AB4q+uGLlPevFCH8vTN7uLzLozvnrGTAFrOvE9oBpWmkOGeQxQ0Kf7Zu
	O74YpVQJaQLeS0M51BUhNMGBFFxawj3/IRk3fG/mq0fSWgEyaDhgqeat
X-Gm-Gg: AZFdTZeUHUO7W59Cs0oVcBDQdRN0e/Bx4gDEExCNCxxnnYAybqQCMQ/otj/uJ8qTiIA
	F9MWNoX6GqjyL9K087hIG92E+hvvFSaqVP6lusoO5ver3AWX3DkRS7mEg+v8AgKxQlOGcUGbNKC
	OOV3eWtb1lnC/EV/LhscT1SECxY8YBBVXA+pYcTLoCFZQ8RYt20lu7PG7OZznHHN8TFaxDvoYSJ
	DzidZk+m6b/L6ZbEQXXXyzuWI0XQZ7hKmqDZ7VFmAN/6/hzrR1zWiPbhP/I3iE1Dsu/xlLlrfOt
	qL2qViGo0R6oFzMxHfNcBjEoqPdhpsyONI1O/k4fZ+/YLpMDK+ebpwhzJyfv7htHsNVwrFc0iHW
	wssvGNxn9IEo8lRy2N2S7Nmjs4K+IoosmtEghbq1jGZsvarmpArtS78mRomATdTEGVPt4ws0TCL
	rbShkYVivz5ayo1HItAV42JT9xkacG14tCGiH0d4DG+7ISfHTtg+1lOmS1Eyj3RIC77G/OjGnd8
	OLOxDwVJWyDC6kZWXwnHmAW2I4ihVNzrnzB8p6U/3MkxGeddTB0jd3Hf+WRS+F+28Y0HPrt6v8o
	1Gv0+o5U1wJlpHfYzVjD9xXm/aw7LSvCXcSnmmsougzTWEZhvmw10PUEp2o8BLf++sSoklKGGpW
	IUORnzwontQ==
X-Received: by 2002:a05:6402:2807:b0:6bc:6dae:9b6d with SMTP id 4fb4d7f45d1cf-6be65fd41a5mr1754723a12.30.1796839643925;
        Wed, 09 Dec 2026 10:07:23 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 6/6] mfd: max8907: Add ADC cell
Date: Wed,  9 Dec 2026 20:06:45 +0200
Message-ID: <20261209180645.22996-7-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

Add the ADC cell name to the list of MAX8907 cells.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 5ad59fe705200..0995bba334871 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -20,6 +20,7 @@
 #include <linux/slab.h>
 
 static const struct mfd_cell max8907_cells[] = {
+	{ .name = "max8907-adc", },
 	{ .name = "max8907-leds", },
 	{ .name = "max8907-regulator", },
 	{ .name = "max8907-rtc", },
-- 
2.53.0

