Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899324;
	b=TpqImVzuy2TBiIf9CvFdri4nkE19xU/tw4lqoNsBd0xIquSIt0Gi8buNlyUUBMgEiC9M
	 6hM5DIEO1fTcsFcRjr9zytgGdUJNqSv89dW1eG7TA2cfSsgUTVANIEe2Mwik5tm1YTpQH
	 lzdQ6FBARr6OFQXiFhvMPWLNLfKoeSrzB35/MIXBz0g0ajagt1Ihjn/0lUbvG+zP2plzr
	 7veTXtEW+QvFZvC691l7xtcrK5kIcflYIBgwkEIY07mxtNQ9bqLHKRh5NXX2761v+2kmn
	 GPAiD8LHEuD3K0ssvqLVdlUyul7hlmAl7EWRFz/1FP/6LIUNSYUewXoGq0hfzrrwaaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iCHB0EsTGz9jXML0VZ1eVA/GOo6k3SCU1+qvr5xbAs4=;
	b=HoY587GFhfj49Mhnxj7Ar/XiUMaZk9DdCXOkwSPJYEnmUnoulZ8dqOph6K8T6/B8LLnQ
	 YbjGpmkDUUMSODPsZcxuOl8KY++AmOM+P6O0SmGZmS8p/8edYttFZYEZILuwztXgK59MF
	 GlxH9p2ANdcTfpN/EL4y6jQzsa+jMiADxIwdaFjKW6OZValA/9L2V3zi0OwIV/uJaP7sX
	 9VxkfqeC7fNVhh+lP/BJScaXDEmeqsJyjzmF9IjJdTDtwRdBgQ8x1pDnTHyPr7dt75FbF
	 XXm9q8WQnIJK3gfigmoNGZ9RYcec5JHcAwlubyuzDTMLs7KYS7ly4YY7KQRAAbNCk5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkwC1Nay;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF7606A31F;
	Sat,  2 Jan 2027 14:15:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkwC1Nay
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81091F000CA;
	Sat,  2 Jan 2027 14:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798899324;
	bh=iCHB0EsTGz9jXML0VZ1eVA/GOo6k3SCU1+qvr5xbAs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CkwC1NayXLpbRj+77coSO7og1WwVHD4/vHL6UOHQ0lSVlbq7HcmJF7ciEB0t9I7Pr
	 RABwXKqd+R5ege4W0aQoQcv3BKtodQgnHRCB9FhhRA+di4FPBQupwDDXrtrLPzNgXh
	 mZRas/RLpurSqjqcEI7ZHI2EnV8zsSqbU4wktSUtEEawDHh3s1XEDPw/sljr6OwEa9
	 aFFcxdWgINokLDuwPnCm50vyJa4zOmF6LeO2y/eXxWzEnAB5RN2KWZSjjWW/Sh9a6E
	 JJi5iqFEEHpwc0rij19fdYYOuAf7E7u8Fq0kjXQ6yX6jCq+6q7mHkRBzuBPtdACAxZ
	 K0pBjml+b5Ebw==
Message-ID: <sashiko-outbox-295520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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
Date: Sat, 02 Jan 2027 14:15:23 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 3-7: no issues found.
- Patch 2 ("mfd: bcmbca-pmb: Add BCM47622 support"): 1 potential issue
  (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102140417.1204=
477-1-hjf3108@gmail.com
