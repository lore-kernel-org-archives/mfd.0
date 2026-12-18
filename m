Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607973;
	b=DXQ6IohlURnKjjS75FzfTSkCkehmgJroh2tZRiKl0TIvhpVlW2kjMAJV9vmwfM88ueQF
	 BbL5KH3nmJu1VsgmmJ5KpVGcnXvKm6U1FUguBXO3nQOlqlMRTd/rNVgjOsqtBM6NvEq13
	 wvSvA9FllrUxs5DaMZLnMgfJ9hVAibOK3O9+pnpVqyeF9V7w0KJUrNEMEuVyD6gUlp6Xs
	 f1/Ht1oRXtvyjk+SS9Nrae+2GDuH/Ud4MdPPd03HljsDvFjBnWrQa5+SDIrEFe04OgEpy
	 rYAQONQsyBFN8G2I3YCBamY8X3sgvmqd6dU6BkScKSMWEqWE3sc+kZshA/9Ms9Q9sqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XL1+bm3zh9CqL+csl2hYuSfu1gX0QY2SBBXTaIpI2d4=;
	b=wcTvH0w913elJeGs2RBzXbhNjc95dKQyKXAHvHk6Z5sTCKQzJZc5rbBF9krIwr0u4tyU
	 bhdrrhNZlbQ6jwEeMqjUVCE55zH8VfZXQgiGP2vNm7k6Uvuxh/nFie2PpRu3eLVpU0yB3
	 /oIXwy31HgQnnhXi27T27YCoSm1veMLOEUDIkiNfqbOEg0aUf6npFAwKZm6rzIU0zrixF
	 rIL2ITNxiLgLf70km4h5cyH5tShInYYePcww/36HNsff4VtkdNr0r818UImR4w/g0XpAR
	 JMEDe/YHXpXHQaW3Zx4MDJVjtVIbEX+9BLxSV7u/45IvxAwsWmBwIaygFiAXA4u4C/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4r0AYIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16A5606A681
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4r0AYIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09741F000DB;
	Fri, 18 Dec 2026 15:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607972;
	bh=XL1+bm3zh9CqL+csl2hYuSfu1gX0QY2SBBXTaIpI2d4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4r0AYItPkPlraqnvjH1N+7XxyT/Jk4rzcjaz8X9GuVpZe20VLIBUN2EjqnsnZAje
	 oUakvUkGLzjxpllD9zLFj6sa6y82NwM7ShF5s63CnWIms/mFGwIrr0sENPVKylMD6T
	 nAQIU9TMCXfOcgD2hBiTWte2z1SAU83HDvjqm+gw8GpDoWw6bvMoQFvHigayBQvMuO
	 Yd/0F3FO1e1t2tw3kMcC40Aot3bIQTg9lCq1xYjmSgZeQTVchisOAgosLtr0kdZbGQ
	 iHOWqWEGkaxhxcLFZJQT1RMBpWJnb7R0XGpsl70cq5KUXCGOF5Zx+38XbNZLOpkRdV
	 mrxL4WQp88i1w==
Message-ID: <sashiko-outbox-278032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/8] mfd: bq257xx: Add support for the Southchip
 SC8886/SC8886S
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Date: Fri, 18 Dec 2026 15:32:52 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("regulator: bq257xx: Add SC8886/SC8886S OTG voltage r..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218152022.1356=
1-1-jerrysteve1101@gmail.com
