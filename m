Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758695;
	b=jCY7dOCqxhlwQzpVtLRRsrtGriawiUPwnDyL7HwhH79kWa+tGRF/qkxUM7G6udVjoD2L
	 RCVks9HMZ9TiiBL4Kh0iLUYSAKruQuV57bJxr/cSS0gqVIY+6TEtb2JtmRUNSpN1r8q5t
	 K7m9ZLFAxFZ2jaLysQrZgde3cCZVz8NJuSmg5q4G3GBPfQQCk96+XgKv8D9m0cb6U7weI
	 V/tE9uLRAx87Tq1iVAPaO6R1OhLjHQjmszUB2EvlQpGr2ENzxm3156XSX9x11UFY1+pLC
	 o22OajV+CqXpziGyKIOBcoE0zSbJuPkmNU8Dvyh8f01lxuQX+CMj5GdPZIbUvvCtgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758695;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lXcXQwAVm2cCXTkyoRciKnspiG6nAQsHWmAvpaZnzVA=;
	b=k47NN+T1wRlPyigRGsBMoj1xymIN/l+Iipld2s8IN9rJio44Tcbk51MjnVR8fj0OVXFo
	 XJVzSGyLuBHV/eFHl/UAAV9PIuqkguxHgA5YCGnvjFznYoGu3DXnzsySicJPTKtsTCZPy
	 EtvHSipnjiXHPcHgKWFg3dTvHKJFlTTLCKKa89dscKbjkaBof+TRgi1dqY0/tgi1T5wfT
	 3uUBLQWke8jrNR9I/TTC83rsZ8by952spQeS179G0+X2dcKjKGZY9HjHBqNLl8S0xQcP7
	 jqgOsvr2UYN05JiSNyduQdPZ1o9wYtiPP4IajcEJQy0HFpFi7J5o6izyvaXkrDzNMLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wu0+TB3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89675606A31A
	for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 09:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wu0+TB3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EBF1F000D9;
	Sun, 20 Dec 2026 09:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758695;
	bh=lXcXQwAVm2cCXTkyoRciKnspiG6nAQsHWmAvpaZnzVA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wu0+TB3KAacseL21oC6JOaZLj1Qm+uKpVW7jJuLC3eGUfI3voXYnT5cnRVSQSMXrF
	 Gx7b86l8SZmoH+0vsiJjVEcOtlzwEADGu0rmcgNeP+Tlu5YB1bch58EmyCKW44F72j
	 ND9cKcPE+I1WOetUTIdjt60y0jE3uiNqlcJrjeYM6to664rypvPb1DsLBs/BOYrSxa
	 3PXHGhNzK22iBeMHQ9cwIMuxS9YqVihFrn0MuGdtwwmbLTF+MAbH4tVC/VqfyFNuBL
	 MbMxsM7F8pKUGJ7M/RvCbnDzcHcLGFkvgCF20rtq6usYm93fDfgc1XDt7112GX9C6o
	 K9F1wJD8gW6xw==
Message-ID: <sashiko-outbox-280222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] power: supply: Add Maxim MAX77843 battery charger
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
References: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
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
Date: Sun, 20 Dec 2026 09:24:54 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("power: supply: max77843: Report wired charger state"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-power-supp=
ly-max77843-charger-v1-0-693fe7c64583@gmail.com
