Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486492;
	b=5pgmrTRChsrndX+xIZU58Weg8QZtwA2KExov9fG4wo2ApN9xicVgExfLqXpuqUmVdwO+
	 TfQSVFh/jvuCzoHHIfwPb02xUxVBghlLdjyoUGZHgah0y06ygKRU+c4H9rAGcIb0GvIKm
	 bCrlpZWxqZYc10Gwe7o11iir0xgb3UwGIXfnnkEEbwKUzWAgJy+8uFVHli+TLtPlYAN6J
	 2JWoRmGWpSbLc5XLY3Ks8vgLiy26wp71Q/0cXAKQBIHk9MC8Me9hPsA4MZINiafYp7xDm
	 Ojh2OGun7azJu4pMbOCfDuJrqhTw5hzEYYp65S9BK74TDcHMmdwMSQdRaqfYlYKeeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=R1CbdvF1U5mG6omr1Tvrs9JWu7gxDPW0BhoxI110RcM=;
	b=LvMuGLPObAC8kDsEOmjzASRUaEEgeRiwxOQ9pUIrcaViEGUHJXnVthByXC0oIlK1aCsg
	 wtdITcjSrJag3BFNQkct6bhIsl2a3DjYydkEU+qQCRN3f3EDe3QEIzB0Dqwbv5+9GvfQO
	 qxt2GlXDX3hoJBis79MkzNiCDbv/PdKYNuztirO6woJDd9eUMEBpchzMS+QIajeZzekr7
	 EwqQmurRMIWk49jnQatM2TQfBSVHrIey8xnVKN0IaXqKDSsbMcvqIVYKLLyghl0YdzZTI
	 4M+gQgY1yYBe2xvwaR/xH0KURyHyvK3yctnSKToz9MBoT/lXFArQZW/qlZNNoeSMt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYSDtibZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66902606A31F
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 16:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYSDtibZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AEC91F0092B;
	Sat,  5 Dec 2026 16:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796486492;
	bh=R1CbdvF1U5mG6omr1Tvrs9JWu7gxDPW0BhoxI110RcM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WYSDtibZXYqRg0ZZl2OgLb3mf7xl5Jg+JQnnPAhFW0kwshws8ytEYUuhXXXBRPkqg
	 Doh3Ia8fs6gKX+fdZFzYP2b12maVmDvEDguOiyw+x6/LhAdp0oTqdKn22kaCVihO6f
	 vNkGadl21kcKr2CROTmhHfLBeHhKpG9ClsZjGp3cyrX0Ka8fJIG4X1DE8pg50W3S9h
	 M4mrkUjcm1iiKLobSrgsWY5Y6S52v2MsAYj/U1d5qCmlR6fvRj/WjYmSWDeUdq2st8
	 LiMBian8pwFhmaeDF+QhRUFCF919j5+1IaQRWTEUGCMGgOCB8FVlJDjeAL000s2lmN
	 J7cxuUM86dEfw==
Message-ID: <sashiko-outbox-251723@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] Add support for the X-Powers AXP2101 PMIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Olivier Louvignes" <olivier@mgcrea.io>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 16:01:31 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 4-6: no issues found.
- Patch 2 ("mfd: axp20x: Add support for the AXP2101"): 1 potential
  issue (1 High)
- Patch 3 ("regulator: axp20x: Add support for the AXP2101"): 3
  potential issues (1 High, 2 Medium)
- Patch 7 ("power: supply: axp20x_battery: Add support for the A..."): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, and
7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205153625.2132=
9-1-olivier@mgcrea.io
