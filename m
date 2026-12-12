Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066337;
	b=OdhkWT9OCOj9/p5k5QhE8Z1GF7W7j7xe8d8oAhcXKDp37TGaNo9xM6GYiGqSHP1QHAxJ
	 E6LCGQp3ovC1qHe/qpGAwYPx25Z+Mx9+AextJDm0g9aM8SX/uv76wOpBA+1CZq6Rg+4YB
	 sYMWapz1OQWP2Zgtjhx/3+K082BToYRBQBd6v3Ror9BIzPlBtm6/9ZPTg9RLvfDTEX+gy
	 gJVjZQVefRK2T9pm9XnnSeZA4T+r6lZdXsvf5sopT7FnBuNAOM55ZrpV5dYq//WTg4ZZq
	 9oHGb/eoyjul99c++IOT7mannqaV3yx5XloBqCIUfUJ404wyoi6bAahDvxnEIAaQsOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066337;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iny7diDMZhPqnYrnHx23RVMqSDXlIvNsXOU+S4QsPPw=;
	b=0Hfh2Q5dzlWWwWAWMAFaQuYyF+RCWUhiT2uSJR/XZm/A23ciPFrOL3bhwqytib3jfsLX
	 ZaDAaJ3t0wbGH/BYExRJ7u9Mx20W+rP/8zkE5+0rnOpkZS4vZ+8MQjf1UMOGk2INYWLhN
	 STSKgKONoki6Z03FcV0VEAQG/+1oEyx2XZ7AnNnaDd5+O5nlIewVfhR6e/1CIao9EaGE3
	 I4iBA9WRJGrUwAVSyroFfxzHQlTkUIlVMzMRLqJj7feL+DtrGU+A2NyXLWfv953EteY/e
	 8yZKA/D61hx+IawYDcj/M50BevHP3Hr5C02S0YnFEYSWNk2F9io5gcxmYiESxKZz9Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP9Hb+ZJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9E606A31A
	for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 09:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP9Hb+ZJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C6831F01562;
	Sat, 12 Dec 2026 09:05:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797066337;
	bh=Iny7diDMZhPqnYrnHx23RVMqSDXlIvNsXOU+S4QsPPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BP9Hb+ZJxcSsr5qN+l3vV2b3rDERa3nV+ERwITubsjuvBxQlxFH4pFJyTIeCrAFc7
	 MQIW+HZbB8c6GYGfwDCA8pEl9m3ff5TAB+nuIsZ5/ChQ6Sse3mMP1uE/JkFcu1w6Wr
	 EU5F4IuXzqe0HBJM1CcWhfm9xJhP+97U/1d8Afwc8l+MwqptiWyfLqKRGrNXAz9FHZ
	 oh39W4u78iy/LCCEP85zbDgi0UlIAhj4i9AK2hEyoaWbYvgzyv2twUOGeXf5dr+ZZU
	 FZAlhByez2NZ9N+wAgjbYWdvEqthRRnyw+jwOaogIPzvKtKmN10AmtxCzWuu+GOVfH
	 Jx9Q3wcDS9KQg==
Message-ID: <sashiko-outbox-265260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] Hi6421v600: Make IRQ chip access RT safe
Reply-To: sashiko-reviews@lists.linux.dev
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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
Date: Sat, 12 Dec 2026 09:05:37 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("spmi: hisi-spmi-controller: Use raw spinlock"): 1 potential
  issue (1 Low)
- Patch 2 ("mfd: hi6421-spmi-pmic: Use raw spinlock for regmap"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212085118.6787=
5-1-shanshanzhang711@gmail.com
