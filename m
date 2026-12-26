Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286883;
	b=L2DNv12LYuuCGGyGvKkx8XXgh6H7PcKvrJnS3QIiYFMRTo9SvPqiY0xq7T9BzzY9p6/m
	 k8If+KOA64gOefUxeGnjxhQjah4BXxDphuD6W9IkZyaEcrlZQntSSYWPvnQ0/0XjBb06x
	 7xrYdozZNP+NJyqUFsMiPqqGFZXZcHdT46dXdRRE462AjzsFRquQC+pkMwaxm7/MOmQXN
	 cUFLaXxFNRTkbYZJXKq2v9iuCEGgHO7CA4h1YMlgU/EU1kv207YVX5tqoioPHJE1u9hn0
	 +rNi+46pmqo7Lv/3jGifbxb2e2APyS6wi7QwHpj4GD5FANL3/iSBzpcFWGrzlNUsA0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286883;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E8rNKDZ6XuuY8dBH1sKPIUD2CAxgdR65defImQ/BpBA=;
	b=Q96F8o6Okmt2+qxjjCZL/FYVWHIvdpJR2x9MCtRofwlhxz6hJVbDRmNRAq3tAGy26brA
	 IsehtnSPEj4rJJeLp37BJo/8QiLIpw10SKj0w+5098FaIX7GedcZT/BrJHIjV+61voDGL
	 dNyKng1KSP+rZvUzSNXRlf7T7ljCqhLDBOIrry7MW97fJt6oebPi88dliU6Z8Zpw2iTZI
	 8NuIjIAfvbbRTJHfiWGUhman6SX6uhPbruhgSnfbcIvBhxpcSYZg/0F+rJ3+ylrhgulAD
	 MuYpZ1cKZDHLQA7NsdpjtMGud+cplfrGNOkj5A+rKYFfLop7XJfYaKkWpSzVJv9BR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXIT+iBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A09C606A31A
	for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 12:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXIT+iBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28CE1F000DA;
	Sat, 26 Dec 2026 12:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286882;
	bh=E8rNKDZ6XuuY8dBH1sKPIUD2CAxgdR65defImQ/BpBA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aXIT+iBJdbGDTW3C6h3lI6RWmEUZpXgI0m+tB2+R9LuSUm4AsM3PQEjxaJU+9Tt8i
	 KBENlZPKemPwpRve18aIsH0D6ilsYoyl3OnlG4+IzSmPBHLnJ/fjCYKf5GXdmqa+dR
	 NqXvuGBehdVSnCnwGBLLRX5vq+indWLEzaSwv5/q/wOgSuz0q7aEPpS4AVqnbS8rKV
	 MdrGDw2P9S7etBwqgYLm8xKtP/BMK2C+fbKAxnUK6Px4FgmCYx8QNGI9pbUYSSxrPX
	 Oa0kuiA8q0jldHjo3S/ee8J4ZWOIA+f69mc5t5llgLupnmRQdV6+sK0+a/74ygpcj4
	 yE/xIV7bS9zfw==
Message-ID: <sashiko-outbox-288913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mfd: exynos-lpass: Add Exynos7420 LPASS support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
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
Date: Sat, 26 Dec 2026 12:08:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("dt-bindings: mfd: samsung,exynos5433-lpass: Describe..."): 3
  potential issues (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-mfd-exynos=
-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com
