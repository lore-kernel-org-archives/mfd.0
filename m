Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278767;
	b=O78cM+wl2TPp/Ubk451oaoe3rSHgiLw3dH40RtLJg9wlY6Z6WYBjWw2cPBiKUWygYbus
	 4x1OtJ6V9xnSIjmgnFwp0oPt3re9zhdUJ023h2t8uOCq/rcx0J/eQ0JR4K0Qyl4beFimK
	 RtRvq11AcCQMycXNJeLasohpg3Ppi7CTcgsuPmexAcM7sG1ZdWpfx3ldOZPPPd3vrGC5s
	 5vHqjQa+3MBX8NElg/J2EvlW6PKtvRIRJFoN2JM4jk7UJ9DWNmOuZ8TbVI5wR80gHaMS/
	 gqTUbzhEA4KW+066j6gzYdehOJA35/JwIDT38Vicer8ehWHQx7DuMYG2r/u0DDVaNVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278767;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=hCfwpi0t5PTNkmrJlROR9jhwMYmU61cLjprHnV/bCog=;
	b=X7P9A6IjQEkvKMMLUHIhbNqOA5vzNxGGmnDV2h1pKDZUag1m7bmmo70oMGWVf8HjWhWQ
	 Y9slH3e4XUScgPgIl8fKc+VX8q0FLYSDzJ0HRyo9nWYrhHCk9B/4+r7m+QFV75/6zqv9b
	 +7FtVvOvXkpdvqjEeF7sJ5EG4hNMlpqBwIYx9feMEhcIh5I9csn468HndakvD45EuSf/S
	 OFq18Ghw3LqrABv9cphHFDnZG7ZlWfw9vAoZ5IlMkQrAVkdCo9wfTR/niZptDV9rHIuXN
	 5F0hG2t3lrhcrjyJtIWhdyE/Fz0dj6eHCcyrKhQGUz0BalEGXamyYF5dL1rQIHa5G5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Go62UUDt;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90133606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 06:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90133606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Go62UUDt
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56ef0eb01;
	Thu, 3 Dec 2026 14:19:20 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: lee@kernel.org,
	aaro.koskinen@iki.fi,
	andreas@kemnade.info,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	j-keerthy@ti.com
Cc: mfd@lists.linux.dev,
	linux-omap@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH v2 0/2] mfd: Remove LP873x and TPS65218 child devices on teardown
Date: Thu,  3 Dec 2026 14:19:17 +0800
Message-Id: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
References: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa23a8eb4f403a2kunm1d28153d4f1e10
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSx5IVklCTRpJQk5NTENMH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Go62UUDtfLDwNbmbSniVBYVfxwjQsu98jzvKMN3oA0k//ytJ9XV/lv0vFa3VxzfLbcbv0gRmhooErpItAsy4gnHmOtxCY5EfP+1x5r2rbQ6YpCupuJ52c17yXJ++V09tGYhk5Lh5FK9Upy5+OxTsBv0xCe4Deol30+zAv163GZI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=hCfwpi0t5PTNkmrJlROR9jhwMYmU61cLjprHnV/bCog=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Pair child device registration with removal in the LP873x and TPS65218
drivers.

---
Changes in v2:
- Return directly from devm_mfd_add_devices() in both probes.
- Correct the TPS65218 Fixes tag.

Tian Xuechen (2):
  mfd: lp873x: Remove the child devices on unbind
  mfd: tps65218: Fix potential use-after-free by child devices

 drivers/mfd/lp873x.c   | 7 +++----
 drivers/mfd/tps65218.c | 9 ++++-----
 2 files changed, 7 insertions(+), 9 deletions(-)

base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
