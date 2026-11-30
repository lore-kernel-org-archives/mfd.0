Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048903;
	b=mMF12yPgF1AKgMbAVIeQpyS8TSoDadYoypTc3SUX6vwRiuf/Q16ASnvzV5jYP45mGbfV
	 Bku170jeL18/pJtG4256MG0m/4JGKmuMsMJiRHoNZNzrQHT58flWQMYMYWWYtITrUpi4v
	 EUd9BlJshJGT2Bnl3gDy1i04S8S9CHy/LUsFF1MtZAFVMc8uuvUuBj4Bu22ohtZ8iJahB
	 cxVGMGd3faPr5NkVjo2TLR7D05kxnDUnMuAmI4T76iFV/Px97LpbbBIPnIFzp0kC+R7vz
	 Wz33jqGpoDPC1dLvnjiSluEijkyUgSOXo/XUhK9FhPA3gTghFmQIWFckZq0yX18J6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048903;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=IiYxbhfaOx0Q++iKRYbtpp1SJX5K+HM2T6/FfN15lU8=;
	b=F3lKssrZdw3J5HmM86dDlqDc+Gl4iv4BThpj1TvNYcIGdBU4sQkY2wu8EkgI6GijKE28
	 tmjo2R8HrlTaa3zjPutkngmYeQzFcM6pvNPVXXDZ7PvW6+GcRIovwXCIoRqoaqWWPltC9
	 ZN/LgLsJulDcoKmjQzphhOzTZ7+D9+tWNPFlzXkhcmWCkoHhJmrVbQ0kgk5yrAlL+cpoG
	 cER0rvcCk16tReKmsZjoOnVDaPAqJdXC+HkMdF5tXwBm/QJgJQnhvnQge0g8B/kr8p4MR
	 ydwUI2nhQN6AXnrpZe5F0lNAB0CGdZR/dqKXZwthaqrEJfeP++4wpxS7e87FuaAtgcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwU69yvV;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3846606A32D
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 14:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3846606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CwU69yvV
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8FD2B1A1889
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 14:28:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 668236007C;
	Mon, 30 Nov 2026 14:28:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 184E811EA02C9;
	Mon, 30 Nov 2026 15:28:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796048899; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=IiYxbhfaOx0Q++iKRYbtpp1SJX5K+HM2T6/FfN15lU8=;
	b=CwU69yvVuL6bR90MY6rQ8usY6aaimBnLXCxOsmJtP6Tt8v/oebdwQQ6uKkJvLtmTkKRR2Q
	zoMyWhULObCCFJvXW2tObk1owUf2V24bPw1k5vIrRMjGnA1/hPin+4hCNyA66j7ju3Q3kS
	c+kKj5DujPq2J1UrvXyeYxbT5jiJjshr/y3QjZxdiQpph+ihm3DYMHNjKynXhLK/WiKgsf
	fWrW4oAOuYgqLbUpDiNP61TtwGGx+9xKAIJrJUM669VXFQp/DetG64t+Op6esnTNzCSob1
	bGFhOC8QixB/IjsFrHjLHZHFFpJEPtHEoxY/lyQjm3fHUcho3iNBHPz9XoMcLA==
From: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Date: Mon, 30 Nov 2026 15:28:09 +0100
Subject: [PATCH v8 01/11] mfd: cgbc: Fix use of negative error code as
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
Message-Id: <20261130-cgbc-i2c-storage-devices-support-v8-1-83734a668a98@bootlin.com>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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
index 8a63923d1912..1d5c99a38e85 100644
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

