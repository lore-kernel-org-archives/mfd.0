Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152496;
	b=2BmObZoCsizErLpTjegJ8cvyA44JvgQe4z1mFTSabBpzjlPBmUqP4c2jokmpukIfi0NG
	 hI/pNYe3ePkoAedqNd7xrGcKvnWzodM3evodnCO9Q3xhDrD1InREK3g3rCk5uHxWv3tY3
	 Ob8VUeuMetW7C+1CtNVKy/YvDSZPWfyAe7Wp32GsyPEYFg4q3Z+/ItfgpjWXH9bA2PXFP
	 YMDRqhcULSko0aWUOa607C32xyCsxefMr1u63cTFsEgOk5KE1OixVxqcaHISiSBDUj5OU
	 LYDcR5Vm+NzRekiKxPfjvHGHLnV4xYhZMnJh4vNIB/qASNiIsL12EAovnSNb0KD85Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V64wfu7yaa4EhcJq/p+ENWmZywNcOm3jOqrAoaR3P9M=;
	b=BEouzqXSIZJQUHe7oem5wDxNqAx1+Q9GzwLsA1qmJfk08UqU/9aog/130/YUCaUQKdpX
	 sSkPgB+EQE0xcZqL/s+q7Bi53taPFLBhENq/zOQWYX+TNsB78EYrhB7Qad0vfS7Su6fPQ
	 bzpq3KfG+AAJzSqZFUpLOjh7nnp0cckgx+76cC12mBDg0thHCNfCMu5QnqZArgZCMLFTB
	 nEa/Dv3qs6P2gMujXIZzUWpIEQNzefwPVBz/RfhMYMINM+dueqryn9/ocu8cFsQRThA6H
	 09RsW2thixp6nMCOvT4mXa7N6Q/Ta+fLNasIv7Yi7cHHoZEAfvRulgxZZ2y/ql8Ff6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUjG1DoB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143E0606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 09:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUjG1DoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC541F00936;
	Sun, 13 Dec 2026 09:01:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152495;
	bh=V64wfu7yaa4EhcJq/p+ENWmZywNcOm3jOqrAoaR3P9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUjG1DoBM4v12NIGXdj/0pcq7W1mFAf8JO3l3qGAE9KKZn8whRhO7wx8Z7UARNATY
	 LVCdLA2T4cYancW3CLeDYr/d55zXW9FxjwUD6RR/MoOOihhdAlv8Pi8VPiX7ltSaVU
	 2VL95lGc3/OkniDBsdz5MAS7/TaOew8SUw43SkphTHLkr32Xw7wJoSByxn2m46CP9o
	 4yJSBwtqoTZGofWXyRx6B/nLturDgkLXESyrwVIToG0slYmPLQHzRkFDDmCm4Y1Lel
	 CDnGJ9jbW5nQaQ9rVNKw+u+0a+t3hiEAAqRWvYPzuoL0YY2LhUG+rvRcNMVu9OhxVE
	 b6hPISfLX/XIg==
Message-ID: <sashiko-outbox-266514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] mfd: stmpe: Disable regulators on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <haoranwangsec@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <179715196167.11240.9292514264951889089@mail.zgclab.edu.cn>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
 <179715196167.11240.9292514264951889089@mail.zgclab.edu.cn>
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
Date: Sun, 13 Dec 2026 09:01:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: stmpe: unused vcc and vio fields left in struct stmpe
--

commit 77e106ca830aff62523b719191397c2d99b0a6fd
Author: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

mfd: stmpe: Disable regulators on probe failure

This commit registers a devm action to disable the optional vcc and vio
regulators in stmpe_probe() once enabled, and removes the manual
regulator_disable() calls from stmpe_remove().

> diff --git a/drivers/mfd/stmpe.c b/drivers/mfd/stmpe.c
> index 89c1c8deadc61..c5a6e5a157298 100644
> --- a/drivers/mfd/stmpe.c
> +++ b/drivers/mfd/stmpe.c

[ ... ]

> @@ -1408,14 +1413,28 @@ int stmpe_probe(struct stmpe_client_info *ci, enu=
m stmpe_partnum partnum)
>  	stmpe->vcc =3D devm_regulator_get_optional(ci->dev, "vcc");
>  	if (!IS_ERR(stmpe->vcc)) {
>  		ret =3D regulator_enable(stmpe->vcc);
> -		if (ret)
> +		if (ret) {
>  			dev_warn(ci->dev, "failed to enable VCC supply\n");
> +		} else {
> +			ret =3D devm_add_action_or_reset(ci->dev,
> +						       stmpe_disable_regulator,
> +						       stmpe->vcc);
> +			if (ret)
> +				return ret;
> +		}
>  	}
>  	stmpe->vio =3D devm_regulator_get_optional(ci->dev, "vio");
>  	if (!IS_ERR(stmpe->vio)) {
>  		ret =3D regulator_enable(stmpe->vio);
> -		if (ret)
> +		if (ret) {
>  			dev_warn(ci->dev, "failed to enable VIO supply\n");
> +		} else {
> +			ret =3D devm_add_action_or_reset(ci->dev,
> +						       stmpe_disable_regulator,
> +						       stmpe->vio);
> +			if (ret)
> +				return ret;
> +		}
>  	}

[Severity: Low]
Are stmpe->vcc and stmpe->vio still needed in struct stmpe?

With the manual regulator_disable() calls removed from stmpe_remove(),
nothing reads stmpe->vcc or stmpe->vio outside stmpe_probe().  Using a
local struct regulator pointer in stmpe_probe() would allow dropping both
fields and their kernel-doc comments from include/linux/mfd/stmpe.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179715196167.11240.=
9292514264951889089@mail.zgclab.edu.cn?part=3D1
