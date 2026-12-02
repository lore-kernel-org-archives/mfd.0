Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196185;
	b=iA5OsbN7FNz4Jv/K/P9CkdBUZKV+vzhfKCtzI233iRyPDdqojlkpNHPo48cRSdzoDClY
	 TR2koRzULN9qVfwRrjqb4lWu9b7fpzH2HzphbHV/JnBXXdIin8ZbcFIijbplyxwtmMdCU
	 ZIISK6KC87mMcHWdE+KDJfjK1mtRaqeXYYg76GkXl6NdUoyKKzewQS0xy/UV14wMA09UZ
	 pn9fF+sYaD8OFG/3jfABawHFgqmGIG9fZVxk2gCgOPnmnXGoX9tqzzXeILNlyVmsX15Hm
	 RvipYDSLakWOrDCwLKe7O4LXLVt3lSmL7gmyBGA/xO/oSKeodCydJEzDLJL8UXAFTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Qk5ySXDmwilSSptSHXqzGOsLCGErWYFLtnq8nPBzTqU=;
	b=EZvJh1LzBlJ5JMtFn/p5oaSahRoybV09YTv8P1pXGPpvUhtbw9mDoxpbPXQHHF0hfETC
	 HFANsfUYZxLZI7E1ml+3+bghxSHn2KK+Z1uEGAA8IIk4ibp8LC6AUx830ruS5emqvVMUv
	 mJi3xQEyj9Q7jO7xHuCm0lT4yne1TIrC94jHT5oD5vnbcbT/RPQMHQRVHT7H1oQmLietU
	 o7VKRR6YQTeRoYnrg49CkitsCTDTXBauzqtrg4XUrnQmRDT4NPabPL5xUvyXzzvSarvN5
	 B5JjQ02uUykmRNuaIUSizYkSqFBRH44F/m2Qbe3hXGFWeux5vRIJNv99AAIaHxGloYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuZkkKZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE09C606A338
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 07:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PuZkkKZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE5F21F00896;
	Wed,  2 Dec 2026 07:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796196184;
	bh=Qk5ySXDmwilSSptSHXqzGOsLCGErWYFLtnq8nPBzTqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PuZkkKZ1AwyuU1JJVtW2XOvX+8MOtUisHUzPLpd5CxWI1oNTVpSEfFr1m0jyjcqWW
	 x5dXYcNOlgeGrosFAkP14OQtzhUehHwDDRfIxkj8gpPJXpS7thP+whozQNFZoPUklu
	 Ngwb/XJikPOzejeFQFw8TPHrDxNGUd8n/2+18NTeQ4nQRG+yiLxIMEP1YUeGOnIrHY
	 56D9ID15Xcf1x+jp5ugVOxi2OWLbmjbSghL1R15JdZPRbc+y8HWHz4kJRcHyvPiTB+
	 23vhFKJbDWSBAdM1b/12AMka9u+lZm3Ix7Fpw/12ONlTNXt5XKxKSAVoIj8RyRb3lL
	 gjZBt5zE3t1rQ==
Message-ID: <sashiko-outbox-245060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mfd: stmpe: Disable regulators on probe failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoran Wang" <wanghr2026@mail.zgclab.edu.cn>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:23:04 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> The VCC and VIO supplies are enabled in stmpe_probe() but were never
> disabled if probing failed later, leaking the enabled regulators.
>=20
> Register a devm action to disable each supply as soon as it has been
> successfully enabled, and drop the manual regulator_disable() calls
> from stmpe_remove() so the supplies are disabled exactly once via
> devres.
>=20
> Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179619572843.13140.=
11186460469603468044@mail.zgclab.edu.cn?part=3D1
