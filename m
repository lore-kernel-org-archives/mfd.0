Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279340;
	b=tcJhWeToV/6CfXCgCbzw2bfzOVhOSrTmMzXo27RI9okoGektAX4mJnhsED66mwAHg/68
	 dL/njoMa5y6cLfusv0LyjBgGox1C0pPqAYVmJuVX+SAzyENvSE4X4RZ6gu7wWr1lMdjsH
	 BKZZWvchAI0FBa1zau8NipZIHjUk+tdMind9GWKOYtdwcKyxeXYKCorsVeMVUSMWPPb0N
	 SiC2w6GtJZu9U1nHsMAc5ZOaou3DgxUbofTu7d8sXTMRjlCwkI4uHE+6zxJWLUkIUvXFQ
	 +o3Onh7ekKi0AaeGGaM2VIN5ttT99BuCoSPPrh/wz44n19zRDNt+x/k53cYuiI0fn2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=weqhqnnGRMyot2x+wgxdAH0+dbDDqkw6HAn7WfAeu3Y=;
	b=kSOObDrOzq4Nlo9aB+0+reBPUlCFCHsCLBx7F+Ujov01ArtZ16BSlEU0c8QWbnAMIsFZ
	 UtC6qK64lScANk9mYRiXGlT3BRrcts0laLcFWGEIJ8h/UNvIfyyHhvNfPFFRMkCVtoWou
	 U4usXGcE92dQkg9CYxuUixs+UQV2kti5QH8MvWwpTnahv7g3CGXXO7qlNVZaDeDct9Dbj
	 wqAiRc546oug6xKXh7USaYfFTMyUPOHOZhicLzFRsKTPrqrhtR+41mb4X3iEjshr43QOE
	 3p12LPtyHmc/GWS+UFtbQysaEzaLhUlXlbRdDNgyS4kYFQRV+lHxZyyt6nziXNy0X7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDG5YzFj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F33E606A322
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 06:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDG5YzFj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D8E1F000C1;
	Thu,  3 Dec 2026 06:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796279340;
	bh=weqhqnnGRMyot2x+wgxdAH0+dbDDqkw6HAn7WfAeu3Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kDG5YzFjwsBGsB3BZSVFcJKLn2uo4bjKGfmOM4eU0OOl+auvsbSM2hmULyF4WykLM
	 qus0yMkP/FYgz/XS+QWA9YJ8AqVHMNif/CMckdKKdI+2NkOBXfeajk936dNjhx/AXU
	 9osb7knHIUSloGfZTI0sp0Hi0f9Ke3TUS4aZ2xm+xdfytYG9dNsoatL1KuPrGvHrjE
	 cOqQDx039mxdNCFx/q2R6JodRF3GjYI+g8kHYh/uhxchuiK5VfRGewwTuDbbiUVx9a
	 MuYDqkKA5sEWz+lEeoCoVyfNOu+MHUd6Qvox+hIAP3j6sCzBTskMrY6s2+OtlqV9P9
	 T7tcOH6AZpz4g==
Message-ID: <sashiko-outbox-247229@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mfd: Remove LP873x and TPS65218 child devices on
 teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tian Xuechen" <202300460064@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
References: <20261126132803.4091137-1-202300460064@mail.sdu.edu.cn>
 <20261203061919.586692-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 06:28:59 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203061919.5866=
92-1-202300460064@mail.sdu.edu.cn
