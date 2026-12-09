Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780331;
	b=WsY0hh9BC8MDz3oTCehKup+MBhL4I253L6eZ+CoNyKo8pPZg6vi/Lllb2dDeZvSwAIap
	 2lea0NgMqwv/Id8pikCwbPAOhqdSKOt2oL0ByywR3WOLjFfqst8PCiBvv1m1h32eNUfky
	 xSy1TTfQYy/eKP8+OR1v1zfKYtOOnYxJVcTL6AXLQ89FyTLoR3h+wEjPAm2Pcapd4dX6+
	 xduFcxN09HT7km+i2U1t8VMNLQdQhfkrcgIVnHC4NDphrukUkNERnzJJO815C0BwFC3kE
	 WURPhA/XB8738WxcQsvsMOfj+4vhtT61SKrhNRBpxC5O3YSRQMlPxLLiCR0CkfVdGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fDqxwkW5iBlB01+e0ebezVog4N00MvK5g3rWLnvy0fs=;
	b=z1T9JBKrzBb1uJtURsr+0PiIj68XpI6+mJVXAnZWYzghZWcKJdR1pPnLy6ijIHOHYVzl
	 m0SGkVUmEm76G/RI1qUg8x6F5uB58IrIRXYCbo33by+FenMZb3vQysaBNaOr6xIj7I9l8
	 9T3Fns1sAjtWLjQ4HYfMbstRsHxqtmiUfxJBXl1kRkcV1fpePuZQPR9HO2/IjvnrBbG6T
	 tpvXRQa213G1xnm3HKpnht9AOwmln/Q/Gt4daFAFKE8moh8cHBQIA5RVE2Jpr0vSSg5aD
	 WHo+z3T/4/3oAkIR/+diU6/x5XO6QBMtuN20Qqmb3z744T4fyr407xlHihPuwLtL23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+SnHR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8343F606A330
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 01:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZX+SnHR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF511F00936;
	Wed,  9 Dec 2026 01:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796780331;
	bh=fDqxwkW5iBlB01+e0ebezVog4N00MvK5g3rWLnvy0fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZX+SnHR+wRG7dmXecXX4vKmOYgIDyPsIkHzIXp+c6iJaHx2ybKX2fyA9o5hq+AOUP
	 Hf/DzJ2A9BWnH+hJGp3EFhb7AT6NAo2cRsz3+SncGI1soh7czkW8hxRtGqLDHre4q4
	 cswF69N2EyW0DcLOgkjgPpENIwxWtLRYTWBhDoVstqtOHmwJPmdr44aSGWe7dBgKvd
	 sZuTyRiOAKiWNAejPvueJeuoMjft2wYPeY/R0mEQiXNuGH+7IIvTCZ6QS4xF+UGphG
	 VFfPpiUQjezMd3GWJHsLERVzzxXYHyJCKK2agSf/lpbvR13ZSrQj5j80TjlxGHATVG
	 57Ehi/janvM3g==
Message-ID: <sashiko-outbox-257812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] Add Qualcomm Gen3 (PMI8998/PM660) SPMI PMIC fuel
 gauge support
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Heidelberg" <david@ixit.cz>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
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
Date: Wed, 09 Dec 2026 01:38:50 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2, 4, 6, 8, and 10: no issues found.
- Patch 1 ("dt-bindings: power: supply: Add Qualcomm Gen3 fuel g..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("power: supply: Add Qualcomm Gen3 fuel gauge driver"): 13
  potential issues (10 Medium, 3 Low)
- Patch 5 ("arm64: dts: qcom: pm660: Add fuel gauge node"): 1 potential
  issue (1 Low)
- Patch 7 ("arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel..."): 1
  potential issue (1 Medium)
- Patch 9 ("arm64: dts: qcom: sdm845-google: Enable 2nd fuel gauge"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 3, 5,
7, and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-qcom-porte=
d-fuel-gauge-v1-0-44e9c345ec53@ixit.cz
