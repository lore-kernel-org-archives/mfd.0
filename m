Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043565;
	b=xcLAgC9EZvHTojuMjuv0Y8Olj14UmbqgCVQPT5QH/30SdD0qKv1NvVDPx/YDxcRKLQx5
	 vbDFjlPzy2R0ss9P33lGQ1QvoJFgZqD48cJw4vEtEMPLZwuij5E3cjebWyaSb0xkMkOMx
	 4+56sKj/OOIMy0YRODBUzNAVPW1GThsxk7/VblFF0gthApHy8jVOUgJC8VxMNOZejXZOK
	 OFk7aOveLlh6iXONzTNSUDzxdDQLfKfAY2IC2lbali3t9nZp0Qk8wOvoZQd2FxVRocEsn
	 eraH0tlucLDS46cX5f3vvutcBCPkkuTck3uXe6o3GrjpGq5K5lc3W8fDMl+Sn/9lIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PEHRx25eSHMImCIsPV6xr3CxWPD9b6w3cKBeLj6DKUU=;
	b=pDod6d+sTiUFiUMYHhZCvtxzmLzwPq7ytm8HAOY9RNhs8GbJGVvPZNqk3AViArrgPRl3
	 ghlbe+tW6aRgYD7Ratb/wrU654mlUOYstPWQuxSLolFcu25MJM8pPk4aktXbTsfVNHo9E
	 WechjEUd7Qf6wrCEcwZjJPsXIV124nEPuTAARll4rDaZ7hubBMAt06juh1SNKs8LvHWyJ
	 iMRftW+BayzQbSa2FpdXBMPDcqFT42hK1VF+ZVrMCYIG/YtVkzjnd9p0T+fkAAAIdDX4o
	 udx8wUPhsLyrAIu0MNopn7LjNUq9XlsFV53zNygyF70dk1oqvvSemD0FwsnC/suP82g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/RNDEDE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65595606A329
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 12:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/RNDEDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25541F00896;
	Mon, 30 Nov 2026 12:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043564;
	bh=PEHRx25eSHMImCIsPV6xr3CxWPD9b6w3cKBeLj6DKUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f/RNDEDErIFUS2MZun3uSZkTOsMgrqGhtlwvVGWm1Qwfm9eRWRTtwnlTO0E+wvvdB
	 r1Au2/UDoDRp4S/OypkKPYZ0IISf/xb1p+LMpY0iAg4iGSd0NDdTlKjLt3DYavwDvY
	 IidW4cRIzz5oPQVHo/lE6XAubHQk0+qgvyZ7Yj4Wnfb3RhcJ0IUg2E9Rp3qtaw9zAu
	 ayKXq6YfSQBfINGAons3QrTuwLh3pBrkA3dnHJ814ySFhTR421SBAUMm6BFDs8xpMn
	 cTsaPQOPpVtcPksla9e7a1HQnx9QBpvv8os86tHVF5DNE2HkS4jadqZfS/nwu/l+/6
	 ikuxRnBnISECQ==
Message-ID: <sashiko-outbox-241120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: max77714: select REGMAP_IRQ
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261130125536.76905-1-hppiscas@163.com>
References: <20261130125536.76905-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 12:59:24 +0000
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
- [Low] mfd: max77714: commit subject description after prefix is not
  capitalized
--

commit 83901970a24a8593663cfb215be0cef58be2bbcf
Author: Pengpeng Hou <hppiscas@163.com>

mfd: max77714: select REGMAP_IRQ

This commit selects REGMAP_IRQ in MFD_MAX77714 so the driver links when
REGMAP_IRQ is not otherwise enabled.

> mfd: max77714: select REGMAP_IRQ

[Severity: Low]
This isn't a bug, but MFD commit subjects capitalize the description after
the prefix ("mfd: max77714: Select REGMAP_IRQ").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130125536.7690=
5-1-hppiscas@163.com?part=3D1
