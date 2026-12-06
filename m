Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586473;
	b=5Wu10EcpTtmpf5vDlpwsUdMFJb+OYP2UJaS2eV5sbs92s714hS0g1bM3tZI/igRwttwp
	 vzhLx0/DPPRiiJqDM+fZnSkiBQ9Kmvx3iDcbd0m4pPZy0x6+86SNEUhxuoy+K232GjKML
	 11/iiS52/iYpUu5yf7roPzwiTWyDPoMyH03q2TaiWK6KW+/6ReaiiKqp/N12qWDGhdg7W
	 7q9bc0dw0MZBxGL5FXZlpGdD7IUpQei/zYdbsdXFfh32R+Ld+N+AHYg8nT3BS3u35MDGe
	 lWVG1CesHV35jIcCo2x+hQ7mBJjkzLKm+kkzyQJEzupLdLOAhODfgv1Rl1vbbeaz6Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586473;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a/i1kegIyjVFSMxMaO4xLyqUvcwDif1DMs8WD2HQvEo=;
	b=AE7QJ4SEyyQUOup9lbDJL7vQkGjWTuO7vSS2IAmOPZRCYSaNBBu6lymNX6Z6DdipQPFq
	 CkYrDgswkxV7+LinoSl0PxjDrkAeOBD0SHttj61XyIhfuhBLndsimemd6cUcJ9C9Xs6WZ
	 Jjw4T2uiBCkqib0uBdOlugOlzvRCf1OmqLB4E6tBI+SQmXm12r1FNPSy9wP19kImYkXl0
	 id5GcYGdqbZGcKoWBP4RwOgzGN7isDCTiFB3MX0RPezv/c2GuXqq2cIyA7NWr9QK+sixL
	 mCum/TWCvFEyx4J6rGiWp3SgU7qQW4lbyUo5I7SapEoqtK2jSpl52eX21x889pmqcuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap19q0Xm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC399606A31F;
	Sun,  6 Dec 2026 19:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ap19q0Xm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593D21F0092B;
	Sun,  6 Dec 2026 19:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586472;
	bh=a/i1kegIyjVFSMxMaO4xLyqUvcwDif1DMs8WD2HQvEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ap19q0XmA8VA3hm7/29A8YVgpiI/jtmztmu1WSfn7OTtRxErphAu9TJ6xjRMeul4W
	 3ouzFKUi1PFiw+ds11QByxlhwhgxdRGu+mAmyntF/TeU8D7VzJOZ0cDQZNk62ikRW5
	 eM3USppuBZhJqDI14xsKL7N5vyXCnwB25uDML7vJFGksNXbJ469K2ioW+moZ9orvNl
	 Zlg0GPes0bTYV8LbRKb8jgGfccAaVS0hWAYHzap6f1oCrHeu4auE/mUnE49l38O4Z7
	 7FpkTpA9yipF6DpsKDk2ZKcLqlKfC+CdqN+L8AmlDjQSMpx7bk4nIU68aRfhkqe7aC
	 ITS+Nyt+ArxCg==
Message-ID: <sashiko-outbox-252808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261206193528.136838-2-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
 <20261206193528.136838-2-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:47:51 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mfd: brcm,twd: commit message omits reboot child
  node addition
--

commit 705b552befc43c0fb3d4be21a20a5fad43f03e95
Author: Wadim Mueller <wafgo01@gmail.com>

> dt-bindings: mfd: brcm,twd: Add BCM47622
>
> BCM47622 has the same timer/watchdog block as BCM4908 but a larger
> register window (0x100 instead of 0x4c), so it cannot fall back to
> brcm,bcm4908-twd.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

[Severity: Low]
Should the commit message also describe the new reboot child node added
under properties in Documentation/devicetree/bindings/mfd/brcm,twd.yaml?

Adding the syscon-reboot child node extends the binding for all TWD
compatibles in this schema, not just brcm,bcm47622-twd.  Documenting
why it is added here, or splitting it into a separate patch, would make
the change clearer in the git history.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193528.1368=
38-1-wafgo01@gmail.com?part=3D1
