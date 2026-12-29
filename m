Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524022;
	b=iaMwbGoF88JJ0BrfpTqMTq974ZAW6UjMY+9DU3IlMZABXFw4NJwZS85AwpoQ3ltXf0Qe
	 y+thBWL8Of4w5lKNleQC7CeM73ZGuFW0Qfw1qmABxsZyeAe8PusKfTo27OloHinSxclvT
	 wizIR5/1lbcxeDptIGwMpr+adhK2CiU/5KIUo9ssRlZKzfwMt7PjypcDTgQ2yhIPHheP2
	 ++1iigUJJQuDbGAVg3z9GsRbZir6omOWbfgrsA/rPzLridHjw9XCc5V/12dGOSai+2EJU
	 GULKy+IRczv7OBh6aIiP7cnVnvBGe+YdqUl7XO+ByVTaR3A9B8Ek/1gJ8aF5m7V7ZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
	b=1+ZqkrkqMcCIWcbbR9cf/LiECPa0yqSks8ze8eXOmvO41+DZXa6Q0/ZPfVKTArJBhs2c
	 LC8EWKzpRqXkM011mJ4RUuVzPdmdS6MHcJYfV7lAZhyqlnjz7NpoL4RNSs7/H8KWFy5SN
	 pAXz7+YlzojazU/ytvUPU9H+4skrJo2anIbCiSA4epKNzcx0qn2lp620xw6xb2ZuJ6bso
	 rHdAB+via4D2rw0eF5MrGnw8Ed0U4x1Pb/vdb/y/HfUUM+kuNuD1sbWif+yUNvYYzdn6z
	 S0JWSWFDK4vOYrXNpDAFI02fgVFarJQkv8LkoSuHkLtMtjV0QVwt7c6EnN89LRo5ufA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQUZyWru;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AAE606A687
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99AAE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQUZyWru
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-732d3364b75so3356753eaf.3
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 22:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524021; x=1799128821; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=KQUZyWruV3z/aAP2FFa6foyUzmtWEqMwHYKQWg5LCm47M5cozLu4UAgcchLCdYNhf/
         fH5Erd14fBTr4HOvLZLYt8WbSpMTIQNH0ncLNg5wvd+xiirJX5x8C4zqCd0iqHND/RF6
         QQ9Lr2yUis5iz83IlEBsknz4pbeY7Ahud2G4s2Z+sL7xk7o1yybFI/6/XPbS3hk7zlFV
         qHXMjlrZvXL2dQWe4FOqftkFpxbKlA2bOZt11gx8m3UFmumUdoKHoLJKIvyb6G6sdz+Y
         7CfcOYjoVnUxcWWPz9QnpiJQvuXg7U97SwLf3+0jtl4Y6/PdO7qzx72BlysfQoblzUnp
         6NkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524021; x=1799128821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RPooRXC2w9gaOO5FlVLgfktPUQvtdJ+zCD3Oe6DRVRU=;
        b=cYF/mA9UygfbAIn0tqU89sM5sTUqsqrHjwfCVbYdIQkd5gRaBOCS/CN6NCDGAR4SoX
         Si9BMSU9o6Ri3/SmEgguuKPT2g7pAjdsV/ZHsOqCCHiUCgHNM7Uyc2hoOk+n4n8Koprg
         f7WXeDWDdDLLMz/i5d8pY8Cm79zPPu8uunueF+R4xmo+gxDIakerxQa8/tyl49/CXA9Q
         xG9kn3l7y4YS1mywtciA7ytLeuNVixPKNc4ofgjgbT0KGIGC5ht/xyV5++tva7xmQr7J
         263zu37GyeE3yWWXadauOGiOqRXNvvVvDP5P7plvURWYPyceq2SOPIsk/sb5OJ71pZcN
         OZ7w==
X-Forwarded-Encrypted: i=1; AL+hErGUO/ER2DUL6KAbd1apOY/VpRWaVcgpST8XD7FOlBX+Dvp6cWnjbc8SY3SK1qim5GGBnlE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHe0gshvhtOJc7MW+akIApdb5Q9DjEJ6JtmK3YsSE5ZWv92ZyZs
	6UN2a8snFIkJzKVg3t++frSMshPVWJyXRBb0cR+eGkk2gbYzk4iOL6lC
X-Gm-Gg: AZFdTZfmPw36HdxHvMvgevXCqisa8c6W/Y+sDY+C2v0JouZi8K+rQeMcOywFpHV1gvq
	UIX2cLCRjY50d5pWu3kjClGePwkVpDBp5M0FlXwKj/rQnKpYTyS1onna9ksrIOZ87D3da13ReJm
	hgPv8vAhGffCBFZb6A2W0qgqop+7+vqkWqjpgjZEImTeMnVNGGHFXZgYk7ACE2AieL+Gqoc9h5n
	DkX20wroLcV54kz8I8cbtMwaT3LGIf8lsYo/MGQ7JPl+m7viS6PS0ijS5aNqMspQwMmlnb3pGnN
	zmYFRs+wTMzo7PI6TnsSb6pL/xhGzWA8RsZ2/858GlNecS1rJHstFq+yRal4JL+zeGpdVYX9lbS
	rAeo//7pvOw5V8TIngxQ+IbSRMs50P1TEwe3rtu06+IxxAH/iI/LPQ7nGU+1v8TJ/AC2pM5501l
	HWLm0ySI//3I+2210VDIdBxeSq7qX5gPgBIYUILgrugliCMo7sOIpuotkIiZbJoBPgp+MtdRW1i
	75k9quTg2boFIoD5Jk1IL5/z0NhuR8+mR476V+lqK6MduKYqmv0nToIKlXXiI1kuhn/s1WjYizB
	Lr3mI0bovlSu40TWowQ6HOjQKzJjda5CHzy4g+agjcXP36I9BKAK0BOZCMYvsA+b2TQiqemsF4g
	WAzLoNBF6ECc5ebngGSs1Ve0a0ZtD2lcTiqn9salQgv3s/a05vFaxMi8HflIBXWM6kHAUzwfYkj
	Y/9wcZNVM7C14c
X-Received: by 2002:a05:6820:a289:20b0:71a:f794:49ab with SMTP id 006d021491bc7-73ac7115187mr12537399eaf.61.1798524021623;
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:21 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] mfd: tc3589x: Free the interrupt on probe failure and remove
Date: Tue, 29 Dec 2026 05:56:21 +0000
Message-ID: <20261229060013.3907266-7-oss.patchbox@gmail.com>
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

The conversion to devm_*() dropped the free_irq() calls but kept the
unmanaged request_threaded_irq(). When adding the child devices fails,
and on every unbind, the handler therefore stays installed while its
struct tc3589x is freed.

Request the interrupt with devm_request_threaded_irq(). It prints an
error itself, so drop the message.

Fixes: 1383e00f79a7 ("mfd: tc3589x: Use devm_*() functions")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested: after an unbind, /proc/interrupts still lists the interrupt
before, and no longer does with the patch.

 drivers/mfd/tc3589x.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/tc3589x.c b/drivers/mfd/tc3589x.c
index ca506c157bde..ae9e72f4f455 100644
--- a/drivers/mfd/tc3589x.c
+++ b/drivers/mfd/tc3589x.c
@@ -409,13 +409,12 @@ static int tc3589x_probe(struct i2c_client *i2c)
 	if (ret)
 		return ret;
 
-	ret = request_threaded_irq(tc3589x->i2c->irq, NULL, tc3589x_irq,
-				   IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
-				   "tc3589x", tc3589x);
-	if (ret) {
-		dev_err(tc3589x->dev, "failed to request IRQ: %d\n", ret);
+	ret = devm_request_threaded_irq(&i2c->dev, tc3589x->i2c->irq, NULL,
+					tc3589x_irq,
+					IRQF_TRIGGER_FALLING | IRQF_ONESHOT,
+					"tc3589x", tc3589x);
+	if (ret)
 		return ret;
-	}
 
 	ret = tc3589x_device_init(tc3589x);
 	if (ret) {
-- 
2.56.1

