Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343648;
	b=vz8eSSPuZOK6uy8z5BNqlkERd/laOcrtcHViaO+yF9nNdm+EykdlHylT1W/vMw+ojQo9
	 /50IIPFoIvThc55UzEXk8Dxlfj7vC1TPAFSE6sZ29wouc/B1wW+xMj9C2bBo9K8O3sRUv
	 wOUT8xuVB4uFda64R74315xs7+XoJ9fAxn4n7GKYoS+v1IvAm12FlY2TyEWcRFsI+6RIx
	 xwZmY2SEMcNTWWrbTwYOvn9bFapp0QmTbA2Xqxcf4BW7VfJd++OzYOSpCbDxkCM+NbRRu
	 TPEOLlkPxjgnJRsEN8aurJ0S/HaoWMcnjCdnzrnVChxgAXL9l9arJ92Zv66g0STjxuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343648;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qk4ylMY4SaR70OdzYjSC6bMlsHgi208CTi+jRx8MxuM=;
	b=Z9vECC7OSZ7XLZrfYrZ8ouknLqS/FJ4JnkEAvJFJwE1riRunB1S3Yja4uzvL4+y+MDVB
	 ybG+RwUbCKdYbX44PdGepU5tRVk94BwFdFms7BwWcW8gntXbNZbjnjV7XLhH2J4nohuLt
	 IP3O2yZB39POwgQoVtaRefVzPV3m6ZLKMV7eM8nSaNHsK3+6qiWkSGqK7e7DeYH/8SMUl
	 e/S58A/V6vtpi4fBYkAYEbg76HhfYrn2o16ercQmajL3fv/IYzOPyQkTViPA5RnTHe2ZU
	 8+Io8uqoCnCLgSzJAAoI6NHSL0nIy8oMMSG62ubHNrgNegoNXuG/OPkeSWl5utH0U0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJJ2nHni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF7D606A324
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJJ2nHni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3174A1F01565;
	Tue, 15 Dec 2026 14:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343648;
	bh=qk4ylMY4SaR70OdzYjSC6bMlsHgi208CTi+jRx8MxuM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iJJ2nHni89Krl/j1NXJFVG/Y/dOhv9c706hXJHwXkPh/6sPkIj3vE8iZH5ukYkiUe
	 aLRpHW3lSNB6DBv3+3txfZYEdbGBu7Z1BMDy4ORvHgAkZBab5It+C3wbhHprgwfhU5
	 hi3qOP+UVddRLEu1QLNu3lrNQFa725dWBw0Oy+Crakq51YfJrLEnFy1WZt/9ggFppg
	 odzJAxvOGWih0wvdJ9vYSOjqL+rmdouGV6qaxO76n2xkJPCRwe14RL9YW+YkIwnKKO
	 sdtxvo3RoWSCK1s5p2amB0qbpHTxPcVXGfOGhNp6fZY7zrduUeL+UYRlxbxgSBfM4n
	 lTNN69ABtxWqA==
Message-ID: <sashiko-outbox-270772@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/7] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kamal Wadhwa" <kamal.wadhwa@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:07:27 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1-5 and 7: no issues found.
- Patch 6 ("dt-bindings: mfd: pm8008: Make interrupts optional"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-pm8010_i2c=
_support-v7-0-928aeadb71e7@oss.qualcomm.com
