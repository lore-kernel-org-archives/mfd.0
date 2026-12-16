Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453881;
	b=AV/cH2x3KJZ0egBr5Tp/jWW6HwqIYooMDl1ocCDmFouHeWgUGzGLvzBo96xn4KrMVVe1
	 kumq4dQTCjcMAgklDdbajpe415QNRg3ak+aykhTb4KeDUTSx8wVUdPL//g03xT8u+svjL
	 BgFsiq7hvcdpxTUnA0p0GKt5GOmlGYDqi2h3HJGu3FdDymNm+DSdFdRVVVlP6dBYe31je
	 6zaIxd0t9Pl8n8hFmXgxyDr9meEwuxrQtBUElXzq/N4t9YTnJ42fBDVduvWVFVl0NyoPB
	 fckoFhRgC906U9cQ9ytDrNP9ZsF64R5XdhWcFxLZHtJ61Dqk4HdjACkuW0zzlGKl6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mwPwrX37ldDcRU7hcmP5iR/Bl9hwtZ9H5fbUHUFECSU=;
	b=sTrb0Jyv0N9UUAFPqEhu4YMPBQkcyrbldK8pgr3Ry/8xJ2DiMkqUBkYopf0DcSpNNt7q
	 clb/J0inrk8yyc6gt55XMkY5/p2ENhC/nrMo9y17+D7XKuDXJ7VScgVAhZSszc2ujQQZh
	 Oo3p+NNm0xlbA5w42f+2U7v496fRA6Oanc+TGRvMgwztHllQFyljIBoBq7Y6cDhYiJ0yY
	 TlrYluxwCIQ/ZnoNV1MYYrRDOUfTB6OgliO5ANXtw1g6g97j/gGwby5EUWV5wX3eeJXDU
	 4RFPePPSRuEz9W1hkvDtlnQxzyqUPtDvu8OV1gRS53hw3k5KHB4GUoJ7r/eSaXktRpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCfJSsfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319AD606A68C
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 20:44:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCfJSsfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D545F1F01562;
	Wed, 16 Dec 2026 20:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453881;
	bh=mwPwrX37ldDcRU7hcmP5iR/Bl9hwtZ9H5fbUHUFECSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kCfJSsfk/FEl9hrHGD+y3SohrisbeEb5u01gqVhy5p/RrQgTLzFQB/siOvnHnHDJR
	 wt7sZHPO99bIpKDSazQK71ydl1OR2iCJYbQylLl2s6Gz+gTR0tXDskkx9zHPtrPdd5
	 M9a5HSmnTo3Jycnno06UC5daoI59sBjmfNiNyHbkWGgGuPJSu9CnPR1lV5ZzofJDqP
	 QUFBkp6yCfkiIeVMFtaW/fRTXlvMdAwB1p5wtBEZ/I0P/xz00T3rpMm5I1UyZfAeiG
	 fyGfxdXT+5sWrtU6INPpDBPdJl+FuqoBat+ouHWzAhmFf1jwqTb/eMHALRRClgX/Po
	 qjgKWHbFitNew==
Message-ID: <sashiko-outbox-273851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] pmdomain: mediatek: add mt6768 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Vivchar" <rva333@protonmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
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
Date: Wed, 16 Dec 2026 20:44:40 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("pmdomain: mediatek: add mt6768 support"): 1 potential issue
  (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-6768-pd-v1=
-0-290fc3556bfb@protonmail.com
