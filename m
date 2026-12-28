Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798422152;
	b=g8KMOi8fu52mfiCV4FycqYYTIxpDNeGgcqBR1dNwrwhJHncr9yDw2+peGnPXUiImO63c
	 jpSoVh9L7lOvKPOebOkGT7PCH7r65PMHY6rQpYPO7VO3HNGQgfT4hCwEUZiHqQBgb2n/H
	 nvkWsNcpKGZlyvz4y5wkG6QxGDL9c0U/KpD0w6d/8eqlqZZgasyhIJlAgMZo6C1NcDqFy
	 MCEBXSuvmlkxSLWmutrWYtZXzntIkm4cX7myI4RM/feWXvKFaQQQ4cNtZFHoH69g6dpNV
	 Buwpk9ZJpuZu6K/JjwZQnKfLda56pbjxUHDepo5dBzevtQ8e+1dD2sUVgx83kPT+8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798422152;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WW9t2AQ+6bT5gKKw37UtuQsEdt19IvLqBCvFxbc6OEA=;
	b=1sSqOmnCWBsfVMnxDc6+QyhqHoVXF7TYKhKmBuENpSCyWiNnszW6Rf3UEAl1kClhO0Yp
	 aj+tgVNvkTRAdicE7w4SFY/4m9F7qRF3Y0bqG0nI/cP7Nauo1a1cVqFoPcGSLxn7vKvgz
	 5Y9lJU2rRqdAsmeKv7rkd2zygkydm4d7T3Q3u1ZjSx6q4rqr5M3/zOPTq6MtJgEJYiHd2
	 c24cVtsbJidsW1hIakAJjdDSuklm/FTSyj5ANrIiNLEkx0EPOlr/gg25F9tzvHui5mvzA
	 AA/3ilgRL2KmCOBvlGZwWI5d7g6EYT2MAaoXoOVkKgmLQg3dhZm013b25B+mps3dCPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QozgW/gA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671D6606A31F
	for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 01:42:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QozgW/gA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264C21F000D9;
	Mon, 28 Dec 2026 01:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798422152;
	bh=WW9t2AQ+6bT5gKKw37UtuQsEdt19IvLqBCvFxbc6OEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QozgW/gAeE1jBKHvsOXhpJ1ppRYlRMobAn7lnusWhU7Sm7vaYus7UcC3sm6IrYz+X
	 OSmpUcOgPEyDVxSNYM2TjNq6Y7eg/IbqcuOwpErhj9r0FXkVM9Iak97/G0B8ICPx3n
	 +USXgQApqm95egsdiW16l82f745os7e52PtXcv3WU/vN9uxIPFjkqAwHL4wzK7RjPW
	 ZiIsLsqXqRYMXh4mzJpGpkbgP5kJ7+WnBchf2QqgEpSFPnCe9sN8zbHGhvjbt9WRmA
	 I+kermiCD6ZbpNR3nF2gEUBSzjn0O3Os+bwPINVhK/uaU2VxikBnQchmgypHOBgzZV
	 okSIWXONDp73Q==
Message-ID: <sashiko-outbox-289920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] media: sophgo: Add SG2000 MIPI CSI-2 and ISP RAW
 capture support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuwei Wu" <shuwei.wu@mailbox.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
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
Date: Mon, 28 Dec 2026 01:42:31 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3, 6, and 7: no issues found.
- Patch 2 ("dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2 rec..."): 1
  potential issue (1 Medium)
- Patch 4 ("media: sophgo: Add SG2000 MIPI CSI-2 receiver driver"): 1
  potential issue (1 Medium)
- Patch 5 ("media: sophgo: Add SG2000 ISP RAW capture driver"): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-sg2000-cam=
era-v1-0-f5e7c5b5377e@mailbox.org
