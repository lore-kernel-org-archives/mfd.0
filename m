Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153555;
	b=GElbiPUcyrBpxyLJTaxRzWkbHU4F/pADmctpdVxhfXGGezENdyut+Vw84MfmpdR9z03m
	 9rvZjOkICZn0fvj5AB3pJs5vesMPwIxlWn5hEanVFhAO7XlUVQ53bwOnXPW2G9anpLSJv
	 uu/IbmtjiM34QZOFEJ01kh4Wlh/9tG66ZJLaRvkvrXKK1R/QNPqLfEujEJMG8RFgRBF8Q
	 5lZzeFnE4MCRm157wonzT7BacEx301JnD+wEtgqgX7jPWo9z8A+gacUvJKVuovGqYJT3G
	 wY2MuehaWx7zQtQ6ml2SnEHGJK1OqcKf5cpWjbOkwNuG/CsnlEHdjbnjXHkMU2Vl6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17zeohL39eJZwLg/uU4x+hTfhPZ5T+qiD0DLcCvghtw=;
	b=YR5lcbNgAT6zHudh1XUddhzRzOYcgZceylu+dM0aVZW39u1VRyyb9nbOEd4qwafhmicb
	 cZzb7Cs0W1V4pzqp52EC5JgTwh/++FiUtKfwW5rSRLWSKbJxhA2VY5BGMx6zmjLCJYbMf
	 HqMJd6XF2sEl+msO4Bk31KdhJGhvl7yYh3SnahXPhfl1eLTeQdejKD2lfQuMwfjGuYIIM
	 +OMTy5EXqh9uS+vjm4Ol56Ikmog9cuAFcmDiF461qaIF7gcFO8IHT2Skql5hfT4AopBR9
	 WfUmZ1qaROPOASCEh7wK/H0Z0epHmWWlMTLA9nW2s9VfbmNtZOjCNO/tIVDgAO4pY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+UGw225;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE0606A327
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+UGw225
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529B31F01565;
	Sun, 13 Dec 2026 09:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153555;
	bh=17zeohL39eJZwLg/uU4x+hTfhPZ5T+qiD0DLcCvghtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c+UGw225QfQRJKGGai1Tlda+UbY4WEGFbCHYEHPNjyWUnr15GGoYvAhpGatyCmQxP
	 b2zixbGUIAgfhGG7BxsghIOa5OU8X2oTMqw17QN9UrNQZdB6zjMq3Pl1GjrqGUt0br
	 dRsPnc4jUxwTJYeZOG4SV/SCHSpfB5VhYPzPNFokNKAfMvd0ce5Um+PnYX/ueJuKDz
	 cz30FIJ+hJGso/0o7jbHVWKFkkaR/20TDzoQTCNCEGaWe2+1wd16JItBvgk975b/Py
	 ApzijeYKloAWraliscfdq2GSpWb+omMkFsa8xtvydNhiT6bjxnSS8kw7IFpGMvBQ5C
	 jCc74zy8eqxhA==
Message-ID: <sashiko-outbox-266535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] pmdomain: mediatek: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
References: <20261213-aries-pmdomain-v1-0-325880e0685d@yahoo.com>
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
Date: Sun, 13 Dec 2026 09:19:14 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 5: no issues found.
- Patch 1 ("dt-bindings: power: mediatek: Add MT6983 power contr..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 2 ("pmdomain: mediatek: Support extra SRAM bank enable bits"): 2
  potential issues (2 Medium)
- Patch 3 ("pmdomain: mediatek: Undo the bus protection of a fai..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("pmdomain: mediatek: Allow optional bus protection bl..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("pmdomain: mediatek: Add MT6983 power domains"): 3 potential
  issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 1-4 and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-pmdo=
main-v1-0-325880e0685d@yahoo.com
