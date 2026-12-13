Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176361;
	b=YXoiEBksLcw2jxbI5O/0bFgfjaB2KFyvIEFjcR/ak4GSVz8nryc+d0aV2EMtjatQehnY
	 pVVasWq2gYoVeMfEDA/vbbQFQjTCALCR23uWq5WLqNA6nxAfzdBuWD4rkr36FFA2pNf37
	 8xNcqYsa7QojYuGSwzlynMbXhRRYzx6HRmv7yFlUXH2an3wMDqdbfBkqsj96uXOTau5Mx
	 3cdyXgCC2q97ckRvocnW8x3YDKmQhnIQFTryRwwoVlNvUdCu+xu5nUOox4cwaiprvCU8G
	 Kan4IGu90BiObkvtT9Xzo4pwV9qt5Bpn2gKSgVhXxS4tCbpk8lXByptXxwPxHnLaz5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ndUsnGjGsGOS5YpQ29BpMKW28LE6zpdZ10V2xs5x9So=;
	b=WtgAuMxS8uqjV01bDm62cjtAw3diqkhw6SIGevyjALatVPkOlUKLjV1pVP/VN9t6+AOQ
	 okSNp8O64CjmlBMDw9EroNn+pLsxbZpP2cHpGhUevTFePXEqQFaRan1BHMVFPC/xJ3Lh5
	 2TNRVpkJ+66z5w/rboZ4XV0Qu82dy6XoxSLql7snrWp96CeUfaKocYys7XR+Nc59LvxLc
	 0rgpDlTnQWEgOoVBHggS/Bxlrqww9movLHAlsn8vGojgfTfBhJXTKrOVEjJqLjQdwGw5d
	 O6BO3EEcAgvXzB1Ae5CfpqMKLHE1vaeOwYMAZmlWLMipKkU05QsrQ8OXGTDWSFmzjwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnoP++5C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEC7606A32C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 15:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnoP++5C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DE871F00936;
	Sun, 13 Dec 2026 15:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797176361;
	bh=ndUsnGjGsGOS5YpQ29BpMKW28LE6zpdZ10V2xs5x9So=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LnoP++5C3++tkZ9cmQCLtXqI52nQTV5rS7Ph9lQ/kZ7BTXirZSpZ/Xl5NLnvLXX2a
	 /UvtUoqpZhVwxYQk+GusPhN6M/meTYkC88pqu8Ww6DZAY216trHIUSUy1qQVorzPku
	 jbJuUM4741Wpa7IYwT3ckIT9ZFVMN1O1bxpCPCKexRvm1mjzWEYHEyiEkPaBuptHxD
	 g+/iWMlkd8bcCXTV5zWAbhP5MQa05WhC4yUtvLGdhBX1mQC+mbub0l1kwJRCQcLBve
	 PB4TKD1i1UIJLT7Ipt1gi5jq0oLN5XMtZkB3gvU/nXtiPH3HVcK8c9iXQzaSPNbqf/
	 kFwGejm0gng4Q==
Message-ID: <sashiko-outbox-266904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] pmdomain: mediatek: Move MT6797 to the new power
 domains driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Grisdale" <bengris32@protonmail.ch>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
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
Date: Sun, 13 Dec 2026 15:39:21 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("dt-bindings: mfd: mediatek,mt8195-scpsys: Add mediat..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("pmdomain: mediatek: Add support for MT6797"): 2 potential
  issues (2 Medium)
- Patch 5 ("arm64: dts: mediatek: mt6797: Switch to the new powe..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 4, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt6797-pow=
er-domains-v1-0-2bb5854f6ed2@protonmail.ch
