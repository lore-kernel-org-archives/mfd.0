Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=161.97.139.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540559;
	b=b+P3q+70g25M9r1D/I5uGiBIia7adGlNtYqGVMTr0SLNoiPkoiD9D/ih8vANvk/zvQh4
	 9mXLn0YQZSLGGOQoYghqrKm2e5M66m889cdrfDEDjU8tJmHgI81cfOwZGU8CzoVFzZq6T
	 imvDcn7sjukFfreRBko9YCX2r8ur6f/BJD9vpfCrTG0PoFHuE/lxe03xFc/jY/Gi8IgCN
	 lKOipJ7r2FiquJKzNMi6S9Wuv3RuoL5V91AQqG85uoSp4lmPfjU4Cq+1MuiIsTAeRZtMV
	 eQLZjSktxH3d9K1Qwk0SjyljKVetZLcFIXBKwt552RV3PINox3z4fosOyxCz9uAKzeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540559;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=;
	b=SjJK6b9wIFA/onbdL3Hb6SzClKXww/PIl701J2xIDds9sHEpHBOD8oO5lYNoRTz07vxf
	 bOZ62Gv701PoMtgTtScZ7i9rTEFgywp/nAA7ZJLZv2KgyoqCtAQFOGCFS8ZF4c4RhajLo
	 VotkS6LaLnccvIXFkTOB26F/coyCe2edpChIo0G+9DaszxdkMVl+p/j2F7RtPvrDFdWpi
	 lfLyjeaU0ksMXkDHVx4RsMqzd2/C6S9jXmjEJq7BLbTGAUyeh7303uhmi68p3fiFf0gfI
	 JifFNoAKBXeVAoCf12nkiC2ePCBNiWup2/t1UKFtfHltkUsmmNwQYyldYzPi/UhkBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=dx9A24BU;
	arc=none smtp.remote-ip=161.97.139.27
Received: from mail2.andi.de1.cc (vmd64148.contaboserver.net [161.97.139.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A5B606A31F
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 10:35:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=dx9A24BU
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by mail2.andi.de1.cc with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <andreas@kemnade.info>)
	id 1xiUYf-00000005TDn-03K9
	for mfd@lists.linux.dev;
	Tue, 29 Dec 2026 11:35:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=; t=1798540557; x=1799750157; 
	b=dx9A24BUs0BK+8kQ/EaE9iooVOXDVyhf2cNjXpq+N094w21jgusStg+hS+MqAv4/RdQSFJ8jThY
	jgq6+pzmkKDg+/bE4A6oY/lGQuPf64FrSObSkPKJwukBjh5KMSkci5u/4Du6Z0KayyuYopbCoI5jA
	H3+WPblzAZAkB47IHRLS9i1zufLWGmW7XfI+GrvjYmOjc6PyafwZFdzFwJuV928sVcUpF1ENjS3Tb
	Ts9f+dXphSyg3HdV2KtFLqDupOpnGR/OzCDaTXOCknwILCka0qDsiI+66v5jHS7lscLXNmrV9X/pQ
	v37hUABkKhYobql4Z/1d9VzcMHhqGqfBr7xg==;
Date: Tue, 29 Dec 2026 11:35:49 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off
 and restart handlers
Message-ID: <20261229113549.0a542f3a@kemnade.info>
In-Reply-To: <20261229060013.3907266-10-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-10-oss.patchbox@gmail.com>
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

On Tue, 29 Dec 2026 05:56:24 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> rn5t618_i2c_probe() installs the power-off and restart handlers and then
> calls rn5t618_irq_init(). When this fails, as it always does for an
> RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
> handlers still installed. After the module is unloaded, the next restart
> calls into freed memory.
> 
> Set up the interrupt first.
> 
What about using more modern hander registration, including devm variants?
There is devm_register_power_off_handler() and devm_register_restart_handler().

That will prevent the issue from reappearing if someone adds something and
does not change order of initialisation (not relevant here, but a different
story with the ntxec change in your other patch).

> Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with an RN5T618 that has an interrupt, and a second probe.

So you have access to a RN5T618? Then I would send some RFT patches to
improve support for that chip and enable common functionality between the RC5T619
and RN5T618. Then we could also reduce the irq_init() failures instead of
only handling them correctly.

Regards,
Andreas
