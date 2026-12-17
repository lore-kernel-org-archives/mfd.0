Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511239;
	b=VObXbskT8yh9HlTif7HDjFSLi5o1XPTt9sayC578lIaTh0oNk94Hg6Ue8Jv8sKIZINso
	 3T1QPyTKc2TuF95HC9E61ERj6+YPUvy0sYjXjo1Z7vkLaEYf7iUlnRezuvEBBqwSVWRPl
	 fUI6UwqopLfjxwGzN4Y9azq3IZZhIBIDexfRa1XhbFswoqDMQ5abtRDbsQNBqSfoBwx6i
	 G20AZsGSTaL7Hy7na6RLwWBxqAwIsLcKD4sKoxR5UQHJmYlYNOXVX1M2OejVtW6moA3cX
	 ecUTFrkdesRKL24+Uu1sYeTbrUd6yqRMrxweZNQDj7Vpm24AEmSN3UNjpoAA9I+olmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
	b=MRvm8JWGYtTHApdJUF9CCiEymQrwaSIYiyyPsWyrgnMGkwPVWD/3rz72mcEtzyTHR9DK
	 oQyam+AUrjmoc3E6NiLNEAOVtGiIrvP7btP4awlu3mL5atnwCehgNAchnccMAQZyyVP5M
	 mnVAeNckyJajeqh42W6vmBFkC+HdackaLlBYXE7F6Br1LJOgXzjrX2PyQz3ptltbMadt+
	 CSYbT6aFVu+SoyYxmIsawhwI6Nw+oV8+gTbi+sdKZ8JJTDyTDiKuMywW4iLFGsy5tuonD
	 ABvQJe+r4788t2KFUzT7OD5SRS3c1JDSn7idNlXW8Uw+//Sx8vf2TIJcMxO2zZa4phA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0yABR4f;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B598606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 12:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B598606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E0yABR4f
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so1816265eec.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:40:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511238; x=1798116038; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
        b=E0yABR4fEdFtvrC8OsSCtBeMAdvb3Dc4MbO1lB/eial5ggtyd3FdtoPXu8xKgXoawQ
         YWaaQmfeGD9Ge/zrwjic7Yk310iE0rS+g9yaGshAg38Ag2mCv8Tyclg1FZ8up3NEAH5L
         QIeUrOa0f5AtmUhiVXV1Yk2LMsb9OEH58Tbhjd+9Y8+XuGJTC+S8ASQ+UsePi4W06vbc
         uiOHZujEXm0Dt/GfX8tR1SnnK7ytDekG67BGJha5LphrI34LTN+DKT180HHCkz3JxJTW
         +hf/ITKJyvkhCvAKOl9FO7NCP/haLXSpROR+Rsxw1jo0QWJXqa6j5WyKhboKtj2YypVI
         8Kvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511238; x=1798116038;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JdMObsouVXjjwIFEdZYmeC3ihArPpRiRhi4pQq+Cj1E=;
        b=XZuiYz6b4dlwWn07Avp06WzpdC5LwU/fKgx0eqzF6wsfMmww01KSpISmOKqTDYTFfp
         P3jnuP6Zu11K98WYLhKSQITISmyfP5DBlxzPMu2PI8n2lg5m/2f+0NiUwNhD2oelvwuF
         wYL2mXMC6w+TzyyzE/1jISelXXSgc1iE3NMM8eMce67dSxhC1tfJ/9PgifUiHeAik4OL
         0XpUW9GZ23mBGgPju/kuKtMRaAMn6N46ALD80g3A03OG8e29UTA3y8zXfN+NSKPxWRNZ
         kanrhmtgC13onBWVASMSPkjLvw06AjC5FRCjsw/xsJHEmUgT7339vj9jF/4FUoeCsH4k
         leTg==
X-Forwarded-Encrypted: i=1; AL+hErGuPWGS1fWRcPh0jzNYZN6LFMtTmGUracc8fVxfiUAPJcZTyOYbc0o6UhkEyqur/7eW288=@lists.linux.dev
X-Gm-Message-State: AB4q+uGWIAlvl04ggNNW/mESfWPB9/5VKBZ0xf9LYcyDHu4XFFEoEi9k
	VGC6z7+72jaLQCNHCFVrDEmKKc4f+e6tpVXyiOTEiU8+25iE25NBIoW3
X-Gm-Gg: AZFdTZdwwGTtNAWrflaRUtDIQZPfVkM+XLycFZOR/wj8ReISMoMdSvFnJ+RwW8verkD
	uU95WHfSUox3ggGlM5sf+MlFlOqhgYbtW9kStU0GsooHH66y+XH1FLoIJ60j1xhcxb9VDDh354w
	HvKWxAnihRG/XaWZBt9FmDo9/ig2V33fMzgSW2TDkeMK0NiWM2XfEMleTrP5/Rj8EBWzFu8fgIr
	Sjl5JeOBwdiB/l9AqTgicjJ9sHUXbo3d4xmSfB7jWyWRhGccPFoLf9It0xlTQNgEwJVuWQbAZs9
	01CYNfyNrtviW4vnOX2hLHiz5cSGGD/C5Ic1JIVsd4SIkaYUyCwlczW9uogTI8f+dmyt6S1PZVp
	IEpOFR8IY5Vk/YgOz86pDAEp7oJ36bnIgyJn0yDyQ6II2zMPFCmZHaeJQ88Bjj51AALpWBnuia+
	spMyJ/ol8TtWViUkMQvgo7v/8m+t8/LOrk3bnpRwWU4ymd4BBPQAQzBIsLIjqa6no+tFhePdch1
	7VjlO/3FOHxvaB5sen93xSkqYvwUIJLv9UL0WD3VcK8jxpMi89YJ+Hlo+n2ciZR12qiDcA7x9DE
	+o8rEiLYsd7kNYqq32fE0GjrLOXQmWu0FzMKnbj3bHBLG+h17olcfuyaqFmu
X-Received: by 2002:a05:693c:88d7:10b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38a725c79d7mr1593610eec.14.1797511238316;
        Thu, 17 Dec 2026 04:40:38 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm22212140eec.8.2026.12.17.04.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:40:37 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 17 Dec 2026 09:40:33 -0300
Subject: [PATCH v2] mfd: madera: Assert reset when requesting the reset
 GPIO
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0JmbQ1tAwRX3sOwGNsBxohopxAN4
 e4WPICbn7zk//8WEApMAqdsgUAzC4+PBOaQgevx0ZFinxhMbkptcqsG9BRQBRKKKV8TSVS+1FT
 YyhVFZSFNn4Fafu+3l+bHMl1v5OL2tTV6ljiGz+6d9db7o5i10qp16Gt0aOu6PHcD8v3oxgGad
 V2/y+pJsMoAAAA=
X-Change-ID: 20261203-madera-reset-request-d61e537c5573
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>
Cc: Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, mfd@lists.linux.dev, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797511235; l=2150;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=S73RjEw2KdL9lfqyfz4ZQFyhgtosVKfXgf1tilrpeGc=;
 b=Sz7IIf782qz6PpdvEhCUBM/IhdXo9UbptNL8nyVhQTmz7DF7ScM0F+wO4uCNy068GjhbGgV8l
 h1o3YuUCl2ICNqazsrJVA3w9wYMGpZ7wroc1y/bToZlYew+SMCE5hc/
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The reset GPIO is set by raw value, low asserting reset, and the probe
releases it after turning on the chip's core supplies. It is requested
as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
reset released.

Request the GPIO as is, then make it an output driving the line low
whatever its polarity.

Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Madera codecs")
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
Tested on a CS47L35, the Motorola Moto X4, with the GPIO flagged
GPIO_ACTIVE_LOW and 0.
---
Changes in v2:
- Assert the reset with gpiod_direction_output_raw(), as Lee Jones
  suggested.
- Link to v1: https://patch.msgid.link/20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com
---
 drivers/mfd/madera-core.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/madera-core.c b/drivers/mfd/madera-core.c
index 2d74b4511a8f..83b646c9a8e4 100644
--- a/drivers/mfd/madera-core.c
+++ b/drivers/mfd/madera-core.c
@@ -389,15 +389,24 @@ EXPORT_SYMBOL_GPL(madera_of_match);
 static int madera_get_reset_gpio(struct madera *madera)
 {
 	struct gpio_desc *reset;
+	int ret;
 
 	if (madera->pdata.reset)
 		return 0;
 
-	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_OUT_LOW);
+	reset = devm_gpiod_get_optional(madera->dev, "reset", GPIOD_ASIS);
 	if (IS_ERR(reset))
 		return dev_err_probe(madera->dev, PTR_ERR(reset),
 				"Failed to request /RESET");
 
+	/* Assert reset, driving the line low whatever its polarity */
+	if (reset) {
+		ret = gpiod_direction_output_raw(reset, 0);
+		if (ret)
+			return dev_err_probe(madera->dev, ret,
+					     "Failed to assert /RESET\n");
+	}
+
 	/*
 	 * A hard reset is needed for full reset of the chip. We allow running
 	 * without hard reset only because it can be useful for early

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261203-madera-reset-request-d61e537c5573

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

