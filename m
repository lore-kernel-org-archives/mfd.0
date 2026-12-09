Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839632;
	b=G+niBq4Uk40f/fR9zphp8btkq4GVI9Zd4lCQwsI3g/U8hcIbJk7CphDbLK1fIiEfYN83
	 FWImKKpa+PwSwHjBiP3rlaswKw/fbCun1+A+fajLOD//yVrGGp0y4FTUZ8aPwhbmIHfn5
	 hoFAQCQA1LXb9cSry+JQT2hU5gMg2GcWu/i+y2+tNAvhLdAKqeE9WE2NuCErdvwFEH9lG
	 eIr3uG9HyI7PNPCG5cXphJENKHieOO4vj0kgqWAbO7XowCljZVMStcYd0XWrDfmOedkQ+
	 tuzjFV/8zavMG5aNu84TWChpqMJt+FWAMPITdaz4gXTlFzBY69wPTG/j4vXRMhjFDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
	b=alrV5jv1YbVpI+AsbZrAHByCkPrRjMC38AaD0xxfSm1eYCRrjWG9DzSazdTDmQE8plW3
	 wj2s73EAMmHx1AfeNS1Kfscq87xGirCCX4qyuACVOSJe8tGRetgGELtM+ZrcA4L32F6oC
	 aELnSr6IH72ALoV+R/Dwk1GNYGOilPEzg9TWKUKyYVvZ+qvsXEFMPhHGd1Xd+PeUR/gUe
	 HC8O87nqMso1QeKe7JHGanjRqOraYMxMObiYopxxkuK2endZoFbeTDoB2A5S6bLPQLkwm
	 8q5r7/9b4DD5JoUMct3CMuxZtg4xmJhkM4oB6S1gpcKQr4ciaPAelCDvu3nun8b7kXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AanxioeN;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EB8606A32E
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EB8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AanxioeN
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1657462a12.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839630; x=1797444430; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
        b=AanxioeN0ja/CuRt+P94kzTe6EVewPZWu+plcczT1SxbevPtWUBSxRl0wDP2gjuu+q
         BdsUUY2kzp7wZ89Ev1HoKwBfhPMJRNJJM21y5RcOYpxn8cdhkMuETdqNEiF37+6Lqm2n
         9EpEMmfu1q5WI4HTLO2nNHcIF4GFQUB0k3XmOHTfMcqVRo7q4vAiNGdlCw2bf1leabU/
         HIQH44i7O8Ds2tqSMG/JsbKmfN6vVNFh1LZNblfMGgxv61ZvzN6Qc2dxi17nFZdFDtVf
         wi8NGu1y1hIeWdypCAeq9smbOUxY8OH+CZOMvplh/Yk2VgAlNv0tJxHTCORwKzWJGSdu
         76nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839630; x=1797444430;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yv/7fBksZMQ7vHnQA+duBz9r4o6FtYVxS12n6izPvus=;
        b=U+Q1F42ra+yWUQectUL8hqsRsJUg2ZRDPa3UCIlt+PR7Vzv4FtRum4fcE9rZdYUget
         o+cKkpsyjypxS8K7N+YppAOdGK39maveeq6UQTUm47h2h1+EZugXJVMiUL/Y0n6GSw9z
         yNq1gIa52ffXLAZT+Ksw21HEn8WS/KG5aIncXK6nIM4XX6BjoIv8oRp0Shq01DTWLa1g
         uT2gAZNj+inBfsUv8tzV/6EK2yehLLohLWQqHfHwKFr8LOr/ZpIwUBAe0f53eSFg2pe4
         g+75IvqjvOeiry41N0lXVNmvxXFqtty1tnS6lRNTRFeasAiuzCan4iQWFPf8a+2NC4ly
         mdHA==
X-Forwarded-Encrypted: i=1; AL+hErF43XWIOjfg8YP5pN6/GCVgV8WW+TBqqHdzoeUN96w5oC1MX6XS5nLWvLOg3csQcU27Vj8=@lists.linux.dev
X-Gm-Message-State: AB4q+uG3Xg43jBGUg4PQMDDT3nFiuSfMO72Li1O7hVhN/AR1M6CnDvvU
	AnZbjbPoLP4C0a8pnAHmJ4aXuOnY9OabFN13S7BwP5DE9tCgKia0kQ34dNHPvQ==
X-Gm-Gg: AZFdTZfMzdETnHqt4xLO07DodZ0xtvKwsi02Qy0T+hRj/Ts6SXROjAcN5KdGsJzPp0Q
	DH5WaqBzxlm2Hwvh23iKv389E9Yu1IDLLyznHaOQ60q8A2mwuiJK9K0u9uJvn8jT+fCy51PJaBr
	zk8H/oGgcpXFVHvtdJ63wt6AJnui3HckVN9ituUb5q3jarN+hIb2B3dW9j2Q0TRVYxdr2Qe8rcO
	sbqp+yjsA3n1sTHrVkb87khZjrGee3pnF44vgNSQuxMTJAIVXVkRwueHTSZAYDcMwBu6zX1gBQF
	hIuukIE+MB//WokQuqm4pkEuoyAQWEbJMTbWa7DO0HVjtH7c8jhoK8KNoRdM11NUirKGJy2ZpPZ
	iOYz+dDIGlnPqMCNsTFdMhVd+JrVtk30G+2QkSVukilIISnaYO551TAuSJN6YwjWLb6bWb/d9xY
	oYxy8NXi07PVsMfSE2e3vl86+xAMeIR+fzaJmEvoneHV5An4Z4GGcGAJC7nRepW4pUUNrJjWoEc
	2524v0Or0qrd5e43QeO4/qVunnEgZ4j2wuo/X2s+jJ5OKqSrqCZxZtx0rdfsBmsmqXr3jm2zwMJ
	kcGEn57YYC/zl6YxEvrZqVMgJstke6g9m/zz/ROR4ZTSV+xtTd1AepqwhoS8V7h04afvVQU/CXI
	XLI11Z6OA/g==
X-Received: by 2002:a05:6402:280f:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6be65f94959mr2148656a12.18.1796839630287;
        Wed, 09 Dec 2026 10:07:10 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:09 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 1/6] mfd: max8907: Remove platform_data based probing
Date: Wed,  9 Dec 2026 20:06:40 +0200
Message-ID: <20261209180645.22996-2-clamor95@gmail.com>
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

There are no in-tree users of this driver, but it supports devicetree
based probing, which means external dtb files may exist that work with
this.

Remove the unused legacy code and make this a DT-only driver.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c                 | 8 +-------
 drivers/regulator/max8907-regulator.c | 8 +++-----
 include/linux/mfd/max8907.h           | 5 -----
 3 files changed, 4 insertions(+), 17 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index e781ea9b029a6..2f6e370bca7a6 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -189,13 +189,7 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 {
 	struct max8907 *max8907;
 	int ret;
-	struct max8907_platform_data *pdata = dev_get_platdata(&i2c->dev);
-	bool pm_off = false;
-
-	if (pdata)
-		pm_off = pdata->pm_off;
-	else if (i2c->dev.of_node)
-		pm_off = of_property_read_bool(i2c->dev.of_node,
+	bool pm_off = of_property_read_bool(i2c->dev.of_node,
 					"maxim,system-power-controller");
 
 	max8907 = devm_kzalloc_obj(&i2c->dev, struct max8907);
diff --git a/drivers/regulator/max8907-regulator.c b/drivers/regulator/max8907-regulator.c
index fd227fd136121..84de0c443c945 100644
--- a/drivers/regulator/max8907-regulator.c
+++ b/drivers/regulator/max8907-regulator.c
@@ -274,7 +274,6 @@ static inline struct device_node *match_of_node(int index)
 static int max8907_regulator_probe(struct platform_device *pdev)
 {
 	struct max8907 *max8907 = dev_get_drvdata(pdev->dev.parent);
-	struct max8907_platform_data *pdata = dev_get_platdata(max8907->dev);
 	int ret;
 	struct max8907_regulator *pmic;
 	unsigned int val;
@@ -312,10 +311,9 @@ static int max8907_regulator_probe(struct platform_device *pdev)
 		struct regulator_dev *rdev;
 
 		config.dev = pdev->dev.parent;
-		if (pdata)
-			idata = pdata->init_data[i];
-		else
-			idata = match_init_data(i);
+
+		idata = match_init_data(i);
+
 		config.init_data = idata;
 		config.driver_data = pmic;
 		config.regmap = max8907->regmap_gen;
diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
index 82e195fefc6d7..35b2ede54f856 100644
--- a/include/linux/mfd/max8907.h
+++ b/include/linux/mfd/max8907.h
@@ -227,11 +227,6 @@ enum {
 	MAX8907_IRQ_RTC_ALARM0,
 };
 
-struct max8907_platform_data {
-	struct regulator_init_data *init_data[MAX8907_NUM_REGULATORS];
-	bool pm_off;
-};
-
 struct regmap_irq_chips_data;
 
 struct max8907 {
-- 
2.53.0

