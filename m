Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942336;
	b=zp1Aprx/sbPjqMJMGhs31HPtlWgNupGriagqeiO2i6NS2e34lHyTXS4VDsw2oZA4Y2zt
	 UTdgUAyRQECswAE7Pvq6jbJc0pSibU72r7FEK2yAgoJLO4IFLe/6WFoPdVvlg4BvMlrWo
	 fQyMGhnd7RM3IRhZ9PAfLzPmW3Qq2sQiUgAeIHb8BOHQLSZEp0QNvcwyYPvRF2ywnUrx/
	 i9Bliy4Xf5zRIU3oSHApzGQEEsvxpl2B8ttaqUV8+2rujiUzhgyCkSbZeD8fpicQO7GDB
	 DlOAHViEdYWXbA3hjNIJKNOkE1B5If5nHiOE/SUtsaPJl/Zzo8WlXvgawfvyuhljx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942336;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=K+sdWRHe32+iyXGmoW2ILtycUGYgLPKgux9y2sYh9pM=;
	b=qWGCwvYw2Cjo4E+M8JktDvs3KQga3sVVb8xlMd1N7k0pdOFJf6Oetn9jxLd2xxl3DN4m
	 cVb3V+C87820HpA/VG9O0GlRWr4da1NKhy9r01Ex4KxDOLN/9ncPBn2paYNEB5L+hlM2r
	 9k2N42ISMDoCqWdh5sE4741ndyh+V/mCAMbcI7517Jj7QCJbrDzLq6rPouAOlUAGfFOaS
	 InlmeN+etIsrDsgGWYPqXBaK2T+3B+4ZgfrJj9z2VKppIPKBrr0sPmx7TkYjTumi42NqM
	 0vDsvst3dlAuoxvogjV5ZPbA4tAKzDZX+48dBURSG4LARedfhVeKizQIZvd6QPXdU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T0ObfSPW;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E862760A2624
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E862760A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=T0ObfSPW
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d93259f;
	Tue, 22 Dec 2026 20:25:32 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH 2/3] mfd: max8998: Remove the IRQ domain on probe failure
Date: Tue, 22 Dec 2026 20:25:31 +0800
Message-ID: <20261222122531.1097187-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179683366169.91509.3381528416179640476@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn> <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn> <179683366169.91509.3381528416179640476@kernel.org>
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
X-HM-Tid: 0aa29db6cca203a1kunmc688bad21410c4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkkdVkpKSB9OTUlCGRkeTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=T0ObfSPWCM3z4w4MF2ymLHGb9YU2QQHxLDJnO7DpS9WUsbRc9mHtmGpyc8/Z/4ThGBaFWnsoPJaAEJi7BBHol97rb1mEK+Hj3QdPqra+MRk0zsm3cDisreh7Qs0ZteO+0rLXPFQjX5hvO/dAdLtrv+ct2r+m/VodFpC4TU+RMPw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=K+sdWRHe32+iyXGmoW2ILtycUGYgLPKgux9y2sYh9pM=;
	h=date:mime-version:subject:message-id:from;

Hi Lee,

On Wed, Dec 16, 2026 at 12:38:03PM +0000, Lee Jones wrote:
> > +	for (i = 0; i < MAX8998_IRQ_NR; i++)
>
> Same here.
[...]
> If requesting 'max8998->ono' fails, why is an error logged with dev_err()
> whilst still returning 0?  Either treat this as a fatal error, clean up
> and return 'ret', or downgrade the message to dev_warn() if it is
> genuinely optional.

Thanks for pointing this out.

I checked the in-tree DTs and found that exynos4210-universal_c210.dts
assigns <&gpx2 7> to both gpio-keys (power-key) and pmic@66's second
interrupt (ono), while max8998 requests max8998->ono without IRQF_SHARED.
Making that failure fatal could break core regulator registration if
gpio-keys claims the line first, so in v2 I kept ono optional and
downgraded the message to dev_warn(), along with moving the loop counter
into for (int i = 0; ...).

Best regards,
Guangshuo
