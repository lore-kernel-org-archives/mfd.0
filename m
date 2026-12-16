Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431426;
	b=oP5TzhBenQwvhi/NVgacWTPQz/bc8TZUpnI1S2jrcZZRMNskLiCph14TLcFt+qBgOk0I
	 GfbYU45vi9+USHBJ2nW/+grItnhF7tnir0+slaNDzLI8lOSQDHDnEPyebmJLKtqixTvj6
	 u36fRLqgHr3b4cj1yXFHVXeE+oKj3xv0uBC2patkh3FvZfIRP/erIzihTrctHKPWIjmO1
	 fqpgfVrZoeJ/PK5ZmhQXNpJxjpdFaNlva91LoHbwu3cuptJ3NxM9jDPGlLD007MiZPl6v
	 j7y8eJdRM/ahAhgFYhEJvQQgG7qJhGxCTOJHFnLbxEMEE+y2jMvihmBUOG0ByS0xy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aO/wHYb2o9C7KVEkZ6OdDjOLCeGAKjX1o13eROlh5sI=;
	b=p1LRwC7QpyCU4v5FAyJRwas8kuVs0+2jgsQZJoEWn8OCtULj6EhJ8srfha++cnbNpxA1
	 mX6eyAGWMRXXGml/PulY/brgcGSjf+8hFKLd0gMYJu1uKf/kX/ya9KvhzU9yR7gN5Uy2P
	 DfXc1K4Zqunse/s9xmobEU1cW9D3vq43DWRvc8BpeDph2VgJ6qfTMccvQHXaEmzOG1LM4
	 LSQi8qpBw6JedGofnYGS3OY+0abeCf5Jz9ONZl1S+8N7ukvOSpjSZfZBogrGdg06BE7TB
	 4LUoDUDnKUy9DHHr6nrVekklZD1jpLOYd0ddkcTRvWD/cUmdSd8jGmyke9l2EuPT3ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLwZ419V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DB4606A31D
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TLwZ419V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAA231F01566;
	Wed, 16 Dec 2026 14:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431426;
	bh=aO/wHYb2o9C7KVEkZ6OdDjOLCeGAKjX1o13eROlh5sI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TLwZ419V+P7gVzGLV5S1hDwLLdHk6M6cZx79l2ulZ/5F59cVaWXQCa6cHHM90DIdW
	 iKjxuFZkwjIZgzUxaZH6QTXD42nXohoS6ERp66ryUjXZEhZmMiWdSPVKNIcO2QH+c5
	 884nYIh5VcgdEZwCQug92JHtPkkr755+oLwpY3Nq30gGZVAU3RPJQXGn6fgoBbWNbl
	 YVIRRPCAjfEtfBgyHtM5lpny8/ZzfqlATAoom9IkkZM50pPcIGdvq9hQl7+WBaHUww
	 2LIhdzMrI0FgNvZlZPcboh50duZqKVPMGTldbwSNZFtMxQEqaAvJTJRM7AmazA9k4a
	 AdrAmJN8uFGQQ==
Message-ID: <sashiko-outbox-273223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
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
Date: Wed, 16 Dec 2026 14:30:25 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-sec-acpm-f=
ixes-v2-0-6f20d64def7a@linaro.org
