Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796522035;
	b=T+JYUYEFjXGxuLvp0MDJeURqhv3butWTl9H5Kua/hxxCP7ziD9UM6EscHLXDZMYYPFNf
	 3sHeDVJiscQKuZeuklilyycWoVXoUr/nmANjE3s57xf99EuojIurUapDF5/nc6ibVurvu
	 XA33cLctYi/y2jZ133ok+kv51Ib5BSjIqWaIF+H/qkVxF8YpbbLdyXO1wntVKSrBZwIik
	 60bh5KwM3es2tV8NTvcx5CcYMBCWOWtl0HNMfl5gRqgcnQbeWOsIqoD85U/ZKSLL/frXy
	 qv1HIscx9uDnFp402D8WfsZYgJ92OHWNlhsOooEP5tE1X6zHlmzluZDlxWju5FdB6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522035;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9z1vDs8S+WSVdKry3jXKFNyKbJEC9ZJsH40PU3Uyats=;
	b=UPx60chyYv7AoPzBysgt2wIQksCTxNCcoWryYLRwqkz4fq9WficWHeEa8jMt8iR+NM/7
	 7TS3Be+f3uGRfMjyIVQyo6ygJItJTZA9QZUZQ3jh9TVJ8kduYRD92Iq6WM6X4eyeLzQNr
	 B+zM9tgAvHm6CJx0LScR2ser8D/P/6VRfFReGJLs16orlZStetHeh4ASVev/rGvwrkqiG
	 usvg+iiQB+PFTE172CkMA6/XQXN4yW/N5O8oENCQ7qRJxxriv6HUUiZDLlJBiMpN4rdS1
	 +lpbMQdXIweFh1JMexeU9jFzk6o/WYcviOgQBGHi9QPFOcZ1DU9J/0OcDCjaiwT2w+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuVe0u8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD227606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 01:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuVe0u8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D8301F0092B;
	Sun,  6 Dec 2026 01:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796522035;
	bh=9z1vDs8S+WSVdKry3jXKFNyKbJEC9ZJsH40PU3Uyats=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cuVe0u8BGV7SKVOZPcrcZfUM6PoeMQHQ9Adyf8gDrpRF0/tDDGl110P3d0KQn9TOF
	 YaFE/6zWqO6sTF4UjsQthaAcyAbYxd5sdmPpVRcvr7ZO58anYUc9/IOkB15XgqjaGg
	 vlSqLcSsMQ5rXoefNrl97EJCkyQoR/OPELnKsM2XYRZ8jSTgUvMOzlIhnT53jz3bl/
	 i4sqgoumoRyVgqF0l71NSEQsebxFtfl1I+alRoHCt8YLhnrjVLYr3P8Mfs3TXMbgSR
	 Yy3DON7l+irbLfncGRrDJRIcu77DMH6uIWPiolv6ITU82QzcDkAv1L3E0xIryuVXAK
	 ZKNA5Rp5XOkFA==
Message-ID: <sashiko-outbox-252043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: intel-lpss: Fix potential clock provider leaks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Xuechen" <202300460064@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
References: <20261206014238.3413239-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 01:53:54 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>=20
> Clock cleanup walks the parent chain with clk_unregister(), which
> does not free the separately allocated providers. It also misses the
> enable gate when divider registration fails before updating the chain
> head.
>=20
> Track each successful registration and use its matching destructor in
> reverse order. Export the fractional-divider destructor for modular
> LPSS users.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 4b45efe85263 ("mfd: Add support for Intel Sunrisepoint LPSS device=
s")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206014238.3413=
239-1-202300460064@mail.sdu.edu.cn?part=3D1
