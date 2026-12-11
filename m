Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996305;
	b=rzK1dmH/cY5dhhYZ+gaI/MG386Wdy9qq5J120S/FIBebUmlBQe6xKqd00gdilj/fEqwC
	 rXI+BSZ7I7YhUL6DJxdg88q6BTyf9qXNZIyRXpiaym+3Ih34/STfCIxW+qi2KnDzgafo0
	 CvQZVmPF7L1A4tXNyJrpAkURKIFzgTNNu2uBLTg4eB2EvxqX/c3YYrA0RoAMIasqHm4Ff
	 1lzJlv1dhQ2XKUj1rIgKgeNAPN7PuIJMP6mdchjdOBulpArGzZeN2COeK6aNYKpw2fvym
	 bHMtusrN/JnL1mYfThWZlqNapZzAsMtfH54cWvm2Sp2oJYDkyldw23Xa4qCNa0q0CHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996305;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=YJyxua75noCcPykOhPlwhKYeUNSyHztTsG/n/3BInaA=;
	b=sRphI41ZF3YBhQJ+JpRowgvbzeoId4ILPY+bCf+7gzaciQRFlomO8TLZ1+Em1B5e+OHs
	 qlMmXnSA7bCB+EkvQtyQKEGBy3JPuJ5uQCitLvleC607Q0X6XBsmjOiGzOSe2Xwp9ynYn
	 4RB8W4PPcpXJ8N1PaUEt3betw7gPig7VS1H+V3QroNis4hHnXA8Fsr0FmKE2Gcb73wi/P
	 yjhYn4St0grNCVXYNsaQXiWC1peMCC4cktzZ+EHObxAGFtuJ+DO9ZPniUNRXnrv+vQFEH
	 hpOcDdXLNSGrbdnbYLaH4k3o53PWOEvITp3RO7flV380Xcv3DFfKYx55hQjDXJB0FnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Vt1jUYQC;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CA6606A325
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 13:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CA6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Vt1jUYQC
Received: from lgs.. (unknown [101.76.247.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709d35983;
	Fri, 11 Dec 2026 21:38:22 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev
Subject: [PATCH] mfd: tps65010: Unregister the optional GPIO chip on unbind
Date: Fri, 11 Dec 2026 21:38:21 +0800
Message-ID: <20261211133821.20289-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2655384a203a1kunmf5dad944df73a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0tLVkpKQhhIS0NLQ0NITFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9MVUpOQ1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	1KS1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Vt1jUYQCThKkRiVtr4/GDvITSwQyZURpSSGjqWsptAS7V6Mn+qs3yAHGTJbTno/334AGhDJJ0Unc07dCss0rKM0OdeiOPzbyktRARZgfAdRKb+SWwymC5zcwTaj7Y/JqAUKtN0xMmdrWFJjxONaWoVnpNNZK0lRap87gldPrIR4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=YJyxua75noCcPykOhPlwhKYeUNSyHztTsG/n/3BInaA=;
	h=date:mime-version:subject:message-id:from;

When board data is present, the TPS65010 driver can register a GPIO
chip embedded in its private data. Removing the driver leaves the chip
registered after that data is released.

Use managed registration to remove the chip after board teardown and
before the driver data is freed.

We found this issue with a static analyzer we are developing to track
memory objects that escape to kernel frameworks.

Fixes: 79966fd9b478 ("ARM: OMAP: I2C: tps65010 driver converts to gpiolib")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/tps65010.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mfd/tps65010.c b/drivers/mfd/tps65010.c
index 17137697158a..35f053b3e38d 100644
--- a/drivers/mfd/tps65010.c
+++ b/drivers/mfd/tps65010.c
@@ -630,7 +630,7 @@ static int tps65010_probe(struct i2c_client *client)
 		tps->chip.ngpio = 7;
 		tps->chip.can_sleep = 1;
 
-		status = gpiochip_add_data(&tps->chip, tps);
+		status = devm_gpiochip_add_data(&client->dev, &tps->chip, tps);
 		if (status < 0)
 			dev_err(&client->dev, "can't add gpiochip, err %d\n",
 					status);

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
