Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213551;
	b=Nrs9+f+YKbo8cYzkJtnsAI8erxWz1iJljpyyFDRz0pHj1naWL8AMgIY8fRbHblMrdvvK
	 Ls+z3suOXnhuv7OBG18Sc19NB+72vE7RnVcazwwdxsEWuLNsGeaVD9ZaXNZBtacx7NCgH
	 rBAaUmCfs66dsTrHO1ODAHwc7TwJZDaX6FlRZoz2/QrTNhpd64UoP4+KHFvq1/xxi04+k
	 O/5oFLgY4lBfiTC+zsARA1gs9zXS9WPBN9GZLfFIiOEUqXgEZ5K2k5fN1ee+9VTsuj9yx
	 JAldEF5bI5qiQuSqqQNzWLk+THTmLNTTRyUbx65FhXQpcgj3b2fqnAmUb9yZFBheXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213551;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=662oEa6RhWnMoPXNKVD4te0pofnw2+XC5B5rVy3E8OU=;
	b=3XbzoGz8LGJrodoab4j7buhV50lvPG+0QNwEIcQDl3UjywMTZ8qh/BrIPFlWiJgHDijM
	 1Vi4ElEl/KGZa8CuszI4m9rKhPt3nu03UDg+dxgyspsJpcvLnUCMvmWDNxYqCeeqTr+bV
	 RR3+RprsAwVt3BR7fJfRKpcZ5mD2Sk+FLq4UsxYzRE98xgQyOWDNZ2Fmeh+OjjtkLrZ/6
	 6zMk5ooittl9Z9aXUqSJGxvTMUkYMxZ29+YqquCFwNtJJin9pKp40LAzCbzs5DrVVlcb3
	 Q+bM4U3DSD0SdP7kB56uKbATTAWKDFTyUKTpSquTflYq94knkLUHWJ4WVz7O2l0/0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=yYUSBiIF;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945D9606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 12:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=yYUSBiIF
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xYjC6-000000048JC-2Tbl;
	Wed, 02 Dec 2026 13:12:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=662oEa6RhWnMoPXNKVD4te0pofnw2+XC5B5rVy3E8OU=; t=1796213538; x=1797423138; 
	b=yYUSBiIFkhJfkYwJV8CG89OARErgb5yY1u3Lm6p40QI+SixLHHY9vA+zXhux3ARar2iX03inr/Y
	OkJc6CM2TmiZAIy3rF9VpXrI2w/yXDkvVzFjMDCFRQSAy5nJIYJZ/cyVZn4lefILnCBD8aozw4GBC
	OHh6ent8K6k++LK0s3wsBzEpXLYkjZxbapqDVDy0Keqsl3i17u1pxPcx/D1+/bdQKUhTmzfVn1OIE
	8u3u/G0FRudeX3z2Zpjbl8JezlwGOahhLlOVLnvRpSws3l4UEv9EozAiIF3qEfhNQFCDeXNRuUKla
	uc/tipLcwXeMOBbYH6WE8AAQXtMMzj5AJQoA==;
Date: Wed, 2 Dec 2026 13:12:02 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: aaro.koskinen@iki.fi, khilman@baylibre.com, rogerq@kernel.org,
 tony@atomide.com, lee@kernel.org, gg@slimlogic.co.uk,
 sameo@linux.intel.com, grygorii.strashko@ti.com,
 linux-omap@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: twl6030: Fix potential stale IRQ data on removal
Message-ID: <20261202131202.529b502c@kemnade.info>
In-Reply-To: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
References: <20261202-561e10a4ba-mfd-twl6030@mail.sdu.edu.cn>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  2 Dec 2026 19:30:55 +0800
Guangshuo Li <liguangshuo@mail.sdu.edu.cn> wrote:

> The TWL6030 IRQ domain remains registered after its managed data is
> freed. The parent IRQ is also freed with a different dev_id from the one
> used at registration, leaving its handler installed.
> 
> Free the parent handler with the matching dev_id, dispose of the child
> IRQ mappings, and remove the domain after the children have been removed.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/mfd/twl6030-irq.c | 17 +++++++----------
>  1 file changed, 7 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/mfd/twl6030-irq.c b/drivers/mfd/twl6030-irq.c
> index 502b1542186b..ffe1b5d750e9 100644
> --- a/drivers/mfd/twl6030-irq.c
> +++ b/drivers/mfd/twl6030-irq.c
> @@ -364,18 +364,15 @@ int twl6030_init_irq(struct device *dev, int irq_num)
>  
>  void twl6030_exit_irq(void)
>  {
> +	unsigned int i;
> +
>  	if (twl6030_irq && twl6030_irq->twl_irq) {
>  		unregister_pm_notifier(&twl6030_irq->pm_nb);
> -		free_irq(twl6030_irq->twl_irq, NULL);
> -		/*
> -		 * TODO: IRQ domain and allocated nested IRQ descriptors
> -		 * should be freed somehow here. Now It can't be done, because
Can you point to the commit invalidating that note?

Regards,
Andreas
> -		 * child devices will not be deleted during removing of
> -		 * TWL Core driver and they will still contain allocated
> -		 * virt IRQs in their Resources tables.
> -		 * The same prevents us from using devm_request_threaded_irq()
> -		 * in this module.
> -		 */
> +		free_irq(twl6030_irq->twl_irq, twl6030_irq);
> +		for (i = 0; i < TWL6030_NR_IRQS; i++)
> +			irq_dispose_mapping(irq_find_mapping(twl6030_irq->irq_domain, i));
> +		irq_domain_remove(twl6030_irq->irq_domain);
> +		twl6030_irq = NULL;
>  	}
>  }
>  
> 
> base-commit: c787bea172f881c6589d61671840bafee8738488
> 

