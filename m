Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906627;
	b=NvxgsDet1f12ywGYBizBIVz0tSTQRHfOzBTXQYqyBbqn3mpaD0qw5Q5flDLtJ7prB2Ib
	 kgnvyLVd8Sae0CDW1MH/LM8XBVFOksZ+nVoUBd2Gcu9DbcVx6kuYSyd4OyIb3YkO0La/o
	 ZEDaZ+EYvUsZ8C8WQNAooJhGmtptYijdHGJdarVLBlY0FbEMCA9JO+Yf2E5Wc2emNMq5l
	 b5zd7ETKva29e9i/ot7qYVgQLVq7Ekxpieqk1bMia32O9t1f98Yma0pg3COUVpbm3Q7LK
	 X7oMIbkqKf2da0g/Qykh6e7U0JZnhDkF690K+qPeOUpGp+PVwBdb6S5VZK2Cr3iR7Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906627;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=wOZrxeVStya+igWIptccyprufdVvnsuMIbkmWjz5DYc=;
	b=R4jk1WeVxEi8Y3NSUJAytOijeO7kNmK2oho13SDAjsdqIfccse9Ow1G7/Mfm8+Kijh6p
	 i8L/NrtQe60T7lZGTOjj7NdAzKFws0xDCE6c7OJmrWklSqk4o68NEKnv89EaCcrW8e2yA
	 i+lL3Yp5srkrT1G3PDvRgYmUpOojSihEAYbTzFLe4RcTWRznBRYCwVkCxNxppjA1ocIva
	 8BLkPGNaAEWIZ9u+yeICh/e9FTloKyxgquv7XrD106rYa3Fao9WYulyYaAxRG3nkog4LQ
	 aqgSW7oboIi72bs/jytZu3kkkLNoaPk5Zd2QclZ9Tfptwevk3R8lq3pIoWp2vHOeL4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RPcjENxj;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A717606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=RPcjENxj
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 707699a48;
	Thu, 10 Dec 2026 20:43:42 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: andreas@kemnade.info
Cc: aaro.koskinen@iki.fi,
	khilman@baylibre.com,
	rogerq@kernel.org,
	tony@atomide.com,
	lee@kernel.org,
	gg@slimlogic.co.uk,
	sameo@linux.intel.com,
	grygorii.strashko@ti.com,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Date: Thu, 10 Dec 2026 20:43:41 +0800
Message-ID: <20261210124341.149796-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202131202.529b502c@kemnade.info>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn> <20261202131202.529b502c@kemnade.info>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffb1d5b03a1kunm99193cd79325f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB4YVhgYQk1LQx8YH0wYS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=RPcjENxjLB//vwEuD0EHfyodWvpxn06G4s6HXb1uGHVD8jREay2Gpbv7itWSvQlXFDNNvhmZpAybYiW8mJgBPMfLsGfDIg7lVBU341Lt4U+jorRd/0BWI+E/10Qvj/Py/4JdiWVB8uVWtIsVL5jN+JfMct+iN/pAAohSHNOnQoM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=wOZrxeVStya+igWIptccyprufdVvnsuMIbkmWjz5DYc=;
	h=date:mime-version:subject:message-id:from;

Hi Andreas,

> Can you point to the commit invalidating that note?

Yes, it's c7a29ed399bb ("mfd: twl-core: Clear twl_priv pointer on
teardown and probe failure"). It added of_platform_depopulate() and,
for TWL6030, mfd_remove_devices() before twl6030_exit_irq() in
twl_remove().

I should have mentioned that dependency in the commit message.
I'll include it in v2 and move the loop variable into the for
statement as Lee suggested.

Thanks,
Guangshuo
