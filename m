Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348207;
	b=c8YQASIIs2V6CSEc5osF93vmjr1Dimxl5BIIZMOEDbHD1z9yyNid+a7UyYjfDYGrB0Fj
	 85CAJwu4NEhb3f1nvzO8DOVtdaKrAHQlCkaHv6VL/D505ahZC8xmQEI6FUCF13q/L3Yhs
	 6O/rj52NcW8wC5bRaQxOAGFW+e3Ny207Ai8+YP55jqjx8VZje7HqKLetQqjsrtglAoVzc
	 LliYHv9cSPHog6ammJSP8dnd2bE1PMk4iFNS1ejkpyajpOiBWLFYWJ6Ve9w4IhCbXGw6J
	 556EmN2kEt/BY6ncwaja7w9dmSEte8q8fbDqg0dSJ19Q0B0RtMOI7sHYtvWRSgx77zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348207;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=sBmp33GL/Qiwogd6CR5p/GyTQbPnRpAfH+OWf3m0AJk=;
	b=Ayg82OoVQXtfOLwDAgI0JylSmxePct07EPn938Zbmtu2h+txgHyGnlAospTx7ExP/d+w
	 smFRjWOVQMHcoYC3cYrZUGyC1dUo7dhBauJIPTE02JcNiWPzLOv9hbTaJkjVWf3YhwmG9
	 XKLRJ+3NH9l6cMdRR5tvW54b6GtTZVcwuuV5tU0qE64nkI28aftDL7zerYze56nFeQ1cl
	 DByM2R2gjNe7635ODZvw+IBzETLfH2fSB+ndYD5kCbtTUdTibHw/q/rvSqZZU2uohUHBi
	 xoS/dqE/BZ+AneY0CPHJ+WM+l4ycEFcz1Icu0J16upQxAQNhCH1YCXK5lxxUF15+fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kj9h9zVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B3D606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 01:36:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kj9h9zVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62181F00897;
	Fri,  4 Dec 2026 01:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796348206;
	bh=sBmp33GL/Qiwogd6CR5p/GyTQbPnRpAfH+OWf3m0AJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kj9h9zVoY98/pZOmTtw1gNk8Fa31z0qjec3AGGot3B0uzaOqxlIlZI71wcbyfQ5YK
	 TaC28+/5LoLqIE3WzcGypC/0Hs8Rh3RIr2s3GnN3bPDWy/CE052oCgHJVx/qnvn5cY
	 UxHveQbgYpaVG+VQLPtuX19N9GG1ejmJDHMU31JzhyGdxpvK3t35JaU4a5kQxE4V8p
	 NwU5kjiA+7nYwpNINsH5Xggv2EVgzC3hldP3zErr64xr7vmrZgebBkJv5sCx1aRgXZ
	 wQLb6YmuxAko4rAmIlRp03t92jweN9vrmPj4yYEjcdIMhFzyqQoIb5JjXzgPoTzApY
	 W9tFA+fHNuJdw==
Message-ID: <sashiko-outbox-248902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: cirrus,madera: Reference the SPI
 peripheral properties
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fabricio Akio" <fabricioakio@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
References: <20261203-madera-spi-props-v1-1-5a1d8e3d5289@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:36:46 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> From: Fabricio Akio <fabricioakio@gmail.com>
>=20
> The Madera codecs sit on SPI or I2C. On an SPI bus the node carries
> spi-max-frequency, which the schema rejects:
>=20
>   codec@0 (cirrus,cs47l35): Unevaluated properties are not allowed
>   ('spi-max-frequency' was unexpected)
>=20
> Reference spi-peripheral-props.yaml, as wlf,arizona.yaml does for the
> Arizona codecs.
>=20
> Fixes: 2cb80529811b ("mfd: madera: Move binding over to dtschema")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-madera-spi=
-props-v1-1-5a1d8e3d5289@gmail.com?part=3D1
