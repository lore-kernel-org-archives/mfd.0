Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537331;
	b=qYgHuBh0RUpe8gLn1vqVk9Ykj2I3EF2LJgKD+ZCiEgo8bXiZ5+KFFILp0TTKSB+vtITT
	 m3ON6hVJp4CE+ZO3KwOS7I+LhxVsyRJOLmIlzthh4g7GIhWqumxcWS8f2NkxwYeuYHjDT
	 +8NLhpVszZOAV8pQDGYSuF0KuPg9jWKhDKzbVnYquZkZ5vWMLw6AH4gmdMJU+aVx2FVJX
	 kfWzBSKQXJVK03vrMKRN/BiJFPh5vP7eNc31vsY0EMUSRiFumk/8v6LXqw+7eyZ5SdDts
	 4S4PcIddh3+oI9sfagfouGL/kPDq0T8nNNSlI39TfMRz6Mh6ybRSbk97KXWD5eTbmxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537331;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=;
	b=C8obWXCWZL99xsYmPzbaqNtjc8c3aammpkCM4LTqc0kmQ/7d4B22RuankNX/W7vzp75H
	 wIt/ORyj1XeO6zpQ+XdlDi0WWcFqdHzje/rihwQSk5XMFQgU+MbqbiWs4FUTEoKMYbk0h
	 a9bTYFt65X8iq1uj4wHeQlPXqPcde27cXvbUKU6KNyuGfVILehJ/GtPDmRGf1tgLj+YoA
	 DRb9xGupjMrXqnF5bQCfD9pDmenCGgxlkLGNEjAHQZn2lJxoMuZukGK0OuyE23fTY/Lca
	 XA+d/jsRgDnFJnPkVRHoKZCBu7cdgMqvx6/QnJkzTVwemsCqUQpQb+PRrL25pYLtOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b="F/caz4hO";
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF50A606A682
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 09:42:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF50A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=F/caz4hO
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiTia-00000005T2A-0XSC
	for mfd@lists.linux.dev;
	Tue, 29 Dec 2026 10:42:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=bvSh7ZVIr8T3LSDvMRv7XanqpGpVQiKdcgkmyNokpI4=; t=1798537328; x=1799746928; 
	b=F/caz4hOUTZZ37sGQMWdqhmPO5/tTdEU8gqJCAZHj9acUJYuK0Sc/vr2VD+TD9u+IktgOYovbR2
	MMuuOFq7Qr5gCVcmXp5Oh6C2zBFOWuDtTyr4iCuVL4d/AOxHoutf2xw3dZGyAOB5AtGDvkOdKcfbs
	cQpZ8AoGompQtDq9pXqTbe/xidLaTtvV3xXkHhR9PH+EP06PxfrV7CmYLoO56G6DOBXwF80QczXCb
	ZoAEl9BT9jc7o6EW0vlkfdj8JeCO07RfNi7AakzXyITBUZuav0kVol1iN1dxhHbqLvIo+5i1qFbNc
	5f7E+pGnGdOoL/vH7qbWNlysujo5nZypWysg==;
Date: Tue, 29 Dec 2026 10:42:00 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: ntxec: Register the restart handler after the
 subdevices
Message-ID: <20261229104200.339850af@kemnade.info>
In-Reply-To: <20261229060013.3907266-9-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-9-oss.patchbox@gmail.com>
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

On Tue, 29 Dec 2026 05:56:23 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> ntxec_probe() installs the power-off and restart handlers and then adds
> the subdevices. When adding them fails, the probe returns an error with
> the handlers still installed. They use the I2C client, and with a module
> also its code, which may both be gone when the system restarts.
> 
> Add the subdevices first. Nothing can fail after the handlers then.
> 
With your patch installed, the system might just power off without any
handlers called, if adding subdevices fails. Please add an explanation why
that is better.
 
> Fixes: eceae5839306 ("mfd: Add base driver for Netronix embedded controller")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with a test-only kprobe that makes adding the cells fail, and a
> second probe. Before, it finds the handlers of the first one:
> 
>   notifier callback ntxec_restart already registered
>   ntxec 0-0043: Failed to register restart handler: -17
> 
> With the patch neither message appears.
> 
>  drivers/mfd/ntxec.c | 18 ++++++++++--------
>  1 file changed, 10 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/mfd/ntxec.c b/drivers/mfd/ntxec.c
> index 4521f38ec256..32cc6c1cf26b 100644
> --- a/drivers/mfd/ntxec.c
> +++ b/drivers/mfd/ntxec.c
> @@ -199,6 +199,15 @@ static int ntxec_probe(struct i2c_client *client)
>  	dev_info(ec->dev,
>  		 "Netronix embedded controller version %04x detected.\n", version);
>  
> +	i2c_set_clientdata(client, ec);
> +
> +	res = devm_mfd_add_devices(ec->dev, PLATFORM_DEVID_NONE,
> +				   subdevs, n_subdevs, NULL, 0, NULL);
> +	if (res) {
> +		dev_err(ec->dev, "Failed to add subdevices: %d\n", res);
> +		return res;
> +	}
> +
>  	if (of_device_is_system_power_controller(ec->dev->of_node)) {
>  		/*
>  		 * Set the 'powerkeep' bit. This is necessary on some boards

And the following i2c transfer will not be executed if adding devices fails,
leading to system power off, making things harder to debug. Why do you prevent
executing it in such cases?

Regards,
Andreas
