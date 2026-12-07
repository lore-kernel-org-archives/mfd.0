Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681296;
	b=S7dXdtb5YJXDU9aiphaNcrlLtVmU8RgFLpJpnSs85IQq7ThXESgcH6y9EMHoZu+s/AGc
	 yvG5fmh59mtRj8nBvYdYZ/2EVhpeDdJN81v7oDk7VBBnk0m4vSSYIu9Mbv4f0Bfwe4g39
	 EmDrFczhl02I40TXw/0VTY7bO2XAM7NzA5l49rODPnDZOCCjpitVXHZ70gfyd3PepODjd
	 18Rv2chobi2U1OAieGaUdwMNHevxAVzD6bM9AsmYFHM1EvAZWW3GAMQqTGZvqT+ggDdoX
	 cvQvnVyOTfQA+pzc78vClUby5UB9zPsUVtGFGIA26FrujBeF4XuJycIn9+CIabR92Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oZbkPoiw4m/MvHMNPef4pxPuq7wxIy+gcUc89vLzDfE=;
	b=X6v6EavxNXd9vvILmbrmHemv4Tx21cI/QSEQOlSO124juugylvMNVy36oswvvGIyliPJ
	 HohFcB7fLEIU0alzygsfHZaKC7CMEnkzYj4loCThnF89qkrGg91Df+BEnkqCnqJkzXt28
	 RCEZ9cxAssiXgn0AgdHGOkVS+B62+Sukk2DF5o9QnJ9L4j0bz2TwK17Sw47rYUduGsWBu
	 oNA5DYmJr88OYyWhSAz0fGz4BExSf2Bbp165lbiqtTegPKIVxHEJb0uaOsfHYQ+aguWPB
	 U4L2aqlD9ZRRxlXvTBhf2pzJUERlxWwRRTvXTQfZC18qgzsnAz5rv5F9F8dXPyZy1JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rf9Sniyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F80606A31D
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 22:08:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rf9Sniyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC671F00936;
	Mon,  7 Dec 2026 22:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681296;
	bh=oZbkPoiw4m/MvHMNPef4pxPuq7wxIy+gcUc89vLzDfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rf9SniypKxHPrRvj9q1BvXhaBOCp1p7YKtQ5VcEcI6H0Lz+FdDwDnMU2zqmkrJEUo
	 ifKBJN7vWw+CK8ur594OegtrOJWWyZ222vK7W3skYwXatOQmkSJKz4Mi0RE1ePimXX
	 X8quwVukTKeLoogQ6QRjUuHJ52+BaqOyTV/dvLmuAhCKpTqCG5iy6unEsBcbCeiLAR
	 WqkIY9Q0LhVo25XSKai+fnCvzsRzerGThFyDqCgaRXtr2UINnjWKyehfLsUTrC42Sh
	 Sbm5eaQHEFLqEpkHW6/evc45qwG4Hz2tizyAsgELWxyF1uk53/KVZj51kHhRH5fgbr
	 o6Uu0C7f8qmrA==
Message-ID: <sashiko-outbox-255243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/19] clk: mediatek: Add MT6895 clock support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Letuchiy" <asalde.le1@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:08:16 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 19-patch series:

- Patches 1, 3, 4, 7-10, 12, 14, and 19: no issues found.
- Patch 2 ("clk: mediatek: clk-mux: Add ops for HWV muxes withou..."): 1
  potential issue (1 Medium)
- Patch 5 ("clk: mediatek: Add MT6895 apmixedsys clock support"): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("clk: mediatek: Add MT6895 topckgen clock support"): 5
  potential issues (2 High, 2 Medium, 1 Low)
- Patch 11 ("clk: mediatek: Add MT6895 GPU PLL clock support"): 1
  potential issue (1 High)
- Patch 13 ("clk: mediatek: Add MT6895 mmsys clock support"): 2
  potential issues (2 Medium)
- Patch 15 ("clk: mediatek: Add MT6895 imgsys clock support"): 1
  potential issue (1 High)
- Patch 16 ("clk: mediatek: Add MT6895 camsys clock support"): 1
  potential issue (1 High)
- Patch 17 ("clk: mediatek: Add MT6895 ccusys clock support"): 1
  potential issue (1 High)
- Patch 18 ("clk: mediatek: Add MT6895 vdecsys clock support"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 2, 5, 6,
11, 13, and 15-18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-clk-mt6895=
-v1-0-50b3bea13c96@gmail.com
