Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901704;
	b=J08LEq0/4PGET3+GRrjVu6OKxv8b/eCLWjp2dn9TyKuQdsAW3M3k/G08Wol673wRNQap
	 1lWalNzRa/dj00gO7eNIK0x8y/qOA2CjOhBycK9UPmGdnsbjkWZYSAMUwyfUJ8HzcMUyT
	 Wf7QyUsqxWJ1khhFQEwLumWD0j8MoRCHVrBI3VWmKGgsjROfHHzUxhwRZ5xVjr4Hj4ppY
	 OQkSPlJIiYuMp3f5p2ELY8odT4qfQfGw7J9cLLn+BxhDWCKGjL6U+m6rqh7NTFZs/bM1P
	 Sev0fqv9MrdxhH723By0lIQvJh0PK13M13DMhNxDnjT9eV8WvOo2zm09J/M9vCaMrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sG3//NA8NzZaX6o0MPvYwK1fWasHK7DIAIw5XhwiYvY=;
	b=EFISe+HukbVlXSB1ze3O+qk5M0GoiRY3SvIYm/ZRHsO9Owrky92taravyT7hoCZqg8LF
	 tFT5mm6XVQALXLDevVU8GuoZcHw97SDOdEXVdUmwTRBpr8WE+bJbGPStm/V1Mv+ZqglN3
	 rZYNXOouLf9Bh8CfJQTSIAkACLUo9sbqQ6ILmT/L0MHAgBbcLZ8AJkOyzmfJsSbjFwANt
	 X8dMzuQUvgSBIuSLQibiJrlg2rKYhw1aKTnSTRUAZQfVX8HduN4vytWZlsy6pee6mBDHc
	 vGfX/eJ+WiWWnDuzQAtd/Vu3GECGSTwllMwgfc+BIKvetytTszQ8mtzN+T003XqGhWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrDWIdbC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457F4606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 11:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrDWIdbC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A6F1F0092B;
	Thu, 10 Dec 2026 11:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796901704;
	bh=sG3//NA8NzZaX6o0MPvYwK1fWasHK7DIAIw5XhwiYvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HrDWIdbC3xL42r7ezM7GEKaXQzvPQvbGbpsXZxR23Qz0xJvYAG1YU7Q0NxhhROdKw
	 UKL7+rRELtmESd1BCbgDH5OfrmoLUnOD+fow44ffHSIfHxbA8tYwlB1Srlx9hbbiDp
	 d7W/fmIefz+LfIX2ar1iTJIvRRw7HXjPbt+nT00C/EvPdEX3FHHUMyXaPiUB1OIAlW
	 H0iQEuTZSdhWDIwfdXaVL5RYJ2ZOB6984gOpN2Sw0JJokraq96qQkolUST2IRb7jg9
	 edMXOdmqB2a9hqnXoEiMgbyk8cn2P1UyLds1yRMbVeB4DIYABnNSYbGE+Fucea2I2O
	 CqGruwujc3F/g==
Message-ID: <sashiko-outbox-260901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] mfd: Fix an out-of-bounds IRQ map and error-path
 bugs
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
References: <20261210190917080--DFrRQ4TMHC4y8RAiusa@zte.com.cn>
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
Date: Thu, 10 Dec 2026 11:21:43 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210190917080--=
DFrRQ4TMHC4y8RAiusa@zte.com.cn
