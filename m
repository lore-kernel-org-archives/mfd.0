Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151305;
	b=eVUmM6X36OxEy93fqWcbKyaBlW2HG5o+K3Il7iorVegfkfb5pP6teSV4sxvvKYPFTdnh
	 MGsGqmryD5byv0LLGGDQNtD0th70JdBAhFWL/qFEmosSBx6Oa6SEGmdwKrsGoI0nVbAUP
	 rBfOYyB84+dh1RvuUrjs5KGgkzVu+fQVJxC2tRj1Tvs2AKUaz/DsEKwk0ehcl1K4dO0/n
	 4MFg6qlaOr87h/0v/GkvrXDbH8Qebb62mSI6sgaA3BkmTGG8ScGiQ2/RUJWiN3ng4SfOh
	 si2gQDc7l8fecCo+9TJzUccC30veJ+c/2c8nChYgsvpTr48ZWN1yOSugFuOHB7Y+DYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151305;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=htH4d6RC6ZV9SPSgCjesCT51BtvbC0IO+3pPc/UMII4=;
	b=r+PG29FwzhkrYK7fm8QLsyFE5RwVhXoWzisLgoLaVuPEHS+dGqyWXGspFaOuUJ8UW6rV
	 DZTjG+1p/QyTnjyvXBjOTF0avVAhRANWeGQhs+lHvcC3nlvsP9+znzq90nK0f46h4QRiF
	 uLNmlN4hyCsOwrLf06AdltaJKQAPmwsi23CeG2vjNOQMTHxPR4AfleRsCg4SgWeG0bw5S
	 Z3Om0D4n2+rSV8Pp9do+fcz5+PKaYhkaltZ702cdcZnJEThvFlLGt+NDQ7FR245Y2BSpl
	 C09n3eizMUwJ2B/lDOPydV1bfjMsu2PGFMBiDotRWi85xI8IL7XL0y8F2DFoZglWTig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haEeFL1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA04606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 08:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haEeFL1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06DB81F00936;
	Sun, 13 Dec 2026 08:41:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151305;
	bh=htH4d6RC6ZV9SPSgCjesCT51BtvbC0IO+3pPc/UMII4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=haEeFL1M1Xoc9/N5hc1i3lpv7r+s3Ni//8BpFE8/3Ay1sso/OWrqrlGVMsimheITU
	 /C/xXaBuhLngOYqPlz11H4Uy5P2vW5XDCWfhzW7RfV77hZuRhIGcbgrveoZwELsS/l
	 4Oo5XyavcQ5Aeyi1BiziGA/NotrAdyreUa8yAehGKy2uFjkEAKXygle8GXr0MXGHoK
	 Ft7Z1Rb147O1WV4xfQ9AW7ovOoQaDfzIzenrAedMeIkvlfDyzO6xEbpVrH44n5A7tP
	 EXFdjGAcuNMeB2rZnALF/T9KGUH2W8twoHLJCDzzl8cEc+JsE2J5nv/qxG+BIDQG4G
	 aHRvpDmmLkiAg==
Message-ID: <sashiko-outbox-266441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: mfd: syscon: Add MediaTek MT6983 VLPCFG
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213-aries-syscon-v1-1-c0fb226016d3@yahoo.com>
References: <20261213-aries-syscon-v1-1-c0fb226016d3@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:41:44 +0000

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The VLPCFG block of the MT6983 (Dimensity 9000) contains, among other
> miscellaneous controls of the always-on VLP domain, the bus protection
> registers used by the power controller for the VCP domain.
>=20
> Add its compatible to the list of plain syscons.
>=20
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-sysc=
on-v1-1-c0fb226016d3@yahoo.com?part=3D1
