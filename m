Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048905;
	b=S/DcSgcRDN7BH10KIt0xr6lY8dvnkmSl6JVGSUDvKoWkWzMxFqSuMpFUV4HPcLuiEf7u
	 lyizbLlzTbhHSbn20B5Ht9U0fpOc9OVRrpbbJ+LCzUFFpHf4QFYFzqtz1VGUhEaAOeo/Y
	 3MuV9Y6BXQo1CyqEq/I9tB5rckIX9bxFLPsz5MdHRY6RKUdYl9jVbAjPZohl7bx31n1nh
	 HZ2ahhGFCR+eKLCva/PPhMwFaDI0Jh452Tlq3pt6yuSmHAZIDtJ/tqJF1f9zwPPvuPy+j
	 W9GSU+vVcZcNnmNZ6QUHZXrwtqo9QZ0brHdi+PMEuHEZiLgWTxBXBXd5tJtn5pzzTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048905;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=FOp7TV0qRpDGY46xa/dnzg/u0nyHFXyzqzo4YCitfNDjMSbFv9MkVT0HtjnUz1maWV3g
	 UXIE6/RwsXnE5jzqNsFB7z3g8JBqCRzt3x0U1dRsjM8zbzNsS8tlsiVfA/kmAKQsFUvnO
	 dgBkg0pbPFiLSxk7o/TMB8K9SK0j7wEEsFvXB4fxyr21krqvKKLeW89CJ+ewEJpPgZrq7
	 pAFSglzAv9CdqT/5sDZz1TVPiTM+YBPhDmbUr9GfCEAJXysHrLANtsZS1lmg9cqiw5kZH
	 vWvjndU+kbocit27glz1jD3xoivZ2f0mHSJ5OZVTTjXbB/Q7WFQYEYqSGN4g45/ixsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOvMn4td;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D218D606A331
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 14:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D218D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=wOvMn4td
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 89B0EC2AC6A
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 14:28:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6FB2F6007C;
	Mon, 30 Nov 2026 14:28:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8167C11EA03F7;
	Mon, 30 Nov 2026 15:28:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Z5tNyvrsvWQDj36l9ZXx0fUEovQVfoABaDt4gVc+4AI=;
	b=wOvMn4tdt4MnNWzgNV8h3TIqGmOItOE6voMSrU//KVRNI7806dP/HAxsKg31RmvY6fprpp
	o2itgd/BzLRBHYgcFCssOz+vynP2YZwzAdSDZMg3gdYJTkuS42naUDWSeO+FxASMqmihpo
	sFtrcusH+71VBtUFGBu97OlX1xZk7ImAnkd467+2Rub1tRdysdSMlx+UGupU9/ijwxQ1YL
	/3lmpaol/ygdkSmaWzQvJdRIanYU4VqR7LyYTuXABcxpn2a1ibhZQD4kUqER4JUIIj1DYs
	IYiDTChwBv3tPAptzPiT31vQ0sfpWZrbAvMf7cqjDZuODdQubeEak+oNTJ4g+A==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:11 +0100
Subject: [PATCH v8 03/11] i2c: cgbc: Use real I2C bus names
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-3-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The adapter names described the expected purpose of the buses ("General
Purpose I2C adapter", "Power Management I2C adapter") on conga-sa7 board
rather than their actual names on the Board Controller.

Rename them to the real bus names "cgbc-i2c0" and "cgbc-ddc0", matching
the naming used by Congatec.

Acked-by: Andi Shyti <andi.shyti@kernel.org>
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/i2c/busses/i2c-cgbc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-cgbc.c b/drivers/i2c/busses/i2c-cgbc.c
index dfdb9ffc6447..baf02bfe090c 100644
--- a/drivers/i2c/busses/i2c-cgbc.c
+++ b/drivers/i2c/busses/i2c-cgbc.c
@@ -358,7 +358,7 @@ static struct i2c_algo_cgbc_data cgbc_i2c_algo_data[] = {
 static const struct i2c_adapter cgbc_i2c_adapter[] = {
 	{
 		.owner		= THIS_MODULE,
-		.name		= "Congatec General Purpose I2C adapter",
+		.name		= "cgbc-i2c0",
 		.class		= I2C_CLASS_DEPRECATED,
 		.algo		= &cgbc_i2c_algorithm,
 		.algo_data	= &cgbc_i2c_algo_data[0],
@@ -366,7 +366,7 @@ static const struct i2c_adapter cgbc_i2c_adapter[] = {
 	},
 	{
 		.owner		= THIS_MODULE,
-		.name		= "Congatec Power Management I2C adapter",
+		.name		= "cgbc-ddc0",
 		.class		= I2C_CLASS_DEPRECATED,
 		.algo		= &cgbc_i2c_algorithm,
 		.algo_data	= &cgbc_i2c_algo_data[1],

-- 
2.53.0

