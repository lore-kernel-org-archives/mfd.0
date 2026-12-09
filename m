Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807131;
	b=SwMM1taFS/RZIY0eeNCKRyWsZb22jATwoCnKcEEqn0n9E9D+vKGGNFBRFnO0B1wG+FCN
	 2Q1P+rM6oxz0L4zdDuK6c+FlOBB8lqUTeFu3V8/F1bcih7bCjOMuNaW6Qg8ndeysMwNqj
	 wMaZeOwIZsC3S6s4dw0ymoJqTvyZwh87XCG0rNw+fdrgfywTFsJnYo7p4yTBxw2fanlnv
	 ywKokjPPP6Bovr4X7kzKJV+KDWKrfz+hB4W53AeW9HXpaJYSFcYbHLYgZLJ29yYuCtudv
	 3OoAxlagsKgm6HoXdrfQFGzcI4MTXTnyHOrqWJUC4cYDH55qtTy5ahx5wuSPEbTj2sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=75NzZc0udv696ChwOKz+q3xALKR9kBHbN3x+agodyWs=;
	b=A984WgMWpoiRIJeKiii3YrXS33wu8GqDmfoycTMKOrKnDcWrpYlzT0jPSdYiWc6OS28S
	 tkLO5zqkDSNUNLBNq+Sw2NeuLgf/kb0MES4ps91yiHrNSEr9cj4wSeaUKSqzUXG6Yui7P
	 CQB8Ef4jGqWXMw7B64M3OYIuKCf9L8DOpcl32seyY4eq5yZuRzBOAIXY+ofqOEqOzSU/k
	 knUIebMxf28Zhls55M5sLnmAlP4yc4W8Wi+nWyE6JUpkxC0RQEtjK/0e0GxXR/BkCCEpC
	 wezzAoubnO682dn6+aj2SmykETkJjNW54/YZjXMlZvUI3atzDyjG+TCQD+kSfppRndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DNJCQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0CA606A330
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 09:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8DNJCQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7931F00A04;
	Wed,  9 Dec 2026 09:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807131;
	bh=75NzZc0udv696ChwOKz+q3xALKR9kBHbN3x+agodyWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g8DNJCQWugNTLDIDVVPKUARMu4R7mKd3sMtOZB8U/y+6AG5b9lrbwFp5gI+qQx3TP
	 Fey7rS38vPVeuoeeLF5v77QFrzag/e+Kg0iwmD85CO7eOFQkqy4uVRzYOvleHoEmpH
	 GXd7D1cLS7Jly0gaRnx0cfKi+1mVC+JnpV0txFJoPZWYoEZAieXqDOSJ6+a5O5Kpgq
	 Eq+QrMD223OsFHMV0uJhyMq2jaaqEDchxaWd35ZSr55PmDBtmTSC7I7xE6pY69Py2L
	 iEplnxuz/OeWv//jaWSpqjqksWJSq/AWnS35HoGWwkjpkLYwUtmLhmh25DpYkZUivx
	 MOJe66400ds1w==
Message-ID: <sashiko-outbox-258331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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
Date: Wed, 09 Dec 2026 09:05:30 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ARM: dts: broadcom: bcm47622: Add TWD and MDIO"): 1
  potential issue (1 Medium)
- Patch 4 ("ARM: dts: broadcom: Add ASUS RT-AX56U"): 1 potential issue
  (1 High)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209080629.2467=
6-1-wafgo01@gmail.com
