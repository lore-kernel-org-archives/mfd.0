Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524027;
	b=Jl53L1iOAdQ3YugIqY0GwPufWZVMS0fWrpgp6Zjoykaaqku5Illmauu/MgIGp5NE9MaA
	 Ugj4ziT56VeUHeYzj4z5+WQoS1dELf83Y5/8sZ2bjigA7Nh3Dinvwn38yDc9lYB0i23Vo
	 mNAPbeHZIMUjOHAT8Xw7ZacizLnabJbEYqz/Tx1+gnlXFozcFy4u0tnTzuXMtSCYrIAKD
	 HAKXPRxsL2tkxcAJcrtB76a3tUAbAE9zo1Cq2cv12rJbuhqtmrijyREKw3x5mBF0qYqqO
	 njw0HQk7Jdv8vl+9eQJcEoHfWA7PDDqd+B0SReM/b4UEVhoY2mls+lQ5dQHUx0bFmZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
	b=UZ/hR/EPJZwHJev5hJtdMunR4CVMrAv8pGhq9Lr5utmJPmYpiR3ZYyppDfGPhGhi3ul1
	 XYl2SS7OWAaMKBDr7LGBKGUznTJaU1DMqYaSwZ8ca3ETKqXecI2ebFpjaELRnD7+GFagS
	 dlVAtKtWoOCyUikaJ2MBm8NYgWKOPBcPON/RR9CwUQDKkJddGaWtMX9Nk1LBIP+B0wm4G
	 D1xnTRr/96UtmmZ1cC93AQQJ3lyKOwqCbXSl1B9YS9WB1is0U/i9ANyKK2SIXe47ddkNU
	 5kZVk2AgFiHfnHPAigK45E8yEWMNw2zyrUzd9d0908lVMf3xxx0YUIZPvJ5TyLHoj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGzhwaX0;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749EE606A68D
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749EE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGzhwaX0
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86621a2b4b8so2920005a34.1
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 22:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524025; x=1799128825; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=XGzhwaX0epcjndEXA2PmjZzikFs5Elt3Dc6piVSLy39yjc1kfLFTVROXVDCoIfgvN8
         vxh5HG32HUmtGK37tbzPVZ3K+ttl1znBspiFeq6D7dB5YxX0Y4bnXyL8Vthf1HmXhIqU
         m1y8rgVTxepCTxipi+NDMFIUbryN3nMkkvQn336uUnJsZ66ZcVv5h2CrnBVg6CS9ycxu
         JAj4T6XI633fsbyk4UBMoRIauvdrzzv56v2HO3x79bg/wqiGQfZrlFe2qqfN3jIpUaMq
         Dgx+Dtj4rlqHYxfVohJnL9/Q5JZUuavnlKcaeqcV3qcyabqIQ8cZCtf0hEiisY8vrpYL
         mtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524025; x=1799128825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5khtT5cxt0bqrDvdOfzTZtxZmwszVECwAfVH9gk03Ts=;
        b=Z9jyElg935Ki0d6UhY6+oopJYu+hJw6qCmjDFUgawH+lEnCwBzPBz0f3f6hANwzdv0
         RTI2fpXfVpC7YtuYkzaMHGIgfowkWoaqGR0ceriOSI1oD6TJklYjKdk5/RCYiv9wzwK+
         JHd4udm3kbcQJpXdEKI5gE3Lv8paCkcQ/y7v6havXnJAFBNwdGBtRuVYJn/951Cab2Pq
         Yqepym0XNcGS/uoQMlqb5Av0JH2E73NKd1Ak44mTWIU6WjsjO+S8SBwbniEDmWXAMtlS
         TxpBU9UyySWYpjKv9/z3/3Kxo2wZkjUUdUsKlvvj/3/F1I5C8U5CAUYSaUEWQsFMjfyk
         vDQw==
X-Forwarded-Encrypted: i=1; AL+hErEp3QuAP3LmWZfyU9jo6boVMzI81bLJOv1fNbQD4NvB1/662Ic/4Huw8YpUythIlOQIcDo=@lists.linux.dev
X-Gm-Message-State: AB4q+uE5hexV6elX6dXovKwoFPo2iWm7ZeRVLUpu0v8TJFWPw27Cfeve
	tj3n5cp6tkhdIyVpZ3DFtXIfwQ87L406J31GP61Cezbv6X53NS8NxR1f
X-Gm-Gg: AZFdTZebCI0xLiLufdnHM+h595nHiYbMCzcFUcDyqm9mq7v7OA9Rhz3Z/GQIXvE4giD
	Ch8KRWpq8TfQxUoQhjh02JzOAD/03wTkIhMZjKpXUw52MRk0K/GMCcq+LiHpmFUjZrejNRNMWYX
	fwZVPcNGuPGLGoo8tBrjqSD2taFI1vVNxkd4ZoKKTipAcWAgfej0o+i+T+op5Ma+zIqH6b0VE49
	gJd2UR37grRVh/p0fhvdSK/ts6Nszd4AxB/Es2CTG0fm1ww7G/npppdkJH0azCT2R/FmL/dMJ8n
	mtAcaF8Xe9S5ZPdMA1ti7CF4USBK67vo1cWVosczGZu80sMzaTKX1jg4tyZs8aPLlOPxvTeWuGC
	xiUQ/knJ0TeZmHaThMDSI2wQvALXblh/W5zrXUA7wKwpFjxbDgLuKx7E9y+xMszjtYbPN8JrX4y
	4HkoPyeHYHrWLsRFxrkBA5wWzSv0u2pRD8q2sKijNCMI4T5o9qvK6TZAYZ6eFMdWEkutvwaSU3F
	quOEAGcTgqx5Z/wQCx1eJo5NlKRSUKXBbxynByh3bMCGu+k9G7DdfkIuEVfFv+1YDX3v5p3Jtev
	tBEEKmdNfBNn1HgjHo24VC8BqSDQ8M2mX/orinLwMaxWiUDEHcy6/4sQ0rqIgx5N6vnSkAgTP0X
	oF3Q5kaDww20eqgCMusNgvYhtnNyCts92b+hdvhkxxeId5O2/iK1mYGDEql1LYUdRRnFY4Q5bws
	49pwM1Y1hVYQ09
X-Received: by 2002:a05:6820:1c8b:b0:741:fc07:b729 with SMTP id 006d021491bc7-741fc07bab9mr12359355eaf.40.1798524025275;
        Mon, 28 Dec 2026 22:00:25 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 3/4] mfd: ntxec: Register the restart handler after the subdevices
Date: Tue, 29 Dec 2026 05:56:23 +0000
Message-ID: <20261229060013.3907266-9-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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

ntxec_probe() installs the power-off and restart handlers and then adds
the subdevices. When adding them fails, the probe returns an error with
the handlers still installed. They use the I2C client, and with a module
also its code, which may both be gone when the system restarts.

Add the subdevices first. Nothing can fail after the handlers then.

Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with a test-only kprobe that makes adding the cells fail, and a
second probe. Before, it finds the handlers of the first one:

  notifier callback ntxec_restart already registered
  ntxec 0-0043: Failed to register restart handler: -17

With the patch neither message appears.

 drivers/mfd/ntxec.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
index 4521f38ec256..32cc6c1cf26b 100644
--- a/drivers/mfd/ntxec.c
+++ b/drivers/mfd/ntxec.c
@@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
 	dev_info(ec->dev,
 		 "Netronix embedded controller version %04x detected.\n", version);
 
+	i2c_set_clientdata(client, ec);
+
+	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
+				   subdevs, n_subdevs, NULL, 0, NULL);
+	if (res) {
+		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
+		return res;
+	}
+
 	if (of_device_is_system_power_controller(ec->dev->of_node)) {
 		/*
 		 * Set the 'powerkeep' bit. This is necessary on some boards
@@ -230,14 +239,7 @@ static int ntxec_probe(struct i2c_client *client)
 				"Failed to register restart handler: %d\n", res);
 	}
 
-	i2c_set_clientdata(client, ec);
-
-	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
-				   subdevs, n_subdevs, NULL, 0, NULL);
-	if (res)
-		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
-
-	return res;
+	return 0;
 }
 
 static void ntxec_remove(struct i2c_client *client)
-- 
2.56.1

