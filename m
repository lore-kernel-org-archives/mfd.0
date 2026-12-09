Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839634;
	b=PGYBq84tI5Z/s+FT0L/2q2UFgRfeVCCVR/tNQZv3PxxcIwykaoLx6aVVVXCldWjciYHH
	 5snzCFZqp22/xgze09f/yvj1DIymx0I6pXmsYqPiTnlrrdtONRrEGKPRXzTEP52p1hzXZ
	 C8L/8Gw+D1zjx7zsaHLtCtoHnFv0XJ5I6RNKX7RJ8bPGLSD6DNT0Sy3KE+J81dgmq4078
	 6Yu9MD0/16Np7BJp83boLWiXXNo7sTZzQWdXS8X9aMx5p/Ulb3Zp+G+ZilLdv29D0Ci6F
	 7GsWmNv2HSr294+J6FN/sjr9hg+saKgardhuQIUvSrkfvjgqzRL14So3V1sdSDL1I/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
	b=Fhm46qDPdjBk9SJLqiIw8LSa045vkWoimnIYWKtTIXTjxKjrnEMuGyP9ThL9Gk3gGSUa
	 aqhTCY8+aQryUICcz/0CCLYv+39csivf36ygleKDPViuMjHbyOB/jGR1YOHDr+YiYRocr
	 7OzerNpvREwxkDn/cypCK46RU5OF3yZJJjDon+OKhh2ZujbNB/WYDpVGGouwp+WVWstsA
	 Fr3NO7EczkXfTHJTJv1xuJsseCoLzFAtdQH1eGOSqrD5u9eqwlcDvrf6L+haI0KjrdVZt
	 AM6Pt2vyN0M+2yIBzNjj1T9zwZsq8OJUNYiMWI3aeQ/xdajSNWdheiGfB2XQBzfSQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FpVgIap;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F1606A327
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FpVgIap
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1440706a12.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839633; x=1797444433; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
        b=0FpVgIapCldO936r4MVAg3k1oHj6u5d+vfhp7z731Kb46pckYIrdYUIYdEGWyNbJfv
         /+usZzDcNWBRABj6Z3iaRPBSFvJj4OzHWp9y4zkeDf3E3FAXRRx8QGe/TcO6thRS5WB9
         gF4bmM/wa73WorQYmzNxklwygky7jjeiiMjKclkeTrEqF3AvN+SOJZydrMZXqYO6Lk8D
         nkgoWaAcIWHKCkVhlwOiMF7Fcfh4YVXTx/4BBSSaXXKfmQNwrEH4g8xoQz0deo+iz+rX
         2tjMc9zWQvZ127hpS43v0fd0dEeUwStv7g5B9fueJDgTB/OuVCVvNVzpw+pEiLFF4Mo7
         w6oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839633; x=1797444433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNvoK06qtflyj5e5Dwj83C/tBpbpkbYWk+oARLJkdIc=;
        b=tnsq6P1aWRDlUmjjtxypp4LV7lO/l26wuQQBIVL+sJZFDNqKgP7xIHpKZ3949Q5czr
         Hrs6+dkm9EaP9lVDnHcu0uf/mkN1YEbSmIFcQpoY/QgyBUNWyMRVZAzYlT+8zvOd6GH2
         XA9WPHfMJGuyFViYFM4PpJkgF2TfGGWwFIzDzrngzFH26ArCfgKo6kogkFjsgG/06KFF
         LF80LzPsVtIMG2L2TmykNrQgxoMOa0DDlB7IaOdLiO0HSMhCLVl9aXP+L37WPaBSVZJL
         ZQoONLUmjSbXEu3GDbVsH6LHnAYlrQHBtAR4h0qu5Q+mEVHravokPybvlGJT5YFJqb99
         YnZw==
X-Forwarded-Encrypted: i=1; AL+hErGSgUjp1LE+TyQxOnDSqKlE4x7ST2JCwGlQsu/FIQB7CdKhqVF5oJh73fjPvX8LtNeyIP4=@lists.linux.dev
X-Gm-Message-State: AB4q+uF85miP071gYp7dQuQtlZaj12ppSRS3hTm1p6htGxbd2fa0mlu4
	77yi4Z3An18aNTylXKbwZKoXg53s6v/h7swPraVr6SOalECavc2G/x3Z
X-Gm-Gg: AZFdTZck3k+6/Kjz2VgvkinOm0WVSlUAnqUCgdzERG2voBMXMmUy4WK7JJuUEpmlImW
	8c55jGvFXkv/yujlWr5YPYhY0TRtnZYP0AbhbWJQxn5wx72KGq9Z4dKspFW5cqQ5ZR10fu2qYSb
	VrEhuqXobCf1uFKCBUT4E7pYv15nlhBnBf/r6uCa5TJ/dv6YYMFDhWxlqVVYLay2zAbzzvbC9Op
	LSeJOqyhrOBX5NEllX+tllGNtg9i3Cf2I+X2eHmlh4f82t1ytQVS37q8Nyd1MGO8/o/dqmNY3In
	zRxQGmqpg6KFk8VSfwF3Y1MIPi6RtSJdfh2MSv43UC81Yhifj+7fJfllKFRsqdEkegDTfiY+Hc/
	1+GbYh+OC+PwsSXHn1ZPCAxFGHdJf5gAu3sGcW7AolfMv0ViK26Bj/mvhqxanTG3QLKPAtJHkNC
	tkkd4RjBX4hJ4MyunagZB/CtSrsbSmD4tEE+HoI7StnmI+ojK7XiVYC0K+BDfyqGWko8LiGyQ81
	qzsr73MeVBCVX+eVpNocpzEU73JS6bCGU7Lf2MDeL2j3WlUM1IPYOYXHi7ncIAkwVq5zVGzgvsZ
	M05Vt98WQG8S/j4quuXquwofWieF2cbQ3GgcHyvd2G3ux9m+Luvx3k67XUGKrWABuesQu98fDHG
	o8FeNtJgCwg==
X-Received: by 2002:a05:6402:1e88:b0:6b8:f674:e099 with SMTP id 4fb4d7f45d1cf-6be65ff7480mr2141247a12.34.1796839632573;
        Wed, 09 Dec 2026 10:07:12 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:12 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 2/6] mfd: max8907: Switch to resource-managed versions of helpers
Date: Wed,  9 Dec 2026 20:06:41 +0200
Message-ID: <20261209180645.22996-3-clamor95@gmail.com>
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

Switch to resource-managed versions of regmap_add_irq_chip() and
i2c_new_dummy_device(). This involves probe refactoring in order to
remove jumps and allows to drop the .remove callback.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c | 140 ++++++++++++++----------------------------
 1 file changed, 46 insertions(+), 94 deletions(-)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 2f6e370bca7a6..81664f21ab1f5 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -187,117 +187,70 @@ static int max8907_power_off(struct sys_off_data *data)
 
 static int max8907_i2c_probe(struct i2c_client *i2c)
 {
+	struct device *dev = &i2c->dev;
 	struct max8907 *max8907;
 	int ret;
-	bool pm_off = of_property_read_bool(i2c->dev.of_node,
+	bool pm_off = of_property_read_bool(dev->of_node,
 					"maxim,system-power-controller");
 
-	max8907 = devm_kzalloc_obj(&i2c->dev, struct max8907);
-	if (!max8907) {
-		ret = -ENOMEM;
-		goto err_alloc_drvdata;
-	}
+	max8907 = devm_kzalloc_obj(dev, struct max8907);
+	if (!max8907)
+		return -ENOMEM;
 
-	max8907->dev = &i2c->dev;
+	max8907->dev = dev;
 	max8907->i2c_gen = i2c;
 	i2c_set_clientdata(i2c, max8907);
+
 	max8907->regmap_gen = devm_regmap_init_i2c(i2c,
-						&max8907_regmap_gen_config);
-	if (IS_ERR(max8907->regmap_gen)) {
-		ret = PTR_ERR(max8907->regmap_gen);
-		dev_err(&i2c->dev, "gen regmap init failed: %d\n", ret);
-		goto err_regmap_gen;
-	}
+						   &max8907_regmap_gen_config);
+	if (IS_ERR(max8907->regmap_gen))
+		return dev_err_probe(dev, PTR_ERR(max8907->regmap_gen),
+				     "GEN regmap init failed\n");
 
-	max8907->i2c_rtc = i2c_new_dummy_device(i2c->adapter, MAX8907_RTC_I2C_ADDR);
-	if (IS_ERR(max8907->i2c_rtc)) {
-		ret = PTR_ERR(max8907->i2c_rtc);
-		goto err_dummy_rtc;
-	}
-	i2c_set_clientdata(max8907->i2c_rtc, max8907);
-	max8907->regmap_rtc = devm_regmap_init_i2c(max8907->i2c_rtc,
-						&max8907_regmap_rtc_config);
-	if (IS_ERR(max8907->regmap_rtc)) {
-		ret = PTR_ERR(max8907->regmap_rtc);
-		dev_err(&i2c->dev, "rtc regmap init failed: %d\n", ret);
-		goto err_regmap_rtc;
-	}
+	max8907->i2c_rtc = devm_i2c_new_dummy_device(dev, i2c->adapter, MAX8907_RTC_I2C_ADDR);
+	if (IS_ERR(max8907->i2c_rtc))
+		return PTR_ERR(max8907->i2c_rtc);
 
-	ret = regmap_add_irq_chip(max8907->regmap_gen, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED,
-				  -1, &max8907_chg_irq_chip,
-				  &max8907->irqc_chg);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add chg irq chip: %d\n", ret);
-		goto err_irqc_chg;
-	}
-	ret = regmap_add_irq_chip(max8907->regmap_gen, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED, -1,
-				  &max8907_on_off_irq_chip,
-				  &max8907->irqc_on_off);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add on off irq chip: %d\n", ret);
-		goto err_irqc_on_off;
-	}
-	ret = regmap_add_irq_chip(max8907->regmap_rtc, max8907->i2c_gen->irq,
-				  IRQF_ONESHOT | IRQF_SHARED, -1,
-				  &max8907_rtc_irq_chip,
-				  &max8907->irqc_rtc);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add rtc irq chip: %d\n", ret);
-		goto err_irqc_rtc;
-	}
+	i2c_set_clientdata(max8907->i2c_rtc, max8907);
 
-	ret = mfd_add_devices(max8907->dev, -1, max8907_cells,
-			      ARRAY_SIZE(max8907_cells), NULL, 0, NULL);
-	if (ret != 0) {
-		dev_err(&i2c->dev, "failed to add MFD devices %d\n", ret);
-		goto err_add_devices;
-	}
+	max8907->regmap_rtc = devm_regmap_init_i2c(max8907->i2c_rtc,
+						   &max8907_regmap_rtc_config);
+	if (IS_ERR(max8907->regmap_rtc))
+		return dev_err_probe(dev, PTR_ERR(max8907->regmap_rtc),
+				     "RTC regmap init failed\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_gen, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_chg_irq_chip,
+				       &max8907->irqc_chg);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add chg irq chip\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_gen, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_on_off_irq_chip,
+				       &max8907->irqc_on_off);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add on off irq chip\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max8907->regmap_rtc, max8907->i2c_gen->irq,
+				       IRQF_ONESHOT | IRQF_SHARED, -1, &max8907_rtc_irq_chip,
+				       &max8907->irqc_rtc);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add rtc irq chip\n");
+
+	ret = devm_mfd_add_devices(dev, -1, max8907_cells, ARRAY_SIZE(max8907_cells),
+				   NULL, 0, NULL);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add MFD devices\n");
 
 	if (pm_off) {
-		ret = devm_register_sys_off_handler(&i2c->dev,
-						    SYS_OFF_MODE_POWER_OFF,
+		ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_POWER_OFF,
 						    SYS_OFF_PRIO_DEFAULT,
 						    max8907_power_off, max8907);
-		if (ret) {
-			dev_err(&i2c->dev,
-				"failed to register sys-off handler: %d\n",
-				ret);
-			goto err_sys_off;
-		}
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to register sys-off handler\n");
 	}
 
 	return 0;
-
-err_sys_off:
-	mfd_remove_devices(max8907->dev);
-err_add_devices:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_rtc);
-err_irqc_rtc:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_on_off);
-err_irqc_on_off:
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_chg);
-err_irqc_chg:
-err_regmap_rtc:
-	i2c_unregister_device(max8907->i2c_rtc);
-err_dummy_rtc:
-err_regmap_gen:
-err_alloc_drvdata:
-	return ret;
-}
-
-static void max8907_i2c_remove(struct i2c_client *i2c)
-{
-	struct max8907 *max8907 = i2c_get_clientdata(i2c);
-
-	mfd_remove_devices(max8907->dev);
-
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_rtc);
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_on_off);
-	regmap_del_irq_chip(max8907->i2c_gen->irq, max8907->irqc_chg);
-
-	i2c_unregister_device(max8907->i2c_rtc);
 }
 
 #ifdef CONFIG_OF
@@ -320,7 +273,6 @@ static struct i2c_driver max8907_i2c_driver = {
 		.of_match_table = of_match_ptr(max8907_of_match),
 	},
 	.probe = max8907_i2c_probe,
-	.remove = max8907_i2c_remove,
 	.id_table = max8907_i2c_id,
 };
 
-- 
2.53.0

