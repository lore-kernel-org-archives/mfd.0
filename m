Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977924;
	b=y7wqFChTE9zfNW4NK7MCj4fHBEpFawxV4TJxSDsEtj7Lp2gLKPn2suhdTV1HwpuZagNd
	 RV5DfQ2lE1XhTPcZKstdtTKp+MIe7d+SMQl0tNna+4yUQhcgVw2BffEPMwAaK5B3lZdGS
	 4sbl3+20JvsqvQ+07X0DCy1l7jmL9vIYpPRRSpy1ufv+I3BUQ8MnZqZhrb4M1+H4oHYUZ
	 lH7JjIC6cMpSgVxlz66FkC0zwSZzT7egFluvAyZg1aRPUEJgpiqi2uCJoxbt/HDLd/UEt
	 9rWd6m8L0ALmPeUMeXMgPRbPw6xoki6fQeH+R5z6EWSm+r3J4RwsmeBHnIOOzetoeOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
	b=cNL+XcGQVXk7USpcRUGOEkwxMtp2p3whEgSKe4JJrGpMSALsjZ+eHGd/hIJgbIyYpBtS
	 7Gz79ERwmBwH5Y3XqRQwgepHAAfNj9SBKfwF9HZfiw4PwpzP2PbaVpgMNn0ADuAvHXvpf
	 a6KlierPPOjhcfSCrBjx9XYVWYO57Nxr7lDwBllUoR2aziWXt3OCP1szSM5omz5RAyTzG
	 O2mZbsbfa6U6LYqp4VW18lhjiVfgQ+I8Lslj0++vNRG9hI452GNZHQgsq43Ap7SCw4FrN
	 XBVMXZaP67hRypx3GFt+GwaUjnPNwX/2O64RIoCUJvahSYD6SkdMcPlNockoFwFiWIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdYB3du3;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEBB606A32D
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 18:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdYB3du3
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso18211127a12.0
        for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 10:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977923; x=1796582723; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
        b=OdYB3du3+l3WCKvs9CtRRLnVi9F7nxZg9vqmx2aUC31gNT/SbVAfVsd/gmv/TfuIwq
         hyD1yeytFbxrDPaQ+1aJbyvjQ+kNAI1/rZ1Ckqyg8WWjrFSNP52ocPHe8xRpQfmdRiOr
         TVJmU5FmXDYn0Lh3y9ZGraJWEUm6EOknZgMlM9YXGjMfK0us1TmrI+j+/s7ai8jazFAR
         Zzs8tP6S2YB69IHwsdkZW+U4nL5bpYo+Lq3nof33ExZyBW3fwiGzNbi3jj+wMbcN/khs
         6IjufLQZKo+DbACXL86Dx8nfdrW90Sq3twc3PElIEre4f1OljXPit+BtUxbdSGaeS4mZ
         3WOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977923; x=1796582723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
        b=nQNh563IYRk2vkgDFC8obZ/Ru4GJb7HsqxMjThrAKIIAxkkcLqgtseZvGX9u9PpNcS
         HORuIpIrTziDQj0SJTRcLLa0HT+Qo0UvlwWqUWtRbMR2WW19Xs9OckQCKyIsvveIosS/
         l+k12HbywwBiCGg3713219jZ94YHu3kG53cs7L/g/3U6RPEYxDuZtUhI3pySpYq76094
         STALv0I9xkp0tghRTG1tFk2spWyQWCFexHmvgUvskJ4G0HHSp/JxIVIQX75RdImPPL81
         D5V3fyPR4/RMCOE5+fQeDhBFr+U6ByYcP0QZwU+ENDS4PBkltT5774p8f+pa/inYcZPm
         w3ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGMjBHsA8flKUaHILhMGcC2baLTllsnyP5Bh5qdz7PT4n1O/fxqlFJHcofnjBKymQnDK4I=@lists.linux.dev
X-Gm-Message-State: APuU4Z83x2EW7TCSqhX4q9SfBdNrbpzQYyL1K+thlFhpymiGm95RoqVz
	paPWG7aTvE+1Aewpp7fuHfa/e/j08Tzpa4ZK3g9Itg5PDnoWW5MJfDRj
X-Gm-Gg: AZFdTZfzfYerjCoFnD09WDyBisyDLtNiHoqwkyte0ZZCison71cxzK0NVKTh6chItqp
	XjTzmxfM7Bh2RHVKRCQwB5sC2Z/h1vxc8zg+1Fmtu77RwUBFWksq1prjubgpmEKNX4LdDeaGdSo
	bDuATcXE9HZjyq4AcMM+GdJ/teSuQY9Trig9MXKJmfC2tJiPVY36ZSzCBb7nBM6dVAO7GsogBoY
	1amE+6fwdEpUkoTwvaGDRbuDHTrhgdIVxd/0CmAhKGtaA1l/M4iGp5ScyujUiI5H85XuRq39Sbc
	5OswvhUrxvEwMqUR0ANJEsmEq8UnjGdm3FofZeGbn+VpDtu6T4qOzphoc8dXzwnhe+AR5kWs7mO
	16TcxJBEXMWxcDOBipoz7YrHHNycDHA8mPitmWbhqIMdc1lvWYaThB/GKFNTtN+jDEz2f25Lj68
	iHesgVb5V4pRRy7Bvfq5YqrGu3oiCXa7ofvTXyv7ZNI0OD1tgadAAqdUbV9/ZUejgv9d9J22YuT
	SztOn3c1iK3RpgWdG6Xwg8AGEA1WF7oqWN/BwnpHiM2BpTFFFnycBMwIjysnzrDfGjrhF5T/uQ8
	rMW7PtbH/QC+Pvw22ax9hfyqfJ7AfLc4wWjO1z9Gz3XdeJ4e/qD3C+l2xIn0GH0mLa19XKW8SoM
	ioP27T8w6Sg==
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1361084766b.13.1795977922749;
        Sun, 29 Nov 2026 10:45:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 3/3] mfd: asus-transformer-ec: Convert to devm_kzalloc_obj()
Date: Sun, 29 Nov 2026 20:44:54 +0200
Message-ID: <20261129184454.183355-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

Convert use of devm_kzalloc() into devm_kzalloc_obj().

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/asus-transformer-ec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/asus-transformer-ec.c b/drivers/mfd/asus-transformer-ec.c
index e74c617e97668..9e65ccf9b65be 100644
--- a/drivers/mfd/asus-transformer-ec.c
+++ b/drivers/mfd/asus-transformer-ec.c
@@ -368,7 +368,7 @@ static struct i2c_client *devm_asus_dockram_get(struct device *dev)
 	if (ret)
 		return ERR_PTR(ret);
 
-	ddata = devm_kzalloc(&dockram->dev, sizeof(*ddata), GFP_KERNEL);
+	ddata = devm_kzalloc_obj(&dockram->dev, struct dockram_ec_data);
 	if (!ddata)
 		return ERR_PTR(-ENOMEM);
 
@@ -421,7 +421,7 @@ static int asus_ec_probe(struct i2c_client *client)
 		return dev_err_probe(dev, -ENXIO,
 			"I2C bus is missing required SMBus block mode support\n");
 
-	ddata = devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
+	ddata = devm_kzalloc_obj(dev, struct asus_ec_data);
 	if (!ddata)
 		return -ENOMEM;
 
-- 
2.53.0

