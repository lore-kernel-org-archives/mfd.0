Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942340;
	b=bobMkxXhGQKXMtwGD2yGvfNWCeiUtXH94h7gmVL+U8Gh3uO4tUVznSI100NkVJjpNV6D
	 Xz0BDWRuQuEXw7nNtJsRRKBeJODNrvZuOFht6Tb8MFjqg/h0ESu5IWVCFKDp3upjA5lw9
	 U/V0wtjl4qOjgi3Qe/DRLa83FMkPA5sc5cXgMXEDu9kTRqoSGqeySBJoDXwYbKmu0+fpD
	 E5aRJNIsrphNFk/J4/11qyJ82LFI3FCyJODCEnshAXaDOojL+ybn62WtEJBSjoyyPsIsY
	 JtIyJP4To0zw4L6v4CxWL0y/nYG0Jz930Akqns1St1Asbk6KObfhkNiocOzfF1jSfIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942340;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=ihJM1j3NQIxPgzOVCj+8Thv4BthyidkVMts+HajNfPw=;
	b=BNVnkX9YthN8iVuiJALihGiGpWMNQQukIJc30nHSla6Mxtsv+ba6QliC9sgn/ErOIjaK
	 /5A05qUHCRjXWwdxXTupgT+xp9p9HeKGlNhZXQy4U6rmzMVydamq7TNbEQ7AIocpEgXca
	 hzuOWhP0lMELejLdU4mXDsbZTqI+8Va8FXCYMDPWMn7XWDRciHQgS4HHaJ0nKaKcmVevH
	 ZLxtsnChSN0hz0u2c8k7oAG9wCMOyDQwZF/sluVf6jjYmmykoxIgNUaauEnLHA0sKHamM
	 6lKZBVodDp/sSHMivWOtyFSwWGc6Zcj1X30M/OjEakqHuJb6MCP3+nIlO4lDS1p/r/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TIT21nuI;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B7606A693
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 12:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02B7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TIT21nuI
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d93220b;
	Tue, 22 Dec 2026 20:25:36 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 3/3] mfd: 88pm860x: Release the PM8607 IRQ domain on removal
Date: Tue, 22 Dec 2026 20:25:35 +0800
Message-ID: <20261222122535.1097224-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683367991.91509.17252115925689241520@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn> <20261209130439.4178606-4-liguangshuo@mail.sdu.edu.cn> <179683367991.91509.17252115925689241520@kernel.org>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db6da5903a1kunm20ec4cd41410d1
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQxoZVkNOHxhDQh5CHk1DSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=TIT21nuIx4a2Rrcib4Q5Ri+JDtZ9lsI2OYRKzPGAhpj6slfFKCYTfSx94uQ6YIV4L1wG9TsXXTI6oG5m2F8B6/E5Cgk/A029mFzdmfRQczp3GV6seMQzCqmGXk4FEG3M/Hd4JVRz5D/EboGuuss3MwYPp4Odn/W4FzqLz1WA86k=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=ihJM1j3NQIxPgzOVCj+8Thv4BthyidkVMts+HajNfPw=;
	h=date:mime-version:subject:message-id:from;

Hi Lee,

On Wed, Dec 16, 2026 at 12:40:00PM +0000, Lee Jones wrote:
> >  drivers/mfd/88pm860x-core.c             | 22 +++++++++++++++++++---
> >  drivers/power/supply/88pm860x_battery.c |  4 ++--
>
> Does this need to live in here?
>
> What happens if we split the patch?

The 88pm860x_battery change is a valid standalone fix on its own (its
dev_id 'info' is allocated on &pdev->dev while both threaded IRQs were
registered on chip->dev, unlike the other 88pm860x subdrivers).

However, the 88pm860x MFD teardown change depends on it at runtime when
the battery driver is bound: without it, mfd_remove_devices(chip->dev)
in pm860x_device_exit() does not free the battery IRQs before
irq_dispose_mapping() runs, because devres on chip->dev only runs after
pm860x_remove() returns. In v2 I split the battery fix out into patch
3/4 right before the MFD patch (4/4) so they are separate commits while
preserving the required merge order.

> If !chip->core_irq, this jumps to 'out' and returns 'ret' (which is 0
> from pm860x_bulk_write() / pm860x_bulk_read()), leaving
> 'chip->irq_domain' registered.  Shouldn't 'chip->core_irq' be checked
> before allocating IRQ descriptors and creating the domain, or does
> device_8607_init() ignore the return value of device_irq_init() anyway?

device_8607_init() checks 'if (ret < 0) goto out;' before registering
the regulators and other subdevices, so returning 0 when i2c->irq is
absent lets non-IRQ setups still register their subdevices. Checking
!i2c->irq before allocating descriptors and creating the domain avoids
leaving an unused domain registered, and in v2 I also tear down the
domain if request_threaded_irq() fails and use for (int i = 0; ...).

Best regards,
Guangshuo
