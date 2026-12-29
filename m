Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524025;
	b=eOUdXJfu5UfXkXSB+YxxUbP/DooY5VqReunH0tyxOhTTZdj75IDg/F5SRPhtmqu+v+F5
	 pt+qrE/WAtSNasIYeuTElBEeNiK67YycY2geSBzeDTvkQsml5Z4p5HpDOR3Tk81BPz4i0
	 waO8Yu3lQKw8SeFd03fxV4PHiGeeL/gWgZv7MFAaOQLhXIQQsfNycqpEy0214czDupSjJ
	 BBqfqaD9Mx60AMrWdnT6jIcO2sMsjdS9TUPfWup2ssDueecsIsYPH+g9iu7HMtZNk3+4/
	 OOc73oKePjBqt1QxPY6Bi7lc/jVJNgfUyWVNuXEp+jKXRBLChfTfbJyCRO2QG7XCChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
	b=H9nPt5hnKCNXg2IcCpdwY/61EBFuNqoTOyJ4L40+N2HI5h0wuKG8LYRICxeO5ID1RE3A
	 XRVfPnEOkapLX2jP21qXaQbfB8SLS4DtF+0ogfuLKHo7pq/wWtNjx2bQ8WC+HhST2GdYy
	 iCEwssv+TVrQsKTUiuKSNF4IbmtWbfPFFpp6h48yBLGHJbdiYn+9J47t+QA8f4FskM3L6
	 PnKU20tFOBRxblGYHI/zJldOPAacmNvkLlmXjdY7wcTqf9BdKpqX4RXJRZzOhxURP/DMG
	 J5Lj5ZCzzMeB8bymDfebq5OkVooXXan/goy42CM7AYi439VhtFgAr87exuGPiTHHEJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O378YFuZ;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29E5606A683
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29E5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O378YFuZ
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so3680722eaf.2
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 22:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524023; x=1799128823; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=O378YFuZ2JlgrvHv8vYAugiFLuR6iK25752b0oW9U4L0ERRcFgr6wf8o9d+nkQBfhd
         1anCF/I1ALo0Nac4S3ivAdfFPVjIeBbPybnL2owThEQJNoyYYjddPL7vQZ4o5mozZpFB
         D+MU2fOsSSFan2AXStPtnG5xDPgnMMcicon9yNwlReLcNvYRoqaAiMk/NQ/JA/69R7Li
         mwTvXYbhgh7Jr7JRXNxcnBWJEnDiskpPlhbZ4EbOo5YRjISsnruNlqkVtc5RqCY0SR6j
         kkRUHb5TH61X4sY/VUhPLJTAfoK9ApJnJpd52CIeXI9zlnaTQ49bbJeAe7cQ/9n94g5d
         GMtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524023; x=1799128823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h5rLhIEq75U03MGLc8NwKJClkt79/yVs2GfdeQB9qNM=;
        b=Opg67iRa33/AFBpFLWORMrakPrJ1NSq4yXyC2yFhQqTikKzXQ+i25wVtndnKZ7Qvha
         jPUQF/qDty085hhJttLlBPGB/UAT4nxQus2FqP5V6mrTds3F1vfTa0gumIbusxtYKGWD
         c8WfCrMc64Vs0G3Hi5Arr7OC1p8rSaRc2Pcpr339P1PrIgVDVEMFvGLQkYr74zh8UNEG
         ZsulKfxCAJKDeW3BdfwRfocoPBz+McQgMI9bilFXxOcnG+HddICaqFeqSvhBoNFLp93t
         +VRKAI3WBHIXAzuOZkBa4mBXn4Sn4QmoCtMoYUo/lLcvMkgy71K2ZMAZrqNw86wbgbXO
         +Ajw==
X-Forwarded-Encrypted: i=1; AL+hErG6qdST/NIyOWka2PuqXNNnnu6ucGOA6KKKy5mEw2YKWaResHmMDxfSQR8jE2DGfl0O5y0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEtazRm5hns1ltaMgm5YlDzIAlHTZwZFNj7IdBwffFa1TEtemBy
	0JGDp9YGTo33yqO/1wnwmOx3O8vPuDOBQvuCk5zxaCL3l+eTRVV0KoON
X-Gm-Gg: AZFdTZe5KGeHzndTwJarsrxVkSI+tWcU0JaiQv0jDlWRRXAHbWe6du4lwMZsd2jX5zx
	TV3tHPlnZ/bmDQ7purd9tHKmGpTXNXH5Tfk+aQl3Kepw8O0BGU6J4pQK2WzxthpGTMxIOywYt7S
	OmBwDKvrnTmxOV+pPo+zOjxYy+75bY0mahtOpXPrCBfMYvPB8oYa2d1EgmLkAriLh9YBP8vfB19
	giVsSglPPTNKS9oej/iY3XfWfURD8gvRMgN0BoqpJpJaOn6rdJiSwOGhksUfnluWVAGiu0ifvFt
	MReZPaJ4p1ZWYyP7K0AMEmJiFnr37iqu6oIFM0tolhyC6VuUvvWQEEeknRBZdovzZwExNgeudLz
	ceT9SFemlzlctX8RCOlgLAuD7tTi/uU2HO23mWrCOF4J6putfjgtKGbG/i5IR4ZZl2ikX883piE
	xo/V/7tgD8qt/3H4VcQf0JHaQxSsSukb05I0ebeetbXUw43SpvnEkqRoNDyQI8ipGi3nAJoCuPM
	Q8oKWkuOkY280Q1IvV848xEcbXHWFP8MkBSTt+pmcvVGq926p0TGicLxjsuHDeTmSOXavapK3gQ
	x9RMk4jhj2Q1aQmRv81iEtHf2jZGYNcxvG8yHhLxu1vaKnb0dC6dRZ4ifIhfefPCIkoE+1DxyTt
	g9rAP/JRoG643X4x9BgZo7PoezmHdOZ1TBGnHtLEx84Np01FKNfwLKOE7+iWB+W84z2dnPL6aWE
	2l6zqpwM/eERKFxVWv6rJ3DUgjqZQCLX99yQ==
X-Received: by 2002:a05:6820:60a:b0:71a:f390:ae61 with SMTP id 006d021491bc7-73ac807b35bmr14619094eaf.86.1798524023373;
        Mon, 28 Dec 2026 22:00:23 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:22 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/4] mfd: db8500-prcmu: Free the interrupt when the probe fails
Date: Tue, 29 Dec 2026 05:56:22 +0000
Message-ID: <20261229060013.3907266-8-oss.patchbox@gmail.com>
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

The PRCMU registers are mapped with devm_ioremap(), but the interrupt is
requested without devm. When adding a child device fails, for example
because the DT has no AB850x node, the registers are unmapped and the
handler that reads them stays installed.

Request the interrupt with devm_request_threaded_irq(), so that it is
freed before the registers are unmapped. It prints an error itself, so
drop the message.

Fixes: 05ec260edeca ("mfd: db8500-prcmu: update resource passing")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only (W=1, no new warnings). The driver only runs on a
db8500 SoC, which QEMU does not have.

 drivers/mfd/db8500-prcmu.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/db8500-prcmu.c b/drivers/mfd/db8500-prcmu.c
index 6672c55f2ebc..793da390ace0 100644
--- a/drivers/mfd/db8500-prcmu.c
+++ b/drivers/mfd/db8500-prcmu.c
@@ -3032,12 +3032,11 @@ static int db8500_prcmu_probe(struct platform_device *pdev)
 	if (irq <= 0)
 		return irq;
 
-	err = request_threaded_irq(irq, prcmu_irq_handler,
-	        prcmu_irq_thread_fn, IRQF_NO_SUSPEND, "prcmu", NULL);
-	if (err < 0) {
-		pr_err("prcmu: Failed to allocate IRQ_DB8500_PRCMU1.\n");
+	err = devm_request_threaded_irq(&pdev->dev, irq, prcmu_irq_handler,
+					prcmu_irq_thread_fn, IRQF_NO_SUSPEND,
+					"prcmu", NULL);
+	if (err < 0)
 		return err;
-	}
 
 	db8500_irq_init(np);
 
-- 
2.56.1

