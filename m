Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524757;
	b=s+DheBMOV1uNZTMjfiX3UHLnLritPYr2q/JqhXsy4d0ohk+oTjhWMGiXXYAfYxQxDWae
	 JEMNrWN/W/AtoOCmnfnSd2VpSkSNVPLVoOduzlxALcjEnqZf9RRtKGoiTzwEKRtRxhNkC
	 GAFJBIcE2ctGP2hB8ukhMNMjlLG/fm9bzgHToA4K71GSzUPor4Z336l7HZDIxhKQBaSXI
	 0bAyKV/FWraI3T9be1HTUzZUrOP0n0lqAObok5HoVjlE8T9dXNWC6xWpsDGZz+fcRTpYZ
	 nNRrNbhdVWis5S84178LkCe7ZdV+qoPBoTwMfsCJZ9g8QmJArS2wZti6aeaH7NMjkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K0y7iR0YFlA/BIiYQwhxOGKXafmnYZg/2zxEGkt0gdo=;
	b=rvkkaZsAxOaSJn0GrGObt9RrYILZXaIkHAvq7R7m8NSNafZZJDlOgajOVn//LeXhQVgP
	 OkrCiMdoNCziimZseScpcl/w7D4YiIC6AHijkahe7Oqo3rD3azY4UPE76dubn6T2rdMru
	 Wg1eV1JKqTc+rpdKySXwEfRmdYMMFdiY5xX5qY90I8NqtOhVLnvDVvTxou+9NQkyx48LR
	 HjCSByTxSzl4Lhxe0frPjznkuilP5oIMxLBmcVR+FZhp26WmTReCaitxkcxCiIxYT0FFp
	 BMj1YNvYSFuOyWJ3ZoUS89Ueo+u0XfzTtX6Le/QtEs8dKAoQ5YYK9YS8A7BZUkKmXkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl3+sayq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B593606A6A5
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 06:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sl3+sayq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD011F000DA;
	Tue, 29 Dec 2026 06:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798524757;
	bh=K0y7iR0YFlA/BIiYQwhxOGKXafmnYZg/2zxEGkt0gdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sl3+sayq7kDJUMfT1lz8tGWr3OQaSPiBCbNP2y1pQQVPtkghMLa2eoo2IBbrHdw3i
	 jvsXsJKFqF7iIDydT9qaGHHCAiOEExqMZoE/+YqpISXm6gBQFCPx0uPbRfTRhHHGg9
	 RQOMCsXCtXgtXkxxfoUT+eWW/KwuewnrayaX2PwhNdQqkI4F9+FZQb1JAYfddFzsR8
	 kUdm/r5XsVrt2+aHQcf5Ib9T41SLX+pVpLtrCMDfiGEYy35YVNBodJgEOJYzhIDi8P
	 Ge/OXOAIgi4Fyeg5yX3fj/hYYNibbKqfOAcr1QlYv1dyj6MMQp1zJxAHkhiz8i4QGz
	 Ux/sww74R7Ijg==
Message-ID: <sashiko-outbox-291202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] mfd: Do not leave handlers installed after a failed
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuho Choi" <oss.patchbox@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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
Date: Tue, 29 Dec 2026 06:12:36 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("mfd: tc3589x: Free the interrupt on probe failure an..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229060013.3907=
266-6-oss.patchbox@gmail.com
