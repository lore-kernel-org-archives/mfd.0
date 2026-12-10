Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900977;
	b=npndFCKLK0AYA3Cf5PWzVbyp+K1pBGO9MbtAi8F+kVbj8PB0tvPT4YS18HtABIYoloL2
	 XTe48JuY17+EuPWigXV3xwypUOllkg/M38YztnIdfViAkLXbUgza5z4ftQUbTPAAoWR65
	 m/UvODkcjQ5JcT8TnApV9G1L3ThC/4ZzroMpFG0YVxGZG6IfR14RRt9UpxkAeV7e0HziD
	 LcFHrsdREFqXW216I+z8oHN4IaS5kYml5emLKCVpI+S+kk12rx6cBv1J3SnHKG878APSy
	 97q7dMe6LK9Z3ap1kzvc18sOi1gUbimHm9xMv+ZjaXZxtNhvT950MtBeGc9XfqzPDkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=it29L4Bu7SBcMiZSQBgcmWEHaO+r2YNL0i4jcXSQYq4=;
	b=nC8Mao5LtFTHhJEhxIkH/GilQ3JZfSHU4kgY8YzjHGZSRyFTGkJnFoIgJolbXUDCqPos
	 wjFS9y5DCvejjbXeHf0hZWRDlp6jcEEDWAoaa0RIDTxp3yNn/7pDId0HvFObQKOIbc9o6
	 sxOzsj9a0YFUItR6I0pN3IqR398vtao56pVZbpUN8xulOu8IrZCk4RJRYjhOFc7umMRPS
	 K8400S4tOPt88J14zpFAPFmEutOOob7dst4+6cNlLxfXwjcgNIJw//BwPQdDzUTjHYIzM
	 Zg1UopjjJ0WknC+2cY+3n/5PhFrGhUD7RDTS2Fk/SgfIH6KwSdkpihkaCDYiRk5wljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=dylIM6vx;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D08E606A6A1
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 11:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D08E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=dylIM6vx
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlVMt0DTnz5B100;
	Thu, 10 Dec 2026 19:09:30 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796900970;
	bh=l9I/nlVYTKd8tvU7BADfKC08V1IFWzNRNnkOI09rZSQ=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=dylIM6vxtHYwMUBvBrDlW2hW+zkF9+lNMTWE7qNyJX5LEBjDS9LVmwNnKSFhRznG4
	 rlwNORuMIXadaFAIX4rrIudQoOeijOpPdGhnfNwuBRWcOrSRqJI5uRVN0ecPTcZSCU
	 AA3QCSBVyrJpVZ818SgM2DNJF6pZf6sD/SA28c+im+ujoqowW051rMDv+wNhaea8MJ
	 b8tt0+JQMcSSTkuH72DN6myPpzZ4VoG5/rfZPXANMlEarkeBM+q/z/A/geZPc9NXlJ
	 QBidW8xNcfzmQ86LYE5cws9JlQlWNKo3R5JDAWD5NdUkZDoXWvLIvJD3jLedvLrc/P
	 reuZe+tengw1w==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BAB9LS6018701;
	Thu, 10 Dec 2026 19:09:21 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 19:09:24 +0800 (CST)
X-Zmail-TransId: 2afb6b1a8864ed6-dbd1a
X-Mailer: Zmail v1.0
Message-ID: <202612101909243706oJaEMkw0xhXtL7Ab3Y1h@zte.com.cn>
In-Reply-To: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
References: 20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn
Date: Thu, 10 Dec 2026 19:09:24 +0800 (CST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <lee@kernel.org>, <mfd@lists.linux.dev>
Cc: <tony@atomide.com>, <linux-omap@vger.kernel.org>,
        <support.opensource@diasemi.com>, <patches@opensource.cirrus.com>,
        <ckeepax@opensource.cirrus.com>, <alexander.sverdlin@siemens.com>,
        <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYzIDMvM10gbWZkOiBkYTkwNTI6IEJhbGFuY2UgdGhlIHBhcmVudCBJUlEgd2FrZSByZWZlcmVuY2U=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BAB9LS6018701
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 10 Dec 2026 19:09:30 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A886A.000/4jlVMt0DTnz5B100

From: Shao Mingyin <shao.mingyin@zte.com.cn>

da9052_irq_init() enables wake on the chip IRQ before requesting ADC_EOM.
The error path and da9052_irq_exit() leave a successful wake enable
unbalanced, so the IRQ retains its wake reference after probe failure
or device removal.

Enable wake after requesting ADC_EOM, and record whether the enable
succeeded. Drop that reference before tearing down the parent IRQ
chip. The device can still probe when wake is unavailable.

Fixes: ed05be56643e ("mfd: da9052: Register ability of device to cause a wake-up interrupt")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v3:
- Assign the result of enable_irq_wake() directly and add a comment (Lee).
- Add a blank line before regmap_del_irq_chip() (Lee).

Previous version: https://lore.kernel.org/all/20261127121741073W2BoV0DVn2BMW3wTrqImO@zte.com.cn/

Build-tested on Linux-next next-20261204 with GCC 8.4.1 for x86_64.

 drivers/mfd/da9052-irq.c          | 12 ++++++++++--
 include/linux/mfd/da9052/da9052.h |  1 +
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/da9052-irq.c b/drivers/mfd/da9052-irq.c
index abbdbf0337e2..4d5832218c63 100644
--- a/drivers/mfd/da9052-irq.c
+++ b/drivers/mfd/da9052-irq.c
@@ -259,8 +259,6 @@ int da9052_irq_init(struct da9052 *da9052)
 		goto regmap_err;
 	}
 
-	enable_irq_wake(da9052->chip_irq);
-
 	ret = da9052_request_irq(da9052, DA9052_IRQ_ADC_EOM, "adc-irq",
 			    da9052_auxadc_irq, da9052);
 
@@ -269,6 +267,13 @@ int da9052_irq_init(struct da9052 *da9052)
 		goto request_irq_err;
 	}
 
+	/*
+	 * Wake is optional: some parent irqchips reject the request, so a
+	 * failure here must not fail the probe. Remember whether the
+	 * reference was taken so it can be dropped again.
+	 */
+	da9052->irq_wake_enabled = !enable_irq_wake(da9052->chip_irq);
+
 	return 0;
 
 request_irq_err:
@@ -281,6 +286,9 @@ int da9052_irq_init(struct da9052 *da9052)
 int da9052_irq_exit(struct da9052 *da9052)
 {
 	da9052_free_irq(da9052, DA9052_IRQ_ADC_EOM, da9052);
+	if (da9052->irq_wake_enabled)
+		disable_irq_wake(da9052->chip_irq);
+
 	regmap_del_irq_chip(da9052->chip_irq, da9052->irq_data);
 
 	return 0;
diff --git a/include/linux/mfd/da9052/da9052.h b/include/linux/mfd/da9052/da9052.h
index 9cb2fc2938ce..ba155de6bf24 100644
--- a/include/linux/mfd/da9052/da9052.h
+++ b/include/linux/mfd/da9052/da9052.h
@@ -92,6 +92,7 @@ struct da9052 {
 	u8 chip_id;
 
 	int chip_irq;
+	bool irq_wake_enabled;
 
 	int fault_log;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
