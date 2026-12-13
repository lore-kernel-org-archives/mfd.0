Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197138;
	b=giizr3xEzbJcBGWbmIswDwr4S8lncbM82zaKZkE2qocrSwwZ/inSIYHGs6FRwl4WlFoo
	 A8+8fsCkwSVhHCle2PpNS0Gt6pIbpNiqWhHfHfyng/+mREgq3ALuZVb1DxwtTY9plECiZ
	 QW/QrFBX8Hy25fyh6eYLScdCY5siO5jkh203mwbL4LowhrPTvdHQ/vmSazSz+3FkIAhag
	 sCs01mgEOWOwX+NxRRSLy7fNLZt3RcZ8LZMkAW3V3FPmxUsHyviegVP5Ofm3OW4w/ws1c
	 l6Vw0G0U09eQj9pp3hqLVJx21STtdLHnKEZXVOEkkA4M9hk6bmYUE4SaKcrwKf3KyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qCX8NJ4tKrg7kdTfg+fgMf5Rxk5RglGpRTlocpEJHlE=;
	b=p8FLjn2xp+bEm3gPw3w4P2t15uDLcX4Lj9X3smRDz4fHOqGOJjR2cWn5DJBZksZGlacy
	 UeVqWOOACZSu3oIwu2sE7fPIbtFTYG+nDMKfiB5lDW3vP4ffkKC/hc4q2Xzg2n0ZR69Hm
	 H5w8y/VfypRTJGEGEB2g68hljbjvCUJ5Am/prjx4tKTm5rYfmJbeMZfzmtMXpBZG3QB8e
	 BqYpr2/VLgI/x3etguep/kGqsNZmzXsIK1hKAhsQMBy1QtaXYncPZqLk62AfnmM632nG7
	 vmgFHDTiBZVc699odF8CEEHurcRqjlCBBx70jDmHNR+TzZNq7gjQb/u+JMXIQ3AsxRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIZu5PDc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628AC606A31D
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 21:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIZu5PDc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9BD1F01562;
	Sun, 13 Dec 2026 21:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197137;
	bh=qCX8NJ4tKrg7kdTfg+fgMf5Rxk5RglGpRTlocpEJHlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IIZu5PDcLTrBilpdxzJznMrNufinNIcsRwGyAwUlMmU56/LQpGUKmZ3zOqqfmAGTv
	 PNWY33pNpS8x0XvdXzuACzIH0eMNXCVuZLYnEBZgnVAhi9AGAHM4dkXe+rGoYkO+pO
	 LwVhv5whTS0GF467wkz2RBh4wZQLhD8CXUrtn6Wm2BOmVMOwBOan6tM6EKPBbkxCQh
	 VhHmvoRTP2E3ENCUk6WYQNeR/PCe8wxsCAhjmNtbUelAmxsfTMrworKAnnmiaY4Cnw
	 4YjLcrPg8TVS8nLpWs/NPq1CneHFBamshIrHNJT9IcehvQ4mmK8h4QEA40h9YLckCK
	 3IDpvy1vfjr1Q==
Message-ID: <sashiko-outbox-267282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: mc13xxx: Use unified device property API
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Kurz" <akurz@blala.de>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261213211446.14641-1-akurz@blala.de>
References: <20261213211446.14641-1-akurz@blala.de>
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
Date: Sun, 13 Dec 2026 21:25:37 +0000

> Replace OF-specific API calls with the unified device property variants
> and drop the CONFIG_OF-guard that was required for OF-specific API calls.
>=20
> Signed-off-by: Alexander Kurz <akurz@blala.de>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213211446.1464=
1-1-akurz@blala.de?part=3D1
