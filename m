Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960091;
	b=bxb/wG24C10g0XnPnvCHEnV83C9dU/Jhb1yaFcjc6KjlmnBLijHN27XeQuRUw9iKp/8+
	 zwOpXuxs8Dyt0wzYNB1AE8XZXBdbeuWZEDv9lT9jiHC7UlfuJ8plAXrFtPQsky4xAXkN7
	 9XtG26riKZMsgMApS1y1wy+E9eSWSc/yxQNnQ14aH2iwv/CUJWVSwUp376sqOFqAXkQmJ
	 bKgbdwCdz1GW7GfYaUBEEMFtZWyWJcpGC0mYiCix/kFbcfrsXY66TIgOEpGb8dY1xLP0v
	 8tYbBKO4+/CgZyavu/UGsk71euk7/waXbaJ5DuPaaHZAYBgqAnvJKavQ2dFijWPY5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vcD3VzmNoKwyTh2IBv1XN58tAA/EsD1awGmYB9NeYGg=;
	b=cHXG0dlnvGSJdxF2eMGEJ4c6Q+rD5zZsuAWXwNcFjgYNNtFsf0v/Af4+xG9bY2mNx4n2
	 2Y2hAr/8NLXEnfNqiKkkGx/SVTbkN48lPo4S7ItqtXXi7fcMl8WuKGxSgf1IZDgN7HCws
	 LiGYq9QkKR7YWG7UL7JPOirlf8WL/iTJ3nrFZyfHC2jco1SQF2PpxwnbZxj+4gVQin6zM
	 eCm7ekRIwF0CQrnlU3A84747RAzGKWctmPga1fTIFKS7Dj/tFbQ5rGwjdnm2QkS8ChSWq
	 409psVay40roGxeULRmlJdjb9jADFHI9PPis1omPeBt+JTF3fwD4RrF+mAEAXnUpXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFwjjw7f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8156D606A335
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 13:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VFwjjw7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D811F000C1;
	Sun, 29 Nov 2026 13:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960091;
	bh=vcD3VzmNoKwyTh2IBv1XN58tAA/EsD1awGmYB9NeYGg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VFwjjw7fmurb6W9RzFXaRy9nCTimtWEyFqrbmoOckkPZKcS3ClkK5tD5Ic78hIaEN
	 dURH8f8QEGKTecrskfeHL0FxvpJWV1piYLR7IaNyyymnWs+x9D0VulcJfJfutybLnp
	 +AGu3uxDCUpXqzWNAm8wlhLM3bfpILLU9kKsLfA1wi+7/50hkawD26d4ElUWrf7M+H
	 mKNZaOaVRM/6VZbWFSkWfuA0rqEkHgkkJA8sc9BjE9J4mO19OO/zxKf7MU5e9nvyjz
	 LMrMrGLJZW4iQX/EfRfUN+f8krF8rFf9wOLiAtlNPJzhFOLWWKJj5w5iOmMBFbVDh8
	 L3F6vg+cAkcbQ==
Message-ID: <sashiko-outbox-239649@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: max77843: Unregister the charger client on probe
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261129134416.1727318-1-haoxiang_li2024@163.com>
References: <20261129134416.1727318-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 13:48:10 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> max77843_chg_init() allocates a new i2c device but this
> device is not unregistered if something fails later.
> Add a goto label to unregister this device to prevent
> a potential resource leak.
>=20
> Fixes: c7f585fe46d8 ("mfd: max77843: Add max77843 MFD driver core driver")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129134416.1727=
318-1-haoxiang_li2024@163.com?part=3D1
