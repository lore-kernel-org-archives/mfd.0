Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950773;
	b=LoFC2mpT2SCUs9USvBwxL1cDzHsxKsO3sZWuu8VP1M4L10oyp69DBOQ4tA6PfIppebvL
	 +6RBAsQwm0dBc/xU1cjgDnmVm6beBLEIpdfKibmdV+SOfrdu0MaUFhjQW/ZQ3XIRmxD8r
	 TOh+O0wIpwySQQgva5HnU/a0zPR5URjLiJrve979NSsxOVrb3TPjQy9jQMyyZZF+0yh/A
	 Uw/4uHKGjY/OAsur83Qoxy1gaLjYZaRwtexR113ycaUt8DY3W0vNXUGjmIYayx6I0hgBT
	 pBtbJYQPWp9AZy9Z6tziyjeIhhe35Wpmaq7bEatwL/uMUx6EeayrFDd/SGKdCAt00Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LKbPhzG05+xgCTzE5kRByfWdBHXTwEPrYoEywbgfP4o=;
	b=uFJEdRJ1m9vEPAPJGDVPJXc12lc04uSQvv2sBUMqVELwqMaeBCW+pPALd5oGhU0LHphi
	 BXxVKQ9T/gxB37irCfaX+8NfKWDSwltWpqongSIdpN81alHeTLdRxuVPdX3MpjwxqTrCF
	 qJQESqZ7rkJbyk4LHMp2gCpri6k0gUyTLXyD+rQmAPDuawwJ3SD0FQaEEXZzwp3hCTcMY
	 yhFP66EEpoifSLGIhhhZKTVHdGoCur/tARtTwd4SGqS5HAwB/0AnoTwFhOgmY3Yz/Jjll
	 vlOW7jVb5I4WRfbVH+ZcWy+7oA2w4ReRragWz6P1oXbHaSNmTp9wX1iLRUn74x/biUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBLpgbBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9F6606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:46:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBLpgbBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7470B1F000D9;
	Tue, 22 Dec 2026 14:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950772;
	bh=LKbPhzG05+xgCTzE5kRByfWdBHXTwEPrYoEywbgfP4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EBLpgbBGiI1vRbA3zqL/3fnTw2C6t0f69N13q2ZFk7fz/8TvUL1Oo7UmPztpiTbM4
	 xU/Ur8hiKsOn0wVwb7Y6u0OHATQLbcObLHjpUplc3YT/JK6kR1d0PmKo8FQLY2T2BK
	 cj6PwpL51uJuGSEDRrgJU2RogROQcF/Ho49SZqqO+OVrGOIx9YM0UjOv4wUQlDT7su
	 RUimOm6wUQ06yBJk5xmot/DL3xJCB2cNu5iL+ySGWfDGDO4Bw2kT3pDydCv6iymGba
	 69AgtxpdJ+BhSAyrrphZwscLWr6w035bZVcp8oPK5np0Anx9D004dE8Cmm5wOe5ZNL
	 dwq4zwDfEJGgw==
Message-ID: <sashiko-outbox-284484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luca Weiss" <luca.weiss@fairphone.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
Date: Tue, 22 Dec 2026 14:46:11 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4, 7, and 8: no issues found.
- Patch 5 ("drm/bridge: Add Pixelworks PX8618 bridge driver"): 2
  potential issues (1 High, 1 Medium)
- Patch 6 ("arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelwor..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 5 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-px8618-v2-=
0-5b8052d07339@fairphone.com
