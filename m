Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821486;
	b=s6v2cnkbm15ZazsN3FYzIXaGPU9ek/zbwtkg+8QULY8NN7CGNJKKC9ybtlGnN4u0uF/i
	 24Lk0Qr/0pyi7/DfuyDJ8tYLWzRxTZBtLAT318fAhtiW/7UZiBQPb+pEZy6GAJJyKb4Bp
	 NfFRhq9WleSMBXZjwnmSO1iS2OzCUu3pDbWRJWwTNOOouctZdwXw3mSAzJOJYYCI6BLiN
	 7UU3uHs7Vzvlh+aGySMbHaGL2yvAvOncZrJBPpGmZW0t5qmFkWJaXpXUNVKT1baWLFVie
	 DRWxO61VcuOtea72scIeYHjY5iiBs6zEiYbt23SKv6tg/Bh7umeaO2Sg7pccDWPxxtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=rFZqlz5AVDhz8BI1c6ORvSX3NWsLFkCRPlu3JQWm7BE=;
	b=HKZhJv4ONNW9IPTtlTQ9qEsh+J6N1RU8j/BxflWUxJOQWkFxC7NYMnq0I7Ahai/H5oeH
	 N/5ag+HSld/eSINGO8mQpd9MAJqSBVKsONLlYMbay1ZJ1roAIiCWuLb0+c54FmYP5pB31
	 cv22GWsaVm8Ex55DxWpqTcAoWDfbIOnAmmz781jdr3ZUzhNWs4mZFeg+toOshYKuA6wni
	 Wjmig7opzCHTeYPY0ZjnXYDnP6CFqIbnymyCKSrwcUv9G+azyStrKkXuLymmebvBXO1ZS
	 U2LrVIraoj65ppHGO9vJYw7rkqeDRNcLbgMLE9ALH8zeC1B/1Y/9ovZVZqFeVZIVQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A9Egck5g;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0FE606A336
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 13:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=A9Egck5g
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7051213b7;
	Wed, 9 Dec 2026 21:04:40 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/3] mfd: Release PMIC IRQ domains on teardown
Date: Wed,  9 Dec 2026 21:04:36 +0800
Message-ID: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa25ae7f55703a1kunme981c2a548c9f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkkaVk9ITRhPTxhKGEtLQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=A9Egck5g9zWM6mjDFVD4QJlzyypQwyQVObUN33QNBjk6ZZWLi40nYMJj/lzjAu/B2jthE3Tw8e3kjTzHP7bwEmxcaiCBrcyeLZsWFTLEQuFDu0AP9ODkYovow61CPqVJCJvfZbiPlO0auR6d/weZHtGj6xjy8A/TbKDjuUdE/cE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=rFZqlz5AVDhz8BI1c6ORvSX3NWsLFkCRPlu3JQWm7BE=;
	h=date:mime-version:subject:message-id:from;

The MAX8925, MAX8998 and 88PM860x drivers can leave IRQ domains
registered after the chip data is released. Dispose of the mappings
before removing each domain. The 88PM860x change also ties the
battery IRQs to the child device so they are freed before teardown.

I built the affected objects for arm64 with W=1. No hardware testing.

Guangshuo Li (3):
  mfd: max8925: Release the IRQ domain on probe failure and removal
  mfd: max8998: Remove the IRQ domain on probe failure
  mfd: 88pm860x: Release the PM8607 IRQ domain on removal

 drivers/mfd/88pm860x-core.c             | 22 ++++++++++++++---
 drivers/mfd/max8925-core.c              | 33 +++++++++++++++++--------
 drivers/mfd/max8925-i2c.c               | 18 ++++++++++----
 drivers/mfd/max8998-irq.c               | 22 ++++++++++++++---
 drivers/mfd/max8998.c                   |  5 +++-
 drivers/power/supply/88pm860x_battery.c |  4 +--
 include/linux/mfd/88pm860x.h            |  1 +
 include/linux/mfd/max8925.h             |  1 +
 8 files changed, 82 insertions(+), 24 deletions(-)


base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
