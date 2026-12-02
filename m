Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227751;
	b=0o9F97uj5NX8kb8ba5KxG+JDYVywzCqwAyCRPV8JaFY+EWKV0tlWbffqjFtTqp/UQSLP
	 n2pRA5WckOcLTkGc7WARGiixQ39OuLGM4cLo6jpROoUiUTDnW1Lab+ZrRisLHgfxBRIJy
	 zO7yDNUpC01HHB2EJ61xTshYF0hDc7JN9vo/taaVLtO8eziQ039/Gvr9wvu5tnLuOX7BE
	 fnOxGWXlhQ1B1L6nM9rFokYVzNdhoWiiGzB5/1VKFPqAIgXt9lJP8mui+JIt+SAZSpdk3
	 P34ZFE+nZENI9SlO+E7XtJ6Eg8gZ2x9hBaKj0RfCaqfmDKEn5W5oy00kjBrsnEiPtmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=87yPT4XkUm1EC9H5a6KAboMsqnIURd/U5MlS2x5a8cY=;
	b=vVT14tL4iq5L6jvsYCYzkFZnovWqQsE7XHtaOGHoW7TWjyAlvL0I5y35bcYNuYFikqNx
	 gP+rtYkSn3tRNWnS2pSOpWgEbOD+iDe9uU0nU/IcDiqkL9VZJyWRb5M3bTjohh7l/tMN6
	 j8yleK3GmgdmNIkpM/4NrkaH4FkIM+QwAjKoJGD5fdgHMicB7n4zh6YcfoYFmTwZyxF42
	 geJlu9yhNPE2UP78peUkO+sYnj8ute38VDjOw8KHGOqCvUz19U/MlXrGpfLExwkwOszDO
	 T8357unVWhuwXU2eB1oWV+bMS2qfuWqTuGV12GcQ5ihqgDbzubkeDMbAw/66FaOfigg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isVYjznu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 463C4606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isVYjznu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AECD31F00896;
	Wed,  2 Dec 2026 16:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796227750;
	bh=87yPT4XkUm1EC9H5a6KAboMsqnIURd/U5MlS2x5a8cY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=isVYjznuudUtb1NjmfAMKZgD7uckkCR7ku9y9Pkk4Hf6UVX01wL7a69IpkDNytW0q
	 tm/0UdU2fSGkfHDO5J/Mh/HZ1wA+sZH77UiSHoTz6gplT4LhB1WlmpwbGBGQUFfZxZ
	 0lNuZ25PaPTqylymYDeQC5axFMTjoKDImn95UUeZwjUE10I0D/WGXkuBvW8IzfrWAo
	 W/ud8ijwdMhrpSV+wrnthDB3rp4nLy3gpYZhq+bG12YjROU83lZi7AR2RBgCveGXDP
	 xGmnWjL+Qtuv+qKeih4ArUNzdxSmVSonpvbXPq4Q5XshzpMAWUYzmpS5T39VeGKWru
	 lIx0PBVLZUoXw==
Message-ID: <sashiko-outbox-246194@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
Reply-To: sashiko-reviews@lists.linux.dev
To: "Markus Haberlander" <markus.haberlander@rosenberger.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:09:10 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> From: Markus Haberlander <markus.haberlander@rosenberger.com>
>=20
> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
>=20
> Match the board vendor and name.
>=20
> Tested on a conga-PA7 (board revision A.2, BIOS PA70R026): the core
> driver loads through its DMI alias and adds its GPIO, I2C and hwmon
> cells.
>=20
> Cc: stable@vger.kernel.org # 6.13.x
> Signed-off-by: Markus Haberlander <markus.haberlander@rosenberger.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-cgbc-conga=
-pa7-v3-1-5964985b95c3@rosenberger.com?part=3D1
