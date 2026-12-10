Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908966;
	b=2E6d55WxGqVvBwGDBfWEBwxVtEt7h+UBvjiXnWxNKVvPsF5t5XAuPMEk2WelLsYdlPaW
	 J20u+ddtYdWeRV6vhhjQV7C9UhiCKNmVUXIG8/JemL9guHOJL/EubDJCZ90/Nz3JGSCZ6
	 f7MZyLvvl5q7dXu7qVcLVmttXDTRxovc/sOJeol1z/K7Sw9hU1YQirWNfYcHDqSXqmBQ0
	 D7PtNAeuJtBgAGYGL7AjG/e7kgD6CcNmKCBauuGYh15ROiMg6u8Nd02+gOzZynKp1Ir+D
	 IZ87sj0DbV28RzegXe85w5lucaFMwyGACQ9G3dHG2qVd9tcbnG6PphgYvMn5Dub+ofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QwGtjwr8aBjTY3nsgZJhUiSlBwXg7DwtAiFvxGCIhYk=;
	b=E1JObz04EODw0QD3dQFHqAcsT1pMIS2ykLIVrlh4kGvmJgEwSxYyVIAyzQCwK5AxAWiU
	 2vQFQQ7soCFa2pWhcFokfkErKiG+RS8FZ+NzsfsK8YznNkxJPNA1kL0gU98NVv76XscG5
	 nRfIfovsp6hHaflJIXl0tQpkffuVNwXLTnI6XDfzNbM1Z21/hn31K+BQEBv6X22j+1CxB
	 BjYYYbCAEULPZfsRUu9ZxZGbSVpzR0RwPEj/JqRxOeFe6jjBZpPiZq/4/yy9dvCbFnc96
	 L/2AZP3LSoxPJ4PM4BoI5/wH8woV+6xmHlgmyUo6ahHUJ22tdyd1ALIwuEqPHopakqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZztCS6ZB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC9D606A31D
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 13:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZztCS6ZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ADEF1F00A04;
	Thu, 10 Dec 2026 13:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908966;
	bh=QwGtjwr8aBjTY3nsgZJhUiSlBwXg7DwtAiFvxGCIhYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZztCS6ZBpTil5+rXxMwliV3znrCLgzOwqGQwr8eUdAPjinnv3N+12RpOaE9BiKJ7M
	 hg92yRUvTe+RymLAK9Xje5JAF3ZjzoTuUtDaw1f98Dnp/pPmUpSpd3380k2aVdsu8q
	 KVnx5xVfQ/ZfLgcqOiafJPdrAbHN2p41/MgUoZPuwmaIfCWt8HnWWKfnQ65PFfeFMB
	 FLiQHWsgLclSCS4H8TMxEjPVeCWm/vT8XflsdWsdT7ztZ1Z16SrBkrfGf0qlICD7tp
	 wDnvQ2oKLAJiIjT0+6kIlbmZUrFZovgaODpkyjyEOHsVol0GEpLp/iHNwJLtHkGKAS
	 f3BGjTdqHgCYA==
Message-ID: <sashiko-outbox-261143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: twl6030: Fix potential stale IRQ data on
 removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210130758.209367-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210130758.209367-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 13:22:45 +0000

> The TWL6030 IRQ domain remains registered after its managed data is
> freed. The parent IRQ is also freed with a different dev_id from the one
> used at registration, leaving its handler installed.
>=20
> Since commit c7a29ed399bb ("mfd: twl-core: Clear twl_priv pointer on
> teardown and probe failure"), twl_remove() removes both the OF and MFD
> children before calling twl6030_exit_irq(). The comment about live
> children no longer applies.
>=20
> Free the parent handler with the matching dev_id, dispose of the child
> IRQ mappings, and remove the domain after the children have been removed.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: 0aa8c6853121 ("mfd: twl6030-irq: Create struct twl6030_irq")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210130758.2093=
67-1-liguangshuo@mail.sdu.edu.cn?part=3D1
