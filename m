Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065506;
	b=gEN37GZYaZWJfb8wSD/Yk02KPy7SBb8993xbRpXznPJ3RZZUeqtZGRgTozQzKEKuq03Y
	 CFE90u7ZTTwVIonERPuM28O/RNcTycRZGfMwPC3xVVKQmK3Q3+ddPiUIT1HMg+orSifPm
	 F6fy3M0UXCu6FS8GBqSgNsZB1mEoIiGbcwoC6R3GtRk62bBuYXJdhIItvvLwb6yEsLv9A
	 nP0JcYh6J4aHM7d2qifXL25XMAFGTjh3BvSDTH6Hj1ZuZZRjwMeym6iVBhJSY0U7a+PSC
	 iblGA1ZsdApLSyNTprKB+6QY2oZ1i6lv5t3beUGHDNR889fCDx6veKxLbGkfWl9us1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
	b=orGI72dYZVUhRshbgnzU9QdLvd3xsFr902IhDzBLIWuY0CYBBQREhf+3ndbMZlkiAag/
	 8Bf6HVUkMzCdXcv8pjC5pMngq3NmARe4ZhdmkNntv0K3C/ZUBGuZsCADul5UTNqQGshnr
	 oJ268FObmSl0ld+fB+YjJ4Ao4+32DNiv//kANAluSdmKGF3HScbsUmQ1JdFXx4HmjIUG5
	 8MS3+XjHoHrqx2A3zBvcc0sBOBCn6Sot8LhoHWLzmLVJDzG4Ztz1jZTYv2ftVqsW+obLx
	 Qu+7ib2SsHv6AtnkdJ/kEmOLCpFaZ2pcEPzyFjGjmrBkeDxcpmdmjVXbAK+g3TfCUHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jx3MMIq8;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132F1606A681
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 08:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 132F1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jx3MMIq8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0481b35c9so9619945ad.0
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 00:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065505; x=1797670305; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=jx3MMIq8jlMgAYJA/O+v24Kdwrw9jjMAQ5smsTHVIW/fnsrS79IOCTSLQATEGEWbgH
         5+eCeQ8GgWR1HRwV5uYbbMczZ8HcZNnRhOG73ApetgCRAztLQATM68kO4dU1UA9F41i9
         XChn6ZZKPf9hU4npzBLNUpHiVbuoUuN7x/PZPRMgT++LEElqlkxV0vGeEKMBEojzCS2H
         aZb7rE7nqjqpuRSgGfBlPWp/GNEnD714uTUaUIkHcHBroNuqeDPCeSL1OqWe++/hyjRf
         SinQ6axbnPORvxDTk4goioRleJo1WTzwto51ZHCVbnEQ1L2WbKv2vdUGvxl8qgH8KPxj
         +qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065505; x=1797670305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pslJ9urWmV2BL4WSe7wwadVZBor2Dx4BVqA3zgXWWcM=;
        b=FOANxgA72x3KF9kVocVyMNSX3lIZpSZ9a5WZaXxog43F6rJEG/g6WPm8tcxvwNWuUa
         cxkgbGdHtaVQstx6diByxvOglWtz99jLtxVqU7Y/zW6NrTj1un9EtyjgFao/ENifxH2C
         7sh6x+9uaLhsVggLNfkMbLu8UVN8WV9Q9q1GVwiVW59OFirCEMVHd46J+OI5ker9XsgH
         zI95VfBqnUl41jqUI7Wv54oyPIKyBYhKndro91yr7lYbyiy3UdoT2OCV0tcB8QXzSlp0
         dB3A71mTYsWVPuCVEF1lyQQhsDkEUH6Jy2xvRZOW1/eynfURF86t/XNU6/9XUO3JDjpC
         6Rcg==
X-Forwarded-Encrypted: i=1; AL+hErG7gfX+EHT0U0YzpgrwwmbmAahIetXE/y19kCTIdSm9/X2hL99J5IihDML8MHaFZIaBGgY=@lists.linux.dev
X-Gm-Message-State: AB4q+uESNRLEq3S8Zot0cmYSAbqe8Es7rDJSvt2Y/wfutweKrwbdMe1z
	39M/0x0CBOfGN5AtQIIYSOAaHIdibuEzCY5AV93IbH3nAodVgg1uZxaM
X-Gm-Gg: AZFdTZeLDHX7dUZuWKktwFNIYUpZM36k8Oa+25e9fTtf4vhBwR5r31V0VsU3bxNPLpq
	cVypilWDgw70zE1aWl4YW2YPPVcyaJNs8jGZVC5tj8KycwnPaxdWbev6LOvLYLDs+9zdNHATj5w
	21qmJ2dU9nQdL4AeIg+X99eKcEqoan9KN0ADiVFGjJ4VX2WG9i7DOX0fKGfJnM9lKK5W9EM/2dO
	tjWdEvnZoX1AYYdfDUA2l9I1kmzR1WovBoG3Io6zRqZEPYKjogTvg+BH66r79xxneZ0unogqo3a
	kLV3Zv+I99bFKkJ/io7sh4tRW80FqXi30AYEIb3nNnty5WKwM1pn6apoj8FkjOndLfw2qHfGYM5
	fkV9HOf1X+SMseu6zXe1mZv5ijFVkjjwWQzkX8rEN9y3Es9jMo29U46J5I9qnZ/dAFPVE35Pa4K
	rS8FPBSnUNuoJ6VK8hFo0RYNDKmirX4FJk78ubjruAYM79voUjvBQ2rvPWiqni1v1eV6FUNQHQd
	WhHDlDj3qrdg9uciWdSAJRQjQkI7FBITpIZyehsXEqOOTcC0fMMgs3SW2ZTzLLra7o4OFB3jQp7
	1o983NHs6PwhAek+S/wMI1PHxrmKYlZTunhOIAcPAa9HtGu7xldk0yTR8LFzXIQ=
X-Received: by 2002:a17:902:f609:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f49f38930fmr8887115ad.2.1797065505411;
        Sat, 12 Dec 2026 00:51:45 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:44 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 2/3] mfd: hi6421-spmi-pmic: Use raw spinlock for regmap
Date: Sat, 12 Dec 2026 16:51:17 +0800
Message-ID: <20261212085118.67875-3-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The Hi6421v600 PMIC IRQ chip callbacks are invoked from genirq with the
interrupt descriptor raw spinlock held.  They perform read-modify-write
operations through the PMIC regmap, whose fast_io lock is a plain
spinlock_t.  On PREEMPT_RT that lock can sleep, so masking or unmasking
an IRQ from these callbacks is invalid.

Use a raw regmap lock so the atomic IRQ-chip path can safely serialize
register access.  The child IRQ driver is updated separately; the SPMI
controller transfer lock is made raw first to preserve an atomic-safe
lock hierarchy.

Fixes: 9bd9e0de1cf5 ("mfd: hi6421-spmi-pmic: move driver from staging")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mfd/hi6421-spmi-pmic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/hi6421-spmi-pmic.c b/drivers/mfd/hi6421-spmi-pmic.c
index c9c0c3d7011f..c8ed288d52a0 100644
--- a/drivers/mfd/hi6421-spmi-pmic.c
+++ b/drivers/mfd/hi6421-spmi-pmic.c
@@ -23,7 +23,8 @@ static const struct regmap_config regmap_config = {
 	.reg_bits	= 16,
 	.val_bits	= BITS_PER_BYTE,
 	.max_register	= 0xffff,
-	.fast_io	= true
+	.fast_io	= true,
+	.use_raw_spinlock = true,
 };
 
 static int hi6421_spmi_pmic_probe(struct spmi_device *sdev)
-- 
2.43.0

