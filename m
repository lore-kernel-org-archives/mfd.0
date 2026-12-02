Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232832;
	b=YcUz5uzaUhUYfUT623gwVrVSv7vazNrnI//K/2OAq0S6A/zQNzmt4sJ/pKh5qmV8qK6Y
	 lybaa7KUOzi94ZoXxxiC8hxNLX+69FIYUUobaRb0d+23qX9Vrk5xoJz1T9dLrgyGAEpcQ
	 SObjyP0UP4bkiDVc+Wr6ls9Ro29UJ7wTfNBrYHA5tHDL8Im/7SM2klYbkEpc0+Uq7Z8Eg
	 39FVNKHKvCZzRhDxTitw11F6UacR1Jnxla2yHPKct1hVb2oAi738sGpLXmJvFqys7QKGy
	 UqaJt9z3la7y0Kf8+uGDdQpjDXij2R3LMDtSLOtmgfg+ovwDArdFNQFxRFH96ohl//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232832;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ymPbpXmUNjPnXp1klaHDPv21CBV9EZ+Ti8MVeKObDtI=;
	b=fH9lyG3wImBvdrOZOJ1caPg9cErIUTE4GOrTorq6beDFePbPaFA/DCeeNoWJIame4ZC2
	 ej76UP86xoLKB19iH8mZO4bbWWI9OHXtKdl3aSEOvzvfVQN46ZTGN9YT0Oh6qV+lAQbdO
	 S6meXajNtHECeh2yOp3gzE9Hnnn+ivOqwkYU0pCeXFqP6jmj5ts4zAGVIqwNd9kVfIGZ2
	 nFUgKc6tbBpDt28rS2GtsHFTbfG4bOQl6cHpuMyGAyEAKlnxao76/58Co4xRYdAwX5b7i
	 sWPJM9/e2LlQAztHGw4Xkn/tXQ+oEVrCxaS4JIpVTmsrHtzfkZ7XC3qWykFD3BvBBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfxJJsFt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1834606A6AB
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 17:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfxJJsFt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037AA1F00919;
	Wed,  2 Dec 2026 17:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796232832;
	bh=ymPbpXmUNjPnXp1klaHDPv21CBV9EZ+Ti8MVeKObDtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CfxJJsFtE3P2EBZvrYU6cwS9Q3+8PjQT2nQdas/It2dRLZnjlG0Zfhl1OcfEJg4in
	 BIMXXrQNCpYW+vuuGLqajhJgTcCcSN94tbF0GpLAwlK+wlx0ltQPan9J0ZGKej3Jch
	 6ErSr0GVlZNwoF3fQYnWtaWomJfXqxBHcHKMMHha070+f94LASKdQEeuVid+4KdiTh
	 zAlaHaHeKMHnYyIjuz5sBtES05UwruYqKuOLr7NKOEB1WRk2H0sjqutuOkfeR+BxpH
	 Hg6YWwuSRKLssBs0XUar+jv0JQxVOwNUWHH3Ib9cMXDp0YQ686wVqrnKrtFLTJV9U6
	 r+14iBLBEaM7w==
Message-ID: <sashiko-outbox-246333@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] mfd: tps65219: Let a board run past the warm
 threshold
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chrispine Tinega" <dev@chrispinetinega.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 17:33:51 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202172935.1641=
341-1-dev@chrispinetinega.com
