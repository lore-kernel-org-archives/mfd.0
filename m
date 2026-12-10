Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873675;
	b=IeIfOe+egm8DzwmJze5igRJQWa74O2hPjn6Mfb7VueUX9GOzTl0JoMT0PobHtOYOJYJG
	 rFM57n3l8EeBROnS7pkqo6nUdSyX/SYKVPKNA7WXCsjvb8X8Xt4q/qOEa/kYZUzqzgGnO
	 2yRBZnuOxDvPZ5OFnw+kxeJpKzq/6sul3I5YgMmfO7qbInSmGbxjaIw+m0nUknx020kTW
	 xNvE1NvtLDojigMbD+qu2FdqljBoHDvQEqrtk74lIecw38cqO6qdHnSVJy7YpspVVRNHD
	 Pb334Q9r1Vnq4TwITAHW+bWU/14ZcvO1Cyo2dnHXJHjpsosiwYmpUBlQQhYPlpdZSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fR2JfDQ5C2lEYmL0+jB5wqokYaM3cpywLnVE5aDtYG8=;
	b=gwzrDN/7CWg+YxEyBq0wMKooz33D63Zzm7s0lcttUqzfs7OxCLkExStg54NnEWJ8NHdi
	 RZkLafr6NCxXcLN0E4CdVxZ5jSp7LDBUttGkOb6r30nhKMBJLq9Hl9Rjc2fVfhFVu92QF
	 ta0vfAQwfbw5DccmnyyegrSqilZX7NlSnunMjU5iWpI3W4CpXnD3rla8VbSNxUNKmuJdB
	 fLms3ZmLP1pEhYOc/r55Cv1rKfImszOCVu6Cbmf1a1iEVcaJvref5SMjpGDCcJ/LDOCgw
	 1mUIexwCcgtCxAQaJuT/wM7GDQBvJG5fU8nMLZbhsWuLZvo1XSNalx001NO0Kh08vHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nba6ARw9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A318E606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 03:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nba6ARw9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B02F1F00A04;
	Thu, 10 Dec 2026 03:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873675;
	bh=fR2JfDQ5C2lEYmL0+jB5wqokYaM3cpywLnVE5aDtYG8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nba6ARw9w9Ph7tI3RVIOtMqPn4jYP1FsgG7HHY0N3isp+i6rteWgmkvwdLdAHoXhs
	 KhwD6IQtsuFbBzMz9F82yF0HPWAsbU4Zs08HaPrtAwu88836PtUU0Fi4kXHwL/PrSl
	 wSYQDv5Rp0205yLut8RxwF++3WMoWKZ4iDJpJJoXluYYOqItCIsM/dcE0b9ij2pCBO
	 XlgRrtw9Q9QNxbgyDmQkLuXXwt2bBRL/wCxg17oT4PXNLMbYflKgjDzFookoxmPMhI
	 NhB9cZ9+h73z62fJNdBYwHiDuttZcNdKmXY92dEduzwNGA258L04COuk1+dJsuE8xy
	 sXWYn4GyWNUkQ==
Message-ID: <sashiko-outbox-260087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: lp8788: Free IRQ with the registered dev_id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Runyu Xiao" <runyu.xiao@seu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
References: <20261210032111.360429-1-runyu.xiao@seu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:34:34 +0000

> lp8788_irq_init() passes the struct lp8788_irq_data pointer (irqd) as
> the dev_id cookie to request_threaded_irq() and stores it as host_data
> on the IRQ domain. However, lp8788_irq_exit() calls free_irq(lp->irq,
> lp->irqdm), passing the struct irq_domain pointer instead of irqd.
>=20
> Because the dev_id cookie does not match, free_irq() warns about freeing
> an already-free IRQ and leaves the threaded IRQ handler active while
> lp8788_remove() or the mfd_add_devices() error path in lp8788_probe()
> destroys the IRQ domain and devres frees irqd, regmap, and lp. A
> subsequent interrupt can then cause a use-after-free in
> lp8788_irq_handler().
>=20
> Pass lp->irqdm->host_data (with a NULL check on lp->irqdm) to free_irq()
> so the handler is properly unregistered and synchronized before removing
> the IRQ domain.
>=20
> Fixes: eea6b7cc53aa ("mfd: Add lp8788 mfd driver")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Siying Cheng <chengsiying@seu.edu.cn>
> Signed-off-by: Siying Cheng <chengsiying@seu.edu.cn>
> Co-developed-by: Xiaohan Li <xiaohan-li@foxmail.com>
> Signed-off-by: Xiaohan Li <xiaohan-li@foxmail.com>
> Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032111.3604=
29-1-runyu.xiao@seu.edu.cn?part=3D1
