Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662348;
	b=nZr7rkygJVTZw6W//HHqxicNI9Z2x72NPyZhtNpa5isd8iGVxOl4kZLX3Zs39YOJZybq
	 f84dwYWMZ2kyS2B1hF7UZC4HpQr1/RY0lrRHHfq2YzWA7IHFVcCnenR3iEVQAbONFP4FB
	 aXOGzH0ssmf36ysGjFMqj1WDuH9dWqzoix6/VRPoFKE+O0baWsrLdpYOUJ1EMtHSGd/N1
	 NHiXIqunENGNoNb1pHPptsrlwdN3NJB/nKY/TIEVQW8vGrh+2WAYGC6PfPg95UKoU4WSl
	 ezrbvb1mVuqBoxEaXjfLRh8Vh97nW5DXGFiIVvuwkmAPDQblU0hiOMDA6wGcPyXRZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662348;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=qbJQhk7SD8pj1PGIMD2CII3WcRLbRvHlRpCGmsharYk=;
	b=e8f9M5H0tgXKnjGqah4S1eQYKI5cbDo6Ay/6Y1sS2P8UpGXELAZqIm4g7+bFDsLTnRxh
	 579IQ1sSY22vbgL6xNdBaiT1ymFjiNpsfUDWhl+5xqOzqyTMYVHzo8lAM5Wf2D3mTu2Z9
	 jFO3LZYHBf005jgeoK9+gsVoxNqjIyhB34KWTyuuBPQvTNwvdPx3tgH9yQl64i3aNu802
	 tRpSrM0/Hk7MHO0jb4g769L1sOaHBjV1BpjsL5GotWxKWC/zl37UBmUtT2M9M8imI/hsg
	 inydibXMz6ik2IWNMXLNsWgqEbgvdQlmP2huXZmeeoxfbtrMQ6Va4JdUFPGUFEf8VdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYmZtef0;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908EE606A31D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 16:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kYmZtef0
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 54B9D1A19C1;
	Mon,  7 Dec 2026 16:52:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A7A260435;
	Mon,  7 Dec 2026 16:52:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C337911EA15EC;
	Mon, 07 Dec 2026 17:52:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796662344; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=qbJQhk7SD8pj1PGIMD2CII3WcRLbRvHlRpCGmsharYk=;
	b=kYmZtef0zI+f8NYvuLQ2ZmMAxgMsWXrJMiZcBpz5sFKo69bcbCKVfKqK9Egq5rz0Y/6vNl
	78Sgaln2GdQ1o478EgEdzqFHa0lBSAnp52MO0a7hutiBSwrgKClYFYkTxliIafPiix3ix4
	wmTbRMwdZMmdq7uzl9OMdwiNfJjhcdfUvzgdf3q+dConvLF38ldIg0c6Nxj/I+xqVrSvJH
	Yt7nROY34tsTnXhed5DPKREiv+lQEcEO7zAAzEwnGkszl8ONsGGBRXZ9poC6JD1Gf9+y2A
	we7NCY/SulG8e+bPx8EydpR0l0PyjAlssAbgEGtdmSP5zAByz1RPJRVRi9c45Q==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 07 Dec 2026 17:51:58 +0100
Subject: [PATCH v9 01/11] mfd: cgbc: Fix use of negative error code as
 valid session handle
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
Message-Id: <20261207-cgbc-i2c-storage-devices-support-v9-1-4fa27a0815d3@bootlin.com>
References: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
In-Reply-To: <20261207-cgbc-i2c-storage-devices-support-v9-0-4fa27a0815d3@bootlin.com>
To: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Werner Gartner <Werner.Gartner@congatec.com>, mfd@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
 "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The cgbc_session_command() return value was directly cast to u8 and used
as session handle without error checking. Casting a negative error to u8
produces a valid-looking session handle. So check if return value is
positive before to cast and use it.

Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260713-cgbc-core-fix-cgbc-remove-v1-1-79274ad62b3a%40bootlin.com?part=1
Fixes: 6f1067cfbee7 ("mfd: Add Congatec Board Controller driver")
Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>
---
 drivers/mfd/cgbc-core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/cgbc-core.c b/drivers/mfd/cgbc-core.c
index d1dee7b411fd..837f2eb3aa9f 100644
--- a/drivers/mfd/cgbc-core.c
+++ b/drivers/mfd/cgbc-core.c
@@ -103,7 +103,12 @@ static int cgbc_session_request(struct cgbc_device_data *cgbc)
 	if (ret)
 		return dev_err_probe(cgbc->dev, ret, "device not found or not ready\n");
 
-	cgbc->session = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	ret = cgbc_session_command(cgbc, CGBC_SESSION_CMD_REQUEST);
+	if (ret < 0)
+		return dev_err_probe(cgbc->dev, ret,
+				     "failed to start a session with the Board Controller\n");
+
+	cgbc->session = ret;
 
 	/* The Board Controller sent us a wrong session handle, we cannot communicate with it */
 	if (cgbc->session < CGBC_SESSION_VALID_MIN || cgbc->session > CGBC_SESSION_VALID_MAX)

-- 
2.53.0

