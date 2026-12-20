Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758103;
	b=Cs2BbS9AIiPBzJbESrYUHS8yyo1if6WIMJ5J/viSW223kJmroVSJ48BprUJT67pwIgYj
	 bC3DNaR16ZEmqkUzf4z/QFFODQqfAokB7UE3fOBTjPLkQ4sY1XmLKeePSHR2+pFD2g3CI
	 4BC32GeFCCd/kyjtBb62k4TggDszZivFoXg7ublZVpyQsp0a5L4qoNuCvgfs2xqpg6uRs
	 RK8sAWfgqjTxnbaBogdqnp52iE9KAFqRO/NRde/4arNrLvvovWOjk5qnCZkAbF24vTyb4
	 MpyjHamBeJSWBHsC+M8EIZ6YaDhGt5swsWt0CASfQl0x7qnaNe5FTOfqBMRuz+cXKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OuHqQ0F/WAwztEwXdsPphaGXMeJgiUin+2LWuaZUy58=;
	b=4PwBaiZ28itjB0xa6mINTLQ2IEijJBz+d6vm/hNXadUSkBfqsSLsFCnoZ/R4rCoAOB6T
	 +VDU5EOrkO/CCqEoggIcTrLapGWuqLat+aIc6/vOvOmSBnkLDubN8C7p6HS7L655YBd4b
	 kwi2sviEpkdJwS3jmZSF4E5x8w2MuBilJtkEoQSHMakqmpl4Il+UeGTbKl6Ghyp8zaodp
	 u1BBObH6O3HqyuO9T923fB+X6tKLcytt0JQt3wx2UaCCXEqE39mAlYu7VUalQzv3ySViJ
	 9hhCAHfg6MYwF1wo3nwlG73V2A7zW8+tL3/OX70dn6OOIwgke/7Mh0I0wyb2KCa8orw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IAKL6/wH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205A7606A31A
	for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 09:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAKL6/wH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8571C1F000D9;
	Sun, 20 Dec 2026 09:15:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758102;
	bh=OuHqQ0F/WAwztEwXdsPphaGXMeJgiUin+2LWuaZUy58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IAKL6/wHl3pdzNbqG0TL8zD0GUbR6aj0LPk/IJyEMR0+jxz8QGPA1q3mS0XD1odKv
	 IVO8GCLIe1nuEjhL7uJdVW75cBNr4Wr9igL7XV8bfw46qK4e2ETuiVZviMDdawWdi+
	 CLFScVJXCr9hHsejp2DojXFd7UMRLE2fT7RGqcqdB+xGC6UnLA1a1kmIo3ZRdUTAnR
	 raos+tC9N54SJmUuWefF/JgnIB4Tz/s36+gTPwjWrPWmr4B4eV9FbgM+3QBZ2xoLjo
	 QVQ9L0OLDL5Ky57+itneNOGUsHy9ulRa5Rnw0hf3Zti8Yk5NI7S1hFJLZM4JzHe0YX
	 E4xxAK79vkt7g==
Message-ID: <sashiko-outbox-280206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mfd: exynos-lpass: add Exynos7420 LPASS support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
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
Date: Sun, 20 Dec 2026 09:15:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mfd: exynos-lpass: Add Exynos7420 support"): 1 potential
  issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mfd-exynos=
-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com
