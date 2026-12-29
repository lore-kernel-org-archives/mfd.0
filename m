Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524028;
	b=mR8wpntS4djHbfXYbFXD9NpUv7lnKiDHzNhV2mPuYC9GUxeUnz9Du1V6dpjm0XWr2g7J
	 G6wCPqySH+OT+l6tkLoi9gpe4WeCAuBpeZAFlAyXG4obiAwx7p0xCN6N7D88fxvQ/wGlQ
	 puuD2GQWFBxh2W0as9mtkWXWNP4xUQxlwSITrFywXmwuwHqONR0RkjZPEA8zDb7FpXVNp
	 U7dqf2Q7NICIBS8mMyT/8Cjv99wrW5CPJhpQu1W/v92FwRVTffLz8JysR+D2H6w42OIHv
	 DK4IvyilQXMMtPCMKInfBN+jXnMREKSsv6FkL0plQlX5x3mx0sy78/Nk3Y3NAdQ6v2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
	b=lAwUt5Zx/2/VjbS4NZhxkoms3BFdGHqzf8hICWWtmaNqe+bFxs47Q/fSqN7CrVvXpFaF
	 rN4uASilq9oo0wxuKc5FTSQ7pPKcjePXBSTG2s9blhUCMqDgIf5B2E2QFOBjsXvP0r/ZJ
	 HX5seIPsFvMhvSnkEaR71erivGRwzTKo37mCzNZfz85M9K4GCygxXF/kc3Et/U+EL73wc
	 1ySuQhpOjBjyuuZlj67O585wRI4YCZ/wzqcdvTjkS5D9hnY5k2Sj2mZ3zmznhMrLLVdUf
	 vUa+rc/LblAl6pZ32Tj3EB/EI6AB2sKaZWc1B7z89vNmfI0bgUkUESyDDi7yPfL7v8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDjc67TO;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB7D606A68D
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB7D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDjc67TO
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-7206decfbc3so3442610eaf.2
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524027; x=1799128827; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=hDjc67TOAZY4WWO6IE4RYRBs6GRI0++1zf6HZhe431r/nzJZJ9XVHUkhDf+dghCZgV
         kotpsOUDMIVrhmC1PawK+Gan6i+82Fz8Ff3NM6bm6imGIPwU24xtIekYhQQlHa5uJrgm
         Jle0BlPO8pjFJ+Iv/RTXnQhkY24wT5zhREw5DeyBRymrQ/GpvE6WuDwS9uF/73arRag4
         BhgOgC5j2oRbsXz82uXe1mrrcofGz78INS/m3zD1tGR9FNs+9GrvEfUsoCCvmX1PPHTa
         5T8HH84yjKU7I0Gnp3XWZFe3l3woQMAXaC6lRx8O6zjWuRhsMnMr8vSHBU8GnqDdj2Vt
         ndpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524027; x=1799128827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=kF7blYner4HiQDFf7y+vrT+rLIc+60fxvoNwGLI1gaJBU+C0aqgK50N8t7w090gO3w
         ZKwFwzq66vhdveKA87phDJQpAcohvFhFQANgi87XUvc5divYtXo60+R9eCRZLXQt0/fQ
         RsTonPNc/V8uLp57yhbZRaV1yDshcPsnJjQd0Ggb+lXIu1YReaSutdb12Wai5EsQLvQb
         YDvBuuvptvVRgwuoU8sW/mkKxDYR4ChNovgGtamPoBcVaU1r6Ehd2U1Q64jHxb4KR0E9
         vfnJPAxXlVXlLceDeJvkiTZZNWVhrL8706/DMnI5erCEu+KBkFPGqYJ9FREr5oH1pnQN
         vYHw==
X-Forwarded-Encrypted: i=1; AL+hErEmoyDd5bZnOH+cOQxeh5lf26wxLjRpnjE6ZDQ5RgHz1BMlTkJXc8nuffEpV1/CqVwywco=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNlNCWpY5FYMmMyD/C9Jz8rdOLncneiCdEuVHaoVSFGPbNLtVT
	Ta4RMPswCGJVXCKp0E/aEY4+1x6WFSWMuj6EOMbbHV9rr0ChUKcKEQ9d
X-Gm-Gg: AZFdTZcqr35kP29hr8+3a8JchSdQsJJh7hCmT8Aq7GOBm7EDio0+Q9LKuoyXJHs6O80
	EAfd08gHLZtWw15JcazIljvZR4UEE+JCR3ToburFoA/fVOCt7Og/S4BhQAjhsyVxYEIkrtWuxpz
	BTMHAtmRTwDsamqIic6gu2pbys7yYQi/MhHMFIW2jWqe+L15qe9o+rfOM7H0RaLNJYmUuzgeiAK
	ccEPEwD4buoV/CSC4hea0Ev1UK3NfsZUtfuLIJ1mcybnhsTM1PIvJSANws2s6pytiuxnA15l6+c
	e69glNQlXoZ8uvETFAtNaLm9OSGI4hOAJZjJ9WnDuJdHF3dtgoAZvkAIN/0c1NotqlMqp8X/w5W
	P/rU/HJvAMkZwlyS2O0LO5AhE+ZQPWxpwgrEGlx2f2Kcx0fNzweKaYhzzPmF6+NW7q4QHK2Mkoi
	kno4syVsGH9cbPW9tVoXW4z2E7xky/K0lKTlhfRNaJcjZy17Yc0iM7uRxosyLtZdg/Gq2/gVIDj
	zhRPhV6ocMS88tsBfKzj5Y6a/7ZE4mHc4URJI/J/dgQxsiXaF3Y+RCywOhz0tkS/Zo4zP/mlxw7
	TPHQ/GK8kabRmSrINp3vO333Iyvs/JFVKnQieEFea9sU7uip2xDwORpEruog2m+KqmGWnDrJseV
	yDXhq3GeSjXDf92eqTPJ6qIdBy0pH84rcsConRX4SOy1mnsemU/xkAm9xlMEvIAMA6KrUm7Qs1x
	vO6a/ZhI4ceK39orrxcuupCIDARLQ+kQYJ2w==
X-Received: by 2002:a05:6820:858d:10b0:73a:6a0f:eef with SMTP id 006d021491bc7-73ac76d88cbmr11514024eaf.79.1798524026966;
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off and restart handlers
Date: Tue, 29 Dec 2026 05:56:24 +0000
Message-ID: <20261229060013.3907266-10-oss.patchbox@gmail.com>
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

rn5t618_i2c_probe() installs the power-off and restart handlers and then
calls rn5t618_irq_init(). When this fails, as it always does for an
RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
handlers still installed. After the module is unloaded, the next restart
calls into freed memory.

Set up the interrupt first.

Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with an RN5T618 that has an interrupt, and a second probe.
Before, the second probe triggers the "already registered" warning of
the notifier chain and prints "cannot register restart handler, -17".
With the patch it fails cleanly like the first one.

 drivers/mfd/rn5t618.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/rn5t618.c b/drivers/mfd/rn5t618.c
index d2f368b8c5bb..8785801e793d 100644
--- a/drivers/mfd/rn5t618.c
+++ b/drivers/mfd/rn5t618.c
@@ -213,6 +213,10 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = rn5t618_irq_init(priv);
+	if (ret)
+		return ret;
+
 	rn5t618_pm_power_off = i2c;
 	if (of_device_is_system_power_controller(i2c->dev.of_node)) {
 		if (!pm_power_off)
@@ -230,7 +234,7 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	return rn5t618_irq_init(priv);
+	return 0;
 }
 
 static void rn5t618_i2c_remove(struct i2c_client *i2c)
-- 
2.56.1

