Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822316;
	b=JLpPzPfBKCeR7KAj6CSGzcyPnY+zwoUNRGIqsVSvTWoLvYNL7jJffYjSs37O59ePtHBA
	 4I6qXiKjcnh9Y7SwW8yDI9rjZq7S9gSfgpm5qPfAu9pp7de7q1ed6IHGiYmUrqtvD7Cvm
	 vtM1rOWs4AQl5Vewtw0wuA6jrfDtWiMI41/MdKy9iyexGy2qqolSksbhX6WbU3p3dFyDf
	 IDSsg86LgCM/oP1/o2MIidF6cG+IiltJNi4V0e+Qg8Qj8rXgxeHUglLDcyaEQkp8v8cl4
	 7uofoHZpTPfxOYNblNhdN0K1QRrJp3b2j9+5CZVsAaOKLmK6yuX6uqddWtr8wfi2T4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ntug9q8gP1vUhQnC5IRAESR4fd8ilsFm5Pr42hGTLNI=;
	b=v57LzrHEH53CgBEa+eNSnGA+sVDlqP2t8h6v/m9W8bhfFQmy28+2IhH9F3kZVpKj05fi
	 I+Q/cjxQOusDc+Gz3YV6gGHINIccGkA91okGjjnvKkXcwn5+xlEMpqUEQRKx5tEle4/bq
	 p9hGEzzVg83kxSXd3+sVKEaM7ekxrTZMcWqjUaT5lqTClnVjesMa6sDax3qnXRHKC3u+g
	 PRPgHrTLYwFUvuvDoPhixc2gMvDKEX0+4ZP0EMFWAWhEfWOp0Cx1ItPY/ZbZ9X1G6rmyb
	 xMRvon/Bvsn25lvLvSNeGUQ7aBBJEmIASPb+OfieRyO0h5xIQItH0wKHA8F9yJzEb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov2xw3Rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99972606A31D
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 13:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov2xw3Rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A2E71F0092B;
	Wed,  9 Dec 2026 13:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822316;
	bh=Ntug9q8gP1vUhQnC5IRAESR4fd8ilsFm5Pr42hGTLNI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ov2xw3RggpVn/2jFrP4G7vtbJnVZt32D5lt9Y3U2WTe0oGmW7GptsN5bRInrekbrE
	 o11PANpVaJ4mhKdzfTL2XnHKg6XhpW6E5dXnEYcOliZwULvlAyGxs7fXcYI+CsXPj7
	 OLSLXN0mUoRtfka4VVUEvavnOxI6BTnNdRU2cV8zvIjTVYTWnADuiFfzF01Riro/nV
	 foD5RAxHG7FK/JICgyCry30p3tpYOSnNLfInnIzSmgjvsRZoioCoQjoPf8ogrZjPnd
	 QPuLJELlb8Q89sqxiP189CYL6346rZZeQIUjrf3bEG92jrGvfuNhfsliy3jixyT8jL
	 RtvutLnMl8KhQ==
Message-ID: <sashiko-outbox-258794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] mfd: Release PMIC IRQ domains on teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Wed, 09 Dec 2026 13:18:35 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209130439.4178=
606-1-liguangshuo@mail.sdu.edu.cn
