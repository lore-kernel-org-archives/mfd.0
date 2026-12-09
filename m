Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839637;
	b=LaALPQNbbzsih/pTXiixnojaQniltqs6DqSgVFXtrrgipswmQP8vLsPwktd+OEQmjFWk
	 x3xAQkyTuzbmYLRGJLlOjZTfKJ5oZpz5FX/Sk7SUrohAWch17GzDGWz6m3YZXKrTx2/on
	 UjncYkkB0yQShF4hTdX7QtKaAhdFZH7RgCTkH4/Vj+dNxBb/9tn+RUkFkNBQnbU05ZzPY
	 Fpb9SmP3FDnL4TfMOXUz3jnGq1I1FITMr42jdKWT9Q6PfI07GP1AyhArdK6dZ/48XusKG
	 ghWe8aP1zz9HjuR5bdiT+b2MPTkjslSHxDHdvpNI0n9i4p9I/5FN5g8HXP4KTqQ0veA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
	b=hkKJn31piT1xUCo5aqiNuLz57cFosGyUJwbE9GaRXXm1Htdz4/rEqMLt+wOkLtGfrcpg
	 c0cOJgrAcWx7Tzg7jOnkrq4XzDaywdBKPfrl99NOlBRU1LBourVGplICkqiHtq9tw5GfM
	 K1JNTVcKD99z3u8gaJsmdvH9MWjOmsmSuu/pLmpTBqEc1JLqVzX7EyNt3gssFOFvIS2pD
	 UjXfvIDM6BpBCpAnIiv2t/xAo03/BfmJb4aVpupYS+IfYZ8e06F7aM5yWRzv7B//14L5G
	 e6+QJ5vulGRKqYe9KTAoTHjixXN02D03hQ/o1Zn5NNCvPKDyiGDAdiCQs382EzouTgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOTHXYfY;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCD2606A327
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCD2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOTHXYfY
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1531175a12.2
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839635; x=1797444435; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
        b=rOTHXYfYHq8YJ2ZhOnhWvyvNVQ+DNzcGwQGVEcMitQLL9/AWE6BqyiEsZf0ZXpeRBo
         lEdkxGwvaqRjY5Ny5y1QjMskH2JxMq5owm7byMYUW5lrtLMS0q/htWVVRSkMrg+zBpaP
         nFvjUzKCN5+gb7gXjEtkJk/ZaoJ1YiAEz9zAlqpl+GgA4x0G9iMVXrCB7CGl/syOME36
         6CxOqkOF0DREEJA8dNXKKsS9+fyLHFqXSo0e9+bH/MSQ/IIUyXpTBNEBdRKOqlMO+3uf
         LDZ+IwzQD1iiA1vGjiZo0yYa+eukKH6sPzx1hz9kMaNJDTcFufh/ELTmV6AysxfsK3sd
         489A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839635; x=1797444435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2SVeiOM8mZpCwfLel8/Kx/pQMgH+KYyptDB/Bw2wymU=;
        b=tJY2JRGsCr0Omte3o2mXItYSidrvtMOYEDYGO14TlIOd9ra5acMbw2DGbIXUAKJXM8
         eOc4a5bmRzesU+BSkVJDxq2cQcIZX5U8Ypp/fE3/cnUCEUoWrIAYXqSFe1TBXwz/oWhS
         e6BqnLLAJChaQs270LUj7ISUZEgIAp63J39EFDlKmcDGOV1/n2olZNfKwcyNiVSVjjRv
         mIlcENyHW/Xz960Dif+7ExpkeXL/tt/EQ9zoIC4RTvHbZ62eS14AlAan/ZoWP+lwV1tw
         e3HA1Dm/mDdzuuB5EcjXHbBiC40NrV8hRyvNRgckoGwcgHSQgbaxQi+hs0hId4/R1ORI
         Y9iw==
X-Forwarded-Encrypted: i=1; AL+hErH2FCBvuBfQi098hJxC3dBClcoQyKCw4X2fZavgCmG12g6EypOc+MyD47UkE7bDiwAfGE8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGwrSG9FcdcykitYywXJ5lp24EnuCcVEjaY74D57z5c+UgN6BbA
	ADDgVqL9ixNw4LYh5LksZoClawHwDfTja8lXIUQzTc2GIVGefdpPr0Yb
X-Gm-Gg: AZFdTZeKWX3d/5wg3WluW6sjij7Jyho8vjifiZFqaQQ3Ab7ou7f9llQqXmnCBtY84A1
	ZgH3BaU2y4Z+meQQJXi4hEQdRHwpEoNwK/P2we3ys3k4hLVBElSRdu2R3f/X6MYjluhBr8ZgfWj
	eqyanhLj8GWuv1+apX0oup/SZ6D9uljXYGgt+3qtH4NQOJOFtbJwyZAzA0YEwyyLeNMq0J2QlGp
	pmTniiGMQKd9MZh2U78Cp+LHEiEIQZe+i8qulePDsWKmrTg5f3RZVfkYFVItAGUNMyCfr8Mawli
	VFSPXDaGwyvpydnX71XSY0dmHSI149o+vwW1L05ekEFsLHDO2ZcX5kne37hWqIJ5bpXUTs3fntD
	sXD9c/Q8r5iXXVcMnAZoAirSJnq3lQrUuHa7FT8bG8YyLUvlHIUON1Fben1xtc+LC5IQuuddxe+
	8UUqIYnOOxyCWoGHQySynIX3cV47itNIfNePp2GnuIuClysu11Yf5O7EvEc3Pv59/uqoJMwYFQg
	23pqA8xgTpwXBGYcOBTpYw9+oifOrUuptey5qIz6nwMzdyEOPwSppKRMIg+PUNEgMMffvn567AK
	URnKC8w9xh/v4ImGkQeXd0uUS4UMl0I10jV2TiB3HARQha/ui3OIc6oWuYJ2bh9N3yAAXqFyGpU
	qNHax3uoUSA==
X-Received: by 2002:a05:6402:c501:20b0:6bc:4fa6:1eec with SMTP id 4fb4d7f45d1cf-6be65f6b7d8mr1605051a12.9.1796839634802;
        Wed, 09 Dec 2026 10:07:14 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:13 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 3/6] mfd: max8907: Convert to use device managed poweroff handler
Date: Wed,  9 Dec 2026 20:06:42 +0200
Message-ID: <20261209180645.22996-4-clamor95@gmail.com>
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

Replace devm_register_sys_off_handler() function with the dedicated
devm_register_power_off_handler() helper.

There are no in-kernel users of maxim,system-power-controller property and
all new users will use generic system-power-controller so check for the
legacy property can be removed.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 81664f21ab1f5..5ba28ab2f49c9 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -190,8 +190,6 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 	struct device *dev = &i2c->dev;
 	struct max8907 *max8907;
 	int ret;
-	bool pm_off = of_property_read_bool(dev->of_node,
-					"maxim,system-power-controller");
 
 	max8907 = devm_kzalloc_obj(dev, struct max8907);
 	if (!max8907)
@@ -242,12 +240,10 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add MFD devices\n");
 
-	if (pm_off) {
-		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF,
-						    SYS_OFF_PRIO_DEFAULT,
-						    max8907_power_off, max8907);
+	if (of_device_is_system_power_controller(dev->of_node)) {
+		ret = devm_register_power_off_handler(dev, max8907_power_off, max8907);
 		if (ret)
-			return dev_err_probe(dev, ret, "failed to register sys-off handler\n");
+			return dev_err_probe(dev, ret, "failed to register power-off handler\n");
 	}
 
 	return 0;
-- 
2.53.0

