Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033296;
	b=itzDysnXMvgF2dqYV98mgr22w2Ldn8UCnCXkuY65e73+f2rO0AY7EwtyZdO22FuDEAzH
	 OI5h4PixG8B93HoAnir300d0lHfkcjDU+5mqL3owSdoJPBke8jvP0KYd9i3pEncesr0EM
	 OcKedoA+PH20dfP/SYH1XX4x4wyQvnr4LkDG3FkLc1rtmB9wQM86IIXp5uhMQGnWJxjz2
	 6OjE3M3TIK9cUHqIe1CCsmzQpYGUyxzf2afJiiv4bNh2LXbKKKzapTGV+j3/1LzIYRtin
	 op5jNpdoGTKgzqpIaxgZj24bZrzCLIy9VPstwX0J/oY3oBgEfJWK/QLWWSgZO/uVecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033296;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=DqE3bNvBm42Q4p161F193P8Q12q99I+pTah1bUOXJ0k=;
	b=0gRCuXhMCCYjlJlMAti5nvOFkXPQvRRiETzgsN6WzxSfgdvZiAC+IXaGEkxKu4Wfsw87
	 /DX0XI8VjbsbZeT1tDwrSp/aOQ9pqAtloT/uzRguD5pTjFpr7Jpr/8jMytnFNR2UQdeJ0
	 FCGyUzE2Id4uKqZIN/yNpfJ7r4W2XGPtw53R4O1DA2kTqt3+1fsq+2xfunSdhTu7MoNFF
	 EftA28S8n6GWzJPnKlSPj59evVmxSFAHQ5zwl1UuqApmEA72vQOjEdKiqGp1EprYxzVXa
	 2uo+ZbDo1fVnEiUEgMZC+vEgCHHLOsY1VudCRnAAYUiueqpn+xHY/iwGMNFyGNGltuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EoGwsalo;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA180606A325
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 10:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA180606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EoGwsalo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 20F701A187E;
	Mon, 30 Nov 2026 10:08:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E281E6007C;
	Mon, 30 Nov 2026 10:08:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D484411EA125F;
	Mon, 30 Nov 2026 11:08:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796033293; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=DqE3bNvBm42Q4p161F193P8Q12q99I+pTah1bUOXJ0k=;
	b=EoGwsaloBf1+pXRv+mj1WnsHfwaYjwn/3c8q8AN6Sqvc34hyN9L0nFwP/u+mqo7uiQ8Bg3
	diR9sMdo2uS3NE9U/ETaJBT17RM4lEUbEikFh2JPXo7gTYVAUm5zqgIQB6g1bMs7o704vF
	70XH1WT8W0Bd9pDrhrxSITmZTHFH3o1BX8XXr2SINKzbKkcch+JzJqC6iwYXQwmxdjNnv+
	SBySl+mWtmLD0HbGb6GlvLVPynpixVn+gc0EKQvxo/hVrnd0XGW4Aqx4mbwlraG2tRSjia
	7kfdKv/S2YCmFm3yknjkmf7MyMIOhap7YSesMjVIdBK2Pd/ZnekxxKHue7cUJA==
From: Romain Gantois <romain.gantois@bootlin.com>
Date: Mon, 30 Nov 2026 11:08:03 +0100
Subject: [PATCH] mfd: stpmic1: Do not ignore main IRQ mapping failure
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
Message-Id: <20261130-stpmic1-main-irq-v1-1-a3b05b289abc@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnA00CiJ7lbFDl6YzAzvXqAjiu
 9vN43f4/x1MsorBrdohy6qmn1RAdQU8+PQS1FAMjWs6otahzdOoTDh6Taj5i5F96HqKoWUHJZu
 yRN3+y/vjsi3Pt/D8+8BxnJv23Bd0AAAA
X-Change-ID: 20261130-stpmic1-main-irq-fcad681fd3c0
To: Lee Jones <lee@kernel.org>, Pascal PAILLET-LME <p.paillet@st.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, mfd@lists.linux.dev, 
 stable@vger.kernel.org, Romain Gantois <romain.gantois@bootlin.com>
X-Mailer: b4 0.15.2
X-Last-TLS-Session-Version: TLSv1.3

The PMIC's main IRQ is found and mapped with of_irq_get(). The driver only
errors out if this function returns a negative error code. However, a
return code of 0 indicates an IRQ mapping failure, as indicated by this
function's documentation.

Treat a return value of 0 as an error case, when calling of_irq_get().

Fixes: 51908d2e9b7c7 ("mfd: stpmic1: Add STPMIC1 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Romain Gantois <romain.gantois@bootlin.com>
---
 drivers/mfd/stpmic1.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/mfd/stpmic1.c b/drivers/mfd/stpmic1.c
index 7904f4d5b2b49..0120059125b1e 100644
--- a/drivers/mfd/stpmic1.c
+++ b/drivers/mfd/stpmic1.c
@@ -164,9 +164,10 @@ static int stpmic1_probe(struct i2c_client *i2c)
 		return PTR_ERR(ddata->regmap);
 
 	ddata->irq = of_irq_get(np, STPMIC1_MAIN_IRQ);
-	if (ddata->irq < 0) {
-		dev_err(dev, "Failed to get main IRQ: %d\n", ddata->irq);
-		return ddata->irq;
+	if (ddata->irq <= 0) {
+		ret = ddata->irq ? ddata->irq : -EINVAL;
+		dev_err(dev, "Failed to get main IRQ: %d\n", ret);
+		return ret;
 	}
 
 	ret = regmap_read(ddata->regmap, VERSION_SR, &reg);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-stpmic1-main-irq-fcad681fd3c0

Best regards,
--  
Romain Gantois <romain.gantois@bootlin.com>

